
obj/user/mergesort_leakage:     file format elf32-i386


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
  800031:	e8 07 07 00 00       	call   80073d <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	{
		//2012: lock the interrupt
//		sys_lock_cons();
		int NumOfElements;
		int *Elements;
		sys_lock_cons();
  800041:	e8 26 25 00 00       	call   80256c <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 00 34 80 00       	push   $0x803400
  80004e:	e8 34 0c 00 00       	call   800c87 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 02 34 80 00       	push   $0x803402
  80005e:	e8 24 0c 00 00       	call   800c87 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 18 34 80 00       	push   $0x803418
  80006e:	e8 14 0c 00 00       	call   800c87 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 02 34 80 00       	push   $0x803402
  80007e:	e8 04 0c 00 00       	call   800c87 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 00 34 80 00       	push   $0x803400
  80008e:	e8 f4 0b 00 00       	call   800c87 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 30 34 80 00       	push   $0x803430
  8000a5:	e8 b6 12 00 00       	call   801360 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 b7 18 00 00       	call   801977 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c9:	c1 e0 02             	shl    $0x2,%eax
  8000cc:	83 ec 0c             	sub    $0xc,%esp
  8000cf:	50                   	push   %eax
  8000d0:	e8 43 1e 00 00       	call   801f18 <malloc>
  8000d5:	83 c4 10             	add    $0x10,%esp
  8000d8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000db:	83 ec 0c             	sub    $0xc,%esp
  8000de:	68 50 34 80 00       	push   $0x803450
  8000e3:	e8 9f 0b 00 00       	call   800c87 <cprintf>
  8000e8:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000eb:	83 ec 0c             	sub    $0xc,%esp
  8000ee:	68 72 34 80 00       	push   $0x803472
  8000f3:	e8 8f 0b 00 00       	call   800c87 <cprintf>
  8000f8:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000fb:	83 ec 0c             	sub    $0xc,%esp
  8000fe:	68 80 34 80 00       	push   $0x803480
  800103:	e8 7f 0b 00 00       	call   800c87 <cprintf>
  800108:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  80010b:	83 ec 0c             	sub    $0xc,%esp
  80010e:	68 8f 34 80 00       	push   $0x80348f
  800113:	e8 6f 0b 00 00       	call   800c87 <cprintf>
  800118:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  80011b:	83 ec 0c             	sub    $0xc,%esp
  80011e:	68 9f 34 80 00       	push   $0x80349f
  800123:	e8 5f 0b 00 00       	call   800c87 <cprintf>
  800128:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  80012b:	e8 ea 05 00 00       	call   80071a <getchar>
  800130:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800133:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800137:	83 ec 0c             	sub    $0xc,%esp
  80013a:	50                   	push   %eax
  80013b:	e8 bb 05 00 00       	call   8006fb <cputchar>
  800140:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800143:	83 ec 0c             	sub    $0xc,%esp
  800146:	6a 0a                	push   $0xa
  800148:	e8 ae 05 00 00       	call   8006fb <cputchar>
  80014d:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800150:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800154:	74 0c                	je     800162 <_main+0x12a>
  800156:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80015a:	74 06                	je     800162 <_main+0x12a>
  80015c:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800160:	75 b9                	jne    80011b <_main+0xe3>
		}
		sys_unlock_cons();
  800162:	e8 1f 24 00 00       	call   802586 <sys_unlock_cons>
//		sys_unlock_cons();

		int  i ;
		switch (Chose)
  800167:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80016b:	83 f8 62             	cmp    $0x62,%eax
  80016e:	74 1d                	je     80018d <_main+0x155>
  800170:	83 f8 63             	cmp    $0x63,%eax
  800173:	74 2b                	je     8001a0 <_main+0x168>
  800175:	83 f8 61             	cmp    $0x61,%eax
  800178:	75 39                	jne    8001b3 <_main+0x17b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 f0             	pushl  -0x10(%ebp)
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	e8 e6 01 00 00       	call   80036e <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 04 02 00 00       	call   80039f <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 26 02 00 00       	call   8003d4 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 13 02 00 00       	call   8003d4 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001c4:	83 ec 04             	sub    $0x4,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	6a 01                	push   $0x1
  8001cc:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cf:	e8 d2 02 00 00       	call   8004a6 <MSort>
  8001d4:	83 c4 10             	add    $0x10,%esp

//		sys_lock_cons();
		sys_lock_cons();
  8001d7:	e8 90 23 00 00       	call   80256c <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001dc:	83 ec 0c             	sub    $0xc,%esp
  8001df:	68 a8 34 80 00       	push   $0x8034a8
  8001e4:	e8 9e 0a 00 00       	call   800c87 <cprintf>
  8001e9:	83 c4 10             	add    $0x10,%esp
			//PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ec:	e8 95 23 00 00       	call   802586 <sys_unlock_cons>
//		sys_unlock_cons();

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001f1:	83 ec 08             	sub    $0x8,%esp
  8001f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001fa:	e8 c5 00 00 00       	call   8002c4 <CheckSorted>
  8001ff:	83 c4 10             	add    $0x10,%esp
  800202:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800205:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800209:	75 14                	jne    80021f <_main+0x1e7>
  80020b:	83 ec 04             	sub    $0x4,%esp
  80020e:	68 dc 34 80 00       	push   $0x8034dc
  800213:	6a 51                	push   $0x51
  800215:	68 fe 34 80 00       	push   $0x8034fe
  80021a:	e8 9a 07 00 00       	call   8009b9 <_panic>
		else
		{
//			sys_lock_cons();
			sys_lock_cons();
  80021f:	e8 48 23 00 00       	call   80256c <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 18 35 80 00       	push   $0x803518
  80022c:	e8 56 0a 00 00       	call   800c87 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 4c 35 80 00       	push   $0x80354c
  80023c:	e8 46 0a 00 00       	call   800c87 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800244:	83 ec 0c             	sub    $0xc,%esp
  800247:	68 80 35 80 00       	push   $0x803580
  80024c:	e8 36 0a 00 00       	call   800c87 <cprintf>
  800251:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800254:	e8 2d 23 00 00       	call   802586 <sys_unlock_cons>
		}

		//free(Elements) ;

//		sys_lock_cons();
		sys_lock_cons();
  800259:	e8 0e 23 00 00       	call   80256c <sys_lock_cons>
		{
			Chose = 0 ;
  80025e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800262:	eb 42                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800264:	83 ec 0c             	sub    $0xc,%esp
  800267:	68 b2 35 80 00       	push   $0x8035b2
  80026c:	e8 16 0a 00 00       	call   800c87 <cprintf>
  800271:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800274:	e8 a1 04 00 00       	call   80071a <getchar>
  800279:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80027c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 72 04 00 00       	call   8006fb <cputchar>
  800289:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	6a 0a                	push   $0xa
  800291:	e8 65 04 00 00       	call   8006fb <cputchar>
  800296:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 0a                	push   $0xa
  80029e:	e8 58 04 00 00       	call   8006fb <cputchar>
  8002a3:	83 c4 10             	add    $0x10,%esp

//		sys_lock_cons();
		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a6:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002aa:	74 06                	je     8002b2 <_main+0x27a>
  8002ac:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002b0:	75 b2                	jne    800264 <_main+0x22c>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002b2:	e8 cf 22 00 00       	call   802586 <sys_unlock_cons>
//		sys_unlock_cons();

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

}
  8002c1:	90                   	nop
  8002c2:	c9                   	leave  
  8002c3:	c3                   	ret    

008002c4 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002c4:	55                   	push   %ebp
  8002c5:	89 e5                	mov    %esp,%ebp
  8002c7:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002ca:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002d1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002d8:	eb 33                	jmp    80030d <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002da:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002dd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e7:	01 d0                	add    %edx,%eax
  8002e9:	8b 10                	mov    (%eax),%edx
  8002eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002ee:	40                   	inc    %eax
  8002ef:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f9:	01 c8                	add    %ecx,%eax
  8002fb:	8b 00                	mov    (%eax),%eax
  8002fd:	39 c2                	cmp    %eax,%edx
  8002ff:	7e 09                	jle    80030a <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800301:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800308:	eb 0c                	jmp    800316 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030a:	ff 45 f8             	incl   -0x8(%ebp)
  80030d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800310:	48                   	dec    %eax
  800311:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800314:	7f c4                	jg     8002da <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800316:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800319:	c9                   	leave  
  80031a:	c3                   	ret    

0080031b <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80031b:	55                   	push   %ebp
  80031c:	89 e5                	mov    %esp,%ebp
  80031e:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800321:	8b 45 0c             	mov    0xc(%ebp),%eax
  800324:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80032b:	8b 45 08             	mov    0x8(%ebp),%eax
  80032e:	01 d0                	add    %edx,%eax
  800330:	8b 00                	mov    (%eax),%eax
  800332:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800335:	8b 45 0c             	mov    0xc(%ebp),%eax
  800338:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80033f:	8b 45 08             	mov    0x8(%ebp),%eax
  800342:	01 c2                	add    %eax,%edx
  800344:	8b 45 10             	mov    0x10(%ebp),%eax
  800347:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80034e:	8b 45 08             	mov    0x8(%ebp),%eax
  800351:	01 c8                	add    %ecx,%eax
  800353:	8b 00                	mov    (%eax),%eax
  800355:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800357:	8b 45 10             	mov    0x10(%ebp),%eax
  80035a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800361:	8b 45 08             	mov    0x8(%ebp),%eax
  800364:	01 c2                	add    %eax,%edx
  800366:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800369:	89 02                	mov    %eax,(%edx)
}
  80036b:	90                   	nop
  80036c:	c9                   	leave  
  80036d:	c3                   	ret    

0080036e <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80036e:	55                   	push   %ebp
  80036f:	89 e5                	mov    %esp,%ebp
  800371:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800374:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80037b:	eb 17                	jmp    800394 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80037d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800380:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800387:	8b 45 08             	mov    0x8(%ebp),%eax
  80038a:	01 c2                	add    %eax,%edx
  80038c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80038f:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800391:	ff 45 fc             	incl   -0x4(%ebp)
  800394:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800397:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80039a:	7c e1                	jl     80037d <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80039c:	90                   	nop
  80039d:	c9                   	leave  
  80039e:	c3                   	ret    

0080039f <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  80039f:	55                   	push   %ebp
  8003a0:	89 e5                	mov    %esp,%ebp
  8003a2:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003ac:	eb 1b                	jmp    8003c9 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003ae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003bb:	01 c2                	add    %eax,%edx
  8003bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c0:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003c3:	48                   	dec    %eax
  8003c4:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003c6:	ff 45 fc             	incl   -0x4(%ebp)
  8003c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003cc:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003cf:	7c dd                	jl     8003ae <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003d1:	90                   	nop
  8003d2:	c9                   	leave  
  8003d3:	c3                   	ret    

008003d4 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003d4:	55                   	push   %ebp
  8003d5:	89 e5                	mov    %esp,%ebp
  8003d7:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003da:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003dd:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003e2:	f7 e9                	imul   %ecx
  8003e4:	c1 f9 1f             	sar    $0x1f,%ecx
  8003e7:	89 d0                	mov    %edx,%eax
  8003e9:	29 c8                	sub    %ecx,%eax
  8003eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f5:	eb 1e                	jmp    800415 <InitializeSemiRandom+0x41>
	{
		Elements[i] = i % Repetition ;
  8003f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800407:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040a:	99                   	cltd   
  80040b:	f7 7d f8             	idivl  -0x8(%ebp)
  80040e:	89 d0                	mov    %edx,%eax
  800410:	89 01                	mov    %eax,(%ecx)

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	for (i = 0 ; i < NumOfElements ; i++)
  800412:	ff 45 fc             	incl   -0x4(%ebp)
  800415:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800418:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80041b:	7c da                	jl     8003f7 <InitializeSemiRandom+0x23>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041d:	90                   	nop
  80041e:	c9                   	leave  
  80041f:	c3                   	ret    

00800420 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800420:	55                   	push   %ebp
  800421:	89 e5                	mov    %esp,%ebp
  800423:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800426:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800434:	eb 42                	jmp    800478 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800436:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800439:	99                   	cltd   
  80043a:	f7 7d f0             	idivl  -0x10(%ebp)
  80043d:	89 d0                	mov    %edx,%eax
  80043f:	85 c0                	test   %eax,%eax
  800441:	75 10                	jne    800453 <PrintElements+0x33>
			cprintf("\n");
  800443:	83 ec 0c             	sub    $0xc,%esp
  800446:	68 00 34 80 00       	push   $0x803400
  80044b:	e8 37 08 00 00       	call   800c87 <cprintf>
  800450:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800453:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 d0                	add    %edx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	83 ec 08             	sub    $0x8,%esp
  800467:	50                   	push   %eax
  800468:	68 d0 35 80 00       	push   $0x8035d0
  80046d:	e8 15 08 00 00       	call   800c87 <cprintf>
  800472:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800475:	ff 45 f4             	incl   -0xc(%ebp)
  800478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047b:	48                   	dec    %eax
  80047c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80047f:	7f b5                	jg     800436 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800481:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800484:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048b:	8b 45 08             	mov    0x8(%ebp),%eax
  80048e:	01 d0                	add    %edx,%eax
  800490:	8b 00                	mov    (%eax),%eax
  800492:	83 ec 08             	sub    $0x8,%esp
  800495:	50                   	push   %eax
  800496:	68 d5 35 80 00       	push   $0x8035d5
  80049b:	e8 e7 07 00 00       	call   800c87 <cprintf>
  8004a0:	83 c4 10             	add    $0x10,%esp

}
  8004a3:	90                   	nop
  8004a4:	c9                   	leave  
  8004a5:	c3                   	ret    

008004a6 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a6:	55                   	push   %ebp
  8004a7:	89 e5                	mov    %esp,%ebp
  8004a9:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004af:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b2:	7d 54                	jge    800508 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ba:	01 d0                	add    %edx,%eax
  8004bc:	89 c2                	mov    %eax,%edx
  8004be:	c1 ea 1f             	shr    $0x1f,%edx
  8004c1:	01 d0                	add    %edx,%eax
  8004c3:	d1 f8                	sar    %eax
  8004c5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004c8:	83 ec 04             	sub    $0x4,%esp
  8004cb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ce:	ff 75 0c             	pushl  0xc(%ebp)
  8004d1:	ff 75 08             	pushl  0x8(%ebp)
  8004d4:	e8 cd ff ff ff       	call   8004a6 <MSort>
  8004d9:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004df:	40                   	inc    %eax
  8004e0:	83 ec 04             	sub    $0x4,%esp
  8004e3:	ff 75 10             	pushl  0x10(%ebp)
  8004e6:	50                   	push   %eax
  8004e7:	ff 75 08             	pushl  0x8(%ebp)
  8004ea:	e8 b7 ff ff ff       	call   8004a6 <MSort>
  8004ef:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f2:	ff 75 10             	pushl  0x10(%ebp)
  8004f5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f8:	ff 75 0c             	pushl  0xc(%ebp)
  8004fb:	ff 75 08             	pushl  0x8(%ebp)
  8004fe:	e8 08 00 00 00       	call   80050b <Merge>
  800503:	83 c4 10             	add    $0x10,%esp
  800506:	eb 01                	jmp    800509 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800508:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800509:	c9                   	leave  
  80050a:	c3                   	ret    

0080050b <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80050b:	55                   	push   %ebp
  80050c:	89 e5                	mov    %esp,%ebp
  80050e:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800511:	8b 45 10             	mov    0x10(%ebp),%eax
  800514:	2b 45 0c             	sub    0xc(%ebp),%eax
  800517:	40                   	inc    %eax
  800518:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80051b:	8b 45 14             	mov    0x14(%ebp),%eax
  80051e:	2b 45 10             	sub    0x10(%ebp),%eax
  800521:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800524:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80052b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800532:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800535:	c1 e0 02             	shl    $0x2,%eax
  800538:	83 ec 0c             	sub    $0xc,%esp
  80053b:	50                   	push   %eax
  80053c:	e8 d7 19 00 00       	call   801f18 <malloc>
  800541:	83 c4 10             	add    $0x10,%esp
  800544:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800547:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054a:	c1 e0 02             	shl    $0x2,%eax
  80054d:	83 ec 0c             	sub    $0xc,%esp
  800550:	50                   	push   %eax
  800551:	e8 c2 19 00 00       	call   801f18 <malloc>
  800556:	83 c4 10             	add    $0x10,%esp
  800559:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800563:	eb 2f                	jmp    800594 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800565:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800568:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800572:	01 c2                	add    %eax,%edx
  800574:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800577:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057a:	01 c8                	add    %ecx,%eax
  80057c:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800581:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800588:	8b 45 08             	mov    0x8(%ebp),%eax
  80058b:	01 c8                	add    %ecx,%eax
  80058d:	8b 00                	mov    (%eax),%eax
  80058f:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800591:	ff 45 ec             	incl   -0x14(%ebp)
  800594:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800597:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80059a:	7c c9                	jl     800565 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a3:	eb 2a                	jmp    8005cf <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b2:	01 c2                	add    %eax,%edx
  8005b4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c6:	01 c8                	add    %ecx,%eax
  8005c8:	8b 00                	mov    (%eax),%eax
  8005ca:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005cc:	ff 45 e8             	incl   -0x18(%ebp)
  8005cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d5:	7c ce                	jl     8005a5 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005da:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005dd:	e9 0a 01 00 00       	jmp    8006ec <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e5:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e8:	0f 8d 95 00 00 00    	jge    800683 <Merge+0x178>
  8005ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f1:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f4:	0f 8d 89 00 00 00    	jge    800683 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800604:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800607:	01 d0                	add    %edx,%eax
  800609:	8b 10                	mov    (%eax),%edx
  80060b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800615:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800618:	01 c8                	add    %ecx,%eax
  80061a:	8b 00                	mov    (%eax),%eax
  80061c:	39 c2                	cmp    %eax,%edx
  80061e:	7d 33                	jge    800653 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800620:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800623:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800628:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80062f:	8b 45 08             	mov    0x8(%ebp),%eax
  800632:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800635:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800638:	8d 50 01             	lea    0x1(%eax),%edx
  80063b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80063e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800645:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800648:	01 d0                	add    %edx,%eax
  80064a:	8b 00                	mov    (%eax),%eax
  80064c:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80064e:	e9 96 00 00 00       	jmp    8006e9 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800653:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800656:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80065b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800662:	8b 45 08             	mov    0x8(%ebp),%eax
  800665:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800668:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066b:	8d 50 01             	lea    0x1(%eax),%edx
  80066e:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800671:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800678:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80067b:	01 d0                	add    %edx,%eax
  80067d:	8b 00                	mov    (%eax),%eax
  80067f:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800681:	eb 66                	jmp    8006e9 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800683:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800686:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800689:	7d 30                	jge    8006bb <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80068b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80068e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800693:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069a:	8b 45 08             	mov    0x8(%ebp),%eax
  80069d:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a3:	8d 50 01             	lea    0x1(%eax),%edx
  8006a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006a9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b3:	01 d0                	add    %edx,%eax
  8006b5:	8b 00                	mov    (%eax),%eax
  8006b7:	89 01                	mov    %eax,(%ecx)
  8006b9:	eb 2e                	jmp    8006e9 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006bb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006be:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cd:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d3:	8d 50 01             	lea    0x1(%eax),%edx
  8006d6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e3:	01 d0                	add    %edx,%eax
  8006e5:	8b 00                	mov    (%eax),%eax
  8006e7:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006e9:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ef:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f2:	0f 8e ea fe ff ff    	jle    8005e2 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006f8:	90                   	nop
  8006f9:	c9                   	leave  
  8006fa:	c3                   	ret    

008006fb <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006fb:	55                   	push   %ebp
  8006fc:	89 e5                	mov    %esp,%ebp
  8006fe:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800701:	8b 45 08             	mov    0x8(%ebp),%eax
  800704:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800707:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80070b:	83 ec 0c             	sub    $0xc,%esp
  80070e:	50                   	push   %eax
  80070f:	e8 a0 1f 00 00       	call   8026b4 <sys_cputc>
  800714:	83 c4 10             	add    $0x10,%esp
}
  800717:	90                   	nop
  800718:	c9                   	leave  
  800719:	c3                   	ret    

0080071a <getchar>:


int
getchar(void)
{
  80071a:	55                   	push   %ebp
  80071b:	89 e5                	mov    %esp,%ebp
  80071d:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800720:	e8 2e 1e 00 00       	call   802553 <sys_cgetc>
  800725:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800728:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80072c:	74 f2                	je     800720 <getchar+0x6>
	return c;
  80072e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800731:	c9                   	leave  
  800732:	c3                   	ret    

00800733 <iscons>:

int iscons(int fdnum)
{
  800733:	55                   	push   %ebp
  800734:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800736:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80073b:	5d                   	pop    %ebp
  80073c:	c3                   	ret    

0080073d <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80073d:	55                   	push   %ebp
  80073e:	89 e5                	mov    %esp,%ebp
  800740:	57                   	push   %edi
  800741:	56                   	push   %esi
  800742:	53                   	push   %ebx
  800743:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800749:	e8 96 20 00 00       	call   8027e4 <sys_getenvindex>
  80074e:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800751:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800754:	89 d0                	mov    %edx,%eax
  800756:	c1 e0 03             	shl    $0x3,%eax
  800759:	01 d0                	add    %edx,%eax
  80075b:	c1 e0 06             	shl    $0x6,%eax
  80075e:	01 d0                	add    %edx,%eax
  800760:	c1 e0 03             	shl    $0x3,%eax
  800763:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800768:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076d:	a1 24 40 80 00       	mov    0x804024,%eax
  800772:	8a 40 10             	mov    0x10(%eax),%al
  800775:	84 c0                	test   %al,%al
  800777:	74 0d                	je     800786 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800779:	a1 24 40 80 00       	mov    0x804024,%eax
  80077e:	83 c0 10             	add    $0x10,%eax
  800781:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800786:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80078a:	7e 0a                	jle    800796 <libmain+0x59>
		binaryname = argv[0];
  80078c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078f:	8b 00                	mov    (%eax),%eax
  800791:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800796:	83 ec 08             	sub    $0x8,%esp
  800799:	ff 75 0c             	pushl  0xc(%ebp)
  80079c:	ff 75 08             	pushl  0x8(%ebp)
  80079f:	e8 94 f8 ff ff       	call   800038 <_main>
  8007a4:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a7:	a1 00 40 80 00       	mov    0x804000,%eax
  8007ac:	85 c0                	test   %eax,%eax
  8007ae:	0f 84 d3 01 00 00    	je     800987 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b4:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ba:	bb 57 37 80 00       	mov    $0x803757,%ebx
  8007bf:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007c4:	89 c7                	mov    %eax,%edi
  8007c6:	89 de                	mov    %ebx,%esi
  8007c8:	89 d1                	mov    %edx,%ecx
  8007ca:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007cc:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007d2:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007d7:	b0 00                	mov    $0x0,%al
  8007d9:	89 d7                	mov    %edx,%edi
  8007db:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007dd:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007e4:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007e7:	83 ec 08             	sub    $0x8,%esp
  8007ea:	50                   	push   %eax
  8007eb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007f1:	50                   	push   %eax
  8007f2:	e8 ed 21 00 00       	call   8029e4 <sys_utilities>
  8007f7:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007fa:	e8 6d 1d 00 00       	call   80256c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007ff:	83 ec 0c             	sub    $0xc,%esp
  800802:	68 f4 35 80 00       	push   $0x8035f4
  800807:	e8 7b 04 00 00       	call   800c87 <cprintf>
  80080c:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800812:	85 c0                	test   %eax,%eax
  800814:	74 58                	je     80086e <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800816:	e8 e7 21 00 00       	call   802a02 <sys_get_optimal_num_faults>
  80081b:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	bb bb 37 80 00       	mov    $0x8037bb,%ebx
  800829:	ba 11 00 00 00       	mov    $0x11,%edx
  80082e:	89 c7                	mov    %eax,%edi
  800830:	89 de                	mov    %ebx,%esi
  800832:	89 d1                	mov    %edx,%ecx
  800834:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800836:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800839:	b9 53 00 00 00       	mov    $0x53,%ecx
  80083e:	b0 00                	mov    $0x0,%al
  800840:	89 d7                	mov    %edx,%edi
  800842:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800844:	83 ec 08             	sub    $0x8,%esp
  800847:	ff 75 dc             	pushl  -0x24(%ebp)
  80084a:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800850:	50                   	push   %eax
  800851:	e8 8e 21 00 00       	call   8029e4 <sys_utilities>
  800856:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800859:	83 ec 08             	sub    $0x8,%esp
  80085c:	ff 75 dc             	pushl  -0x24(%ebp)
  80085f:	68 1c 36 80 00       	push   $0x80361c
  800864:	e8 1e 04 00 00       	call   800c87 <cprintf>
  800869:	83 c4 10             	add    $0x10,%esp
  80086c:	eb 59                	jmp    8008c7 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086e:	a1 24 40 80 00       	mov    0x804024,%eax
  800873:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800879:	a1 24 40 80 00       	mov    0x804024,%eax
  80087e:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800884:	83 ec 04             	sub    $0x4,%esp
  800887:	52                   	push   %edx
  800888:	50                   	push   %eax
  800889:	68 40 36 80 00       	push   $0x803640
  80088e:	e8 f4 03 00 00       	call   800c87 <cprintf>
  800893:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800896:	a1 24 40 80 00       	mov    0x804024,%eax
  80089b:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008a1:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a6:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008ac:	a1 24 40 80 00       	mov    0x804024,%eax
  8008b1:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008b7:	51                   	push   %ecx
  8008b8:	52                   	push   %edx
  8008b9:	50                   	push   %eax
  8008ba:	68 6c 36 80 00       	push   $0x80366c
  8008bf:	e8 c3 03 00 00       	call   800c87 <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c7:	a1 24 40 80 00       	mov    0x804024,%eax
  8008cc:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008d2:	83 ec 08             	sub    $0x8,%esp
  8008d5:	50                   	push   %eax
  8008d6:	68 c9 36 80 00       	push   $0x8036c9
  8008db:	e8 a7 03 00 00       	call   800c87 <cprintf>
  8008e0:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e3:	83 ec 0c             	sub    $0xc,%esp
  8008e6:	68 e2 36 80 00       	push   $0x8036e2
  8008eb:	e8 97 03 00 00       	call   800c87 <cprintf>
  8008f0:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008fa:	eb 28                	jmp    800924 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fc:	a1 24 40 80 00       	mov    0x804024,%eax
  800901:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800904:	81 c2 74 04 00 00    	add    $0x474,%edx
  80090a:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80090d:	83 ec 04             	sub    $0x4,%esp
  800910:	50                   	push   %eax
  800911:	ff 75 e4             	pushl  -0x1c(%ebp)
  800914:	68 fe 36 80 00       	push   $0x8036fe
  800919:	e8 69 03 00 00       	call   800c87 <cprintf>
  80091e:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800921:	ff 45 e4             	incl   -0x1c(%ebp)
  800924:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800928:	7e d2                	jle    8008fc <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 0d 37 80 00       	push   $0x80370d
  800932:	e8 50 03 00 00       	call   800c87 <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80093a:	a1 24 40 80 00       	mov    0x804024,%eax
  80093f:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800945:	83 ec 08             	sub    $0x8,%esp
  800948:	50                   	push   %eax
  800949:	68 14 37 80 00       	push   $0x803714
  80094e:	e8 34 03 00 00       	call   800c87 <cprintf>
  800953:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800956:	a1 24 40 80 00       	mov    0x804024,%eax
  80095b:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  800961:	83 ec 08             	sub    $0x8,%esp
  800964:	50                   	push   %eax
  800965:	68 34 37 80 00       	push   $0x803734
  80096a:	e8 18 03 00 00       	call   800c87 <cprintf>
  80096f:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800972:	83 ec 0c             	sub    $0xc,%esp
  800975:	68 f4 35 80 00       	push   $0x8035f4
  80097a:	e8 08 03 00 00       	call   800c87 <cprintf>
  80097f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800982:	e8 ff 1b 00 00       	call   802586 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800987:	e8 1f 00 00 00       	call   8009ab <exit>
}
  80098c:	90                   	nop
  80098d:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800990:	5b                   	pop    %ebx
  800991:	5e                   	pop    %esi
  800992:	5f                   	pop    %edi
  800993:	5d                   	pop    %ebp
  800994:	c3                   	ret    

00800995 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800995:	55                   	push   %ebp
  800996:	89 e5                	mov    %esp,%ebp
  800998:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80099b:	83 ec 0c             	sub    $0xc,%esp
  80099e:	6a 00                	push   $0x0
  8009a0:	e8 0b 1e 00 00       	call   8027b0 <sys_destroy_env>
  8009a5:	83 c4 10             	add    $0x10,%esp
}
  8009a8:	90                   	nop
  8009a9:	c9                   	leave  
  8009aa:	c3                   	ret    

008009ab <exit>:

void
exit(void)
{
  8009ab:	55                   	push   %ebp
  8009ac:	89 e5                	mov    %esp,%ebp
  8009ae:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009b1:	e8 60 1e 00 00       	call   802816 <sys_exit_env>
}
  8009b6:	90                   	nop
  8009b7:	c9                   	leave  
  8009b8:	c3                   	ret    

008009b9 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009b9:	55                   	push   %ebp
  8009ba:	89 e5                	mov    %esp,%ebp
  8009bc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009bf:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c2:	83 c0 04             	add    $0x4,%eax
  8009c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009c8:	a1 28 41 80 00       	mov    0x804128,%eax
  8009cd:	85 c0                	test   %eax,%eax
  8009cf:	74 16                	je     8009e7 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009d1:	a1 28 41 80 00       	mov    0x804128,%eax
  8009d6:	83 ec 08             	sub    $0x8,%esp
  8009d9:	50                   	push   %eax
  8009da:	68 20 38 80 00       	push   $0x803820
  8009df:	e8 a3 02 00 00       	call   800c87 <cprintf>
  8009e4:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e7:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ec:	83 ec 0c             	sub    $0xc,%esp
  8009ef:	ff 75 0c             	pushl  0xc(%ebp)
  8009f2:	ff 75 08             	pushl  0x8(%ebp)
  8009f5:	50                   	push   %eax
  8009f6:	68 28 38 80 00       	push   $0x803828
  8009fb:	6a 74                	push   $0x74
  8009fd:	e8 b2 02 00 00       	call   800cb4 <cprintf_colored>
  800a02:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a05:	8b 45 10             	mov    0x10(%ebp),%eax
  800a08:	83 ec 08             	sub    $0x8,%esp
  800a0b:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0e:	50                   	push   %eax
  800a0f:	e8 04 02 00 00       	call   800c18 <vcprintf>
  800a14:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a17:	83 ec 08             	sub    $0x8,%esp
  800a1a:	6a 00                	push   $0x0
  800a1c:	68 50 38 80 00       	push   $0x803850
  800a21:	e8 f2 01 00 00       	call   800c18 <vcprintf>
  800a26:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a29:	e8 7d ff ff ff       	call   8009ab <exit>

	// should not return here
	while (1) ;
  800a2e:	eb fe                	jmp    800a2e <_panic+0x75>

00800a30 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a30:	55                   	push   %ebp
  800a31:	89 e5                	mov    %esp,%ebp
  800a33:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a36:	a1 24 40 80 00       	mov    0x804024,%eax
  800a3b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a41:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a44:	39 c2                	cmp    %eax,%edx
  800a46:	74 14                	je     800a5c <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a48:	83 ec 04             	sub    $0x4,%esp
  800a4b:	68 54 38 80 00       	push   $0x803854
  800a50:	6a 26                	push   $0x26
  800a52:	68 a0 38 80 00       	push   $0x8038a0
  800a57:	e8 5d ff ff ff       	call   8009b9 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a63:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a6a:	e9 c5 00 00 00       	jmp    800b34 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a72:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a79:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7c:	01 d0                	add    %edx,%eax
  800a7e:	8b 00                	mov    (%eax),%eax
  800a80:	85 c0                	test   %eax,%eax
  800a82:	75 08                	jne    800a8c <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a84:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a87:	e9 a5 00 00 00       	jmp    800b31 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a93:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a9a:	eb 69                	jmp    800b05 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9c:	a1 24 40 80 00       	mov    0x804024,%eax
  800aa1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aa7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aaa:	89 d0                	mov    %edx,%eax
  800aac:	01 c0                	add    %eax,%eax
  800aae:	01 d0                	add    %edx,%eax
  800ab0:	c1 e0 03             	shl    $0x3,%eax
  800ab3:	01 c8                	add    %ecx,%eax
  800ab5:	8a 40 04             	mov    0x4(%eax),%al
  800ab8:	84 c0                	test   %al,%al
  800aba:	75 46                	jne    800b02 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800abc:	a1 24 40 80 00       	mov    0x804024,%eax
  800ac1:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac7:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aca:	89 d0                	mov    %edx,%eax
  800acc:	01 c0                	add    %eax,%eax
  800ace:	01 d0                	add    %edx,%eax
  800ad0:	c1 e0 03             	shl    $0x3,%eax
  800ad3:	01 c8                	add    %ecx,%eax
  800ad5:	8b 00                	mov    (%eax),%eax
  800ad7:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ada:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800add:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae2:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae7:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aee:	8b 45 08             	mov    0x8(%ebp),%eax
  800af1:	01 c8                	add    %ecx,%eax
  800af3:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af5:	39 c2                	cmp    %eax,%edx
  800af7:	75 09                	jne    800b02 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800af9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b00:	eb 15                	jmp    800b17 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b02:	ff 45 e8             	incl   -0x18(%ebp)
  800b05:	a1 24 40 80 00       	mov    0x804024,%eax
  800b0a:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b10:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b13:	39 c2                	cmp    %eax,%edx
  800b15:	77 85                	ja     800a9c <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b17:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b1b:	75 14                	jne    800b31 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1d:	83 ec 04             	sub    $0x4,%esp
  800b20:	68 ac 38 80 00       	push   $0x8038ac
  800b25:	6a 3a                	push   $0x3a
  800b27:	68 a0 38 80 00       	push   $0x8038a0
  800b2c:	e8 88 fe ff ff       	call   8009b9 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b31:	ff 45 f0             	incl   -0x10(%ebp)
  800b34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b37:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b3a:	0f 8c 2f ff ff ff    	jl     800a6f <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b40:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b47:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b4e:	eb 26                	jmp    800b76 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b50:	a1 24 40 80 00       	mov    0x804024,%eax
  800b55:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b5b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b5e:	89 d0                	mov    %edx,%eax
  800b60:	01 c0                	add    %eax,%eax
  800b62:	01 d0                	add    %edx,%eax
  800b64:	c1 e0 03             	shl    $0x3,%eax
  800b67:	01 c8                	add    %ecx,%eax
  800b69:	8a 40 04             	mov    0x4(%eax),%al
  800b6c:	3c 01                	cmp    $0x1,%al
  800b6e:	75 03                	jne    800b73 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b70:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b73:	ff 45 e0             	incl   -0x20(%ebp)
  800b76:	a1 24 40 80 00       	mov    0x804024,%eax
  800b7b:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b81:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b84:	39 c2                	cmp    %eax,%edx
  800b86:	77 c8                	ja     800b50 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b8b:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b8e:	74 14                	je     800ba4 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b90:	83 ec 04             	sub    $0x4,%esp
  800b93:	68 00 39 80 00       	push   $0x803900
  800b98:	6a 44                	push   $0x44
  800b9a:	68 a0 38 80 00       	push   $0x8038a0
  800b9f:	e8 15 fe ff ff       	call   8009b9 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba4:	90                   	nop
  800ba5:	c9                   	leave  
  800ba6:	c3                   	ret    

00800ba7 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba7:	55                   	push   %ebp
  800ba8:	89 e5                	mov    %esp,%ebp
  800baa:	53                   	push   %ebx
  800bab:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb1:	8b 00                	mov    (%eax),%eax
  800bb3:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb9:	89 0a                	mov    %ecx,(%edx)
  800bbb:	8b 55 08             	mov    0x8(%ebp),%edx
  800bbe:	88 d1                	mov    %dl,%cl
  800bc0:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc3:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bca:	8b 00                	mov    (%eax),%eax
  800bcc:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bd1:	75 30                	jne    800c03 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd3:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800bd9:	a0 40 40 80 00       	mov    0x804040,%al
  800bde:	0f b6 c0             	movzbl %al,%eax
  800be1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be4:	8b 09                	mov    (%ecx),%ecx
  800be6:	89 cb                	mov    %ecx,%ebx
  800be8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800beb:	83 c1 08             	add    $0x8,%ecx
  800bee:	52                   	push   %edx
  800bef:	50                   	push   %eax
  800bf0:	53                   	push   %ebx
  800bf1:	51                   	push   %ecx
  800bf2:	e8 31 19 00 00       	call   802528 <sys_cputs>
  800bf7:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c06:	8b 40 04             	mov    0x4(%eax),%eax
  800c09:	8d 50 01             	lea    0x1(%eax),%edx
  800c0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0f:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c12:	90                   	nop
  800c13:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c16:	c9                   	leave  
  800c17:	c3                   	ret    

00800c18 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c18:	55                   	push   %ebp
  800c19:	89 e5                	mov    %esp,%ebp
  800c1b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c21:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c28:	00 00 00 
	b.cnt = 0;
  800c2b:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c32:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c35:	ff 75 0c             	pushl  0xc(%ebp)
  800c38:	ff 75 08             	pushl  0x8(%ebp)
  800c3b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c41:	50                   	push   %eax
  800c42:	68 a7 0b 80 00       	push   $0x800ba7
  800c47:	e8 5a 02 00 00       	call   800ea6 <vprintfmt>
  800c4c:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c4f:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c55:	a0 40 40 80 00       	mov    0x804040,%al
  800c5a:	0f b6 c0             	movzbl %al,%eax
  800c5d:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c63:	52                   	push   %edx
  800c64:	50                   	push   %eax
  800c65:	51                   	push   %ecx
  800c66:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6c:	83 c0 08             	add    $0x8,%eax
  800c6f:	50                   	push   %eax
  800c70:	e8 b3 18 00 00       	call   802528 <sys_cputs>
  800c75:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c78:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c7f:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c85:	c9                   	leave  
  800c86:	c3                   	ret    

00800c87 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c87:	55                   	push   %ebp
  800c88:	89 e5                	mov    %esp,%ebp
  800c8a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c94:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c97:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	83 ec 08             	sub    $0x8,%esp
  800ca0:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca3:	50                   	push   %eax
  800ca4:	e8 6f ff ff ff       	call   800c18 <vcprintf>
  800ca9:	83 c4 10             	add    $0x10,%esp
  800cac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800caf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb2:	c9                   	leave  
  800cb3:	c3                   	ret    

00800cb4 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb4:	55                   	push   %ebp
  800cb5:	89 e5                	mov    %esp,%ebp
  800cb7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cba:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc4:	c1 e0 08             	shl    $0x8,%eax
  800cc7:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800ccc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ccf:	83 c0 04             	add    $0x4,%eax
  800cd2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd8:	83 ec 08             	sub    $0x8,%esp
  800cdb:	ff 75 f4             	pushl  -0xc(%ebp)
  800cde:	50                   	push   %eax
  800cdf:	e8 34 ff ff ff       	call   800c18 <vcprintf>
  800ce4:	83 c4 10             	add    $0x10,%esp
  800ce7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cea:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800cf1:	07 00 00 

	return cnt;
  800cf4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf7:	c9                   	leave  
  800cf8:	c3                   	ret    

00800cf9 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cf9:	55                   	push   %ebp
  800cfa:	89 e5                	mov    %esp,%ebp
  800cfc:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cff:	e8 68 18 00 00       	call   80256c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d04:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d07:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0d:	83 ec 08             	sub    $0x8,%esp
  800d10:	ff 75 f4             	pushl  -0xc(%ebp)
  800d13:	50                   	push   %eax
  800d14:	e8 ff fe ff ff       	call   800c18 <vcprintf>
  800d19:	83 c4 10             	add    $0x10,%esp
  800d1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d1f:	e8 62 18 00 00       	call   802586 <sys_unlock_cons>
	return cnt;
  800d24:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d27:	c9                   	leave  
  800d28:	c3                   	ret    

00800d29 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d29:	55                   	push   %ebp
  800d2a:	89 e5                	mov    %esp,%ebp
  800d2c:	53                   	push   %ebx
  800d2d:	83 ec 14             	sub    $0x14,%esp
  800d30:	8b 45 10             	mov    0x10(%ebp),%eax
  800d33:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d36:	8b 45 14             	mov    0x14(%ebp),%eax
  800d39:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3c:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3f:	ba 00 00 00 00       	mov    $0x0,%edx
  800d44:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d47:	77 55                	ja     800d9e <printnum+0x75>
  800d49:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4c:	72 05                	jb     800d53 <printnum+0x2a>
  800d4e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d51:	77 4b                	ja     800d9e <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d53:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d56:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d59:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5c:	ba 00 00 00 00       	mov    $0x0,%edx
  800d61:	52                   	push   %edx
  800d62:	50                   	push   %eax
  800d63:	ff 75 f4             	pushl  -0xc(%ebp)
  800d66:	ff 75 f0             	pushl  -0x10(%ebp)
  800d69:	e8 2e 24 00 00       	call   80319c <__udivdi3>
  800d6e:	83 c4 10             	add    $0x10,%esp
  800d71:	83 ec 04             	sub    $0x4,%esp
  800d74:	ff 75 20             	pushl  0x20(%ebp)
  800d77:	53                   	push   %ebx
  800d78:	ff 75 18             	pushl  0x18(%ebp)
  800d7b:	52                   	push   %edx
  800d7c:	50                   	push   %eax
  800d7d:	ff 75 0c             	pushl  0xc(%ebp)
  800d80:	ff 75 08             	pushl  0x8(%ebp)
  800d83:	e8 a1 ff ff ff       	call   800d29 <printnum>
  800d88:	83 c4 20             	add    $0x20,%esp
  800d8b:	eb 1a                	jmp    800da7 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8d:	83 ec 08             	sub    $0x8,%esp
  800d90:	ff 75 0c             	pushl  0xc(%ebp)
  800d93:	ff 75 20             	pushl  0x20(%ebp)
  800d96:	8b 45 08             	mov    0x8(%ebp),%eax
  800d99:	ff d0                	call   *%eax
  800d9b:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d9e:	ff 4d 1c             	decl   0x1c(%ebp)
  800da1:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da5:	7f e6                	jg     800d8d <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da7:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800daa:	bb 00 00 00 00       	mov    $0x0,%ebx
  800daf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db5:	53                   	push   %ebx
  800db6:	51                   	push   %ecx
  800db7:	52                   	push   %edx
  800db8:	50                   	push   %eax
  800db9:	e8 ee 24 00 00       	call   8032ac <__umoddi3>
  800dbe:	83 c4 10             	add    $0x10,%esp
  800dc1:	05 74 3b 80 00       	add    $0x803b74,%eax
  800dc6:	8a 00                	mov    (%eax),%al
  800dc8:	0f be c0             	movsbl %al,%eax
  800dcb:	83 ec 08             	sub    $0x8,%esp
  800dce:	ff 75 0c             	pushl  0xc(%ebp)
  800dd1:	50                   	push   %eax
  800dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd5:	ff d0                	call   *%eax
  800dd7:	83 c4 10             	add    $0x10,%esp
}
  800dda:	90                   	nop
  800ddb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dde:	c9                   	leave  
  800ddf:	c3                   	ret    

00800de0 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800de0:	55                   	push   %ebp
  800de1:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de3:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de7:	7e 1c                	jle    800e05 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800de9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dec:	8b 00                	mov    (%eax),%eax
  800dee:	8d 50 08             	lea    0x8(%eax),%edx
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	89 10                	mov    %edx,(%eax)
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	8b 00                	mov    (%eax),%eax
  800dfb:	83 e8 08             	sub    $0x8,%eax
  800dfe:	8b 50 04             	mov    0x4(%eax),%edx
  800e01:	8b 00                	mov    (%eax),%eax
  800e03:	eb 40                	jmp    800e45 <getuint+0x65>
	else if (lflag)
  800e05:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e09:	74 1e                	je     800e29 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	8b 00                	mov    (%eax),%eax
  800e10:	8d 50 04             	lea    0x4(%eax),%edx
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	89 10                	mov    %edx,(%eax)
  800e18:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1b:	8b 00                	mov    (%eax),%eax
  800e1d:	83 e8 04             	sub    $0x4,%eax
  800e20:	8b 00                	mov    (%eax),%eax
  800e22:	ba 00 00 00 00       	mov    $0x0,%edx
  800e27:	eb 1c                	jmp    800e45 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e29:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2c:	8b 00                	mov    (%eax),%eax
  800e2e:	8d 50 04             	lea    0x4(%eax),%edx
  800e31:	8b 45 08             	mov    0x8(%ebp),%eax
  800e34:	89 10                	mov    %edx,(%eax)
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	8b 00                	mov    (%eax),%eax
  800e3b:	83 e8 04             	sub    $0x4,%eax
  800e3e:	8b 00                	mov    (%eax),%eax
  800e40:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e45:	5d                   	pop    %ebp
  800e46:	c3                   	ret    

00800e47 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e47:	55                   	push   %ebp
  800e48:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e4a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e4e:	7e 1c                	jle    800e6c <getint+0x25>
		return va_arg(*ap, long long);
  800e50:	8b 45 08             	mov    0x8(%ebp),%eax
  800e53:	8b 00                	mov    (%eax),%eax
  800e55:	8d 50 08             	lea    0x8(%eax),%edx
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	89 10                	mov    %edx,(%eax)
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	8b 00                	mov    (%eax),%eax
  800e62:	83 e8 08             	sub    $0x8,%eax
  800e65:	8b 50 04             	mov    0x4(%eax),%edx
  800e68:	8b 00                	mov    (%eax),%eax
  800e6a:	eb 38                	jmp    800ea4 <getint+0x5d>
	else if (lflag)
  800e6c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e70:	74 1a                	je     800e8c <getint+0x45>
		return va_arg(*ap, long);
  800e72:	8b 45 08             	mov    0x8(%ebp),%eax
  800e75:	8b 00                	mov    (%eax),%eax
  800e77:	8d 50 04             	lea    0x4(%eax),%edx
  800e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7d:	89 10                	mov    %edx,(%eax)
  800e7f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e82:	8b 00                	mov    (%eax),%eax
  800e84:	83 e8 04             	sub    $0x4,%eax
  800e87:	8b 00                	mov    (%eax),%eax
  800e89:	99                   	cltd   
  800e8a:	eb 18                	jmp    800ea4 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8f:	8b 00                	mov    (%eax),%eax
  800e91:	8d 50 04             	lea    0x4(%eax),%edx
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	89 10                	mov    %edx,(%eax)
  800e99:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9c:	8b 00                	mov    (%eax),%eax
  800e9e:	83 e8 04             	sub    $0x4,%eax
  800ea1:	8b 00                	mov    (%eax),%eax
  800ea3:	99                   	cltd   
}
  800ea4:	5d                   	pop    %ebp
  800ea5:	c3                   	ret    

00800ea6 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea6:	55                   	push   %ebp
  800ea7:	89 e5                	mov    %esp,%ebp
  800ea9:	56                   	push   %esi
  800eaa:	53                   	push   %ebx
  800eab:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eae:	eb 17                	jmp    800ec7 <vprintfmt+0x21>
			if (ch == '\0')
  800eb0:	85 db                	test   %ebx,%ebx
  800eb2:	0f 84 c1 03 00 00    	je     801279 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eb8:	83 ec 08             	sub    $0x8,%esp
  800ebb:	ff 75 0c             	pushl  0xc(%ebp)
  800ebe:	53                   	push   %ebx
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	ff d0                	call   *%eax
  800ec4:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec7:	8b 45 10             	mov    0x10(%ebp),%eax
  800eca:	8d 50 01             	lea    0x1(%eax),%edx
  800ecd:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed0:	8a 00                	mov    (%eax),%al
  800ed2:	0f b6 d8             	movzbl %al,%ebx
  800ed5:	83 fb 25             	cmp    $0x25,%ebx
  800ed8:	75 d6                	jne    800eb0 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eda:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ede:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eec:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800efa:	8b 45 10             	mov    0x10(%ebp),%eax
  800efd:	8d 50 01             	lea    0x1(%eax),%edx
  800f00:	89 55 10             	mov    %edx,0x10(%ebp)
  800f03:	8a 00                	mov    (%eax),%al
  800f05:	0f b6 d8             	movzbl %al,%ebx
  800f08:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f0b:	83 f8 5b             	cmp    $0x5b,%eax
  800f0e:	0f 87 3d 03 00 00    	ja     801251 <vprintfmt+0x3ab>
  800f14:	8b 04 85 98 3b 80 00 	mov    0x803b98(,%eax,4),%eax
  800f1b:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1d:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f21:	eb d7                	jmp    800efa <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f23:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f27:	eb d1                	jmp    800efa <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f29:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f30:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f33:	89 d0                	mov    %edx,%eax
  800f35:	c1 e0 02             	shl    $0x2,%eax
  800f38:	01 d0                	add    %edx,%eax
  800f3a:	01 c0                	add    %eax,%eax
  800f3c:	01 d8                	add    %ebx,%eax
  800f3e:	83 e8 30             	sub    $0x30,%eax
  800f41:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f44:	8b 45 10             	mov    0x10(%ebp),%eax
  800f47:	8a 00                	mov    (%eax),%al
  800f49:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4c:	83 fb 2f             	cmp    $0x2f,%ebx
  800f4f:	7e 3e                	jle    800f8f <vprintfmt+0xe9>
  800f51:	83 fb 39             	cmp    $0x39,%ebx
  800f54:	7f 39                	jg     800f8f <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f56:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f59:	eb d5                	jmp    800f30 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f5b:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5e:	83 c0 04             	add    $0x4,%eax
  800f61:	89 45 14             	mov    %eax,0x14(%ebp)
  800f64:	8b 45 14             	mov    0x14(%ebp),%eax
  800f67:	83 e8 04             	sub    $0x4,%eax
  800f6a:	8b 00                	mov    (%eax),%eax
  800f6c:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f6f:	eb 1f                	jmp    800f90 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f71:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f75:	79 83                	jns    800efa <vprintfmt+0x54>
				width = 0;
  800f77:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f7e:	e9 77 ff ff ff       	jmp    800efa <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f83:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f8a:	e9 6b ff ff ff       	jmp    800efa <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f8f:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f90:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f94:	0f 89 60 ff ff ff    	jns    800efa <vprintfmt+0x54>
				width = precision, precision = -1;
  800f9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fa0:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa7:	e9 4e ff ff ff       	jmp    800efa <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fac:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800faf:	e9 46 ff ff ff       	jmp    800efa <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb4:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb7:	83 c0 04             	add    $0x4,%eax
  800fba:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbd:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc0:	83 e8 04             	sub    $0x4,%eax
  800fc3:	8b 00                	mov    (%eax),%eax
  800fc5:	83 ec 08             	sub    $0x8,%esp
  800fc8:	ff 75 0c             	pushl  0xc(%ebp)
  800fcb:	50                   	push   %eax
  800fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fcf:	ff d0                	call   *%eax
  800fd1:	83 c4 10             	add    $0x10,%esp
			break;
  800fd4:	e9 9b 02 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fd9:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdc:	83 c0 04             	add    $0x4,%eax
  800fdf:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe5:	83 e8 04             	sub    $0x4,%eax
  800fe8:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fea:	85 db                	test   %ebx,%ebx
  800fec:	79 02                	jns    800ff0 <vprintfmt+0x14a>
				err = -err;
  800fee:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ff0:	83 fb 64             	cmp    $0x64,%ebx
  800ff3:	7f 0b                	jg     801000 <vprintfmt+0x15a>
  800ff5:	8b 34 9d e0 39 80 00 	mov    0x8039e0(,%ebx,4),%esi
  800ffc:	85 f6                	test   %esi,%esi
  800ffe:	75 19                	jne    801019 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801000:	53                   	push   %ebx
  801001:	68 85 3b 80 00       	push   $0x803b85
  801006:	ff 75 0c             	pushl  0xc(%ebp)
  801009:	ff 75 08             	pushl  0x8(%ebp)
  80100c:	e8 70 02 00 00       	call   801281 <printfmt>
  801011:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801014:	e9 5b 02 00 00       	jmp    801274 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801019:	56                   	push   %esi
  80101a:	68 8e 3b 80 00       	push   $0x803b8e
  80101f:	ff 75 0c             	pushl  0xc(%ebp)
  801022:	ff 75 08             	pushl  0x8(%ebp)
  801025:	e8 57 02 00 00       	call   801281 <printfmt>
  80102a:	83 c4 10             	add    $0x10,%esp
			break;
  80102d:	e9 42 02 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801032:	8b 45 14             	mov    0x14(%ebp),%eax
  801035:	83 c0 04             	add    $0x4,%eax
  801038:	89 45 14             	mov    %eax,0x14(%ebp)
  80103b:	8b 45 14             	mov    0x14(%ebp),%eax
  80103e:	83 e8 04             	sub    $0x4,%eax
  801041:	8b 30                	mov    (%eax),%esi
  801043:	85 f6                	test   %esi,%esi
  801045:	75 05                	jne    80104c <vprintfmt+0x1a6>
				p = "(null)";
  801047:	be 91 3b 80 00       	mov    $0x803b91,%esi
			if (width > 0 && padc != '-')
  80104c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801050:	7e 6d                	jle    8010bf <vprintfmt+0x219>
  801052:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801056:	74 67                	je     8010bf <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801058:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80105b:	83 ec 08             	sub    $0x8,%esp
  80105e:	50                   	push   %eax
  80105f:	56                   	push   %esi
  801060:	e8 26 05 00 00       	call   80158b <strnlen>
  801065:	83 c4 10             	add    $0x10,%esp
  801068:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80106b:	eb 16                	jmp    801083 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106d:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801071:	83 ec 08             	sub    $0x8,%esp
  801074:	ff 75 0c             	pushl  0xc(%ebp)
  801077:	50                   	push   %eax
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	ff d0                	call   *%eax
  80107d:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801080:	ff 4d e4             	decl   -0x1c(%ebp)
  801083:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801087:	7f e4                	jg     80106d <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801089:	eb 34                	jmp    8010bf <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80108b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80108f:	74 1c                	je     8010ad <vprintfmt+0x207>
  801091:	83 fb 1f             	cmp    $0x1f,%ebx
  801094:	7e 05                	jle    80109b <vprintfmt+0x1f5>
  801096:	83 fb 7e             	cmp    $0x7e,%ebx
  801099:	7e 12                	jle    8010ad <vprintfmt+0x207>
					putch('?', putdat);
  80109b:	83 ec 08             	sub    $0x8,%esp
  80109e:	ff 75 0c             	pushl  0xc(%ebp)
  8010a1:	6a 3f                	push   $0x3f
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	ff d0                	call   *%eax
  8010a8:	83 c4 10             	add    $0x10,%esp
  8010ab:	eb 0f                	jmp    8010bc <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010ad:	83 ec 08             	sub    $0x8,%esp
  8010b0:	ff 75 0c             	pushl  0xc(%ebp)
  8010b3:	53                   	push   %ebx
  8010b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b7:	ff d0                	call   *%eax
  8010b9:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010bc:	ff 4d e4             	decl   -0x1c(%ebp)
  8010bf:	89 f0                	mov    %esi,%eax
  8010c1:	8d 70 01             	lea    0x1(%eax),%esi
  8010c4:	8a 00                	mov    (%eax),%al
  8010c6:	0f be d8             	movsbl %al,%ebx
  8010c9:	85 db                	test   %ebx,%ebx
  8010cb:	74 24                	je     8010f1 <vprintfmt+0x24b>
  8010cd:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d1:	78 b8                	js     80108b <vprintfmt+0x1e5>
  8010d3:	ff 4d e0             	decl   -0x20(%ebp)
  8010d6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010da:	79 af                	jns    80108b <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010dc:	eb 13                	jmp    8010f1 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010de:	83 ec 08             	sub    $0x8,%esp
  8010e1:	ff 75 0c             	pushl  0xc(%ebp)
  8010e4:	6a 20                	push   $0x20
  8010e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e9:	ff d0                	call   *%eax
  8010eb:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ee:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f5:	7f e7                	jg     8010de <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f7:	e9 78 01 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fc:	83 ec 08             	sub    $0x8,%esp
  8010ff:	ff 75 e8             	pushl  -0x18(%ebp)
  801102:	8d 45 14             	lea    0x14(%ebp),%eax
  801105:	50                   	push   %eax
  801106:	e8 3c fd ff ff       	call   800e47 <getint>
  80110b:	83 c4 10             	add    $0x10,%esp
  80110e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801111:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801114:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801117:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111a:	85 d2                	test   %edx,%edx
  80111c:	79 23                	jns    801141 <vprintfmt+0x29b>
				putch('-', putdat);
  80111e:	83 ec 08             	sub    $0x8,%esp
  801121:	ff 75 0c             	pushl  0xc(%ebp)
  801124:	6a 2d                	push   $0x2d
  801126:	8b 45 08             	mov    0x8(%ebp),%eax
  801129:	ff d0                	call   *%eax
  80112b:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80112e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801131:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801134:	f7 d8                	neg    %eax
  801136:	83 d2 00             	adc    $0x0,%edx
  801139:	f7 da                	neg    %edx
  80113b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801141:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801148:	e9 bc 00 00 00       	jmp    801209 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114d:	83 ec 08             	sub    $0x8,%esp
  801150:	ff 75 e8             	pushl  -0x18(%ebp)
  801153:	8d 45 14             	lea    0x14(%ebp),%eax
  801156:	50                   	push   %eax
  801157:	e8 84 fc ff ff       	call   800de0 <getuint>
  80115c:	83 c4 10             	add    $0x10,%esp
  80115f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801162:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801165:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116c:	e9 98 00 00 00       	jmp    801209 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801171:	83 ec 08             	sub    $0x8,%esp
  801174:	ff 75 0c             	pushl  0xc(%ebp)
  801177:	6a 58                	push   $0x58
  801179:	8b 45 08             	mov    0x8(%ebp),%eax
  80117c:	ff d0                	call   *%eax
  80117e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801181:	83 ec 08             	sub    $0x8,%esp
  801184:	ff 75 0c             	pushl  0xc(%ebp)
  801187:	6a 58                	push   $0x58
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	ff d0                	call   *%eax
  80118e:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801191:	83 ec 08             	sub    $0x8,%esp
  801194:	ff 75 0c             	pushl  0xc(%ebp)
  801197:	6a 58                	push   $0x58
  801199:	8b 45 08             	mov    0x8(%ebp),%eax
  80119c:	ff d0                	call   *%eax
  80119e:	83 c4 10             	add    $0x10,%esp
			break;
  8011a1:	e9 ce 00 00 00       	jmp    801274 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a6:	83 ec 08             	sub    $0x8,%esp
  8011a9:	ff 75 0c             	pushl  0xc(%ebp)
  8011ac:	6a 30                	push   $0x30
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	ff d0                	call   *%eax
  8011b3:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b6:	83 ec 08             	sub    $0x8,%esp
  8011b9:	ff 75 0c             	pushl  0xc(%ebp)
  8011bc:	6a 78                	push   $0x78
  8011be:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c1:	ff d0                	call   *%eax
  8011c3:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c9:	83 c0 04             	add    $0x4,%eax
  8011cc:	89 45 14             	mov    %eax,0x14(%ebp)
  8011cf:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d2:	83 e8 04             	sub    $0x4,%eax
  8011d5:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011da:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011e1:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011e8:	eb 1f                	jmp    801209 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011ea:	83 ec 08             	sub    $0x8,%esp
  8011ed:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f0:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f3:	50                   	push   %eax
  8011f4:	e8 e7 fb ff ff       	call   800de0 <getuint>
  8011f9:	83 c4 10             	add    $0x10,%esp
  8011fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ff:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801202:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801209:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801210:	83 ec 04             	sub    $0x4,%esp
  801213:	52                   	push   %edx
  801214:	ff 75 e4             	pushl  -0x1c(%ebp)
  801217:	50                   	push   %eax
  801218:	ff 75 f4             	pushl  -0xc(%ebp)
  80121b:	ff 75 f0             	pushl  -0x10(%ebp)
  80121e:	ff 75 0c             	pushl  0xc(%ebp)
  801221:	ff 75 08             	pushl  0x8(%ebp)
  801224:	e8 00 fb ff ff       	call   800d29 <printnum>
  801229:	83 c4 20             	add    $0x20,%esp
			break;
  80122c:	eb 46                	jmp    801274 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80122e:	83 ec 08             	sub    $0x8,%esp
  801231:	ff 75 0c             	pushl  0xc(%ebp)
  801234:	53                   	push   %ebx
  801235:	8b 45 08             	mov    0x8(%ebp),%eax
  801238:	ff d0                	call   *%eax
  80123a:	83 c4 10             	add    $0x10,%esp
			break;
  80123d:	eb 35                	jmp    801274 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80123f:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801246:	eb 2c                	jmp    801274 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801248:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80124f:	eb 23                	jmp    801274 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801251:	83 ec 08             	sub    $0x8,%esp
  801254:	ff 75 0c             	pushl  0xc(%ebp)
  801257:	6a 25                	push   $0x25
  801259:	8b 45 08             	mov    0x8(%ebp),%eax
  80125c:	ff d0                	call   *%eax
  80125e:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801261:	ff 4d 10             	decl   0x10(%ebp)
  801264:	eb 03                	jmp    801269 <vprintfmt+0x3c3>
  801266:	ff 4d 10             	decl   0x10(%ebp)
  801269:	8b 45 10             	mov    0x10(%ebp),%eax
  80126c:	48                   	dec    %eax
  80126d:	8a 00                	mov    (%eax),%al
  80126f:	3c 25                	cmp    $0x25,%al
  801271:	75 f3                	jne    801266 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801273:	90                   	nop
		}
	}
  801274:	e9 35 fc ff ff       	jmp    800eae <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801279:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80127a:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127d:	5b                   	pop    %ebx
  80127e:	5e                   	pop    %esi
  80127f:	5d                   	pop    %ebp
  801280:	c3                   	ret    

00801281 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801281:	55                   	push   %ebp
  801282:	89 e5                	mov    %esp,%ebp
  801284:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801287:	8d 45 10             	lea    0x10(%ebp),%eax
  80128a:	83 c0 04             	add    $0x4,%eax
  80128d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801290:	8b 45 10             	mov    0x10(%ebp),%eax
  801293:	ff 75 f4             	pushl  -0xc(%ebp)
  801296:	50                   	push   %eax
  801297:	ff 75 0c             	pushl  0xc(%ebp)
  80129a:	ff 75 08             	pushl  0x8(%ebp)
  80129d:	e8 04 fc ff ff       	call   800ea6 <vprintfmt>
  8012a2:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a5:	90                   	nop
  8012a6:	c9                   	leave  
  8012a7:	c3                   	ret    

008012a8 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012a8:	55                   	push   %ebp
  8012a9:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ae:	8b 40 08             	mov    0x8(%eax),%eax
  8012b1:	8d 50 01             	lea    0x1(%eax),%edx
  8012b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b7:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bd:	8b 10                	mov    (%eax),%edx
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	8b 40 04             	mov    0x4(%eax),%eax
  8012c5:	39 c2                	cmp    %eax,%edx
  8012c7:	73 12                	jae    8012db <sprintputch+0x33>
		*b->buf++ = ch;
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	8b 00                	mov    (%eax),%eax
  8012ce:	8d 48 01             	lea    0x1(%eax),%ecx
  8012d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d4:	89 0a                	mov    %ecx,(%edx)
  8012d6:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d9:	88 10                	mov    %dl,(%eax)
}
  8012db:	90                   	nop
  8012dc:	5d                   	pop    %ebp
  8012dd:	c3                   	ret    

008012de <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012de:	55                   	push   %ebp
  8012df:	89 e5                	mov    %esp,%ebp
  8012e1:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f3:	01 d0                	add    %edx,%eax
  8012f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012ff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801303:	74 06                	je     80130b <vsnprintf+0x2d>
  801305:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801309:	7f 07                	jg     801312 <vsnprintf+0x34>
		return -E_INVAL;
  80130b:	b8 03 00 00 00       	mov    $0x3,%eax
  801310:	eb 20                	jmp    801332 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801312:	ff 75 14             	pushl  0x14(%ebp)
  801315:	ff 75 10             	pushl  0x10(%ebp)
  801318:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80131b:	50                   	push   %eax
  80131c:	68 a8 12 80 00       	push   $0x8012a8
  801321:	e8 80 fb ff ff       	call   800ea6 <vprintfmt>
  801326:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801329:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132c:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80132f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801332:	c9                   	leave  
  801333:	c3                   	ret    

00801334 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801334:	55                   	push   %ebp
  801335:	89 e5                	mov    %esp,%ebp
  801337:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80133a:	8d 45 10             	lea    0x10(%ebp),%eax
  80133d:	83 c0 04             	add    $0x4,%eax
  801340:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801343:	8b 45 10             	mov    0x10(%ebp),%eax
  801346:	ff 75 f4             	pushl  -0xc(%ebp)
  801349:	50                   	push   %eax
  80134a:	ff 75 0c             	pushl  0xc(%ebp)
  80134d:	ff 75 08             	pushl  0x8(%ebp)
  801350:	e8 89 ff ff ff       	call   8012de <vsnprintf>
  801355:	83 c4 10             	add    $0x10,%esp
  801358:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80135b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80135e:	c9                   	leave  
  80135f:	c3                   	ret    

00801360 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801360:	55                   	push   %ebp
  801361:	89 e5                	mov    %esp,%ebp
  801363:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801366:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80136a:	74 13                	je     80137f <readline+0x1f>
		cprintf("%s", prompt);
  80136c:	83 ec 08             	sub    $0x8,%esp
  80136f:	ff 75 08             	pushl  0x8(%ebp)
  801372:	68 08 3d 80 00       	push   $0x803d08
  801377:	e8 0b f9 ff ff       	call   800c87 <cprintf>
  80137c:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80137f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801386:	83 ec 0c             	sub    $0xc,%esp
  801389:	6a 00                	push   $0x0
  80138b:	e8 a3 f3 ff ff       	call   800733 <iscons>
  801390:	83 c4 10             	add    $0x10,%esp
  801393:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801396:	e8 7f f3 ff ff       	call   80071a <getchar>
  80139b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80139e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8013a2:	79 22                	jns    8013c6 <readline+0x66>
			if (c != -E_EOF)
  8013a4:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  8013a8:	0f 84 ad 00 00 00    	je     80145b <readline+0xfb>
				cprintf("read error: %e\n", c);
  8013ae:	83 ec 08             	sub    $0x8,%esp
  8013b1:	ff 75 ec             	pushl  -0x14(%ebp)
  8013b4:	68 0b 3d 80 00       	push   $0x803d0b
  8013b9:	e8 c9 f8 ff ff       	call   800c87 <cprintf>
  8013be:	83 c4 10             	add    $0x10,%esp
			break;
  8013c1:	e9 95 00 00 00       	jmp    80145b <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  8013c6:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013ca:	7e 34                	jle    801400 <readline+0xa0>
  8013cc:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013d3:	7f 2b                	jg     801400 <readline+0xa0>
			if (echoing)
  8013d5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013d9:	74 0e                	je     8013e9 <readline+0x89>
				cputchar(c);
  8013db:	83 ec 0c             	sub    $0xc,%esp
  8013de:	ff 75 ec             	pushl  -0x14(%ebp)
  8013e1:	e8 15 f3 ff ff       	call   8006fb <cputchar>
  8013e6:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8013e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013ec:	8d 50 01             	lea    0x1(%eax),%edx
  8013ef:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013f2:	89 c2                	mov    %eax,%edx
  8013f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f7:	01 d0                	add    %edx,%eax
  8013f9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013fc:	88 10                	mov    %dl,(%eax)
  8013fe:	eb 56                	jmp    801456 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  801400:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801404:	75 1f                	jne    801425 <readline+0xc5>
  801406:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80140a:	7e 19                	jle    801425 <readline+0xc5>
			if (echoing)
  80140c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801410:	74 0e                	je     801420 <readline+0xc0>
				cputchar(c);
  801412:	83 ec 0c             	sub    $0xc,%esp
  801415:	ff 75 ec             	pushl  -0x14(%ebp)
  801418:	e8 de f2 ff ff       	call   8006fb <cputchar>
  80141d:	83 c4 10             	add    $0x10,%esp

			i--;
  801420:	ff 4d f4             	decl   -0xc(%ebp)
  801423:	eb 31                	jmp    801456 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  801425:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801429:	74 0a                	je     801435 <readline+0xd5>
  80142b:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  80142f:	0f 85 61 ff ff ff    	jne    801396 <readline+0x36>
			if (echoing)
  801435:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801439:	74 0e                	je     801449 <readline+0xe9>
				cputchar(c);
  80143b:	83 ec 0c             	sub    $0xc,%esp
  80143e:	ff 75 ec             	pushl  -0x14(%ebp)
  801441:	e8 b5 f2 ff ff       	call   8006fb <cputchar>
  801446:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801449:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80144c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144f:	01 d0                	add    %edx,%eax
  801451:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801454:	eb 06                	jmp    80145c <readline+0xfc>
		}
	}
  801456:	e9 3b ff ff ff       	jmp    801396 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  80145b:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  80145c:	90                   	nop
  80145d:	c9                   	leave  
  80145e:	c3                   	ret    

0080145f <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80145f:	55                   	push   %ebp
  801460:	89 e5                	mov    %esp,%ebp
  801462:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801465:	e8 02 11 00 00       	call   80256c <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  80146a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80146e:	74 13                	je     801483 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801470:	83 ec 08             	sub    $0x8,%esp
  801473:	ff 75 08             	pushl  0x8(%ebp)
  801476:	68 08 3d 80 00       	push   $0x803d08
  80147b:	e8 07 f8 ff ff       	call   800c87 <cprintf>
  801480:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801483:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  80148a:	83 ec 0c             	sub    $0xc,%esp
  80148d:	6a 00                	push   $0x0
  80148f:	e8 9f f2 ff ff       	call   800733 <iscons>
  801494:	83 c4 10             	add    $0x10,%esp
  801497:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  80149a:	e8 7b f2 ff ff       	call   80071a <getchar>
  80149f:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  8014a2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8014a6:	79 22                	jns    8014ca <atomic_readline+0x6b>
				if (c != -E_EOF)
  8014a8:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  8014ac:	0f 84 ad 00 00 00    	je     80155f <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  8014b2:	83 ec 08             	sub    $0x8,%esp
  8014b5:	ff 75 ec             	pushl  -0x14(%ebp)
  8014b8:	68 0b 3d 80 00       	push   $0x803d0b
  8014bd:	e8 c5 f7 ff ff       	call   800c87 <cprintf>
  8014c2:	83 c4 10             	add    $0x10,%esp
				break;
  8014c5:	e9 95 00 00 00       	jmp    80155f <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8014ca:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8014ce:	7e 34                	jle    801504 <atomic_readline+0xa5>
  8014d0:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8014d7:	7f 2b                	jg     801504 <atomic_readline+0xa5>
				if (echoing)
  8014d9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014dd:	74 0e                	je     8014ed <atomic_readline+0x8e>
					cputchar(c);
  8014df:	83 ec 0c             	sub    $0xc,%esp
  8014e2:	ff 75 ec             	pushl  -0x14(%ebp)
  8014e5:	e8 11 f2 ff ff       	call   8006fb <cputchar>
  8014ea:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8014ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8014f0:	8d 50 01             	lea    0x1(%eax),%edx
  8014f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8014f6:	89 c2                	mov    %eax,%edx
  8014f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fb:	01 d0                	add    %edx,%eax
  8014fd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801500:	88 10                	mov    %dl,(%eax)
  801502:	eb 56                	jmp    80155a <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  801504:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801508:	75 1f                	jne    801529 <atomic_readline+0xca>
  80150a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80150e:	7e 19                	jle    801529 <atomic_readline+0xca>
				if (echoing)
  801510:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801514:	74 0e                	je     801524 <atomic_readline+0xc5>
					cputchar(c);
  801516:	83 ec 0c             	sub    $0xc,%esp
  801519:	ff 75 ec             	pushl  -0x14(%ebp)
  80151c:	e8 da f1 ff ff       	call   8006fb <cputchar>
  801521:	83 c4 10             	add    $0x10,%esp
				i--;
  801524:	ff 4d f4             	decl   -0xc(%ebp)
  801527:	eb 31                	jmp    80155a <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  801529:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  80152d:	74 0a                	je     801539 <atomic_readline+0xda>
  80152f:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801533:	0f 85 61 ff ff ff    	jne    80149a <atomic_readline+0x3b>
				if (echoing)
  801539:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80153d:	74 0e                	je     80154d <atomic_readline+0xee>
					cputchar(c);
  80153f:	83 ec 0c             	sub    $0xc,%esp
  801542:	ff 75 ec             	pushl  -0x14(%ebp)
  801545:	e8 b1 f1 ff ff       	call   8006fb <cputchar>
  80154a:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  80154d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801550:	8b 45 0c             	mov    0xc(%ebp),%eax
  801553:	01 d0                	add    %edx,%eax
  801555:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801558:	eb 06                	jmp    801560 <atomic_readline+0x101>
			}
		}
  80155a:	e9 3b ff ff ff       	jmp    80149a <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80155f:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801560:	e8 21 10 00 00       	call   802586 <sys_unlock_cons>
}
  801565:	90                   	nop
  801566:	c9                   	leave  
  801567:	c3                   	ret    

00801568 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801568:	55                   	push   %ebp
  801569:	89 e5                	mov    %esp,%ebp
  80156b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80156e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801575:	eb 06                	jmp    80157d <strlen+0x15>
		n++;
  801577:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80157a:	ff 45 08             	incl   0x8(%ebp)
  80157d:	8b 45 08             	mov    0x8(%ebp),%eax
  801580:	8a 00                	mov    (%eax),%al
  801582:	84 c0                	test   %al,%al
  801584:	75 f1                	jne    801577 <strlen+0xf>
		n++;
	return n;
  801586:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801589:	c9                   	leave  
  80158a:	c3                   	ret    

0080158b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80158b:	55                   	push   %ebp
  80158c:	89 e5                	mov    %esp,%ebp
  80158e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801591:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801598:	eb 09                	jmp    8015a3 <strnlen+0x18>
		n++;
  80159a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80159d:	ff 45 08             	incl   0x8(%ebp)
  8015a0:	ff 4d 0c             	decl   0xc(%ebp)
  8015a3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8015a7:	74 09                	je     8015b2 <strnlen+0x27>
  8015a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ac:	8a 00                	mov    (%eax),%al
  8015ae:	84 c0                	test   %al,%al
  8015b0:	75 e8                	jne    80159a <strnlen+0xf>
		n++;
	return n;
  8015b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015b5:	c9                   	leave  
  8015b6:	c3                   	ret    

008015b7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8015b7:	55                   	push   %ebp
  8015b8:	89 e5                	mov    %esp,%ebp
  8015ba:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8015bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8015c3:	90                   	nop
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c7:	8d 50 01             	lea    0x1(%eax),%edx
  8015ca:	89 55 08             	mov    %edx,0x8(%ebp)
  8015cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8015d3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8015d6:	8a 12                	mov    (%edx),%dl
  8015d8:	88 10                	mov    %dl,(%eax)
  8015da:	8a 00                	mov    (%eax),%al
  8015dc:	84 c0                	test   %al,%al
  8015de:	75 e4                	jne    8015c4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8015e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8015e3:	c9                   	leave  
  8015e4:	c3                   	ret    

008015e5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8015e5:	55                   	push   %ebp
  8015e6:	89 e5                	mov    %esp,%ebp
  8015e8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8015eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ee:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8015f1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015f8:	eb 1f                	jmp    801619 <strncpy+0x34>
		*dst++ = *src;
  8015fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fd:	8d 50 01             	lea    0x1(%eax),%edx
  801600:	89 55 08             	mov    %edx,0x8(%ebp)
  801603:	8b 55 0c             	mov    0xc(%ebp),%edx
  801606:	8a 12                	mov    (%edx),%dl
  801608:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80160a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80160d:	8a 00                	mov    (%eax),%al
  80160f:	84 c0                	test   %al,%al
  801611:	74 03                	je     801616 <strncpy+0x31>
			src++;
  801613:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801616:	ff 45 fc             	incl   -0x4(%ebp)
  801619:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80161c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80161f:	72 d9                	jb     8015fa <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801621:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801624:	c9                   	leave  
  801625:	c3                   	ret    

00801626 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801626:	55                   	push   %ebp
  801627:	89 e5                	mov    %esp,%ebp
  801629:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80162c:	8b 45 08             	mov    0x8(%ebp),%eax
  80162f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801632:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801636:	74 30                	je     801668 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801638:	eb 16                	jmp    801650 <strlcpy+0x2a>
			*dst++ = *src++;
  80163a:	8b 45 08             	mov    0x8(%ebp),%eax
  80163d:	8d 50 01             	lea    0x1(%eax),%edx
  801640:	89 55 08             	mov    %edx,0x8(%ebp)
  801643:	8b 55 0c             	mov    0xc(%ebp),%edx
  801646:	8d 4a 01             	lea    0x1(%edx),%ecx
  801649:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80164c:	8a 12                	mov    (%edx),%dl
  80164e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801650:	ff 4d 10             	decl   0x10(%ebp)
  801653:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801657:	74 09                	je     801662 <strlcpy+0x3c>
  801659:	8b 45 0c             	mov    0xc(%ebp),%eax
  80165c:	8a 00                	mov    (%eax),%al
  80165e:	84 c0                	test   %al,%al
  801660:	75 d8                	jne    80163a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801662:	8b 45 08             	mov    0x8(%ebp),%eax
  801665:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801668:	8b 55 08             	mov    0x8(%ebp),%edx
  80166b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80166e:	29 c2                	sub    %eax,%edx
  801670:	89 d0                	mov    %edx,%eax
}
  801672:	c9                   	leave  
  801673:	c3                   	ret    

00801674 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801674:	55                   	push   %ebp
  801675:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801677:	eb 06                	jmp    80167f <strcmp+0xb>
		p++, q++;
  801679:	ff 45 08             	incl   0x8(%ebp)
  80167c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80167f:	8b 45 08             	mov    0x8(%ebp),%eax
  801682:	8a 00                	mov    (%eax),%al
  801684:	84 c0                	test   %al,%al
  801686:	74 0e                	je     801696 <strcmp+0x22>
  801688:	8b 45 08             	mov    0x8(%ebp),%eax
  80168b:	8a 10                	mov    (%eax),%dl
  80168d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801690:	8a 00                	mov    (%eax),%al
  801692:	38 c2                	cmp    %al,%dl
  801694:	74 e3                	je     801679 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801696:	8b 45 08             	mov    0x8(%ebp),%eax
  801699:	8a 00                	mov    (%eax),%al
  80169b:	0f b6 d0             	movzbl %al,%edx
  80169e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a1:	8a 00                	mov    (%eax),%al
  8016a3:	0f b6 c0             	movzbl %al,%eax
  8016a6:	29 c2                	sub    %eax,%edx
  8016a8:	89 d0                	mov    %edx,%eax
}
  8016aa:	5d                   	pop    %ebp
  8016ab:	c3                   	ret    

008016ac <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8016ac:	55                   	push   %ebp
  8016ad:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8016af:	eb 09                	jmp    8016ba <strncmp+0xe>
		n--, p++, q++;
  8016b1:	ff 4d 10             	decl   0x10(%ebp)
  8016b4:	ff 45 08             	incl   0x8(%ebp)
  8016b7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8016ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016be:	74 17                	je     8016d7 <strncmp+0x2b>
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	8a 00                	mov    (%eax),%al
  8016c5:	84 c0                	test   %al,%al
  8016c7:	74 0e                	je     8016d7 <strncmp+0x2b>
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	8a 10                	mov    (%eax),%dl
  8016ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d1:	8a 00                	mov    (%eax),%al
  8016d3:	38 c2                	cmp    %al,%dl
  8016d5:	74 da                	je     8016b1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8016d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016db:	75 07                	jne    8016e4 <strncmp+0x38>
		return 0;
  8016dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8016e2:	eb 14                	jmp    8016f8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8016e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	0f b6 d0             	movzbl %al,%edx
  8016ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ef:	8a 00                	mov    (%eax),%al
  8016f1:	0f b6 c0             	movzbl %al,%eax
  8016f4:	29 c2                	sub    %eax,%edx
  8016f6:	89 d0                	mov    %edx,%eax
}
  8016f8:	5d                   	pop    %ebp
  8016f9:	c3                   	ret    

008016fa <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8016fa:	55                   	push   %ebp
  8016fb:	89 e5                	mov    %esp,%ebp
  8016fd:	83 ec 04             	sub    $0x4,%esp
  801700:	8b 45 0c             	mov    0xc(%ebp),%eax
  801703:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801706:	eb 12                	jmp    80171a <strchr+0x20>
		if (*s == c)
  801708:	8b 45 08             	mov    0x8(%ebp),%eax
  80170b:	8a 00                	mov    (%eax),%al
  80170d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801710:	75 05                	jne    801717 <strchr+0x1d>
			return (char *) s;
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	eb 11                	jmp    801728 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801717:	ff 45 08             	incl   0x8(%ebp)
  80171a:	8b 45 08             	mov    0x8(%ebp),%eax
  80171d:	8a 00                	mov    (%eax),%al
  80171f:	84 c0                	test   %al,%al
  801721:	75 e5                	jne    801708 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801723:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801728:	c9                   	leave  
  801729:	c3                   	ret    

0080172a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80172a:	55                   	push   %ebp
  80172b:	89 e5                	mov    %esp,%ebp
  80172d:	83 ec 04             	sub    $0x4,%esp
  801730:	8b 45 0c             	mov    0xc(%ebp),%eax
  801733:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801736:	eb 0d                	jmp    801745 <strfind+0x1b>
		if (*s == c)
  801738:	8b 45 08             	mov    0x8(%ebp),%eax
  80173b:	8a 00                	mov    (%eax),%al
  80173d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801740:	74 0e                	je     801750 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801742:	ff 45 08             	incl   0x8(%ebp)
  801745:	8b 45 08             	mov    0x8(%ebp),%eax
  801748:	8a 00                	mov    (%eax),%al
  80174a:	84 c0                	test   %al,%al
  80174c:	75 ea                	jne    801738 <strfind+0xe>
  80174e:	eb 01                	jmp    801751 <strfind+0x27>
		if (*s == c)
			break;
  801750:	90                   	nop
	return (char *) s;
  801751:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801754:	c9                   	leave  
  801755:	c3                   	ret    

00801756 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801756:	55                   	push   %ebp
  801757:	89 e5                	mov    %esp,%ebp
  801759:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80175c:	8b 45 08             	mov    0x8(%ebp),%eax
  80175f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801762:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801766:	76 63                	jbe    8017cb <memset+0x75>
		uint64 data_block = c;
  801768:	8b 45 0c             	mov    0xc(%ebp),%eax
  80176b:	99                   	cltd   
  80176c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80176f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801772:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801775:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801778:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80177c:	c1 e0 08             	shl    $0x8,%eax
  80177f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801782:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801785:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801788:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80178b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80178f:	c1 e0 10             	shl    $0x10,%eax
  801792:	09 45 f0             	or     %eax,-0x10(%ebp)
  801795:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801798:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80179b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80179e:	89 c2                	mov    %eax,%edx
  8017a0:	b8 00 00 00 00       	mov    $0x0,%eax
  8017a5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8017a8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8017ab:	eb 18                	jmp    8017c5 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8017ad:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8017b0:	8d 41 08             	lea    0x8(%ecx),%eax
  8017b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8017b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017bc:	89 01                	mov    %eax,(%ecx)
  8017be:	89 51 04             	mov    %edx,0x4(%ecx)
  8017c1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8017c5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017c9:	77 e2                	ja     8017ad <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8017cb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017cf:	74 23                	je     8017f4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8017d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017d4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8017d7:	eb 0e                	jmp    8017e7 <memset+0x91>
			*p8++ = (uint8)c;
  8017d9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017dc:	8d 50 01             	lea    0x1(%eax),%edx
  8017df:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8017e5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8017e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8017ea:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017ed:	89 55 10             	mov    %edx,0x10(%ebp)
  8017f0:	85 c0                	test   %eax,%eax
  8017f2:	75 e5                	jne    8017d9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8017f4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017f7:	c9                   	leave  
  8017f8:	c3                   	ret    

008017f9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8017f9:	55                   	push   %ebp
  8017fa:	89 e5                	mov    %esp,%ebp
  8017fc:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8017ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  801802:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801805:	8b 45 08             	mov    0x8(%ebp),%eax
  801808:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80180b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80180f:	76 24                	jbe    801835 <memcpy+0x3c>
		while(n >= 8){
  801811:	eb 1c                	jmp    80182f <memcpy+0x36>
			*d64 = *s64;
  801813:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801816:	8b 50 04             	mov    0x4(%eax),%edx
  801819:	8b 00                	mov    (%eax),%eax
  80181b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80181e:	89 01                	mov    %eax,(%ecx)
  801820:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801823:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801827:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80182b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80182f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801833:	77 de                	ja     801813 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801835:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801839:	74 31                	je     80186c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80183b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80183e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801841:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801844:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801847:	eb 16                	jmp    80185f <memcpy+0x66>
			*d8++ = *s8++;
  801849:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80184c:	8d 50 01             	lea    0x1(%eax),%edx
  80184f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801852:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801855:	8d 4a 01             	lea    0x1(%edx),%ecx
  801858:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80185b:	8a 12                	mov    (%edx),%dl
  80185d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80185f:	8b 45 10             	mov    0x10(%ebp),%eax
  801862:	8d 50 ff             	lea    -0x1(%eax),%edx
  801865:	89 55 10             	mov    %edx,0x10(%ebp)
  801868:	85 c0                	test   %eax,%eax
  80186a:	75 dd                	jne    801849 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80186c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80186f:	c9                   	leave  
  801870:	c3                   	ret    

00801871 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801871:	55                   	push   %ebp
  801872:	89 e5                	mov    %esp,%ebp
  801874:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801877:	8b 45 0c             	mov    0xc(%ebp),%eax
  80187a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80187d:	8b 45 08             	mov    0x8(%ebp),%eax
  801880:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801883:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801886:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801889:	73 50                	jae    8018db <memmove+0x6a>
  80188b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80188e:	8b 45 10             	mov    0x10(%ebp),%eax
  801891:	01 d0                	add    %edx,%eax
  801893:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801896:	76 43                	jbe    8018db <memmove+0x6a>
		s += n;
  801898:	8b 45 10             	mov    0x10(%ebp),%eax
  80189b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80189e:	8b 45 10             	mov    0x10(%ebp),%eax
  8018a1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8018a4:	eb 10                	jmp    8018b6 <memmove+0x45>
			*--d = *--s;
  8018a6:	ff 4d f8             	decl   -0x8(%ebp)
  8018a9:	ff 4d fc             	decl   -0x4(%ebp)
  8018ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018af:	8a 10                	mov    (%eax),%dl
  8018b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018b4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8018b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8018bf:	85 c0                	test   %eax,%eax
  8018c1:	75 e3                	jne    8018a6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8018c3:	eb 23                	jmp    8018e8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8018c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c8:	8d 50 01             	lea    0x1(%eax),%edx
  8018cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018ce:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018d1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018d4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8018d7:	8a 12                	mov    (%edx),%dl
  8018d9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8018db:	8b 45 10             	mov    0x10(%ebp),%eax
  8018de:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018e1:	89 55 10             	mov    %edx,0x10(%ebp)
  8018e4:	85 c0                	test   %eax,%eax
  8018e6:	75 dd                	jne    8018c5 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018eb:	c9                   	leave  
  8018ec:	c3                   	ret    

008018ed <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8018ed:	55                   	push   %ebp
  8018ee:	89 e5                	mov    %esp,%ebp
  8018f0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8018f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8018f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fc:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8018ff:	eb 2a                	jmp    80192b <memcmp+0x3e>
		if (*s1 != *s2)
  801901:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801904:	8a 10                	mov    (%eax),%dl
  801906:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801909:	8a 00                	mov    (%eax),%al
  80190b:	38 c2                	cmp    %al,%dl
  80190d:	74 16                	je     801925 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80190f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801912:	8a 00                	mov    (%eax),%al
  801914:	0f b6 d0             	movzbl %al,%edx
  801917:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191a:	8a 00                	mov    (%eax),%al
  80191c:	0f b6 c0             	movzbl %al,%eax
  80191f:	29 c2                	sub    %eax,%edx
  801921:	89 d0                	mov    %edx,%eax
  801923:	eb 18                	jmp    80193d <memcmp+0x50>
		s1++, s2++;
  801925:	ff 45 fc             	incl   -0x4(%ebp)
  801928:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80192b:	8b 45 10             	mov    0x10(%ebp),%eax
  80192e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801931:	89 55 10             	mov    %edx,0x10(%ebp)
  801934:	85 c0                	test   %eax,%eax
  801936:	75 c9                	jne    801901 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801938:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80193d:	c9                   	leave  
  80193e:	c3                   	ret    

0080193f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80193f:	55                   	push   %ebp
  801940:	89 e5                	mov    %esp,%ebp
  801942:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801945:	8b 55 08             	mov    0x8(%ebp),%edx
  801948:	8b 45 10             	mov    0x10(%ebp),%eax
  80194b:	01 d0                	add    %edx,%eax
  80194d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801950:	eb 15                	jmp    801967 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801952:	8b 45 08             	mov    0x8(%ebp),%eax
  801955:	8a 00                	mov    (%eax),%al
  801957:	0f b6 d0             	movzbl %al,%edx
  80195a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195d:	0f b6 c0             	movzbl %al,%eax
  801960:	39 c2                	cmp    %eax,%edx
  801962:	74 0d                	je     801971 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801964:	ff 45 08             	incl   0x8(%ebp)
  801967:	8b 45 08             	mov    0x8(%ebp),%eax
  80196a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80196d:	72 e3                	jb     801952 <memfind+0x13>
  80196f:	eb 01                	jmp    801972 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801971:	90                   	nop
	return (void *) s;
  801972:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801975:	c9                   	leave  
  801976:	c3                   	ret    

00801977 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801977:	55                   	push   %ebp
  801978:	89 e5                	mov    %esp,%ebp
  80197a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80197d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801984:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80198b:	eb 03                	jmp    801990 <strtol+0x19>
		s++;
  80198d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801990:	8b 45 08             	mov    0x8(%ebp),%eax
  801993:	8a 00                	mov    (%eax),%al
  801995:	3c 20                	cmp    $0x20,%al
  801997:	74 f4                	je     80198d <strtol+0x16>
  801999:	8b 45 08             	mov    0x8(%ebp),%eax
  80199c:	8a 00                	mov    (%eax),%al
  80199e:	3c 09                	cmp    $0x9,%al
  8019a0:	74 eb                	je     80198d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8019a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a5:	8a 00                	mov    (%eax),%al
  8019a7:	3c 2b                	cmp    $0x2b,%al
  8019a9:	75 05                	jne    8019b0 <strtol+0x39>
		s++;
  8019ab:	ff 45 08             	incl   0x8(%ebp)
  8019ae:	eb 13                	jmp    8019c3 <strtol+0x4c>
	else if (*s == '-')
  8019b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b3:	8a 00                	mov    (%eax),%al
  8019b5:	3c 2d                	cmp    $0x2d,%al
  8019b7:	75 0a                	jne    8019c3 <strtol+0x4c>
		s++, neg = 1;
  8019b9:	ff 45 08             	incl   0x8(%ebp)
  8019bc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8019c3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019c7:	74 06                	je     8019cf <strtol+0x58>
  8019c9:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8019cd:	75 20                	jne    8019ef <strtol+0x78>
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	8a 00                	mov    (%eax),%al
  8019d4:	3c 30                	cmp    $0x30,%al
  8019d6:	75 17                	jne    8019ef <strtol+0x78>
  8019d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019db:	40                   	inc    %eax
  8019dc:	8a 00                	mov    (%eax),%al
  8019de:	3c 78                	cmp    $0x78,%al
  8019e0:	75 0d                	jne    8019ef <strtol+0x78>
		s += 2, base = 16;
  8019e2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8019e6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8019ed:	eb 28                	jmp    801a17 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8019ef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8019f3:	75 15                	jne    801a0a <strtol+0x93>
  8019f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f8:	8a 00                	mov    (%eax),%al
  8019fa:	3c 30                	cmp    $0x30,%al
  8019fc:	75 0c                	jne    801a0a <strtol+0x93>
		s++, base = 8;
  8019fe:	ff 45 08             	incl   0x8(%ebp)
  801a01:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a08:	eb 0d                	jmp    801a17 <strtol+0xa0>
	else if (base == 0)
  801a0a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a0e:	75 07                	jne    801a17 <strtol+0xa0>
		base = 10;
  801a10:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801a17:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1a:	8a 00                	mov    (%eax),%al
  801a1c:	3c 2f                	cmp    $0x2f,%al
  801a1e:	7e 19                	jle    801a39 <strtol+0xc2>
  801a20:	8b 45 08             	mov    0x8(%ebp),%eax
  801a23:	8a 00                	mov    (%eax),%al
  801a25:	3c 39                	cmp    $0x39,%al
  801a27:	7f 10                	jg     801a39 <strtol+0xc2>
			dig = *s - '0';
  801a29:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2c:	8a 00                	mov    (%eax),%al
  801a2e:	0f be c0             	movsbl %al,%eax
  801a31:	83 e8 30             	sub    $0x30,%eax
  801a34:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a37:	eb 42                	jmp    801a7b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801a39:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3c:	8a 00                	mov    (%eax),%al
  801a3e:	3c 60                	cmp    $0x60,%al
  801a40:	7e 19                	jle    801a5b <strtol+0xe4>
  801a42:	8b 45 08             	mov    0x8(%ebp),%eax
  801a45:	8a 00                	mov    (%eax),%al
  801a47:	3c 7a                	cmp    $0x7a,%al
  801a49:	7f 10                	jg     801a5b <strtol+0xe4>
			dig = *s - 'a' + 10;
  801a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4e:	8a 00                	mov    (%eax),%al
  801a50:	0f be c0             	movsbl %al,%eax
  801a53:	83 e8 57             	sub    $0x57,%eax
  801a56:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801a59:	eb 20                	jmp    801a7b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5e:	8a 00                	mov    (%eax),%al
  801a60:	3c 40                	cmp    $0x40,%al
  801a62:	7e 39                	jle    801a9d <strtol+0x126>
  801a64:	8b 45 08             	mov    0x8(%ebp),%eax
  801a67:	8a 00                	mov    (%eax),%al
  801a69:	3c 5a                	cmp    $0x5a,%al
  801a6b:	7f 30                	jg     801a9d <strtol+0x126>
			dig = *s - 'A' + 10;
  801a6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a70:	8a 00                	mov    (%eax),%al
  801a72:	0f be c0             	movsbl %al,%eax
  801a75:	83 e8 37             	sub    $0x37,%eax
  801a78:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801a7b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a7e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801a81:	7d 19                	jge    801a9c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801a83:	ff 45 08             	incl   0x8(%ebp)
  801a86:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a89:	0f af 45 10          	imul   0x10(%ebp),%eax
  801a8d:	89 c2                	mov    %eax,%edx
  801a8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a92:	01 d0                	add    %edx,%eax
  801a94:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801a97:	e9 7b ff ff ff       	jmp    801a17 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801a9c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801a9d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801aa1:	74 08                	je     801aab <strtol+0x134>
		*endptr = (char *) s;
  801aa3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aa6:	8b 55 08             	mov    0x8(%ebp),%edx
  801aa9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801aab:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801aaf:	74 07                	je     801ab8 <strtol+0x141>
  801ab1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ab4:	f7 d8                	neg    %eax
  801ab6:	eb 03                	jmp    801abb <strtol+0x144>
  801ab8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801abb:	c9                   	leave  
  801abc:	c3                   	ret    

00801abd <ltostr>:

void
ltostr(long value, char *str)
{
  801abd:	55                   	push   %ebp
  801abe:	89 e5                	mov    %esp,%ebp
  801ac0:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801ac3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801aca:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801ad1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801ad5:	79 13                	jns    801aea <ltostr+0x2d>
	{
		neg = 1;
  801ad7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801ade:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801ae4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801ae7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801af2:	99                   	cltd   
  801af3:	f7 f9                	idiv   %ecx
  801af5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801af8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801afb:	8d 50 01             	lea    0x1(%eax),%edx
  801afe:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b01:	89 c2                	mov    %eax,%edx
  801b03:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b06:	01 d0                	add    %edx,%eax
  801b08:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b0b:	83 c2 30             	add    $0x30,%edx
  801b0e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b10:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b13:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801b18:	f7 e9                	imul   %ecx
  801b1a:	c1 fa 02             	sar    $0x2,%edx
  801b1d:	89 c8                	mov    %ecx,%eax
  801b1f:	c1 f8 1f             	sar    $0x1f,%eax
  801b22:	29 c2                	sub    %eax,%edx
  801b24:	89 d0                	mov    %edx,%eax
  801b26:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801b29:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b2d:	75 bb                	jne    801aea <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801b2f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801b36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b39:	48                   	dec    %eax
  801b3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801b3d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b41:	74 3d                	je     801b80 <ltostr+0xc3>
		start = 1 ;
  801b43:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801b4a:	eb 34                	jmp    801b80 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801b4c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b52:	01 d0                	add    %edx,%eax
  801b54:	8a 00                	mov    (%eax),%al
  801b56:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801b59:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801b5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b5f:	01 c2                	add    %eax,%edx
  801b61:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801b64:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b67:	01 c8                	add    %ecx,%eax
  801b69:	8a 00                	mov    (%eax),%al
  801b6b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801b6d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801b70:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b73:	01 c2                	add    %eax,%edx
  801b75:	8a 45 eb             	mov    -0x15(%ebp),%al
  801b78:	88 02                	mov    %al,(%edx)
		start++ ;
  801b7a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801b7d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801b80:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b83:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801b86:	7c c4                	jl     801b4c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801b88:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801b8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8e:	01 d0                	add    %edx,%eax
  801b90:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801b93:	90                   	nop
  801b94:	c9                   	leave  
  801b95:	c3                   	ret    

00801b96 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801b96:	55                   	push   %ebp
  801b97:	89 e5                	mov    %esp,%ebp
  801b99:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801b9c:	ff 75 08             	pushl  0x8(%ebp)
  801b9f:	e8 c4 f9 ff ff       	call   801568 <strlen>
  801ba4:	83 c4 04             	add    $0x4,%esp
  801ba7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801baa:	ff 75 0c             	pushl  0xc(%ebp)
  801bad:	e8 b6 f9 ff ff       	call   801568 <strlen>
  801bb2:	83 c4 04             	add    $0x4,%esp
  801bb5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801bb8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801bbf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bc6:	eb 17                	jmp    801bdf <strcconcat+0x49>
		final[s] = str1[s] ;
  801bc8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bcb:	8b 45 10             	mov    0x10(%ebp),%eax
  801bce:	01 c2                	add    %eax,%edx
  801bd0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd6:	01 c8                	add    %ecx,%eax
  801bd8:	8a 00                	mov    (%eax),%al
  801bda:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801bdc:	ff 45 fc             	incl   -0x4(%ebp)
  801bdf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801be2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801be5:	7c e1                	jl     801bc8 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801be7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801bee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801bf5:	eb 1f                	jmp    801c16 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801bf7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bfa:	8d 50 01             	lea    0x1(%eax),%edx
  801bfd:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c00:	89 c2                	mov    %eax,%edx
  801c02:	8b 45 10             	mov    0x10(%ebp),%eax
  801c05:	01 c2                	add    %eax,%edx
  801c07:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0d:	01 c8                	add    %ecx,%eax
  801c0f:	8a 00                	mov    (%eax),%al
  801c11:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c13:	ff 45 f8             	incl   -0x8(%ebp)
  801c16:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801c19:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c1c:	7c d9                	jl     801bf7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801c1e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c21:	8b 45 10             	mov    0x10(%ebp),%eax
  801c24:	01 d0                	add    %edx,%eax
  801c26:	c6 00 00             	movb   $0x0,(%eax)
}
  801c29:	90                   	nop
  801c2a:	c9                   	leave  
  801c2b:	c3                   	ret    

00801c2c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801c2c:	55                   	push   %ebp
  801c2d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801c2f:	8b 45 14             	mov    0x14(%ebp),%eax
  801c32:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801c38:	8b 45 14             	mov    0x14(%ebp),%eax
  801c3b:	8b 00                	mov    (%eax),%eax
  801c3d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c44:	8b 45 10             	mov    0x10(%ebp),%eax
  801c47:	01 d0                	add    %edx,%eax
  801c49:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c4f:	eb 0c                	jmp    801c5d <strsplit+0x31>
			*string++ = 0;
  801c51:	8b 45 08             	mov    0x8(%ebp),%eax
  801c54:	8d 50 01             	lea    0x1(%eax),%edx
  801c57:	89 55 08             	mov    %edx,0x8(%ebp)
  801c5a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c60:	8a 00                	mov    (%eax),%al
  801c62:	84 c0                	test   %al,%al
  801c64:	74 18                	je     801c7e <strsplit+0x52>
  801c66:	8b 45 08             	mov    0x8(%ebp),%eax
  801c69:	8a 00                	mov    (%eax),%al
  801c6b:	0f be c0             	movsbl %al,%eax
  801c6e:	50                   	push   %eax
  801c6f:	ff 75 0c             	pushl  0xc(%ebp)
  801c72:	e8 83 fa ff ff       	call   8016fa <strchr>
  801c77:	83 c4 08             	add    $0x8,%esp
  801c7a:	85 c0                	test   %eax,%eax
  801c7c:	75 d3                	jne    801c51 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c81:	8a 00                	mov    (%eax),%al
  801c83:	84 c0                	test   %al,%al
  801c85:	74 5a                	je     801ce1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801c87:	8b 45 14             	mov    0x14(%ebp),%eax
  801c8a:	8b 00                	mov    (%eax),%eax
  801c8c:	83 f8 0f             	cmp    $0xf,%eax
  801c8f:	75 07                	jne    801c98 <strsplit+0x6c>
		{
			return 0;
  801c91:	b8 00 00 00 00       	mov    $0x0,%eax
  801c96:	eb 66                	jmp    801cfe <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801c98:	8b 45 14             	mov    0x14(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	8d 48 01             	lea    0x1(%eax),%ecx
  801ca0:	8b 55 14             	mov    0x14(%ebp),%edx
  801ca3:	89 0a                	mov    %ecx,(%edx)
  801ca5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cac:	8b 45 10             	mov    0x10(%ebp),%eax
  801caf:	01 c2                	add    %eax,%edx
  801cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801cb6:	eb 03                	jmp    801cbb <strsplit+0x8f>
			string++;
  801cb8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbe:	8a 00                	mov    (%eax),%al
  801cc0:	84 c0                	test   %al,%al
  801cc2:	74 8b                	je     801c4f <strsplit+0x23>
  801cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc7:	8a 00                	mov    (%eax),%al
  801cc9:	0f be c0             	movsbl %al,%eax
  801ccc:	50                   	push   %eax
  801ccd:	ff 75 0c             	pushl  0xc(%ebp)
  801cd0:	e8 25 fa ff ff       	call   8016fa <strchr>
  801cd5:	83 c4 08             	add    $0x8,%esp
  801cd8:	85 c0                	test   %eax,%eax
  801cda:	74 dc                	je     801cb8 <strsplit+0x8c>
			string++;
	}
  801cdc:	e9 6e ff ff ff       	jmp    801c4f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ce1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ce2:	8b 45 14             	mov    0x14(%ebp),%eax
  801ce5:	8b 00                	mov    (%eax),%eax
  801ce7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cee:	8b 45 10             	mov    0x10(%ebp),%eax
  801cf1:	01 d0                	add    %edx,%eax
  801cf3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801cf9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801cfe:	c9                   	leave  
  801cff:	c3                   	ret    

00801d00 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d00:	55                   	push   %ebp
  801d01:	89 e5                	mov    %esp,%ebp
  801d03:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d06:	8b 45 08             	mov    0x8(%ebp),%eax
  801d09:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d0c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d13:	eb 4a                	jmp    801d5f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801d15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d18:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1b:	01 c2                	add    %eax,%edx
  801d1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d23:	01 c8                	add    %ecx,%eax
  801d25:	8a 00                	mov    (%eax),%al
  801d27:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801d29:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2f:	01 d0                	add    %edx,%eax
  801d31:	8a 00                	mov    (%eax),%al
  801d33:	3c 40                	cmp    $0x40,%al
  801d35:	7e 25                	jle    801d5c <str2lower+0x5c>
  801d37:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3d:	01 d0                	add    %edx,%eax
  801d3f:	8a 00                	mov    (%eax),%al
  801d41:	3c 5a                	cmp    $0x5a,%al
  801d43:	7f 17                	jg     801d5c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801d45:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801d48:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4b:	01 d0                	add    %edx,%eax
  801d4d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801d50:	8b 55 08             	mov    0x8(%ebp),%edx
  801d53:	01 ca                	add    %ecx,%edx
  801d55:	8a 12                	mov    (%edx),%dl
  801d57:	83 c2 20             	add    $0x20,%edx
  801d5a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801d5c:	ff 45 fc             	incl   -0x4(%ebp)
  801d5f:	ff 75 0c             	pushl  0xc(%ebp)
  801d62:	e8 01 f8 ff ff       	call   801568 <strlen>
  801d67:	83 c4 04             	add    $0x4,%esp
  801d6a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801d6d:	7f a6                	jg     801d15 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801d6f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801d72:	c9                   	leave  
  801d73:	c3                   	ret    

00801d74 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801d74:	55                   	push   %ebp
  801d75:	89 e5                	mov    %esp,%ebp
  801d77:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801d7a:	a1 08 40 80 00       	mov    0x804008,%eax
  801d7f:	85 c0                	test   %eax,%eax
  801d81:	74 2d                	je     801db0 <uheap_init+0x3c>
	{
		buddy_init();
  801d83:	e8 e8 0c 00 00       	call   802a70 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801d88:	e8 92 0b 00 00       	call   80291f <sys_get_uheap_strategy>
  801d8d:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801d92:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801d99:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801d9c:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801da3:	00 00 80 
		__firstTimeFlag = 0;
  801da6:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801dad:	00 00 00 
	}
}
  801db0:	90                   	nop
  801db1:	c9                   	leave  
  801db2:	c3                   	ret    

00801db3 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801db3:	55                   	push   %ebp
  801db4:	89 e5                	mov    %esp,%ebp
  801db6:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801db9:	83 ec 0c             	sub    $0xc,%esp
  801dbc:	68 00 10 00 00       	push   $0x1000
  801dc1:	e8 52 01 00 00       	call   801f18 <malloc>
  801dc6:	83 c4 10             	add    $0x10,%esp
  801dc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801dcc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dd0:	75 0a                	jne    801ddc <create_buddy_space+0x29>
			return NULL;
  801dd2:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd7:	e9 9f 00 00 00       	jmp    801e7b <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801ddc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ddf:	a1 20 41 80 00       	mov    0x804120,%eax
  801de4:	29 c2                	sub    %eax,%edx
  801de6:	89 d0                	mov    %edx,%eax
  801de8:	c1 e8 0c             	shr    $0xc,%eax
  801deb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801dee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df1:	01 c0                	add    %eax,%eax
  801df3:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801dfa:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801dfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e01:	05 00 08 00 00       	add    $0x800,%eax
  801e06:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801e09:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e0c:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801e0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e12:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801e16:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e1a:	75 14                	jne    801e30 <create_buddy_space+0x7d>
  801e1c:	83 ec 04             	sub    $0x4,%esp
  801e1f:	68 1c 3d 80 00       	push   $0x803d1c
  801e24:	6a 2f                	push   $0x2f
  801e26:	68 3f 3d 80 00       	push   $0x803d3f
  801e2b:	e8 89 eb ff ff       	call   8009b9 <_panic>
  801e30:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801e36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e39:	89 50 02             	mov    %edx,0x2(%eax)
  801e3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e3f:	8b 40 02             	mov    0x2(%eax),%eax
  801e42:	85 c0                	test   %eax,%eax
  801e44:	74 0d                	je     801e53 <create_buddy_space+0xa0>
  801e46:	a1 10 41 80 00       	mov    0x804110,%eax
  801e4b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801e4e:	89 50 06             	mov    %edx,0x6(%eax)
  801e51:	eb 08                	jmp    801e5b <create_buddy_space+0xa8>
  801e53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e56:	a3 14 41 80 00       	mov    %eax,0x804114
  801e5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e5e:	a3 10 41 80 00       	mov    %eax,0x804110
  801e63:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e66:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801e6d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801e72:	40                   	inc    %eax
  801e73:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801e78:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e7b:	c9                   	leave  
  801e7c:	c3                   	ret    

00801e7d <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e7d:	55                   	push   %ebp
  801e7e:	89 e5                	mov    %esp,%ebp
  801e80:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801e83:	8b 45 08             	mov    0x8(%ebp),%eax
  801e86:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801e89:	a1 20 41 80 00       	mov    0x804120,%eax
  801e8e:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801e91:	72 16                	jb     801ea9 <delete_buddy_space+0x2c>
  801e93:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801e98:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801e9b:	73 0c                	jae    801ea9 <delete_buddy_space+0x2c>
  801e9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ea0:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ea5:	85 c0                	test   %eax,%eax
  801ea7:	74 14                	je     801ebd <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801ea9:	ff 75 f4             	pushl  -0xc(%ebp)
  801eac:	68 4c 3d 80 00       	push   $0x803d4c
  801eb1:	6a 3e                	push   $0x3e
  801eb3:	68 3f 3d 80 00       	push   $0x803d3f
  801eb8:	e8 fc ea ff ff       	call   8009b9 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801ebd:	a1 20 41 80 00       	mov    0x804120,%eax
  801ec2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ec5:	29 c2                	sub    %eax,%edx
  801ec7:	89 d0                	mov    %edx,%eax
  801ec9:	c1 e8 0c             	shr    $0xc,%eax
  801ecc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801ecf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed2:	01 c0                	add    %eax,%eax
  801ed4:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801edb:	c1 e8 1c             	shr    $0x1c,%eax
  801ede:	83 f8 02             	cmp    $0x2,%eax
  801ee1:	74 14                	je     801ef7 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801ee3:	ff 75 f4             	pushl  -0xc(%ebp)
  801ee6:	68 78 3d 80 00       	push   $0x803d78
  801eeb:	6a 41                	push   $0x41
  801eed:	68 3f 3d 80 00       	push   $0x803d3f
  801ef2:	e8 c2 ea ff ff       	call   8009b9 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801ef7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801efa:	01 c0                	add    %eax,%eax
  801efc:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801f03:	01 00 00 10 
		free(va);
  801f07:	83 ec 0c             	sub    $0xc,%esp
  801f0a:	ff 75 08             	pushl  0x8(%ebp)
  801f0d:	e8 8e 02 00 00       	call   8021a0 <free>
  801f12:	83 c4 10             	add    $0x10,%esp
}
  801f15:	90                   	nop
  801f16:	c9                   	leave  
  801f17:	c3                   	ret    

00801f18 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801f18:	55                   	push   %ebp
  801f19:	89 e5                	mov    %esp,%ebp
  801f1b:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801f1e:	e8 51 fe ff ff       	call   801d74 <uheap_init>
	if (size == 0) return NULL ;
  801f23:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801f27:	75 0a                	jne    801f33 <malloc+0x1b>
  801f29:	b8 00 00 00 00       	mov    $0x0,%eax
  801f2e:	e9 6b 02 00 00       	jmp    80219e <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801f33:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801f3a:	77 13                	ja     801f4f <malloc+0x37>
			return alloc_block(size);
  801f3c:	83 ec 0c             	sub    $0xc,%esp
  801f3f:	ff 75 08             	pushl  0x8(%ebp)
  801f42:	e8 e4 0b 00 00       	call   802b2b <alloc_block>
  801f47:	83 c4 10             	add    $0x10,%esp
  801f4a:	e9 4f 02 00 00       	jmp    80219e <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801f4f:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801f56:	76 0a                	jbe    801f62 <malloc+0x4a>
			return NULL;
  801f58:	b8 00 00 00 00       	mov    $0x0,%eax
  801f5d:	e9 3c 02 00 00       	jmp    80219e <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801f62:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801f69:	8b 55 08             	mov    0x8(%ebp),%edx
  801f6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f6f:	01 d0                	add    %edx,%eax
  801f71:	48                   	dec    %eax
  801f72:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801f75:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f78:	ba 00 00 00 00       	mov    $0x0,%edx
  801f7d:	f7 75 d4             	divl   -0x2c(%ebp)
  801f80:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f83:	29 d0                	sub    %edx,%eax
  801f85:	c1 e8 0c             	shr    $0xc,%eax
  801f88:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801f8b:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801f92:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801f95:	01 c0                	add    %eax,%eax
  801f97:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801f9a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f9d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fa4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801fa7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801fae:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801fb5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801fbc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801fc3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801fca:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801fd1:	eb 64                	jmp    802037 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801fd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fd6:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801fdb:	01 c0                	add    %eax,%eax
  801fdd:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801fe4:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801fe9:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801fec:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801fef:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ff2:	75 0e                	jne    802002 <malloc+0xea>
			{
				exLink = cur;
  801ff4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff7:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801ffa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ffd:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  802000:	eb 3b                	jmp    80203d <malloc+0x125>
			}
			if (len > wLen)
  802002:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802005:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802008:	76 12                	jbe    80201c <malloc+0x104>
			{
				wLen = len;
  80200a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80200d:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  802010:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802013:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  802016:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802019:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  80201c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  802022:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802025:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80202a:	01 c0                	add    %eax,%eax
  80202c:	40                   	inc    %eax
  80202d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802034:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  802037:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80203b:	75 96                	jne    801fd3 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  80203d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802041:	74 4f                	je     802092 <malloc+0x17a>
		{
			idx = exLink - 1;
  802043:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802046:	48                   	dec    %eax
  802047:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80204a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80204e:	75 1c                	jne    80206c <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  802050:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802053:	01 c0                	add    %eax,%eax
  802055:	40                   	inc    %eax
  802056:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  80205d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802060:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802067:	e9 e2 00 00 00       	jmp    80214e <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  80206c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802074:	01 c0                	add    %eax,%eax
  802076:	8d 50 01             	lea    0x1(%eax),%edx
  802079:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80207c:	01 c0                	add    %eax,%eax
  80207e:	40                   	inc    %eax
  80207f:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802086:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  80208d:	e9 bc 00 00 00       	jmp    80214e <malloc+0x236>
		}
		else if (wLen > need)
  802092:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802095:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802098:	76 77                	jbe    802111 <malloc+0x1f9>
		{
			idx = wLink - 1;
  80209a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80209d:	48                   	dec    %eax
  80209e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8020a1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8020a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8020a7:	01 d0                	add    %edx,%eax
  8020a9:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8020ac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020af:	01 c0                	add    %eax,%eax
  8020b1:	89 c2                	mov    %eax,%edx
  8020b3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b6:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8020b9:	0d 00 00 00 30       	or     $0x30000000,%eax
  8020be:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8020c5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020c8:	01 c0                	add    %eax,%eax
  8020ca:	8d 50 01             	lea    0x1(%eax),%edx
  8020cd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020d0:	01 c0                	add    %eax,%eax
  8020d2:	40                   	inc    %eax
  8020d3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020da:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  8020e1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8020e5:	75 12                	jne    8020f9 <malloc+0x1e1>
				__uhm[head] = r + 1;
  8020e7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020ea:	8d 50 01             	lea    0x1(%eax),%edx
  8020ed:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8020f0:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  8020f7:	eb 55                	jmp    80214e <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8020f9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fc:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802101:	01 c0                	add    %eax,%eax
  802103:	40                   	inc    %eax
  802104:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802107:	42                   	inc    %edx
  802108:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80210f:	eb 3d                	jmp    80214e <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  802111:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802117:	a1 20 41 80 00       	mov    0x804120,%eax
  80211c:	29 c2                	sub    %eax,%edx
  80211e:	89 d0                	mov    %edx,%eax
  802120:	c1 e8 0c             	shr    $0xc,%eax
  802123:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  802126:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802129:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80212c:	01 d0                	add    %edx,%eax
  80212e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802131:	76 07                	jbe    80213a <malloc+0x222>
				return NULL;
  802133:	b8 00 00 00 00       	mov    $0x0,%eax
  802138:	eb 64                	jmp    80219e <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  80213a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80213d:	c1 e0 0c             	shl    $0xc,%eax
  802140:	89 c2                	mov    %eax,%edx
  802142:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802147:	01 d0                	add    %edx,%eax
  802149:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  80214e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802151:	01 c0                	add    %eax,%eax
  802153:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802156:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  80215c:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  802163:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802166:	01 c0                	add    %eax,%eax
  802168:	40                   	inc    %eax
  802169:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802170:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  802174:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802177:	c1 e0 0c             	shl    $0xc,%eax
  80217a:	89 c2                	mov    %eax,%edx
  80217c:	a1 20 41 80 00       	mov    0x804120,%eax
  802181:	01 d0                	add    %edx,%eax
  802183:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  802186:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802189:	c1 e0 0c             	shl    $0xc,%eax
  80218c:	83 ec 08             	sub    $0x8,%esp
  80218f:	50                   	push   %eax
  802190:	ff 75 b8             	pushl  -0x48(%ebp)
  802193:	e8 bc 08 00 00       	call   802a54 <sys_allocate_user_mem>
  802198:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  80219b:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  80219e:	c9                   	leave  
  80219f:	c3                   	ret    

008021a0 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8021a0:	55                   	push   %ebp
  8021a1:	89 e5                	mov    %esp,%ebp
  8021a3:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8021a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8021a9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8021ac:	a1 20 41 80 00       	mov    0x804120,%eax
  8021b1:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8021b4:	72 0a                	jb     8021c0 <free+0x20>
  8021b6:	a1 4c 40 80 00       	mov    0x80404c,%eax
  8021bb:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8021be:	72 17                	jb     8021d7 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8021c0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021c3:	68 ac 3d 80 00       	push   $0x803dac
  8021c8:	68 a8 00 00 00       	push   $0xa8
  8021cd:	68 3f 3d 80 00       	push   $0x803d3f
  8021d2:	e8 e2 e7 ff ff       	call   8009b9 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8021d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021da:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8021dd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8021e0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8021e5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8021e8:	a1 20 41 80 00       	mov    0x804120,%eax
  8021ed:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8021f0:	29 c2                	sub    %eax,%edx
  8021f2:	89 d0                	mov    %edx,%eax
  8021f4:	c1 e8 0c             	shr    $0xc,%eax
  8021f7:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8021fa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8021fd:	01 c0                	add    %eax,%eax
  8021ff:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802206:	c1 e8 1c             	shr    $0x1c,%eax
  802209:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  80220c:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  802210:	75 1b                	jne    80222d <free+0x8d>
  802212:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802215:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802218:	74 13                	je     80222d <free+0x8d>
		{
			free_block(virtual_address);
  80221a:	83 ec 0c             	sub    $0xc,%esp
  80221d:	ff 75 08             	pushl  0x8(%ebp)
  802220:	e8 d5 0b 00 00       	call   802dfa <free_block>
  802225:	83 c4 10             	add    $0x10,%esp
			return;
  802228:	e9 58 02 00 00       	jmp    802485 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80222d:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802231:	75 08                	jne    80223b <free+0x9b>
  802233:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802236:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802239:	74 17                	je     802252 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  80223b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80223e:	68 ac 3d 80 00       	push   $0x803dac
  802243:	68 b4 00 00 00       	push   $0xb4
  802248:	68 3f 3d 80 00       	push   $0x803d3f
  80224d:	e8 67 e7 ff ff       	call   8009b9 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802252:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802255:	01 c0                	add    %eax,%eax
  802257:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80225e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802263:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  802266:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802269:	c1 e0 0c             	shl    $0xc,%eax
  80226c:	83 ec 08             	sub    $0x8,%esp
  80226f:	50                   	push   %eax
  802270:	ff 75 d4             	pushl  -0x2c(%ebp)
  802273:	e8 c0 07 00 00       	call   802a38 <sys_free_user_mem>
  802278:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80227b:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  802282:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802285:	01 c0                	add    %eax,%eax
  802287:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80228a:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  802290:	a1 20 41 80 00       	mov    0x804120,%eax
  802295:	29 c2                	sub    %eax,%edx
  802297:	89 d0                	mov    %edx,%eax
  802299:	c1 e8 0c             	shr    $0xc,%eax
  80229c:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  80229f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8022a6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8022ad:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8022b0:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8022b7:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8022ba:	eb 21                	jmp    8022dd <free+0x13d>
		{
			pp = prv;
  8022bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022bf:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8022c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8022c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022cb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8022d0:	01 c0                	add    %eax,%eax
  8022d2:	40                   	inc    %eax
  8022d3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8022da:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8022dd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022e1:	74 09                	je     8022ec <free+0x14c>
  8022e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022e6:	48                   	dec    %eax
  8022e7:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8022ea:	72 d0                	jb     8022bc <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8022ec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022ef:	01 c0                	add    %eax,%eax
  8022f1:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8022f8:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8022fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8022ff:	01 c0                	add    %eax,%eax
  802301:	40                   	inc    %eax
  802302:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802309:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  80230d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802310:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802313:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802316:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802319:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80231c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80231f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802322:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  802325:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802329:	74 6b                	je     802396 <free+0x1f6>
  80232b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80232e:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802331:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802334:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802337:	01 d0                	add    %edx,%eax
  802339:	39 c1                	cmp    %eax,%ecx
  80233b:	75 59                	jne    802396 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80233d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802340:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802345:	01 c0                	add    %eax,%eax
  802347:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80234e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802353:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  802356:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802359:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80235e:	01 c0                	add    %eax,%eax
  802360:	40                   	inc    %eax
  802361:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802368:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  80236b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80236e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802373:	01 c0                	add    %eax,%eax
  802375:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80237c:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  802380:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802383:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802388:	01 c0                	add    %eax,%eax
  80238a:	40                   	inc    %eax
  80238b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802392:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  802396:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80239a:	74 44                	je     8023e0 <free+0x240>
  80239c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80239f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8023a4:	01 c0                	add    %eax,%eax
  8023a6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8023ad:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8023b2:	89 c2                	mov    %eax,%edx
  8023b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023b7:	01 d0                	add    %edx,%eax
  8023b9:	48                   	dec    %eax
  8023ba:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8023bd:	75 21                	jne    8023e0 <free+0x240>
		{
			start = prv - 1;
  8023bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c2:	48                   	dec    %eax
  8023c3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8023c6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023c9:	01 c0                	add    %eax,%eax
  8023cb:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8023d2:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8023d7:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8023da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8023dd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8023e0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8023e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8023e6:	01 d0                	add    %edx,%eax
  8023e8:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8023eb:	75 3e                	jne    80242b <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8023ed:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023f0:	01 c0                	add    %eax,%eax
  8023f2:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8023f9:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8023fd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802400:	01 c0                	add    %eax,%eax
  802402:	40                   	inc    %eax
  802403:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80240a:	00 00 00 00 
			link = 0;
  80240e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  802415:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802418:	c1 e0 0c             	shl    $0xc,%eax
  80241b:	89 c2                	mov    %eax,%edx
  80241d:	a1 20 41 80 00       	mov    0x804120,%eax
  802422:	01 d0                	add    %edx,%eax
  802424:	a3 4c 40 80 00       	mov    %eax,0x80404c
  802429:	eb 2e                	jmp    802459 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  80242b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80242e:	01 c0                	add    %eax,%eax
  802430:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802433:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  802439:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  802440:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802443:	01 c0                	add    %eax,%eax
  802445:	8d 50 01             	lea    0x1(%eax),%edx
  802448:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80244b:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  802452:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802455:	40                   	inc    %eax
  802456:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  802459:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80245d:	75 0f                	jne    80246e <free+0x2ce>
			__uhm[head] = link;
  80245f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802462:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802465:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  80246c:	eb 17                	jmp    802485 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  80246e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802471:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802476:	01 c0                	add    %eax,%eax
  802478:	8d 50 01             	lea    0x1(%eax),%edx
  80247b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80247e:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  802485:	c9                   	leave  
  802486:	c3                   	ret    

00802487 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802487:	55                   	push   %ebp
  802488:	89 e5                	mov    %esp,%ebp
  80248a:	83 ec 18             	sub    $0x18,%esp
  80248d:	8b 45 10             	mov    0x10(%ebp),%eax
  802490:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802493:	e8 dc f8 ff ff       	call   801d74 <uheap_init>
	if (size == 0) return NULL ;
  802498:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80249c:	75 07                	jne    8024a5 <smalloc+0x1e>
  80249e:	b8 00 00 00 00       	mov    $0x0,%eax
  8024a3:	eb 17                	jmp    8024bc <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8024a5:	83 ec 04             	sub    $0x4,%esp
  8024a8:	68 d0 3d 80 00       	push   $0x803dd0
  8024ad:	68 fa 00 00 00       	push   $0xfa
  8024b2:	68 3f 3d 80 00       	push   $0x803d3f
  8024b7:	e8 fd e4 ff ff       	call   8009b9 <_panic>
}
  8024bc:	c9                   	leave  
  8024bd:	c3                   	ret    

008024be <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8024be:	55                   	push   %ebp
  8024bf:	89 e5                	mov    %esp,%ebp
  8024c1:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024c4:	e8 ab f8 ff ff       	call   801d74 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8024c9:	83 ec 04             	sub    $0x4,%esp
  8024cc:	68 f8 3d 80 00       	push   $0x803df8
  8024d1:	68 0a 01 00 00       	push   $0x10a
  8024d6:	68 3f 3d 80 00       	push   $0x803d3f
  8024db:	e8 d9 e4 ff ff       	call   8009b9 <_panic>

008024e0 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8024e0:	55                   	push   %ebp
  8024e1:	89 e5                	mov    %esp,%ebp
  8024e3:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8024e6:	83 ec 04             	sub    $0x4,%esp
  8024e9:	68 1c 3e 80 00       	push   $0x803e1c
  8024ee:	68 19 01 00 00       	push   $0x119
  8024f3:	68 3f 3d 80 00       	push   $0x803d3f
  8024f8:	e8 bc e4 ff ff       	call   8009b9 <_panic>

008024fd <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8024fd:	55                   	push   %ebp
  8024fe:	89 e5                	mov    %esp,%ebp
  802500:	57                   	push   %edi
  802501:	56                   	push   %esi
  802502:	53                   	push   %ebx
  802503:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802506:	8b 45 08             	mov    0x8(%ebp),%eax
  802509:	8b 55 0c             	mov    0xc(%ebp),%edx
  80250c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80250f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802512:	8b 7d 18             	mov    0x18(%ebp),%edi
  802515:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802518:	cd 30                	int    $0x30
  80251a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80251d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802520:	83 c4 10             	add    $0x10,%esp
  802523:	5b                   	pop    %ebx
  802524:	5e                   	pop    %esi
  802525:	5f                   	pop    %edi
  802526:	5d                   	pop    %ebp
  802527:	c3                   	ret    

00802528 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802528:	55                   	push   %ebp
  802529:	89 e5                	mov    %esp,%ebp
  80252b:	83 ec 04             	sub    $0x4,%esp
  80252e:	8b 45 10             	mov    0x10(%ebp),%eax
  802531:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802534:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802537:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80253b:	8b 45 08             	mov    0x8(%ebp),%eax
  80253e:	6a 00                	push   $0x0
  802540:	51                   	push   %ecx
  802541:	52                   	push   %edx
  802542:	ff 75 0c             	pushl  0xc(%ebp)
  802545:	50                   	push   %eax
  802546:	6a 00                	push   $0x0
  802548:	e8 b0 ff ff ff       	call   8024fd <syscall>
  80254d:	83 c4 18             	add    $0x18,%esp
}
  802550:	90                   	nop
  802551:	c9                   	leave  
  802552:	c3                   	ret    

00802553 <sys_cgetc>:

int
sys_cgetc(void)
{
  802553:	55                   	push   %ebp
  802554:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 02                	push   $0x2
  802562:	e8 96 ff ff ff       	call   8024fd <syscall>
  802567:	83 c4 18             	add    $0x18,%esp
}
  80256a:	c9                   	leave  
  80256b:	c3                   	ret    

0080256c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80256c:	55                   	push   %ebp
  80256d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	6a 03                	push   $0x3
  80257b:	e8 7d ff ff ff       	call   8024fd <syscall>
  802580:	83 c4 18             	add    $0x18,%esp
}
  802583:	90                   	nop
  802584:	c9                   	leave  
  802585:	c3                   	ret    

00802586 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802589:	6a 00                	push   $0x0
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 04                	push   $0x4
  802595:	e8 63 ff ff ff       	call   8024fd <syscall>
  80259a:	83 c4 18             	add    $0x18,%esp
}
  80259d:	90                   	nop
  80259e:	c9                   	leave  
  80259f:	c3                   	ret    

008025a0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8025a0:	55                   	push   %ebp
  8025a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8025a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	52                   	push   %edx
  8025b0:	50                   	push   %eax
  8025b1:	6a 08                	push   $0x8
  8025b3:	e8 45 ff ff ff       	call   8024fd <syscall>
  8025b8:	83 c4 18             	add    $0x18,%esp
}
  8025bb:	c9                   	leave  
  8025bc:	c3                   	ret    

008025bd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8025bd:	55                   	push   %ebp
  8025be:	89 e5                	mov    %esp,%ebp
  8025c0:	56                   	push   %esi
  8025c1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8025c2:	8b 75 18             	mov    0x18(%ebp),%esi
  8025c5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025c8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d1:	56                   	push   %esi
  8025d2:	53                   	push   %ebx
  8025d3:	51                   	push   %ecx
  8025d4:	52                   	push   %edx
  8025d5:	50                   	push   %eax
  8025d6:	6a 09                	push   $0x9
  8025d8:	e8 20 ff ff ff       	call   8024fd <syscall>
  8025dd:	83 c4 18             	add    $0x18,%esp
}
  8025e0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025e3:	5b                   	pop    %ebx
  8025e4:	5e                   	pop    %esi
  8025e5:	5d                   	pop    %ebp
  8025e6:	c3                   	ret    

008025e7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8025e7:	55                   	push   %ebp
  8025e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	ff 75 08             	pushl  0x8(%ebp)
  8025f5:	6a 0a                	push   $0xa
  8025f7:	e8 01 ff ff ff       	call   8024fd <syscall>
  8025fc:	83 c4 18             	add    $0x18,%esp
}
  8025ff:	c9                   	leave  
  802600:	c3                   	ret    

00802601 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802601:	55                   	push   %ebp
  802602:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 00                	push   $0x0
  80260a:	ff 75 0c             	pushl  0xc(%ebp)
  80260d:	ff 75 08             	pushl  0x8(%ebp)
  802610:	6a 0b                	push   $0xb
  802612:	e8 e6 fe ff ff       	call   8024fd <syscall>
  802617:	83 c4 18             	add    $0x18,%esp
}
  80261a:	c9                   	leave  
  80261b:	c3                   	ret    

0080261c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80261c:	55                   	push   %ebp
  80261d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 0c                	push   $0xc
  80262b:	e8 cd fe ff ff       	call   8024fd <syscall>
  802630:	83 c4 18             	add    $0x18,%esp
}
  802633:	c9                   	leave  
  802634:	c3                   	ret    

00802635 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802635:	55                   	push   %ebp
  802636:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802638:	6a 00                	push   $0x0
  80263a:	6a 00                	push   $0x0
  80263c:	6a 00                	push   $0x0
  80263e:	6a 00                	push   $0x0
  802640:	6a 00                	push   $0x0
  802642:	6a 0d                	push   $0xd
  802644:	e8 b4 fe ff ff       	call   8024fd <syscall>
  802649:	83 c4 18             	add    $0x18,%esp
}
  80264c:	c9                   	leave  
  80264d:	c3                   	ret    

0080264e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80264e:	55                   	push   %ebp
  80264f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	6a 00                	push   $0x0
  802657:	6a 00                	push   $0x0
  802659:	6a 00                	push   $0x0
  80265b:	6a 0e                	push   $0xe
  80265d:	e8 9b fe ff ff       	call   8024fd <syscall>
  802662:	83 c4 18             	add    $0x18,%esp
}
  802665:	c9                   	leave  
  802666:	c3                   	ret    

00802667 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802667:	55                   	push   %ebp
  802668:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	6a 0f                	push   $0xf
  802676:	e8 82 fe ff ff       	call   8024fd <syscall>
  80267b:	83 c4 18             	add    $0x18,%esp
}
  80267e:	c9                   	leave  
  80267f:	c3                   	ret    

00802680 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802680:	55                   	push   %ebp
  802681:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	ff 75 08             	pushl  0x8(%ebp)
  80268e:	6a 10                	push   $0x10
  802690:	e8 68 fe ff ff       	call   8024fd <syscall>
  802695:	83 c4 18             	add    $0x18,%esp
}
  802698:	c9                   	leave  
  802699:	c3                   	ret    

0080269a <sys_scarce_memory>:

void sys_scarce_memory()
{
  80269a:	55                   	push   %ebp
  80269b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80269d:	6a 00                	push   $0x0
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 11                	push   $0x11
  8026a9:	e8 4f fe ff ff       	call   8024fd <syscall>
  8026ae:	83 c4 18             	add    $0x18,%esp
}
  8026b1:	90                   	nop
  8026b2:	c9                   	leave  
  8026b3:	c3                   	ret    

008026b4 <sys_cputc>:

void
sys_cputc(const char c)
{
  8026b4:	55                   	push   %ebp
  8026b5:	89 e5                	mov    %esp,%ebp
  8026b7:	83 ec 04             	sub    $0x4,%esp
  8026ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8026bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8026c0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 00                	push   $0x0
  8026ca:	6a 00                	push   $0x0
  8026cc:	50                   	push   %eax
  8026cd:	6a 01                	push   $0x1
  8026cf:	e8 29 fe ff ff       	call   8024fd <syscall>
  8026d4:	83 c4 18             	add    $0x18,%esp
}
  8026d7:	90                   	nop
  8026d8:	c9                   	leave  
  8026d9:	c3                   	ret    

008026da <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8026da:	55                   	push   %ebp
  8026db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 00                	push   $0x0
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 14                	push   $0x14
  8026e9:	e8 0f fe ff ff       	call   8024fd <syscall>
  8026ee:	83 c4 18             	add    $0x18,%esp
}
  8026f1:	90                   	nop
  8026f2:	c9                   	leave  
  8026f3:	c3                   	ret    

008026f4 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8026f4:	55                   	push   %ebp
  8026f5:	89 e5                	mov    %esp,%ebp
  8026f7:	83 ec 04             	sub    $0x4,%esp
  8026fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8026fd:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802700:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802703:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802707:	8b 45 08             	mov    0x8(%ebp),%eax
  80270a:	6a 00                	push   $0x0
  80270c:	51                   	push   %ecx
  80270d:	52                   	push   %edx
  80270e:	ff 75 0c             	pushl  0xc(%ebp)
  802711:	50                   	push   %eax
  802712:	6a 15                	push   $0x15
  802714:	e8 e4 fd ff ff       	call   8024fd <syscall>
  802719:	83 c4 18             	add    $0x18,%esp
}
  80271c:	c9                   	leave  
  80271d:	c3                   	ret    

0080271e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80271e:	55                   	push   %ebp
  80271f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802721:	8b 55 10             	mov    0x10(%ebp),%edx
  802724:	8b 45 0c             	mov    0xc(%ebp),%eax
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	52                   	push   %edx
  80272c:	50                   	push   %eax
  80272d:	ff 75 08             	pushl  0x8(%ebp)
  802730:	6a 16                	push   $0x16
  802732:	e8 c6 fd ff ff       	call   8024fd <syscall>
  802737:	83 c4 18             	add    $0x18,%esp
}
  80273a:	c9                   	leave  
  80273b:	c3                   	ret    

0080273c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80273c:	55                   	push   %ebp
  80273d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80273f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802742:	8b 45 08             	mov    0x8(%ebp),%eax
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	52                   	push   %edx
  80274c:	50                   	push   %eax
  80274d:	6a 17                	push   $0x17
  80274f:	e8 a9 fd ff ff       	call   8024fd <syscall>
  802754:	83 c4 18             	add    $0x18,%esp
}
  802757:	c9                   	leave  
  802758:	c3                   	ret    

00802759 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802759:	55                   	push   %ebp
  80275a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80275c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80275f:	8b 45 08             	mov    0x8(%ebp),%eax
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	52                   	push   %edx
  802769:	50                   	push   %eax
  80276a:	6a 18                	push   $0x18
  80276c:	e8 8c fd ff ff       	call   8024fd <syscall>
  802771:	83 c4 18             	add    $0x18,%esp
}
  802774:	c9                   	leave  
  802775:	c3                   	ret    

00802776 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802776:	55                   	push   %ebp
  802777:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802779:	8b 45 08             	mov    0x8(%ebp),%eax
  80277c:	6a 00                	push   $0x0
  80277e:	ff 75 14             	pushl  0x14(%ebp)
  802781:	ff 75 10             	pushl  0x10(%ebp)
  802784:	ff 75 0c             	pushl  0xc(%ebp)
  802787:	50                   	push   %eax
  802788:	6a 19                	push   $0x19
  80278a:	e8 6e fd ff ff       	call   8024fd <syscall>
  80278f:	83 c4 18             	add    $0x18,%esp
}
  802792:	c9                   	leave  
  802793:	c3                   	ret    

00802794 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802794:	55                   	push   %ebp
  802795:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802797:	8b 45 08             	mov    0x8(%ebp),%eax
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 00                	push   $0x0
  8027a2:	50                   	push   %eax
  8027a3:	6a 1a                	push   $0x1a
  8027a5:	e8 53 fd ff ff       	call   8024fd <syscall>
  8027aa:	83 c4 18             	add    $0x18,%esp
}
  8027ad:	90                   	nop
  8027ae:	c9                   	leave  
  8027af:	c3                   	ret    

008027b0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8027b0:	55                   	push   %ebp
  8027b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8027b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 00                	push   $0x0
  8027be:	50                   	push   %eax
  8027bf:	6a 1b                	push   $0x1b
  8027c1:	e8 37 fd ff ff       	call   8024fd <syscall>
  8027c6:	83 c4 18             	add    $0x18,%esp
}
  8027c9:	c9                   	leave  
  8027ca:	c3                   	ret    

008027cb <sys_getenvid>:

int32 sys_getenvid(void)
{
  8027cb:	55                   	push   %ebp
  8027cc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 00                	push   $0x0
  8027d8:	6a 05                	push   $0x5
  8027da:	e8 1e fd ff ff       	call   8024fd <syscall>
  8027df:	83 c4 18             	add    $0x18,%esp
}
  8027e2:	c9                   	leave  
  8027e3:	c3                   	ret    

008027e4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8027e4:	55                   	push   %ebp
  8027e5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 00                	push   $0x0
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 06                	push   $0x6
  8027f3:	e8 05 fd ff ff       	call   8024fd <syscall>
  8027f8:	83 c4 18             	add    $0x18,%esp
}
  8027fb:	c9                   	leave  
  8027fc:	c3                   	ret    

008027fd <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8027fd:	55                   	push   %ebp
  8027fe:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802800:	6a 00                	push   $0x0
  802802:	6a 00                	push   $0x0
  802804:	6a 00                	push   $0x0
  802806:	6a 00                	push   $0x0
  802808:	6a 00                	push   $0x0
  80280a:	6a 07                	push   $0x7
  80280c:	e8 ec fc ff ff       	call   8024fd <syscall>
  802811:	83 c4 18             	add    $0x18,%esp
}
  802814:	c9                   	leave  
  802815:	c3                   	ret    

00802816 <sys_exit_env>:


void sys_exit_env(void)
{
  802816:	55                   	push   %ebp
  802817:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 1c                	push   $0x1c
  802825:	e8 d3 fc ff ff       	call   8024fd <syscall>
  80282a:	83 c4 18             	add    $0x18,%esp
}
  80282d:	90                   	nop
  80282e:	c9                   	leave  
  80282f:	c3                   	ret    

00802830 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802830:	55                   	push   %ebp
  802831:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	ff 75 10             	pushl  0x10(%ebp)
  80283a:	ff 75 0c             	pushl  0xc(%ebp)
  80283d:	ff 75 08             	pushl  0x8(%ebp)
  802840:	6a 13                	push   $0x13
  802842:	e8 b6 fc ff ff       	call   8024fd <syscall>
  802847:	83 c4 18             	add    $0x18,%esp
	return ;
  80284a:	90                   	nop
}
  80284b:	c9                   	leave  
  80284c:	c3                   	ret    

0080284d <sys_rcr2>:
uint32 sys_rcr2()
{
  80284d:	55                   	push   %ebp
  80284e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	6a 00                	push   $0x0
  802858:	6a 00                	push   $0x0
  80285a:	6a 1e                	push   $0x1e
  80285c:	e8 9c fc ff ff       	call   8024fd <syscall>
  802861:	83 c4 18             	add    $0x18,%esp
}
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
  802869:	83 ec 04             	sub    $0x4,%esp
  80286c:	8b 45 08             	mov    0x8(%ebp),%eax
  80286f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802872:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802876:	6a 00                	push   $0x0
  802878:	6a 00                	push   $0x0
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	50                   	push   %eax
  80287f:	6a 1f                	push   $0x1f
  802881:	e8 77 fc ff ff       	call   8024fd <syscall>
  802886:	83 c4 18             	add    $0x18,%esp
	return ;
  802889:	90                   	nop
}
  80288a:	c9                   	leave  
  80288b:	c3                   	ret    

0080288c <rsttst>:
void rsttst()
{
  80288c:	55                   	push   %ebp
  80288d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	6a 00                	push   $0x0
  802895:	6a 00                	push   $0x0
  802897:	6a 00                	push   $0x0
  802899:	6a 21                	push   $0x21
  80289b:	e8 5d fc ff ff       	call   8024fd <syscall>
  8028a0:	83 c4 18             	add    $0x18,%esp
	return ;
  8028a3:	90                   	nop
}
  8028a4:	c9                   	leave  
  8028a5:	c3                   	ret    

008028a6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8028a6:	55                   	push   %ebp
  8028a7:	89 e5                	mov    %esp,%ebp
  8028a9:	83 ec 04             	sub    $0x4,%esp
  8028ac:	8b 45 14             	mov    0x14(%ebp),%eax
  8028af:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8028b2:	8b 55 18             	mov    0x18(%ebp),%edx
  8028b5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8028b9:	52                   	push   %edx
  8028ba:	50                   	push   %eax
  8028bb:	ff 75 10             	pushl  0x10(%ebp)
  8028be:	ff 75 0c             	pushl  0xc(%ebp)
  8028c1:	ff 75 08             	pushl  0x8(%ebp)
  8028c4:	6a 20                	push   $0x20
  8028c6:	e8 32 fc ff ff       	call   8024fd <syscall>
  8028cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8028ce:	90                   	nop
}
  8028cf:	c9                   	leave  
  8028d0:	c3                   	ret    

008028d1 <chktst>:
void chktst(uint32 n)
{
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	6a 00                	push   $0x0
  8028da:	6a 00                	push   $0x0
  8028dc:	ff 75 08             	pushl  0x8(%ebp)
  8028df:	6a 22                	push   $0x22
  8028e1:	e8 17 fc ff ff       	call   8024fd <syscall>
  8028e6:	83 c4 18             	add    $0x18,%esp
	return ;
  8028e9:	90                   	nop
}
  8028ea:	c9                   	leave  
  8028eb:	c3                   	ret    

008028ec <inctst>:

void inctst()
{
  8028ec:	55                   	push   %ebp
  8028ed:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 23                	push   $0x23
  8028fb:	e8 fd fb ff ff       	call   8024fd <syscall>
  802900:	83 c4 18             	add    $0x18,%esp
	return ;
  802903:	90                   	nop
}
  802904:	c9                   	leave  
  802905:	c3                   	ret    

00802906 <gettst>:
uint32 gettst()
{
  802906:	55                   	push   %ebp
  802907:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802909:	6a 00                	push   $0x0
  80290b:	6a 00                	push   $0x0
  80290d:	6a 00                	push   $0x0
  80290f:	6a 00                	push   $0x0
  802911:	6a 00                	push   $0x0
  802913:	6a 24                	push   $0x24
  802915:	e8 e3 fb ff ff       	call   8024fd <syscall>
  80291a:	83 c4 18             	add    $0x18,%esp
}
  80291d:	c9                   	leave  
  80291e:	c3                   	ret    

0080291f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80291f:	55                   	push   %ebp
  802920:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	6a 00                	push   $0x0
  80292a:	6a 00                	push   $0x0
  80292c:	6a 25                	push   $0x25
  80292e:	e8 ca fb ff ff       	call   8024fd <syscall>
  802933:	83 c4 18             	add    $0x18,%esp
  802936:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  80293b:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802940:	c9                   	leave  
  802941:	c3                   	ret    

00802942 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802942:	55                   	push   %ebp
  802943:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802945:	8b 45 08             	mov    0x8(%ebp),%eax
  802948:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80294d:	6a 00                	push   $0x0
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	ff 75 08             	pushl  0x8(%ebp)
  802958:	6a 26                	push   $0x26
  80295a:	e8 9e fb ff ff       	call   8024fd <syscall>
  80295f:	83 c4 18             	add    $0x18,%esp
	return ;
  802962:	90                   	nop
}
  802963:	c9                   	leave  
  802964:	c3                   	ret    

00802965 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802965:	55                   	push   %ebp
  802966:	89 e5                	mov    %esp,%ebp
  802968:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802969:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80296c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80296f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802972:	8b 45 08             	mov    0x8(%ebp),%eax
  802975:	6a 00                	push   $0x0
  802977:	53                   	push   %ebx
  802978:	51                   	push   %ecx
  802979:	52                   	push   %edx
  80297a:	50                   	push   %eax
  80297b:	6a 27                	push   $0x27
  80297d:	e8 7b fb ff ff       	call   8024fd <syscall>
  802982:	83 c4 18             	add    $0x18,%esp
}
  802985:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802988:	c9                   	leave  
  802989:	c3                   	ret    

0080298a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80298a:	55                   	push   %ebp
  80298b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80298d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802990:	8b 45 08             	mov    0x8(%ebp),%eax
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	52                   	push   %edx
  80299a:	50                   	push   %eax
  80299b:	6a 28                	push   $0x28
  80299d:	e8 5b fb ff ff       	call   8024fd <syscall>
  8029a2:	83 c4 18             	add    $0x18,%esp
}
  8029a5:	c9                   	leave  
  8029a6:	c3                   	ret    

008029a7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8029a7:	55                   	push   %ebp
  8029a8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8029aa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8029ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b3:	6a 00                	push   $0x0
  8029b5:	51                   	push   %ecx
  8029b6:	ff 75 10             	pushl  0x10(%ebp)
  8029b9:	52                   	push   %edx
  8029ba:	50                   	push   %eax
  8029bb:	6a 29                	push   $0x29
  8029bd:	e8 3b fb ff ff       	call   8024fd <syscall>
  8029c2:	83 c4 18             	add    $0x18,%esp
}
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	ff 75 10             	pushl  0x10(%ebp)
  8029d1:	ff 75 0c             	pushl  0xc(%ebp)
  8029d4:	ff 75 08             	pushl  0x8(%ebp)
  8029d7:	6a 12                	push   $0x12
  8029d9:	e8 1f fb ff ff       	call   8024fd <syscall>
  8029de:	83 c4 18             	add    $0x18,%esp
	return ;
  8029e1:	90                   	nop
}
  8029e2:	c9                   	leave  
  8029e3:	c3                   	ret    

008029e4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8029e4:	55                   	push   %ebp
  8029e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8029e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ed:	6a 00                	push   $0x0
  8029ef:	6a 00                	push   $0x0
  8029f1:	6a 00                	push   $0x0
  8029f3:	52                   	push   %edx
  8029f4:	50                   	push   %eax
  8029f5:	6a 2a                	push   $0x2a
  8029f7:	e8 01 fb ff ff       	call   8024fd <syscall>
  8029fc:	83 c4 18             	add    $0x18,%esp
	return;
  8029ff:	90                   	nop
}
  802a00:	c9                   	leave  
  802a01:	c3                   	ret    

00802a02 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802a02:	55                   	push   %ebp
  802a03:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802a05:	6a 00                	push   $0x0
  802a07:	6a 00                	push   $0x0
  802a09:	6a 00                	push   $0x0
  802a0b:	6a 00                	push   $0x0
  802a0d:	6a 00                	push   $0x0
  802a0f:	6a 2b                	push   $0x2b
  802a11:	e8 e7 fa ff ff       	call   8024fd <syscall>
  802a16:	83 c4 18             	add    $0x18,%esp
}
  802a19:	c9                   	leave  
  802a1a:	c3                   	ret    

00802a1b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802a1b:	55                   	push   %ebp
  802a1c:	89 e5                	mov    %esp,%ebp
  802a1e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a21:	83 ec 04             	sub    $0x4,%esp
  802a24:	68 40 3e 80 00       	push   $0x803e40
  802a29:	68 0a 01 00 00       	push   $0x10a
  802a2e:	68 50 3e 80 00       	push   $0x803e50
  802a33:	e8 81 df ff ff       	call   8009b9 <_panic>

00802a38 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a38:	55                   	push   %ebp
  802a39:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a3b:	6a 00                	push   $0x0
  802a3d:	6a 00                	push   $0x0
  802a3f:	6a 00                	push   $0x0
  802a41:	ff 75 0c             	pushl  0xc(%ebp)
  802a44:	ff 75 08             	pushl  0x8(%ebp)
  802a47:	6a 33                	push   $0x33
  802a49:	e8 af fa ff ff       	call   8024fd <syscall>
  802a4e:	83 c4 18             	add    $0x18,%esp
	return;
  802a51:	90                   	nop
}
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a57:	6a 00                	push   $0x0
  802a59:	6a 00                	push   $0x0
  802a5b:	6a 00                	push   $0x0
  802a5d:	ff 75 0c             	pushl  0xc(%ebp)
  802a60:	ff 75 08             	pushl  0x8(%ebp)
  802a63:	6a 34                	push   $0x34
  802a65:	e8 93 fa ff ff       	call   8024fd <syscall>
  802a6a:	83 c4 18             	add    $0x18,%esp
	return ;
  802a6d:	90                   	nop
}
  802a6e:	c9                   	leave  
  802a6f:	c3                   	ret    

00802a70 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a70:	55                   	push   %ebp
  802a71:	89 e5                	mov    %esp,%ebp
  802a73:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a76:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802a7d:	eb 36                	jmp    802ab5 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802a7f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a82:	c1 e0 04             	shl    $0x4,%eax
  802a85:	05 60 40 80 00       	add    $0x804060,%eax
  802a8a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a93:	c1 e0 04             	shl    $0x4,%eax
  802a96:	05 64 40 80 00       	add    $0x804064,%eax
  802a9b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802aa1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802aa4:	c1 e0 04             	shl    $0x4,%eax
  802aa7:	05 6c 40 80 00       	add    $0x80406c,%eax
  802aac:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802ab2:	ff 45 fc             	incl   -0x4(%ebp)
  802ab5:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802ab9:	7e c4                	jle    802a7f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802abb:	90                   	nop
  802abc:	c9                   	leave  
  802abd:	c3                   	ret    

00802abe <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802abe:	55                   	push   %ebp
  802abf:	89 e5                	mov    %esp,%ebp
  802ac1:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ac4:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802acb:	eb 24                	jmp    802af1 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802acd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ad0:	c1 e0 04             	shl    $0x4,%eax
  802ad3:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ad8:	8b 00                	mov    (%eax),%eax
  802ada:	83 ec 04             	sub    $0x4,%esp
  802add:	50                   	push   %eax
  802ade:	ff 75 f4             	pushl  -0xc(%ebp)
  802ae1:	68 60 3e 80 00       	push   $0x803e60
  802ae6:	e8 9c e1 ff ff       	call   800c87 <cprintf>
  802aeb:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802aee:	ff 45 f4             	incl   -0xc(%ebp)
  802af1:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802af5:	7e d6                	jle    802acd <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802af7:	90                   	nop
  802af8:	c9                   	leave  
  802af9:	c3                   	ret    

00802afa <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802afa:	55                   	push   %ebp
  802afb:	89 e5                	mov    %esp,%ebp
  802afd:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802b00:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b04:	75 07                	jne    802b0d <get_block_size+0x13>
			return 0;
  802b06:	b8 00 00 00 00       	mov    $0x0,%eax
  802b0b:	eb 1c                	jmp    802b29 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802b10:	83 e8 0a             	sub    $0xa,%eax
  802b13:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  802b16:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b19:	8a 00                	mov    (%eax),%al
  802b1b:	0f b6 c0             	movzbl %al,%eax
  802b1e:	ba 01 00 00 00       	mov    $0x1,%edx
  802b23:	88 c1                	mov    %al,%cl
  802b25:	d3 e2                	shl    %cl,%edx
  802b27:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  802b29:	c9                   	leave  
  802b2a:	c3                   	ret    

00802b2b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b2b:	55                   	push   %ebp
  802b2c:	89 e5                	mov    %esp,%ebp
  802b2e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802b31:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b35:	75 0a                	jne    802b41 <alloc_block+0x16>
			return NULL;
  802b37:	b8 00 00 00 00       	mov    $0x0,%eax
  802b3c:	e9 b7 02 00 00       	jmp    802df8 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802b41:	8b 45 08             	mov    0x8(%ebp),%eax
  802b44:	83 c0 0a             	add    $0xa,%eax
  802b47:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802b4a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802b51:	eb 03                	jmp    802b56 <alloc_block+0x2b>
		{
			target_level++;
  802b53:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  802b56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b59:	ba 01 00 00 00       	mov    $0x1,%edx
  802b5e:	88 c1                	mov    %al,%cl
  802b60:	d3 e2                	shl    %cl,%edx
  802b62:	89 d0                	mov    %edx,%eax
  802b64:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  802b67:	72 ea                	jb     802b53 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  802b69:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802b6d:	7e 0a                	jle    802b79 <alloc_block+0x4e>
			return NULL;
  802b6f:	b8 00 00 00 00       	mov    $0x0,%eax
  802b74:	e9 7f 02 00 00       	jmp    802df8 <alloc_block+0x2cd>

		int current_level = target_level;
  802b79:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b7c:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802b7f:	eb 03                	jmp    802b84 <alloc_block+0x59>
		{
			current_level++;
  802b81:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802b84:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b88:	7f 11                	jg     802b9b <alloc_block+0x70>
  802b8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b8d:	c1 e0 04             	shl    $0x4,%eax
  802b90:	05 60 40 80 00       	add    $0x804060,%eax
  802b95:	8b 00                	mov    (%eax),%eax
  802b97:	85 c0                	test   %eax,%eax
  802b99:	74 e6                	je     802b81 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  802b9b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b9f:	0f 8e 94 00 00 00    	jle    802c39 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  802ba5:	e8 09 f2 ff ff       	call   801db3 <create_buddy_space>
  802baa:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  802bad:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802bb1:	75 0a                	jne    802bbd <alloc_block+0x92>
				return NULL;
  802bb3:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb8:	e9 3b 02 00 00       	jmp    802df8 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  802bbd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802bc0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  802bc3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bc6:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  802bc9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bcc:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  802bd0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802bd4:	75 14                	jne    802bea <alloc_block+0xbf>
  802bd6:	83 ec 04             	sub    $0x4,%esp
  802bd9:	68 70 3e 80 00       	push   $0x803e70
  802bde:	6a 5b                	push   $0x5b
  802be0:	68 93 3e 80 00       	push   $0x803e93
  802be5:	e8 cf dd ff ff       	call   8009b9 <_panic>
  802bea:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802bf0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bf3:	89 50 02             	mov    %edx,0x2(%eax)
  802bf6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802bf9:	8b 40 02             	mov    0x2(%eax),%eax
  802bfc:	85 c0                	test   %eax,%eax
  802bfe:	74 0d                	je     802c0d <alloc_block+0xe2>
  802c00:	a1 10 41 80 00       	mov    0x804110,%eax
  802c05:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802c08:	89 50 06             	mov    %edx,0x6(%eax)
  802c0b:	eb 08                	jmp    802c15 <alloc_block+0xea>
  802c0d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c10:	a3 14 41 80 00       	mov    %eax,0x804114
  802c15:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c18:	a3 10 41 80 00       	mov    %eax,0x804110
  802c1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c20:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c27:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802c2c:	40                   	inc    %eax
  802c2d:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802c32:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802c39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c3c:	c1 e0 04             	shl    $0x4,%eax
  802c3f:	05 60 40 80 00       	add    $0x804060,%eax
  802c44:	8b 00                	mov    (%eax),%eax
  802c46:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802c49:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802c4d:	75 14                	jne    802c63 <alloc_block+0x138>
  802c4f:	83 ec 04             	sub    $0x4,%esp
  802c52:	68 ab 3e 80 00       	push   $0x803eab
  802c57:	6a 60                	push   $0x60
  802c59:	68 93 3e 80 00       	push   $0x803e93
  802c5e:	e8 56 dd ff ff       	call   8009b9 <_panic>
  802c63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c66:	8b 40 02             	mov    0x2(%eax),%eax
  802c69:	85 c0                	test   %eax,%eax
  802c6b:	74 11                	je     802c7e <alloc_block+0x153>
  802c6d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c70:	8b 40 02             	mov    0x2(%eax),%eax
  802c73:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802c76:	8b 52 06             	mov    0x6(%edx),%edx
  802c79:	89 50 06             	mov    %edx,0x6(%eax)
  802c7c:	eb 14                	jmp    802c92 <alloc_block+0x167>
  802c7e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c81:	8b 40 06             	mov    0x6(%eax),%eax
  802c84:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c87:	c1 e2 04             	shl    $0x4,%edx
  802c8a:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802c90:	89 02                	mov    %eax,(%edx)
  802c92:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c95:	8b 40 06             	mov    0x6(%eax),%eax
  802c98:	85 c0                	test   %eax,%eax
  802c9a:	74 11                	je     802cad <alloc_block+0x182>
  802c9c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c9f:	8b 40 06             	mov    0x6(%eax),%eax
  802ca2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802ca5:	8b 52 02             	mov    0x2(%edx),%edx
  802ca8:	89 50 02             	mov    %edx,0x2(%eax)
  802cab:	eb 14                	jmp    802cc1 <alloc_block+0x196>
  802cad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cb0:	8b 40 02             	mov    0x2(%eax),%eax
  802cb3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802cb6:	c1 e2 04             	shl    $0x4,%edx
  802cb9:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802cbf:	89 02                	mov    %eax,(%edx)
  802cc1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cc4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ccb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cd8:	c1 e0 04             	shl    $0x4,%eax
  802cdb:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ce0:	8b 00                	mov    (%eax),%eax
  802ce2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ce8:	c1 e0 04             	shl    $0x4,%eax
  802ceb:	05 6c 40 80 00       	add    $0x80406c,%eax
  802cf0:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802cf2:	e9 de 00 00 00       	jmp    802dd5 <alloc_block+0x2aa>
		{
			current_level--;
  802cf7:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802cfa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802cfd:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802d00:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d03:	ba 01 00 00 00       	mov    $0x1,%edx
  802d08:	88 c1                	mov    %al,%cl
  802d0a:	d3 e2                	shl    %cl,%edx
  802d0c:	89 d0                	mov    %edx,%eax
  802d0e:	89 c2                	mov    %eax,%edx
  802d10:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d13:	01 d0                	add    %edx,%eax
  802d15:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802d18:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d1b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802d1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d21:	88 c2                	mov    %al,%dl
  802d23:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d26:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802d28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802d2b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802d2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d32:	88 c2                	mov    %al,%dl
  802d34:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d37:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802d39:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d3c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802d40:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d44:	75 14                	jne    802d5a <alloc_block+0x22f>
  802d46:	83 ec 04             	sub    $0x4,%esp
  802d49:	68 70 3e 80 00       	push   $0x803e70
  802d4e:	6a 70                	push   $0x70
  802d50:	68 93 3e 80 00       	push   $0x803e93
  802d55:	e8 5f dc ff ff       	call   8009b9 <_panic>
  802d5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d5d:	c1 e0 04             	shl    $0x4,%eax
  802d60:	05 60 40 80 00       	add    $0x804060,%eax
  802d65:	8b 10                	mov    (%eax),%edx
  802d67:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d6a:	89 50 02             	mov    %edx,0x2(%eax)
  802d6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d70:	8b 40 02             	mov    0x2(%eax),%eax
  802d73:	85 c0                	test   %eax,%eax
  802d75:	74 15                	je     802d8c <alloc_block+0x261>
  802d77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d7a:	c1 e0 04             	shl    $0x4,%eax
  802d7d:	05 60 40 80 00       	add    $0x804060,%eax
  802d82:	8b 00                	mov    (%eax),%eax
  802d84:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d87:	89 50 06             	mov    %edx,0x6(%eax)
  802d8a:	eb 11                	jmp    802d9d <alloc_block+0x272>
  802d8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d8f:	c1 e0 04             	shl    $0x4,%eax
  802d92:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802d98:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d9b:	89 02                	mov    %eax,(%edx)
  802d9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802da0:	c1 e0 04             	shl    $0x4,%eax
  802da3:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802da9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802dac:	89 02                	mov    %eax,(%edx)
  802dae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802db1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802db8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dbb:	c1 e0 04             	shl    $0x4,%eax
  802dbe:	05 6c 40 80 00       	add    $0x80406c,%eax
  802dc3:	8b 00                	mov    (%eax),%eax
  802dc5:	8d 50 01             	lea    0x1(%eax),%edx
  802dc8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dcb:	c1 e0 04             	shl    $0x4,%eax
  802dce:	05 6c 40 80 00       	add    $0x80406c,%eax
  802dd3:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802dd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dd8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ddb:	0f 8f 16 ff ff ff    	jg     802cf7 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802de1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de4:	88 c2                	mov    %al,%dl
  802de6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802de9:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802deb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802dee:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802df2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802df5:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802df8:	c9                   	leave  
  802df9:	c3                   	ret    

00802dfa <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802dfa:	55                   	push   %ebp
  802dfb:	89 e5                	mov    %esp,%ebp
  802dfd:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802e00:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e04:	0f 84 6e 03 00 00    	je     803178 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0d:	83 e8 0a             	sub    $0xa,%eax
  802e10:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802e13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e16:	8a 40 01             	mov    0x1(%eax),%al
  802e19:	84 c0                	test   %al,%al
  802e1b:	0f 85 5a 03 00 00    	jne    80317b <free_block+0x381>
			return;

		int current_level = block->level;
  802e21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e24:	8a 00                	mov    (%eax),%al
  802e26:	0f b6 c0             	movzbl %al,%eax
  802e29:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802e2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802e33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e36:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802e39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e3c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802e3f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e42:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802e47:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802e4a:	e9 34 01 00 00       	jmp    802f83 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802e4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e52:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802e55:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802e58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5b:	ba 01 00 00 00       	mov    $0x1,%edx
  802e60:	88 c1                	mov    %al,%cl
  802e62:	d3 e2                	shl    %cl,%edx
  802e64:	89 d0                	mov    %edx,%eax
  802e66:	33 45 e0             	xor    -0x20(%ebp),%eax
  802e69:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802e6c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e6f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802e72:	01 d0                	add    %edx,%eax
  802e74:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802e77:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e7a:	05 00 10 00 00       	add    $0x1000,%eax
  802e7f:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802e82:	0f 86 07 01 00 00    	jbe    802f8f <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802e88:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802e8b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802e8e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e91:	8a 40 01             	mov    0x1(%eax),%al
  802e94:	84 c0                	test   %al,%al
  802e96:	0f 84 f4 00 00 00    	je     802f90 <free_block+0x196>
  802e9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e9f:	8a 00                	mov    (%eax),%al
  802ea1:	0f b6 c0             	movzbl %al,%eax
  802ea4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ea7:	0f 85 e3 00 00 00    	jne    802f90 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802ead:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802eb1:	75 17                	jne    802eca <free_block+0xd0>
  802eb3:	83 ec 04             	sub    $0x4,%esp
  802eb6:	68 ab 3e 80 00       	push   $0x803eab
  802ebb:	68 9f 00 00 00       	push   $0x9f
  802ec0:	68 93 3e 80 00       	push   $0x803e93
  802ec5:	e8 ef da ff ff       	call   8009b9 <_panic>
  802eca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ecd:	8b 40 02             	mov    0x2(%eax),%eax
  802ed0:	85 c0                	test   %eax,%eax
  802ed2:	74 11                	je     802ee5 <free_block+0xeb>
  802ed4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ed7:	8b 40 02             	mov    0x2(%eax),%eax
  802eda:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802edd:	8b 52 06             	mov    0x6(%edx),%edx
  802ee0:	89 50 06             	mov    %edx,0x6(%eax)
  802ee3:	eb 14                	jmp    802ef9 <free_block+0xff>
  802ee5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ee8:	8b 40 06             	mov    0x6(%eax),%eax
  802eeb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802eee:	c1 e2 04             	shl    $0x4,%edx
  802ef1:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ef7:	89 02                	mov    %eax,(%edx)
  802ef9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802efc:	8b 40 06             	mov    0x6(%eax),%eax
  802eff:	85 c0                	test   %eax,%eax
  802f01:	74 11                	je     802f14 <free_block+0x11a>
  802f03:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f06:	8b 40 06             	mov    0x6(%eax),%eax
  802f09:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802f0c:	8b 52 02             	mov    0x2(%edx),%edx
  802f0f:	89 50 02             	mov    %edx,0x2(%eax)
  802f12:	eb 14                	jmp    802f28 <free_block+0x12e>
  802f14:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f17:	8b 40 02             	mov    0x2(%eax),%eax
  802f1a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f1d:	c1 e2 04             	shl    $0x4,%edx
  802f20:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802f26:	89 02                	mov    %eax,(%edx)
  802f28:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f2b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3f:	c1 e0 04             	shl    $0x4,%eax
  802f42:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f47:	8b 00                	mov    (%eax),%eax
  802f49:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4f:	c1 e0 04             	shl    $0x4,%eax
  802f52:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f57:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802f59:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802f5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5f:	39 c2                	cmp    %eax,%edx
  802f61:	73 06                	jae    802f69 <free_block+0x16f>
				{
					block = buddy;
  802f63:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f66:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802f69:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802f6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f6f:	88 c2                	mov    %al,%dl
  802f71:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f74:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802f76:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f79:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802f7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f80:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802f83:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802f87:	0f 8e c2 fe ff ff    	jle    802e4f <free_block+0x55>
  802f8d:	eb 01                	jmp    802f90 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802f8f:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802f90:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802f94:	0f 85 44 01 00 00    	jne    8030de <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802f9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f9d:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802fa0:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802fa3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802fa6:	80 f4 08             	xor    $0x8,%ah
  802fa9:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802fac:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802faf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802fb2:	01 d0                	add    %edx,%eax
  802fb4:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802fb7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fba:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802fbd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802fc0:	8a 40 01             	mov    0x1(%eax),%al
  802fc3:	84 c0                	test   %al,%al
  802fc5:	0f 84 a9 00 00 00    	je     803074 <free_block+0x27a>
  802fcb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802fce:	8a 00                	mov    (%eax),%al
  802fd0:	3c 0b                	cmp    $0xb,%al
  802fd2:	0f 85 9c 00 00 00    	jne    803074 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802fd8:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802fdc:	75 17                	jne    802ff5 <free_block+0x1fb>
  802fde:	83 ec 04             	sub    $0x4,%esp
  802fe1:	68 ab 3e 80 00       	push   $0x803eab
  802fe6:	68 bb 00 00 00       	push   $0xbb
  802feb:	68 93 3e 80 00       	push   $0x803e93
  802ff0:	e8 c4 d9 ff ff       	call   8009b9 <_panic>
  802ff5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ff8:	8b 40 02             	mov    0x2(%eax),%eax
  802ffb:	85 c0                	test   %eax,%eax
  802ffd:	74 11                	je     803010 <free_block+0x216>
  802fff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803002:	8b 40 02             	mov    0x2(%eax),%eax
  803005:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803008:	8b 52 06             	mov    0x6(%edx),%edx
  80300b:	89 50 06             	mov    %edx,0x6(%eax)
  80300e:	eb 0b                	jmp    80301b <free_block+0x221>
  803010:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803013:	8b 40 06             	mov    0x6(%eax),%eax
  803016:	a3 14 41 80 00       	mov    %eax,0x804114
  80301b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80301e:	8b 40 06             	mov    0x6(%eax),%eax
  803021:	85 c0                	test   %eax,%eax
  803023:	74 11                	je     803036 <free_block+0x23c>
  803025:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803028:	8b 40 06             	mov    0x6(%eax),%eax
  80302b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80302e:	8b 52 02             	mov    0x2(%edx),%edx
  803031:	89 50 02             	mov    %edx,0x2(%eax)
  803034:	eb 0b                	jmp    803041 <free_block+0x247>
  803036:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803039:	8b 40 02             	mov    0x2(%eax),%eax
  80303c:	a3 10 41 80 00       	mov    %eax,0x804110
  803041:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803044:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80304b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80304e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803055:	a1 1c 41 80 00       	mov    0x80411c,%eax
  80305a:	48                   	dec    %eax
  80305b:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  803060:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803063:	83 ec 0c             	sub    $0xc,%esp
  803066:	50                   	push   %eax
  803067:	e8 11 ee ff ff       	call   801e7d <delete_buddy_space>
  80306c:	83 c4 10             	add    $0x10,%esp
  80306f:	e9 08 01 00 00       	jmp    80317c <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803074:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803078:	75 17                	jne    803091 <free_block+0x297>
  80307a:	83 ec 04             	sub    $0x4,%esp
  80307d:	68 cc 3e 80 00       	push   $0x803ecc
  803082:	68 c0 00 00 00       	push   $0xc0
  803087:	68 93 3e 80 00       	push   $0x803e93
  80308c:	e8 28 d9 ff ff       	call   8009b9 <_panic>
  803091:	8b 15 14 41 80 00    	mov    0x804114,%edx
  803097:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80309a:	89 50 06             	mov    %edx,0x6(%eax)
  80309d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030a0:	8b 40 06             	mov    0x6(%eax),%eax
  8030a3:	85 c0                	test   %eax,%eax
  8030a5:	74 0d                	je     8030b4 <free_block+0x2ba>
  8030a7:	a1 14 41 80 00       	mov    0x804114,%eax
  8030ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8030af:	89 50 02             	mov    %edx,0x2(%eax)
  8030b2:	eb 08                	jmp    8030bc <free_block+0x2c2>
  8030b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030b7:	a3 10 41 80 00       	mov    %eax,0x804110
  8030bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030bf:	a3 14 41 80 00       	mov    %eax,0x804114
  8030c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030c7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030ce:	a1 1c 41 80 00       	mov    0x80411c,%eax
  8030d3:	40                   	inc    %eax
  8030d4:	a3 1c 41 80 00       	mov    %eax,0x80411c
  8030d9:	e9 9e 00 00 00       	jmp    80317c <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8030de:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8030e2:	75 17                	jne    8030fb <free_block+0x301>
  8030e4:	83 ec 04             	sub    $0x4,%esp
  8030e7:	68 cc 3e 80 00       	push   $0x803ecc
  8030ec:	68 c5 00 00 00       	push   $0xc5
  8030f1:	68 93 3e 80 00       	push   $0x803e93
  8030f6:	e8 be d8 ff ff       	call   8009b9 <_panic>
  8030fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fe:	c1 e0 04             	shl    $0x4,%eax
  803101:	05 64 40 80 00       	add    $0x804064,%eax
  803106:	8b 10                	mov    (%eax),%edx
  803108:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80310b:	89 50 06             	mov    %edx,0x6(%eax)
  80310e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803111:	8b 40 06             	mov    0x6(%eax),%eax
  803114:	85 c0                	test   %eax,%eax
  803116:	74 15                	je     80312d <free_block+0x333>
  803118:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80311b:	c1 e0 04             	shl    $0x4,%eax
  80311e:	05 64 40 80 00       	add    $0x804064,%eax
  803123:	8b 00                	mov    (%eax),%eax
  803125:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803128:	89 50 02             	mov    %edx,0x2(%eax)
  80312b:	eb 11                	jmp    80313e <free_block+0x344>
  80312d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803130:	c1 e0 04             	shl    $0x4,%eax
  803133:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  803139:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80313c:	89 02                	mov    %eax,(%edx)
  80313e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803141:	c1 e0 04             	shl    $0x4,%eax
  803144:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  80314a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80314d:	89 02                	mov    %eax,(%edx)
  80314f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803152:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803159:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315c:	c1 e0 04             	shl    $0x4,%eax
  80315f:	05 6c 40 80 00       	add    $0x80406c,%eax
  803164:	8b 00                	mov    (%eax),%eax
  803166:	8d 50 01             	lea    0x1(%eax),%edx
  803169:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316c:	c1 e0 04             	shl    $0x4,%eax
  80316f:	05 6c 40 80 00       	add    $0x80406c,%eax
  803174:	89 10                	mov    %edx,(%eax)
  803176:	eb 04                	jmp    80317c <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803178:	90                   	nop
  803179:	eb 01                	jmp    80317c <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80317b:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80317c:	c9                   	leave  
  80317d:	c3                   	ret    

0080317e <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80317e:	55                   	push   %ebp
  80317f:	89 e5                	mov    %esp,%ebp
  803181:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803184:	83 ec 04             	sub    $0x4,%esp
  803187:	68 f0 3e 80 00       	push   $0x803ef0
  80318c:	68 d6 00 00 00       	push   $0xd6
  803191:	68 93 3e 80 00       	push   $0x803e93
  803196:	e8 1e d8 ff ff       	call   8009b9 <_panic>
  80319b:	90                   	nop

0080319c <__udivdi3>:
  80319c:	55                   	push   %ebp
  80319d:	57                   	push   %edi
  80319e:	56                   	push   %esi
  80319f:	53                   	push   %ebx
  8031a0:	83 ec 1c             	sub    $0x1c,%esp
  8031a3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8031a7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8031ab:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031af:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8031b3:	89 ca                	mov    %ecx,%edx
  8031b5:	89 f8                	mov    %edi,%eax
  8031b7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8031bb:	85 f6                	test   %esi,%esi
  8031bd:	75 2d                	jne    8031ec <__udivdi3+0x50>
  8031bf:	39 cf                	cmp    %ecx,%edi
  8031c1:	77 65                	ja     803228 <__udivdi3+0x8c>
  8031c3:	89 fd                	mov    %edi,%ebp
  8031c5:	85 ff                	test   %edi,%edi
  8031c7:	75 0b                	jne    8031d4 <__udivdi3+0x38>
  8031c9:	b8 01 00 00 00       	mov    $0x1,%eax
  8031ce:	31 d2                	xor    %edx,%edx
  8031d0:	f7 f7                	div    %edi
  8031d2:	89 c5                	mov    %eax,%ebp
  8031d4:	31 d2                	xor    %edx,%edx
  8031d6:	89 c8                	mov    %ecx,%eax
  8031d8:	f7 f5                	div    %ebp
  8031da:	89 c1                	mov    %eax,%ecx
  8031dc:	89 d8                	mov    %ebx,%eax
  8031de:	f7 f5                	div    %ebp
  8031e0:	89 cf                	mov    %ecx,%edi
  8031e2:	89 fa                	mov    %edi,%edx
  8031e4:	83 c4 1c             	add    $0x1c,%esp
  8031e7:	5b                   	pop    %ebx
  8031e8:	5e                   	pop    %esi
  8031e9:	5f                   	pop    %edi
  8031ea:	5d                   	pop    %ebp
  8031eb:	c3                   	ret    
  8031ec:	39 ce                	cmp    %ecx,%esi
  8031ee:	77 28                	ja     803218 <__udivdi3+0x7c>
  8031f0:	0f bd fe             	bsr    %esi,%edi
  8031f3:	83 f7 1f             	xor    $0x1f,%edi
  8031f6:	75 40                	jne    803238 <__udivdi3+0x9c>
  8031f8:	39 ce                	cmp    %ecx,%esi
  8031fa:	72 0a                	jb     803206 <__udivdi3+0x6a>
  8031fc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803200:	0f 87 9e 00 00 00    	ja     8032a4 <__udivdi3+0x108>
  803206:	b8 01 00 00 00       	mov    $0x1,%eax
  80320b:	89 fa                	mov    %edi,%edx
  80320d:	83 c4 1c             	add    $0x1c,%esp
  803210:	5b                   	pop    %ebx
  803211:	5e                   	pop    %esi
  803212:	5f                   	pop    %edi
  803213:	5d                   	pop    %ebp
  803214:	c3                   	ret    
  803215:	8d 76 00             	lea    0x0(%esi),%esi
  803218:	31 ff                	xor    %edi,%edi
  80321a:	31 c0                	xor    %eax,%eax
  80321c:	89 fa                	mov    %edi,%edx
  80321e:	83 c4 1c             	add    $0x1c,%esp
  803221:	5b                   	pop    %ebx
  803222:	5e                   	pop    %esi
  803223:	5f                   	pop    %edi
  803224:	5d                   	pop    %ebp
  803225:	c3                   	ret    
  803226:	66 90                	xchg   %ax,%ax
  803228:	89 d8                	mov    %ebx,%eax
  80322a:	f7 f7                	div    %edi
  80322c:	31 ff                	xor    %edi,%edi
  80322e:	89 fa                	mov    %edi,%edx
  803230:	83 c4 1c             	add    $0x1c,%esp
  803233:	5b                   	pop    %ebx
  803234:	5e                   	pop    %esi
  803235:	5f                   	pop    %edi
  803236:	5d                   	pop    %ebp
  803237:	c3                   	ret    
  803238:	bd 20 00 00 00       	mov    $0x20,%ebp
  80323d:	89 eb                	mov    %ebp,%ebx
  80323f:	29 fb                	sub    %edi,%ebx
  803241:	89 f9                	mov    %edi,%ecx
  803243:	d3 e6                	shl    %cl,%esi
  803245:	89 c5                	mov    %eax,%ebp
  803247:	88 d9                	mov    %bl,%cl
  803249:	d3 ed                	shr    %cl,%ebp
  80324b:	89 e9                	mov    %ebp,%ecx
  80324d:	09 f1                	or     %esi,%ecx
  80324f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803253:	89 f9                	mov    %edi,%ecx
  803255:	d3 e0                	shl    %cl,%eax
  803257:	89 c5                	mov    %eax,%ebp
  803259:	89 d6                	mov    %edx,%esi
  80325b:	88 d9                	mov    %bl,%cl
  80325d:	d3 ee                	shr    %cl,%esi
  80325f:	89 f9                	mov    %edi,%ecx
  803261:	d3 e2                	shl    %cl,%edx
  803263:	8b 44 24 08          	mov    0x8(%esp),%eax
  803267:	88 d9                	mov    %bl,%cl
  803269:	d3 e8                	shr    %cl,%eax
  80326b:	09 c2                	or     %eax,%edx
  80326d:	89 d0                	mov    %edx,%eax
  80326f:	89 f2                	mov    %esi,%edx
  803271:	f7 74 24 0c          	divl   0xc(%esp)
  803275:	89 d6                	mov    %edx,%esi
  803277:	89 c3                	mov    %eax,%ebx
  803279:	f7 e5                	mul    %ebp
  80327b:	39 d6                	cmp    %edx,%esi
  80327d:	72 19                	jb     803298 <__udivdi3+0xfc>
  80327f:	74 0b                	je     80328c <__udivdi3+0xf0>
  803281:	89 d8                	mov    %ebx,%eax
  803283:	31 ff                	xor    %edi,%edi
  803285:	e9 58 ff ff ff       	jmp    8031e2 <__udivdi3+0x46>
  80328a:	66 90                	xchg   %ax,%ax
  80328c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803290:	89 f9                	mov    %edi,%ecx
  803292:	d3 e2                	shl    %cl,%edx
  803294:	39 c2                	cmp    %eax,%edx
  803296:	73 e9                	jae    803281 <__udivdi3+0xe5>
  803298:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80329b:	31 ff                	xor    %edi,%edi
  80329d:	e9 40 ff ff ff       	jmp    8031e2 <__udivdi3+0x46>
  8032a2:	66 90                	xchg   %ax,%ax
  8032a4:	31 c0                	xor    %eax,%eax
  8032a6:	e9 37 ff ff ff       	jmp    8031e2 <__udivdi3+0x46>
  8032ab:	90                   	nop

008032ac <__umoddi3>:
  8032ac:	55                   	push   %ebp
  8032ad:	57                   	push   %edi
  8032ae:	56                   	push   %esi
  8032af:	53                   	push   %ebx
  8032b0:	83 ec 1c             	sub    $0x1c,%esp
  8032b3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8032b7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8032bb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8032bf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8032c3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8032c7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8032cb:	89 f3                	mov    %esi,%ebx
  8032cd:	89 fa                	mov    %edi,%edx
  8032cf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032d3:	89 34 24             	mov    %esi,(%esp)
  8032d6:	85 c0                	test   %eax,%eax
  8032d8:	75 1a                	jne    8032f4 <__umoddi3+0x48>
  8032da:	39 f7                	cmp    %esi,%edi
  8032dc:	0f 86 a2 00 00 00    	jbe    803384 <__umoddi3+0xd8>
  8032e2:	89 c8                	mov    %ecx,%eax
  8032e4:	89 f2                	mov    %esi,%edx
  8032e6:	f7 f7                	div    %edi
  8032e8:	89 d0                	mov    %edx,%eax
  8032ea:	31 d2                	xor    %edx,%edx
  8032ec:	83 c4 1c             	add    $0x1c,%esp
  8032ef:	5b                   	pop    %ebx
  8032f0:	5e                   	pop    %esi
  8032f1:	5f                   	pop    %edi
  8032f2:	5d                   	pop    %ebp
  8032f3:	c3                   	ret    
  8032f4:	39 f0                	cmp    %esi,%eax
  8032f6:	0f 87 ac 00 00 00    	ja     8033a8 <__umoddi3+0xfc>
  8032fc:	0f bd e8             	bsr    %eax,%ebp
  8032ff:	83 f5 1f             	xor    $0x1f,%ebp
  803302:	0f 84 ac 00 00 00    	je     8033b4 <__umoddi3+0x108>
  803308:	bf 20 00 00 00       	mov    $0x20,%edi
  80330d:	29 ef                	sub    %ebp,%edi
  80330f:	89 fe                	mov    %edi,%esi
  803311:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803315:	89 e9                	mov    %ebp,%ecx
  803317:	d3 e0                	shl    %cl,%eax
  803319:	89 d7                	mov    %edx,%edi
  80331b:	89 f1                	mov    %esi,%ecx
  80331d:	d3 ef                	shr    %cl,%edi
  80331f:	09 c7                	or     %eax,%edi
  803321:	89 e9                	mov    %ebp,%ecx
  803323:	d3 e2                	shl    %cl,%edx
  803325:	89 14 24             	mov    %edx,(%esp)
  803328:	89 d8                	mov    %ebx,%eax
  80332a:	d3 e0                	shl    %cl,%eax
  80332c:	89 c2                	mov    %eax,%edx
  80332e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803332:	d3 e0                	shl    %cl,%eax
  803334:	89 44 24 04          	mov    %eax,0x4(%esp)
  803338:	8b 44 24 08          	mov    0x8(%esp),%eax
  80333c:	89 f1                	mov    %esi,%ecx
  80333e:	d3 e8                	shr    %cl,%eax
  803340:	09 d0                	or     %edx,%eax
  803342:	d3 eb                	shr    %cl,%ebx
  803344:	89 da                	mov    %ebx,%edx
  803346:	f7 f7                	div    %edi
  803348:	89 d3                	mov    %edx,%ebx
  80334a:	f7 24 24             	mull   (%esp)
  80334d:	89 c6                	mov    %eax,%esi
  80334f:	89 d1                	mov    %edx,%ecx
  803351:	39 d3                	cmp    %edx,%ebx
  803353:	0f 82 87 00 00 00    	jb     8033e0 <__umoddi3+0x134>
  803359:	0f 84 91 00 00 00    	je     8033f0 <__umoddi3+0x144>
  80335f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803363:	29 f2                	sub    %esi,%edx
  803365:	19 cb                	sbb    %ecx,%ebx
  803367:	89 d8                	mov    %ebx,%eax
  803369:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80336d:	d3 e0                	shl    %cl,%eax
  80336f:	89 e9                	mov    %ebp,%ecx
  803371:	d3 ea                	shr    %cl,%edx
  803373:	09 d0                	or     %edx,%eax
  803375:	89 e9                	mov    %ebp,%ecx
  803377:	d3 eb                	shr    %cl,%ebx
  803379:	89 da                	mov    %ebx,%edx
  80337b:	83 c4 1c             	add    $0x1c,%esp
  80337e:	5b                   	pop    %ebx
  80337f:	5e                   	pop    %esi
  803380:	5f                   	pop    %edi
  803381:	5d                   	pop    %ebp
  803382:	c3                   	ret    
  803383:	90                   	nop
  803384:	89 fd                	mov    %edi,%ebp
  803386:	85 ff                	test   %edi,%edi
  803388:	75 0b                	jne    803395 <__umoddi3+0xe9>
  80338a:	b8 01 00 00 00       	mov    $0x1,%eax
  80338f:	31 d2                	xor    %edx,%edx
  803391:	f7 f7                	div    %edi
  803393:	89 c5                	mov    %eax,%ebp
  803395:	89 f0                	mov    %esi,%eax
  803397:	31 d2                	xor    %edx,%edx
  803399:	f7 f5                	div    %ebp
  80339b:	89 c8                	mov    %ecx,%eax
  80339d:	f7 f5                	div    %ebp
  80339f:	89 d0                	mov    %edx,%eax
  8033a1:	e9 44 ff ff ff       	jmp    8032ea <__umoddi3+0x3e>
  8033a6:	66 90                	xchg   %ax,%ax
  8033a8:	89 c8                	mov    %ecx,%eax
  8033aa:	89 f2                	mov    %esi,%edx
  8033ac:	83 c4 1c             	add    $0x1c,%esp
  8033af:	5b                   	pop    %ebx
  8033b0:	5e                   	pop    %esi
  8033b1:	5f                   	pop    %edi
  8033b2:	5d                   	pop    %ebp
  8033b3:	c3                   	ret    
  8033b4:	3b 04 24             	cmp    (%esp),%eax
  8033b7:	72 06                	jb     8033bf <__umoddi3+0x113>
  8033b9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8033bd:	77 0f                	ja     8033ce <__umoddi3+0x122>
  8033bf:	89 f2                	mov    %esi,%edx
  8033c1:	29 f9                	sub    %edi,%ecx
  8033c3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8033c7:	89 14 24             	mov    %edx,(%esp)
  8033ca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8033ce:	8b 44 24 04          	mov    0x4(%esp),%eax
  8033d2:	8b 14 24             	mov    (%esp),%edx
  8033d5:	83 c4 1c             	add    $0x1c,%esp
  8033d8:	5b                   	pop    %ebx
  8033d9:	5e                   	pop    %esi
  8033da:	5f                   	pop    %edi
  8033db:	5d                   	pop    %ebp
  8033dc:	c3                   	ret    
  8033dd:	8d 76 00             	lea    0x0(%esi),%esi
  8033e0:	2b 04 24             	sub    (%esp),%eax
  8033e3:	19 fa                	sbb    %edi,%edx
  8033e5:	89 d1                	mov    %edx,%ecx
  8033e7:	89 c6                	mov    %eax,%esi
  8033e9:	e9 71 ff ff ff       	jmp    80335f <__umoddi3+0xb3>
  8033ee:	66 90                	xchg   %ax,%ax
  8033f0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8033f4:	72 ea                	jb     8033e0 <__umoddi3+0x134>
  8033f6:	89 d9                	mov    %ebx,%ecx
  8033f8:	e9 62 ff ff ff       	jmp    80335f <__umoddi3+0xb3>
