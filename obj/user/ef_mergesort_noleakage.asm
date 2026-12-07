
obj/user/ef_mergesort_noleakage:     file format elf32-i386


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
  800031:	e8 35 07 00 00       	call   80076b <libmain>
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
	char Line[255] ;
	char Chose ;
	do
	{
		//2012: lock the interrupt
		sys_lock_cons();
  800041:	e8 4c 23 00 00       	call   802392 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 40 32 80 00       	push   $0x803240
  80004e:	e8 62 0c 00 00       	call   800cb5 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 42 32 80 00       	push   $0x803242
  80005e:	e8 52 0c 00 00       	call   800cb5 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 58 32 80 00       	push   $0x803258
  80006e:	e8 42 0c 00 00       	call   800cb5 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 42 32 80 00       	push   $0x803242
  80007e:	e8 32 0c 00 00       	call   800cb5 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 40 32 80 00       	push   $0x803240
  80008e:	e8 22 0c 00 00       	call   800cb5 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		cprintf("Enter the number of elements: ");
  800096:	83 ec 0c             	sub    $0xc,%esp
  800099:	68 70 32 80 00       	push   $0x803270
  80009e:	e8 12 0c 00 00       	call   800cb5 <cprintf>
  8000a3:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 2000 ;
  8000a6:	c7 45 f0 d0 07 00 00 	movl   $0x7d0,-0x10(%ebp)
		cprintf("%d\n", NumOfElements) ;
  8000ad:	83 ec 08             	sub    $0x8,%esp
  8000b0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000b3:	68 8f 32 80 00       	push   $0x80328f
  8000b8:	e8 f8 0b 00 00       	call   800cb5 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000c3:	c1 e0 02             	shl    $0x2,%eax
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	50                   	push   %eax
  8000ca:	e8 6f 1c 00 00       	call   801d3e <malloc>
  8000cf:	83 c4 10             	add    $0x10,%esp
  8000d2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000d5:	83 ec 0c             	sub    $0xc,%esp
  8000d8:	68 94 32 80 00       	push   $0x803294
  8000dd:	e8 d3 0b 00 00       	call   800cb5 <cprintf>
  8000e2:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	68 b6 32 80 00       	push   $0x8032b6
  8000ed:	e8 c3 0b 00 00       	call   800cb5 <cprintf>
  8000f2:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000f5:	83 ec 0c             	sub    $0xc,%esp
  8000f8:	68 c4 32 80 00       	push   $0x8032c4
  8000fd:	e8 b3 0b 00 00       	call   800cb5 <cprintf>
  800102:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 d3 32 80 00       	push   $0x8032d3
  80010d:	e8 a3 0b 00 00       	call   800cb5 <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	68 e3 32 80 00       	push   $0x8032e3
  80011d:	e8 93 0b 00 00       	call   800cb5 <cprintf>
  800122:	83 c4 10             	add    $0x10,%esp
			//Chose = getchar() ;
			Chose = 'a';
  800125:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
			cputchar(Chose);
  800129:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80012d:	83 ec 0c             	sub    $0xc,%esp
  800130:	50                   	push   %eax
  800131:	e8 f3 05 00 00       	call   800729 <cputchar>
  800136:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800139:	83 ec 0c             	sub    $0xc,%esp
  80013c:	6a 0a                	push   $0xa
  80013e:	e8 e6 05 00 00       	call   800729 <cputchar>
  800143:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800146:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80014a:	74 0c                	je     800158 <_main+0x120>
  80014c:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800150:	74 06                	je     800158 <_main+0x120>
  800152:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800156:	75 bd                	jne    800115 <_main+0xdd>

		//2012: lock the interrupt
		sys_unlock_cons();
  800158:	e8 4f 22 00 00       	call   8023ac <sys_unlock_cons>

		int  i ;
		switch (Chose)
  80015d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800161:	83 f8 62             	cmp    $0x62,%eax
  800164:	74 1d                	je     800183 <_main+0x14b>
  800166:	83 f8 63             	cmp    $0x63,%eax
  800169:	74 2b                	je     800196 <_main+0x15e>
  80016b:	83 f8 61             	cmp    $0x61,%eax
  80016e:	75 39                	jne    8001a9 <_main+0x171>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800170:	83 ec 08             	sub    $0x8,%esp
  800173:	ff 75 f0             	pushl  -0x10(%ebp)
  800176:	ff 75 ec             	pushl  -0x14(%ebp)
  800179:	e8 f5 01 00 00       	call   800373 <InitializeAscending>
  80017e:	83 c4 10             	add    $0x10,%esp
			break ;
  800181:	eb 37                	jmp    8001ba <_main+0x182>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800183:	83 ec 08             	sub    $0x8,%esp
  800186:	ff 75 f0             	pushl  -0x10(%ebp)
  800189:	ff 75 ec             	pushl  -0x14(%ebp)
  80018c:	e8 13 02 00 00       	call   8003a4 <InitializeIdentical>
  800191:	83 c4 10             	add    $0x10,%esp
			break ;
  800194:	eb 24                	jmp    8001ba <_main+0x182>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800196:	83 ec 08             	sub    $0x8,%esp
  800199:	ff 75 f0             	pushl  -0x10(%ebp)
  80019c:	ff 75 ec             	pushl  -0x14(%ebp)
  80019f:	e8 35 02 00 00       	call   8003d9 <InitializeSemiRandom>
  8001a4:	83 c4 10             	add    $0x10,%esp
			break ;
  8001a7:	eb 11                	jmp    8001ba <_main+0x182>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001a9:	83 ec 08             	sub    $0x8,%esp
  8001ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8001af:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b2:	e8 22 02 00 00       	call   8003d9 <InitializeSemiRandom>
  8001b7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001ba:	83 ec 04             	sub    $0x4,%esp
  8001bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8001c0:	6a 01                	push   $0x1
  8001c2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001c5:	e8 ee 02 00 00       	call   8004b8 <MSort>
  8001ca:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001cd:	e8 c0 21 00 00       	call   802392 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001d2:	83 ec 0c             	sub    $0xc,%esp
  8001d5:	68 ec 32 80 00       	push   $0x8032ec
  8001da:	e8 d6 0a 00 00       	call   800cb5 <cprintf>
  8001df:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001e2:	e8 c5 21 00 00       	call   8023ac <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001e7:	83 ec 08             	sub    $0x8,%esp
  8001ea:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ed:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f0:	e8 d4 00 00 00       	call   8002c9 <CheckSorted>
  8001f5:	83 c4 10             	add    $0x10,%esp
  8001f8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001fb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ff:	75 14                	jne    800215 <_main+0x1dd>
  800201:	83 ec 04             	sub    $0x4,%esp
  800204:	68 20 33 80 00       	push   $0x803320
  800209:	6a 4e                	push   $0x4e
  80020b:	68 42 33 80 00       	push   $0x803342
  800210:	e8 d2 07 00 00       	call   8009e7 <_panic>
		else
		{
			sys_lock_cons();
  800215:	e8 78 21 00 00       	call   802392 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 60 33 80 00       	push   $0x803360
  800222:	e8 8e 0a 00 00       	call   800cb5 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 94 33 80 00       	push   $0x803394
  800232:	e8 7e 0a 00 00       	call   800cb5 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80023a:	83 ec 0c             	sub    $0xc,%esp
  80023d:	68 c8 33 80 00       	push   $0x8033c8
  800242:	e8 6e 0a 00 00       	call   800cb5 <cprintf>
  800247:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80024a:	e8 5d 21 00 00       	call   8023ac <sys_unlock_cons>
		}

		free(Elements) ;
  80024f:	83 ec 0c             	sub    $0xc,%esp
  800252:	ff 75 ec             	pushl  -0x14(%ebp)
  800255:	e8 6c 1d 00 00       	call   801fc6 <free>
  80025a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80025d:	e8 30 21 00 00       	call   802392 <sys_lock_cons>
			Chose = 0 ;
  800262:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800266:	eb 3e                	jmp    8002a6 <_main+0x26e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800268:	83 ec 0c             	sub    $0xc,%esp
  80026b:	68 fa 33 80 00       	push   $0x8033fa
  800270:	e8 40 0a 00 00       	call   800cb5 <cprintf>
  800275:	83 c4 10             	add    $0x10,%esp
				Chose = 'n' ;
  800278:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80027c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800280:	83 ec 0c             	sub    $0xc,%esp
  800283:	50                   	push   %eax
  800284:	e8 a0 04 00 00       	call   800729 <cputchar>
  800289:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028c:	83 ec 0c             	sub    $0xc,%esp
  80028f:	6a 0a                	push   $0xa
  800291:	e8 93 04 00 00       	call   800729 <cputchar>
  800296:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800299:	83 ec 0c             	sub    $0xc,%esp
  80029c:	6a 0a                	push   $0xa
  80029e:	e8 86 04 00 00       	call   800729 <cputchar>
  8002a3:	83 c4 10             	add    $0x10,%esp

		free(Elements) ;

		sys_lock_cons();
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a6:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002aa:	74 06                	je     8002b2 <_main+0x27a>
  8002ac:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002b0:	75 b6                	jne    800268 <_main+0x230>
				Chose = 'n' ;
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		sys_unlock_cons();
  8002b2:	e8 f5 20 00 00       	call   8023ac <sys_unlock_cons>

	} while (Chose == 'y');
  8002b7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002bb:	0f 84 80 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002c1:	e8 4c 24 00 00       	call   802712 <inctst>

}
  8002c6:	90                   	nop
  8002c7:	c9                   	leave  
  8002c8:	c3                   	ret    

008002c9 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002c9:	55                   	push   %ebp
  8002ca:	89 e5                	mov    %esp,%ebp
  8002cc:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002cf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002d6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002dd:	eb 33                	jmp    800312 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002e2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ec:	01 d0                	add    %edx,%eax
  8002ee:	8b 10                	mov    (%eax),%edx
  8002f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002f3:	40                   	inc    %eax
  8002f4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002fe:	01 c8                	add    %ecx,%eax
  800300:	8b 00                	mov    (%eax),%eax
  800302:	39 c2                	cmp    %eax,%edx
  800304:	7e 09                	jle    80030f <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800306:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  80030d:	eb 0c                	jmp    80031b <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030f:	ff 45 f8             	incl   -0x8(%ebp)
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	48                   	dec    %eax
  800316:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800319:	7f c4                	jg     8002df <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  80031b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80031e:	c9                   	leave  
  80031f:	c3                   	ret    

00800320 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800320:	55                   	push   %ebp
  800321:	89 e5                	mov    %esp,%ebp
  800323:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 d0                	add    %edx,%eax
  800335:	8b 00                	mov    (%eax),%eax
  800337:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80033a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80033d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800344:	8b 45 08             	mov    0x8(%ebp),%eax
  800347:	01 c2                	add    %eax,%edx
  800349:	8b 45 10             	mov    0x10(%ebp),%eax
  80034c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800353:	8b 45 08             	mov    0x8(%ebp),%eax
  800356:	01 c8                	add    %ecx,%eax
  800358:	8b 00                	mov    (%eax),%eax
  80035a:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80035c:	8b 45 10             	mov    0x10(%ebp),%eax
  80035f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800366:	8b 45 08             	mov    0x8(%ebp),%eax
  800369:	01 c2                	add    %eax,%edx
  80036b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80036e:	89 02                	mov    %eax,(%edx)
}
  800370:	90                   	nop
  800371:	c9                   	leave  
  800372:	c3                   	ret    

00800373 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800373:	55                   	push   %ebp
  800374:	89 e5                	mov    %esp,%ebp
  800376:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800379:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800380:	eb 17                	jmp    800399 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800382:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800385:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80038c:	8b 45 08             	mov    0x8(%ebp),%eax
  80038f:	01 c2                	add    %eax,%edx
  800391:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800394:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800396:	ff 45 fc             	incl   -0x4(%ebp)
  800399:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80039c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80039f:	7c e1                	jl     800382 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8003a1:	90                   	nop
  8003a2:	c9                   	leave  
  8003a3:	c3                   	ret    

008003a4 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  8003a4:	55                   	push   %ebp
  8003a5:	89 e5                	mov    %esp,%ebp
  8003a7:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003aa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003b1:	eb 1b                	jmp    8003ce <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c0:	01 c2                	add    %eax,%edx
  8003c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c5:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003c8:	48                   	dec    %eax
  8003c9:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003cb:	ff 45 fc             	incl   -0x4(%ebp)
  8003ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003d4:	7c dd                	jl     8003b3 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003d6:	90                   	nop
  8003d7:	c9                   	leave  
  8003d8:	c3                   	ret    

008003d9 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003df:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003e2:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003e7:	f7 e9                	imul   %ecx
  8003e9:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ec:	89 d0                	mov    %edx,%eax
  8003ee:	29 c8                	sub    %ecx,%eax
  8003f0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003f3:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003f7:	75 07                	jne    800400 <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003f9:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800400:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800407:	eb 1e                	jmp    800427 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800413:	8b 45 08             	mov    0x8(%ebp),%eax
  800416:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800419:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80041c:	99                   	cltd   
  80041d:	f7 7d f8             	idivl  -0x8(%ebp)
  800420:	89 d0                	mov    %edx,%eax
  800422:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800424:	ff 45 fc             	incl   -0x4(%ebp)
  800427:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80042a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80042d:	7c da                	jl     800409 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80042f:	90                   	nop
  800430:	c9                   	leave  
  800431:	c3                   	ret    

00800432 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800432:	55                   	push   %ebp
  800433:	89 e5                	mov    %esp,%ebp
  800435:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800438:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80043f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800446:	eb 42                	jmp    80048a <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800448:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044b:	99                   	cltd   
  80044c:	f7 7d f0             	idivl  -0x10(%ebp)
  80044f:	89 d0                	mov    %edx,%eax
  800451:	85 c0                	test   %eax,%eax
  800453:	75 10                	jne    800465 <PrintElements+0x33>
			cprintf("\n");
  800455:	83 ec 0c             	sub    $0xc,%esp
  800458:	68 40 32 80 00       	push   $0x803240
  80045d:	e8 53 08 00 00       	call   800cb5 <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800465:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800468:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80046f:	8b 45 08             	mov    0x8(%ebp),%eax
  800472:	01 d0                	add    %edx,%eax
  800474:	8b 00                	mov    (%eax),%eax
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	50                   	push   %eax
  80047a:	68 18 34 80 00       	push   $0x803418
  80047f:	e8 31 08 00 00       	call   800cb5 <cprintf>
  800484:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800487:	ff 45 f4             	incl   -0xc(%ebp)
  80048a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80048d:	48                   	dec    %eax
  80048e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800491:	7f b5                	jg     800448 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800493:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800496:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80049d:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a0:	01 d0                	add    %edx,%eax
  8004a2:	8b 00                	mov    (%eax),%eax
  8004a4:	83 ec 08             	sub    $0x8,%esp
  8004a7:	50                   	push   %eax
  8004a8:	68 8f 32 80 00       	push   $0x80328f
  8004ad:	e8 03 08 00 00       	call   800cb5 <cprintf>
  8004b2:	83 c4 10             	add    $0x10,%esp

}
  8004b5:	90                   	nop
  8004b6:	c9                   	leave  
  8004b7:	c3                   	ret    

008004b8 <MSort>:


void MSort(int* A, int p, int r)
{
  8004b8:	55                   	push   %ebp
  8004b9:	89 e5                	mov    %esp,%ebp
  8004bb:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004c4:	7d 54                	jge    80051a <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004c9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	89 c2                	mov    %eax,%edx
  8004d0:	c1 ea 1f             	shr    $0x1f,%edx
  8004d3:	01 d0                	add    %edx,%eax
  8004d5:	d1 f8                	sar    %eax
  8004d7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004da:	83 ec 04             	sub    $0x4,%esp
  8004dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e0:	ff 75 0c             	pushl  0xc(%ebp)
  8004e3:	ff 75 08             	pushl  0x8(%ebp)
  8004e6:	e8 cd ff ff ff       	call   8004b8 <MSort>
  8004eb:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004f1:	40                   	inc    %eax
  8004f2:	83 ec 04             	sub    $0x4,%esp
  8004f5:	ff 75 10             	pushl  0x10(%ebp)
  8004f8:	50                   	push   %eax
  8004f9:	ff 75 08             	pushl  0x8(%ebp)
  8004fc:	e8 b7 ff ff ff       	call   8004b8 <MSort>
  800501:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  800504:	ff 75 10             	pushl  0x10(%ebp)
  800507:	ff 75 f4             	pushl  -0xc(%ebp)
  80050a:	ff 75 0c             	pushl  0xc(%ebp)
  80050d:	ff 75 08             	pushl  0x8(%ebp)
  800510:	e8 08 00 00 00       	call   80051d <Merge>
  800515:	83 c4 10             	add    $0x10,%esp
  800518:	eb 01                	jmp    80051b <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80051a:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  80051b:	c9                   	leave  
  80051c:	c3                   	ret    

0080051d <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80051d:	55                   	push   %ebp
  80051e:	89 e5                	mov    %esp,%ebp
  800520:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800523:	8b 45 10             	mov    0x10(%ebp),%eax
  800526:	2b 45 0c             	sub    0xc(%ebp),%eax
  800529:	40                   	inc    %eax
  80052a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80052d:	8b 45 14             	mov    0x14(%ebp),%eax
  800530:	2b 45 10             	sub    0x10(%ebp),%eax
  800533:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800536:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80053d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800544:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800547:	c1 e0 02             	shl    $0x2,%eax
  80054a:	83 ec 0c             	sub    $0xc,%esp
  80054d:	50                   	push   %eax
  80054e:	e8 eb 17 00 00       	call   801d3e <malloc>
  800553:	83 c4 10             	add    $0x10,%esp
  800556:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800559:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80055c:	c1 e0 02             	shl    $0x2,%eax
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	50                   	push   %eax
  800563:	e8 d6 17 00 00       	call   801d3e <malloc>
  800568:	83 c4 10             	add    $0x10,%esp
  80056b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80056e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800575:	eb 2f                	jmp    8005a6 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800577:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800581:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800584:	01 c2                	add    %eax,%edx
  800586:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800589:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80058c:	01 c8                	add    %ecx,%eax
  80058e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800593:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80059a:	8b 45 08             	mov    0x8(%ebp),%eax
  80059d:	01 c8                	add    %ecx,%eax
  80059f:	8b 00                	mov    (%eax),%eax
  8005a1:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005a3:	ff 45 ec             	incl   -0x14(%ebp)
  8005a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005a9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005ac:	7c c9                	jl     800577 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ae:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005b5:	eb 2a                	jmp    8005e1 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005b7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005c4:	01 c2                	add    %eax,%edx
  8005c6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005cc:	01 c8                	add    %ecx,%eax
  8005ce:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d8:	01 c8                	add    %ecx,%eax
  8005da:	8b 00                	mov    (%eax),%eax
  8005dc:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005de:	ff 45 e8             	incl   -0x18(%ebp)
  8005e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005e4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005e7:	7c ce                	jl     8005b7 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005ef:	e9 0a 01 00 00       	jmp    8006fe <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005f7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005fa:	0f 8d 95 00 00 00    	jge    800695 <Merge+0x178>
  800600:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800603:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  800606:	0f 8d 89 00 00 00    	jge    800695 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80060c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80060f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800616:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800619:	01 d0                	add    %edx,%eax
  80061b:	8b 10                	mov    (%eax),%edx
  80061d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800620:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800627:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80062a:	01 c8                	add    %ecx,%eax
  80062c:	8b 00                	mov    (%eax),%eax
  80062e:	39 c2                	cmp    %eax,%edx
  800630:	7d 33                	jge    800665 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800632:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800635:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80063a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800641:	8b 45 08             	mov    0x8(%ebp),%eax
  800644:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800647:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80064a:	8d 50 01             	lea    0x1(%eax),%edx
  80064d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800650:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800657:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80065a:	01 d0                	add    %edx,%eax
  80065c:	8b 00                	mov    (%eax),%eax
  80065e:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800660:	e9 96 00 00 00       	jmp    8006fb <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800665:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800668:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80066d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800674:	8b 45 08             	mov    0x8(%ebp),%eax
  800677:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80067a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067d:	8d 50 01             	lea    0x1(%eax),%edx
  800680:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800683:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80068d:	01 d0                	add    %edx,%eax
  80068f:	8b 00                	mov    (%eax),%eax
  800691:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800693:	eb 66                	jmp    8006fb <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800695:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800698:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80069b:	7d 30                	jge    8006cd <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80069d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006a0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006a5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8006af:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006b5:	8d 50 01             	lea    0x1(%eax),%edx
  8006b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006bb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006c5:	01 d0                	add    %edx,%eax
  8006c7:	8b 00                	mov    (%eax),%eax
  8006c9:	89 01                	mov    %eax,(%ecx)
  8006cb:	eb 2e                	jmp    8006fb <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006cd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006d0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006d5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006df:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006e5:	8d 50 01             	lea    0x1(%eax),%edx
  8006e8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006f5:	01 d0                	add    %edx,%eax
  8006f7:	8b 00                	mov    (%eax),%eax
  8006f9:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006fb:	ff 45 e4             	incl   -0x1c(%ebp)
  8006fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800701:	3b 45 14             	cmp    0x14(%ebp),%eax
  800704:	0f 8e ea fe ff ff    	jle    8005f4 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  80070a:	83 ec 0c             	sub    $0xc,%esp
  80070d:	ff 75 d8             	pushl  -0x28(%ebp)
  800710:	e8 b1 18 00 00       	call   801fc6 <free>
  800715:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800718:	83 ec 0c             	sub    $0xc,%esp
  80071b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80071e:	e8 a3 18 00 00       	call   801fc6 <free>
  800723:	83 c4 10             	add    $0x10,%esp

}
  800726:	90                   	nop
  800727:	c9                   	leave  
  800728:	c3                   	ret    

00800729 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800729:	55                   	push   %ebp
  80072a:	89 e5                	mov    %esp,%ebp
  80072c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80072f:	8b 45 08             	mov    0x8(%ebp),%eax
  800732:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800735:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800739:	83 ec 0c             	sub    $0xc,%esp
  80073c:	50                   	push   %eax
  80073d:	e8 98 1d 00 00       	call   8024da <sys_cputc>
  800742:	83 c4 10             	add    $0x10,%esp
}
  800745:	90                   	nop
  800746:	c9                   	leave  
  800747:	c3                   	ret    

00800748 <getchar>:


int
getchar(void)
{
  800748:	55                   	push   %ebp
  800749:	89 e5                	mov    %esp,%ebp
  80074b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80074e:	e8 26 1c 00 00       	call   802379 <sys_cgetc>
  800753:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800756:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80075a:	74 f2                	je     80074e <getchar+0x6>
	return c;
  80075c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80075f:	c9                   	leave  
  800760:	c3                   	ret    

00800761 <iscons>:

int iscons(int fdnum)
{
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800764:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800769:	5d                   	pop    %ebp
  80076a:	c3                   	ret    

0080076b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80076b:	55                   	push   %ebp
  80076c:	89 e5                	mov    %esp,%ebp
  80076e:	57                   	push   %edi
  80076f:	56                   	push   %esi
  800770:	53                   	push   %ebx
  800771:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800777:	e8 8e 1e 00 00       	call   80260a <sys_getenvindex>
  80077c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80077f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800782:	89 d0                	mov    %edx,%eax
  800784:	c1 e0 03             	shl    $0x3,%eax
  800787:	01 d0                	add    %edx,%eax
  800789:	c1 e0 06             	shl    $0x6,%eax
  80078c:	01 d0                	add    %edx,%eax
  80078e:	c1 e0 03             	shl    $0x3,%eax
  800791:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800796:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80079b:	a1 24 40 80 00       	mov    0x804024,%eax
  8007a0:	8a 40 10             	mov    0x10(%eax),%al
  8007a3:	84 c0                	test   %al,%al
  8007a5:	74 0d                	je     8007b4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007a7:	a1 24 40 80 00       	mov    0x804024,%eax
  8007ac:	83 c0 10             	add    $0x10,%eax
  8007af:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007b4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007b8:	7e 0a                	jle    8007c4 <libmain+0x59>
		binaryname = argv[0];
  8007ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007bd:	8b 00                	mov    (%eax),%eax
  8007bf:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8007c4:	83 ec 08             	sub    $0x8,%esp
  8007c7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ca:	ff 75 08             	pushl  0x8(%ebp)
  8007cd:	e8 66 f8 ff ff       	call   800038 <_main>
  8007d2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007d5:	a1 00 40 80 00       	mov    0x804000,%eax
  8007da:	85 c0                	test   %eax,%eax
  8007dc:	0f 84 d3 01 00 00    	je     8009b5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007e2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e8:	bb 9b 35 80 00       	mov    $0x80359b,%ebx
  8007ed:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007f2:	89 c7                	mov    %eax,%edi
  8007f4:	89 de                	mov    %ebx,%esi
  8007f6:	89 d1                	mov    %edx,%ecx
  8007f8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007fa:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800800:	b9 56 00 00 00       	mov    $0x56,%ecx
  800805:	b0 00                	mov    $0x0,%al
  800807:	89 d7                	mov    %edx,%edi
  800809:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80080b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800812:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800815:	83 ec 08             	sub    $0x8,%esp
  800818:	50                   	push   %eax
  800819:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80081f:	50                   	push   %eax
  800820:	e8 e5 1f 00 00       	call   80280a <sys_utilities>
  800825:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800828:	e8 65 1b 00 00       	call   802392 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80082d:	83 ec 0c             	sub    $0xc,%esp
  800830:	68 38 34 80 00       	push   $0x803438
  800835:	e8 7b 04 00 00       	call   800cb5 <cprintf>
  80083a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80083d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800840:	85 c0                	test   %eax,%eax
  800842:	74 58                	je     80089c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800844:	e8 df 1f 00 00       	call   802828 <sys_get_optimal_num_faults>
  800849:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80084c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800852:	bb ff 35 80 00       	mov    $0x8035ff,%ebx
  800857:	ba 11 00 00 00       	mov    $0x11,%edx
  80085c:	89 c7                	mov    %eax,%edi
  80085e:	89 de                	mov    %ebx,%esi
  800860:	89 d1                	mov    %edx,%ecx
  800862:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800864:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800867:	b9 53 00 00 00       	mov    $0x53,%ecx
  80086c:	b0 00                	mov    $0x0,%al
  80086e:	89 d7                	mov    %edx,%edi
  800870:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800872:	83 ec 08             	sub    $0x8,%esp
  800875:	ff 75 dc             	pushl  -0x24(%ebp)
  800878:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80087e:	50                   	push   %eax
  80087f:	e8 86 1f 00 00       	call   80280a <sys_utilities>
  800884:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800887:	83 ec 08             	sub    $0x8,%esp
  80088a:	ff 75 dc             	pushl  -0x24(%ebp)
  80088d:	68 60 34 80 00       	push   $0x803460
  800892:	e8 1e 04 00 00       	call   800cb5 <cprintf>
  800897:	83 c4 10             	add    $0x10,%esp
  80089a:	eb 59                	jmp    8008f5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80089c:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a1:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8008a7:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ac:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008b2:	83 ec 04             	sub    $0x4,%esp
  8008b5:	52                   	push   %edx
  8008b6:	50                   	push   %eax
  8008b7:	68 84 34 80 00       	push   $0x803484
  8008bc:	e8 f4 03 00 00       	call   800cb5 <cprintf>
  8008c1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008c4:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c9:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008cf:	a1 24 40 80 00       	mov    0x804024,%eax
  8008d4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008da:	a1 24 40 80 00       	mov    0x804024,%eax
  8008df:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008e5:	51                   	push   %ecx
  8008e6:	52                   	push   %edx
  8008e7:	50                   	push   %eax
  8008e8:	68 b0 34 80 00       	push   $0x8034b0
  8008ed:	e8 c3 03 00 00       	call   800cb5 <cprintf>
  8008f2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008f5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008fa:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800900:	83 ec 08             	sub    $0x8,%esp
  800903:	50                   	push   %eax
  800904:	68 0d 35 80 00       	push   $0x80350d
  800909:	e8 a7 03 00 00       	call   800cb5 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800911:	83 ec 0c             	sub    $0xc,%esp
  800914:	68 26 35 80 00       	push   $0x803526
  800919:	e8 97 03 00 00       	call   800cb5 <cprintf>
  80091e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800921:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800928:	eb 28                	jmp    800952 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80092a:	a1 24 40 80 00       	mov    0x804024,%eax
  80092f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800932:	81 c2 74 04 00 00    	add    $0x474,%edx
  800938:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80093b:	83 ec 04             	sub    $0x4,%esp
  80093e:	50                   	push   %eax
  80093f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800942:	68 42 35 80 00       	push   $0x803542
  800947:	e8 69 03 00 00       	call   800cb5 <cprintf>
  80094c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80094f:	ff 45 e4             	incl   -0x1c(%ebp)
  800952:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800956:	7e d2                	jle    80092a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800958:	83 ec 0c             	sub    $0xc,%esp
  80095b:	68 51 35 80 00       	push   $0x803551
  800960:	e8 50 03 00 00       	call   800cb5 <cprintf>
  800965:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800968:	a1 24 40 80 00       	mov    0x804024,%eax
  80096d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800973:	83 ec 08             	sub    $0x8,%esp
  800976:	50                   	push   %eax
  800977:	68 58 35 80 00       	push   $0x803558
  80097c:	e8 34 03 00 00       	call   800cb5 <cprintf>
  800981:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800984:	a1 24 40 80 00       	mov    0x804024,%eax
  800989:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80098f:	83 ec 08             	sub    $0x8,%esp
  800992:	50                   	push   %eax
  800993:	68 78 35 80 00       	push   $0x803578
  800998:	e8 18 03 00 00       	call   800cb5 <cprintf>
  80099d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009a0:	83 ec 0c             	sub    $0xc,%esp
  8009a3:	68 38 34 80 00       	push   $0x803438
  8009a8:	e8 08 03 00 00       	call   800cb5 <cprintf>
  8009ad:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009b0:	e8 f7 19 00 00       	call   8023ac <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009b5:	e8 1f 00 00 00       	call   8009d9 <exit>
}
  8009ba:	90                   	nop
  8009bb:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009be:	5b                   	pop    %ebx
  8009bf:	5e                   	pop    %esi
  8009c0:	5f                   	pop    %edi
  8009c1:	5d                   	pop    %ebp
  8009c2:	c3                   	ret    

008009c3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009c3:	55                   	push   %ebp
  8009c4:	89 e5                	mov    %esp,%ebp
  8009c6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009c9:	83 ec 0c             	sub    $0xc,%esp
  8009cc:	6a 00                	push   $0x0
  8009ce:	e8 03 1c 00 00       	call   8025d6 <sys_destroy_env>
  8009d3:	83 c4 10             	add    $0x10,%esp
}
  8009d6:	90                   	nop
  8009d7:	c9                   	leave  
  8009d8:	c3                   	ret    

008009d9 <exit>:

void
exit(void)
{
  8009d9:	55                   	push   %ebp
  8009da:	89 e5                	mov    %esp,%ebp
  8009dc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009df:	e8 58 1c 00 00       	call   80263c <sys_exit_env>
}
  8009e4:	90                   	nop
  8009e5:	c9                   	leave  
  8009e6:	c3                   	ret    

008009e7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009e7:	55                   	push   %ebp
  8009e8:	89 e5                	mov    %esp,%ebp
  8009ea:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009ed:	8d 45 10             	lea    0x10(%ebp),%eax
  8009f0:	83 c0 04             	add    $0x4,%eax
  8009f3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009f6:	a1 28 41 80 00       	mov    0x804128,%eax
  8009fb:	85 c0                	test   %eax,%eax
  8009fd:	74 16                	je     800a15 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009ff:	a1 28 41 80 00       	mov    0x804128,%eax
  800a04:	83 ec 08             	sub    $0x8,%esp
  800a07:	50                   	push   %eax
  800a08:	68 64 36 80 00       	push   $0x803664
  800a0d:	e8 a3 02 00 00       	call   800cb5 <cprintf>
  800a12:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a15:	a1 04 40 80 00       	mov    0x804004,%eax
  800a1a:	83 ec 0c             	sub    $0xc,%esp
  800a1d:	ff 75 0c             	pushl  0xc(%ebp)
  800a20:	ff 75 08             	pushl  0x8(%ebp)
  800a23:	50                   	push   %eax
  800a24:	68 6c 36 80 00       	push   $0x80366c
  800a29:	6a 74                	push   $0x74
  800a2b:	e8 b2 02 00 00       	call   800ce2 <cprintf_colored>
  800a30:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a33:	8b 45 10             	mov    0x10(%ebp),%eax
  800a36:	83 ec 08             	sub    $0x8,%esp
  800a39:	ff 75 f4             	pushl  -0xc(%ebp)
  800a3c:	50                   	push   %eax
  800a3d:	e8 04 02 00 00       	call   800c46 <vcprintf>
  800a42:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a45:	83 ec 08             	sub    $0x8,%esp
  800a48:	6a 00                	push   $0x0
  800a4a:	68 94 36 80 00       	push   $0x803694
  800a4f:	e8 f2 01 00 00       	call   800c46 <vcprintf>
  800a54:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a57:	e8 7d ff ff ff       	call   8009d9 <exit>

	// should not return here
	while (1) ;
  800a5c:	eb fe                	jmp    800a5c <_panic+0x75>

00800a5e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a5e:	55                   	push   %ebp
  800a5f:	89 e5                	mov    %esp,%ebp
  800a61:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a64:	a1 24 40 80 00       	mov    0x804024,%eax
  800a69:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a72:	39 c2                	cmp    %eax,%edx
  800a74:	74 14                	je     800a8a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a76:	83 ec 04             	sub    $0x4,%esp
  800a79:	68 98 36 80 00       	push   $0x803698
  800a7e:	6a 26                	push   $0x26
  800a80:	68 e4 36 80 00       	push   $0x8036e4
  800a85:	e8 5d ff ff ff       	call   8009e7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a8a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a91:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a98:	e9 c5 00 00 00       	jmp    800b62 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaa:	01 d0                	add    %edx,%eax
  800aac:	8b 00                	mov    (%eax),%eax
  800aae:	85 c0                	test   %eax,%eax
  800ab0:	75 08                	jne    800aba <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800ab2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ab5:	e9 a5 00 00 00       	jmp    800b5f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800aba:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ac1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ac8:	eb 69                	jmp    800b33 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800aca:	a1 24 40 80 00       	mov    0x804024,%eax
  800acf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ad5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ad8:	89 d0                	mov    %edx,%eax
  800ada:	01 c0                	add    %eax,%eax
  800adc:	01 d0                	add    %edx,%eax
  800ade:	c1 e0 03             	shl    $0x3,%eax
  800ae1:	01 c8                	add    %ecx,%eax
  800ae3:	8a 40 04             	mov    0x4(%eax),%al
  800ae6:	84 c0                	test   %al,%al
  800ae8:	75 46                	jne    800b30 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aea:	a1 24 40 80 00       	mov    0x804024,%eax
  800aef:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800af5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af8:	89 d0                	mov    %edx,%eax
  800afa:	01 c0                	add    %eax,%eax
  800afc:	01 d0                	add    %edx,%eax
  800afe:	c1 e0 03             	shl    $0x3,%eax
  800b01:	01 c8                	add    %ecx,%eax
  800b03:	8b 00                	mov    (%eax),%eax
  800b05:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b08:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b0b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b10:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b12:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b15:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1f:	01 c8                	add    %ecx,%eax
  800b21:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b23:	39 c2                	cmp    %eax,%edx
  800b25:	75 09                	jne    800b30 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b27:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b2e:	eb 15                	jmp    800b45 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b30:	ff 45 e8             	incl   -0x18(%ebp)
  800b33:	a1 24 40 80 00       	mov    0x804024,%eax
  800b38:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b3e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b41:	39 c2                	cmp    %eax,%edx
  800b43:	77 85                	ja     800aca <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b45:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b49:	75 14                	jne    800b5f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b4b:	83 ec 04             	sub    $0x4,%esp
  800b4e:	68 f0 36 80 00       	push   $0x8036f0
  800b53:	6a 3a                	push   $0x3a
  800b55:	68 e4 36 80 00       	push   $0x8036e4
  800b5a:	e8 88 fe ff ff       	call   8009e7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b5f:	ff 45 f0             	incl   -0x10(%ebp)
  800b62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b65:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b68:	0f 8c 2f ff ff ff    	jl     800a9d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b6e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b75:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b7c:	eb 26                	jmp    800ba4 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b7e:	a1 24 40 80 00       	mov    0x804024,%eax
  800b83:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b89:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b8c:	89 d0                	mov    %edx,%eax
  800b8e:	01 c0                	add    %eax,%eax
  800b90:	01 d0                	add    %edx,%eax
  800b92:	c1 e0 03             	shl    $0x3,%eax
  800b95:	01 c8                	add    %ecx,%eax
  800b97:	8a 40 04             	mov    0x4(%eax),%al
  800b9a:	3c 01                	cmp    $0x1,%al
  800b9c:	75 03                	jne    800ba1 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b9e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ba1:	ff 45 e0             	incl   -0x20(%ebp)
  800ba4:	a1 24 40 80 00       	mov    0x804024,%eax
  800ba9:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800baf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bb2:	39 c2                	cmp    %eax,%edx
  800bb4:	77 c8                	ja     800b7e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bb9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bbc:	74 14                	je     800bd2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bbe:	83 ec 04             	sub    $0x4,%esp
  800bc1:	68 44 37 80 00       	push   $0x803744
  800bc6:	6a 44                	push   $0x44
  800bc8:	68 e4 36 80 00       	push   $0x8036e4
  800bcd:	e8 15 fe ff ff       	call   8009e7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bd2:	90                   	nop
  800bd3:	c9                   	leave  
  800bd4:	c3                   	ret    

00800bd5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bd5:	55                   	push   %ebp
  800bd6:	89 e5                	mov    %esp,%ebp
  800bd8:	53                   	push   %ebx
  800bd9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdf:	8b 00                	mov    (%eax),%eax
  800be1:	8d 48 01             	lea    0x1(%eax),%ecx
  800be4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be7:	89 0a                	mov    %ecx,(%edx)
  800be9:	8b 55 08             	mov    0x8(%ebp),%edx
  800bec:	88 d1                	mov    %dl,%cl
  800bee:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bf1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf8:	8b 00                	mov    (%eax),%eax
  800bfa:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bff:	75 30                	jne    800c31 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c01:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c07:	a0 40 40 80 00       	mov    0x804040,%al
  800c0c:	0f b6 c0             	movzbl %al,%eax
  800c0f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c12:	8b 09                	mov    (%ecx),%ecx
  800c14:	89 cb                	mov    %ecx,%ebx
  800c16:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c19:	83 c1 08             	add    $0x8,%ecx
  800c1c:	52                   	push   %edx
  800c1d:	50                   	push   %eax
  800c1e:	53                   	push   %ebx
  800c1f:	51                   	push   %ecx
  800c20:	e8 29 17 00 00       	call   80234e <sys_cputs>
  800c25:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c28:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c31:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c34:	8b 40 04             	mov    0x4(%eax),%eax
  800c37:	8d 50 01             	lea    0x1(%eax),%edx
  800c3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c40:	90                   	nop
  800c41:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c44:	c9                   	leave  
  800c45:	c3                   	ret    

00800c46 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c46:	55                   	push   %ebp
  800c47:	89 e5                	mov    %esp,%ebp
  800c49:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c4f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c56:	00 00 00 
	b.cnt = 0;
  800c59:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c60:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c63:	ff 75 0c             	pushl  0xc(%ebp)
  800c66:	ff 75 08             	pushl  0x8(%ebp)
  800c69:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6f:	50                   	push   %eax
  800c70:	68 d5 0b 80 00       	push   $0x800bd5
  800c75:	e8 5a 02 00 00       	call   800ed4 <vprintfmt>
  800c7a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c7d:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c83:	a0 40 40 80 00       	mov    0x804040,%al
  800c88:	0f b6 c0             	movzbl %al,%eax
  800c8b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c91:	52                   	push   %edx
  800c92:	50                   	push   %eax
  800c93:	51                   	push   %ecx
  800c94:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c9a:	83 c0 08             	add    $0x8,%eax
  800c9d:	50                   	push   %eax
  800c9e:	e8 ab 16 00 00       	call   80234e <sys_cputs>
  800ca3:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800ca6:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800cad:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800cb3:	c9                   	leave  
  800cb4:	c3                   	ret    

00800cb5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cb5:	55                   	push   %ebp
  800cb6:	89 e5                	mov    %esp,%ebp
  800cb8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cbb:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800cc2:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccb:	83 ec 08             	sub    $0x8,%esp
  800cce:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd1:	50                   	push   %eax
  800cd2:	e8 6f ff ff ff       	call   800c46 <vcprintf>
  800cd7:	83 c4 10             	add    $0x10,%esp
  800cda:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ce0:	c9                   	leave  
  800ce1:	c3                   	ret    

00800ce2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ce2:	55                   	push   %ebp
  800ce3:	89 e5                	mov    %esp,%ebp
  800ce5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ce8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cef:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf2:	c1 e0 08             	shl    $0x8,%eax
  800cf5:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800cfa:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfd:	83 c0 04             	add    $0x4,%eax
  800d00:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d03:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d06:	83 ec 08             	sub    $0x8,%esp
  800d09:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0c:	50                   	push   %eax
  800d0d:	e8 34 ff ff ff       	call   800c46 <vcprintf>
  800d12:	83 c4 10             	add    $0x10,%esp
  800d15:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d18:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800d1f:	07 00 00 

	return cnt;
  800d22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d25:	c9                   	leave  
  800d26:	c3                   	ret    

00800d27 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d27:	55                   	push   %ebp
  800d28:	89 e5                	mov    %esp,%ebp
  800d2a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d2d:	e8 60 16 00 00       	call   802392 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d32:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d35:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	83 ec 08             	sub    $0x8,%esp
  800d3e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d41:	50                   	push   %eax
  800d42:	e8 ff fe ff ff       	call   800c46 <vcprintf>
  800d47:	83 c4 10             	add    $0x10,%esp
  800d4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d4d:	e8 5a 16 00 00       	call   8023ac <sys_unlock_cons>
	return cnt;
  800d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d55:	c9                   	leave  
  800d56:	c3                   	ret    

00800d57 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d57:	55                   	push   %ebp
  800d58:	89 e5                	mov    %esp,%ebp
  800d5a:	53                   	push   %ebx
  800d5b:	83 ec 14             	sub    $0x14,%esp
  800d5e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d61:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d64:	8b 45 14             	mov    0x14(%ebp),%eax
  800d67:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d6a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d6d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d72:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d75:	77 55                	ja     800dcc <printnum+0x75>
  800d77:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d7a:	72 05                	jb     800d81 <printnum+0x2a>
  800d7c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d7f:	77 4b                	ja     800dcc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d81:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d84:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d87:	8b 45 18             	mov    0x18(%ebp),%eax
  800d8a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8f:	52                   	push   %edx
  800d90:	50                   	push   %eax
  800d91:	ff 75 f4             	pushl  -0xc(%ebp)
  800d94:	ff 75 f0             	pushl  -0x10(%ebp)
  800d97:	e8 28 22 00 00       	call   802fc4 <__udivdi3>
  800d9c:	83 c4 10             	add    $0x10,%esp
  800d9f:	83 ec 04             	sub    $0x4,%esp
  800da2:	ff 75 20             	pushl  0x20(%ebp)
  800da5:	53                   	push   %ebx
  800da6:	ff 75 18             	pushl  0x18(%ebp)
  800da9:	52                   	push   %edx
  800daa:	50                   	push   %eax
  800dab:	ff 75 0c             	pushl  0xc(%ebp)
  800dae:	ff 75 08             	pushl  0x8(%ebp)
  800db1:	e8 a1 ff ff ff       	call   800d57 <printnum>
  800db6:	83 c4 20             	add    $0x20,%esp
  800db9:	eb 1a                	jmp    800dd5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dbb:	83 ec 08             	sub    $0x8,%esp
  800dbe:	ff 75 0c             	pushl  0xc(%ebp)
  800dc1:	ff 75 20             	pushl  0x20(%ebp)
  800dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc7:	ff d0                	call   *%eax
  800dc9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dcc:	ff 4d 1c             	decl   0x1c(%ebp)
  800dcf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dd3:	7f e6                	jg     800dbb <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dd5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dd8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ddd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800de0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800de3:	53                   	push   %ebx
  800de4:	51                   	push   %ecx
  800de5:	52                   	push   %edx
  800de6:	50                   	push   %eax
  800de7:	e8 e8 22 00 00       	call   8030d4 <__umoddi3>
  800dec:	83 c4 10             	add    $0x10,%esp
  800def:	05 b4 39 80 00       	add    $0x8039b4,%eax
  800df4:	8a 00                	mov    (%eax),%al
  800df6:	0f be c0             	movsbl %al,%eax
  800df9:	83 ec 08             	sub    $0x8,%esp
  800dfc:	ff 75 0c             	pushl  0xc(%ebp)
  800dff:	50                   	push   %eax
  800e00:	8b 45 08             	mov    0x8(%ebp),%eax
  800e03:	ff d0                	call   *%eax
  800e05:	83 c4 10             	add    $0x10,%esp
}
  800e08:	90                   	nop
  800e09:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e0c:	c9                   	leave  
  800e0d:	c3                   	ret    

00800e0e <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e0e:	55                   	push   %ebp
  800e0f:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e11:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e15:	7e 1c                	jle    800e33 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	8b 00                	mov    (%eax),%eax
  800e1c:	8d 50 08             	lea    0x8(%eax),%edx
  800e1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e22:	89 10                	mov    %edx,(%eax)
  800e24:	8b 45 08             	mov    0x8(%ebp),%eax
  800e27:	8b 00                	mov    (%eax),%eax
  800e29:	83 e8 08             	sub    $0x8,%eax
  800e2c:	8b 50 04             	mov    0x4(%eax),%edx
  800e2f:	8b 00                	mov    (%eax),%eax
  800e31:	eb 40                	jmp    800e73 <getuint+0x65>
	else if (lflag)
  800e33:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e37:	74 1e                	je     800e57 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	8d 50 04             	lea    0x4(%eax),%edx
  800e41:	8b 45 08             	mov    0x8(%ebp),%eax
  800e44:	89 10                	mov    %edx,(%eax)
  800e46:	8b 45 08             	mov    0x8(%ebp),%eax
  800e49:	8b 00                	mov    (%eax),%eax
  800e4b:	83 e8 04             	sub    $0x4,%eax
  800e4e:	8b 00                	mov    (%eax),%eax
  800e50:	ba 00 00 00 00       	mov    $0x0,%edx
  800e55:	eb 1c                	jmp    800e73 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e57:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5a:	8b 00                	mov    (%eax),%eax
  800e5c:	8d 50 04             	lea    0x4(%eax),%edx
  800e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e62:	89 10                	mov    %edx,(%eax)
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	83 e8 04             	sub    $0x4,%eax
  800e6c:	8b 00                	mov    (%eax),%eax
  800e6e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e73:	5d                   	pop    %ebp
  800e74:	c3                   	ret    

00800e75 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e75:	55                   	push   %ebp
  800e76:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e78:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e7c:	7e 1c                	jle    800e9a <getint+0x25>
		return va_arg(*ap, long long);
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e81:	8b 00                	mov    (%eax),%eax
  800e83:	8d 50 08             	lea    0x8(%eax),%edx
  800e86:	8b 45 08             	mov    0x8(%ebp),%eax
  800e89:	89 10                	mov    %edx,(%eax)
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8b 00                	mov    (%eax),%eax
  800e90:	83 e8 08             	sub    $0x8,%eax
  800e93:	8b 50 04             	mov    0x4(%eax),%edx
  800e96:	8b 00                	mov    (%eax),%eax
  800e98:	eb 38                	jmp    800ed2 <getint+0x5d>
	else if (lflag)
  800e9a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e9e:	74 1a                	je     800eba <getint+0x45>
		return va_arg(*ap, long);
  800ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea3:	8b 00                	mov    (%eax),%eax
  800ea5:	8d 50 04             	lea    0x4(%eax),%edx
  800ea8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eab:	89 10                	mov    %edx,(%eax)
  800ead:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb0:	8b 00                	mov    (%eax),%eax
  800eb2:	83 e8 04             	sub    $0x4,%eax
  800eb5:	8b 00                	mov    (%eax),%eax
  800eb7:	99                   	cltd   
  800eb8:	eb 18                	jmp    800ed2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	8b 00                	mov    (%eax),%eax
  800ebf:	8d 50 04             	lea    0x4(%eax),%edx
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	89 10                	mov    %edx,(%eax)
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8b 00                	mov    (%eax),%eax
  800ecc:	83 e8 04             	sub    $0x4,%eax
  800ecf:	8b 00                	mov    (%eax),%eax
  800ed1:	99                   	cltd   
}
  800ed2:	5d                   	pop    %ebp
  800ed3:	c3                   	ret    

00800ed4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ed4:	55                   	push   %ebp
  800ed5:	89 e5                	mov    %esp,%ebp
  800ed7:	56                   	push   %esi
  800ed8:	53                   	push   %ebx
  800ed9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800edc:	eb 17                	jmp    800ef5 <vprintfmt+0x21>
			if (ch == '\0')
  800ede:	85 db                	test   %ebx,%ebx
  800ee0:	0f 84 c1 03 00 00    	je     8012a7 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ee6:	83 ec 08             	sub    $0x8,%esp
  800ee9:	ff 75 0c             	pushl  0xc(%ebp)
  800eec:	53                   	push   %ebx
  800eed:	8b 45 08             	mov    0x8(%ebp),%eax
  800ef0:	ff d0                	call   *%eax
  800ef2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef8:	8d 50 01             	lea    0x1(%eax),%edx
  800efb:	89 55 10             	mov    %edx,0x10(%ebp)
  800efe:	8a 00                	mov    (%eax),%al
  800f00:	0f b6 d8             	movzbl %al,%ebx
  800f03:	83 fb 25             	cmp    $0x25,%ebx
  800f06:	75 d6                	jne    800ede <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f08:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f0c:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f13:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f1a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f21:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f28:	8b 45 10             	mov    0x10(%ebp),%eax
  800f2b:	8d 50 01             	lea    0x1(%eax),%edx
  800f2e:	89 55 10             	mov    %edx,0x10(%ebp)
  800f31:	8a 00                	mov    (%eax),%al
  800f33:	0f b6 d8             	movzbl %al,%ebx
  800f36:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f39:	83 f8 5b             	cmp    $0x5b,%eax
  800f3c:	0f 87 3d 03 00 00    	ja     80127f <vprintfmt+0x3ab>
  800f42:	8b 04 85 d8 39 80 00 	mov    0x8039d8(,%eax,4),%eax
  800f49:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f4b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f4f:	eb d7                	jmp    800f28 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f51:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f55:	eb d1                	jmp    800f28 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f57:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f5e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f61:	89 d0                	mov    %edx,%eax
  800f63:	c1 e0 02             	shl    $0x2,%eax
  800f66:	01 d0                	add    %edx,%eax
  800f68:	01 c0                	add    %eax,%eax
  800f6a:	01 d8                	add    %ebx,%eax
  800f6c:	83 e8 30             	sub    $0x30,%eax
  800f6f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f72:	8b 45 10             	mov    0x10(%ebp),%eax
  800f75:	8a 00                	mov    (%eax),%al
  800f77:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f7a:	83 fb 2f             	cmp    $0x2f,%ebx
  800f7d:	7e 3e                	jle    800fbd <vprintfmt+0xe9>
  800f7f:	83 fb 39             	cmp    $0x39,%ebx
  800f82:	7f 39                	jg     800fbd <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f84:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f87:	eb d5                	jmp    800f5e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f89:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8c:	83 c0 04             	add    $0x4,%eax
  800f8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f92:	8b 45 14             	mov    0x14(%ebp),%eax
  800f95:	83 e8 04             	sub    $0x4,%eax
  800f98:	8b 00                	mov    (%eax),%eax
  800f9a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f9d:	eb 1f                	jmp    800fbe <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f9f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa3:	79 83                	jns    800f28 <vprintfmt+0x54>
				width = 0;
  800fa5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fac:	e9 77 ff ff ff       	jmp    800f28 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fb1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fb8:	e9 6b ff ff ff       	jmp    800f28 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fbd:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fbe:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fc2:	0f 89 60 ff ff ff    	jns    800f28 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fc8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fcb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fce:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fd5:	e9 4e ff ff ff       	jmp    800f28 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fda:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fdd:	e9 46 ff ff ff       	jmp    800f28 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fe2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe5:	83 c0 04             	add    $0x4,%eax
  800fe8:	89 45 14             	mov    %eax,0x14(%ebp)
  800feb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fee:	83 e8 04             	sub    $0x4,%eax
  800ff1:	8b 00                	mov    (%eax),%eax
  800ff3:	83 ec 08             	sub    $0x8,%esp
  800ff6:	ff 75 0c             	pushl  0xc(%ebp)
  800ff9:	50                   	push   %eax
  800ffa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffd:	ff d0                	call   *%eax
  800fff:	83 c4 10             	add    $0x10,%esp
			break;
  801002:	e9 9b 02 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801007:	8b 45 14             	mov    0x14(%ebp),%eax
  80100a:	83 c0 04             	add    $0x4,%eax
  80100d:	89 45 14             	mov    %eax,0x14(%ebp)
  801010:	8b 45 14             	mov    0x14(%ebp),%eax
  801013:	83 e8 04             	sub    $0x4,%eax
  801016:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801018:	85 db                	test   %ebx,%ebx
  80101a:	79 02                	jns    80101e <vprintfmt+0x14a>
				err = -err;
  80101c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80101e:	83 fb 64             	cmp    $0x64,%ebx
  801021:	7f 0b                	jg     80102e <vprintfmt+0x15a>
  801023:	8b 34 9d 20 38 80 00 	mov    0x803820(,%ebx,4),%esi
  80102a:	85 f6                	test   %esi,%esi
  80102c:	75 19                	jne    801047 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80102e:	53                   	push   %ebx
  80102f:	68 c5 39 80 00       	push   $0x8039c5
  801034:	ff 75 0c             	pushl  0xc(%ebp)
  801037:	ff 75 08             	pushl  0x8(%ebp)
  80103a:	e8 70 02 00 00       	call   8012af <printfmt>
  80103f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801042:	e9 5b 02 00 00       	jmp    8012a2 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801047:	56                   	push   %esi
  801048:	68 ce 39 80 00       	push   $0x8039ce
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	ff 75 08             	pushl  0x8(%ebp)
  801053:	e8 57 02 00 00       	call   8012af <printfmt>
  801058:	83 c4 10             	add    $0x10,%esp
			break;
  80105b:	e9 42 02 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801060:	8b 45 14             	mov    0x14(%ebp),%eax
  801063:	83 c0 04             	add    $0x4,%eax
  801066:	89 45 14             	mov    %eax,0x14(%ebp)
  801069:	8b 45 14             	mov    0x14(%ebp),%eax
  80106c:	83 e8 04             	sub    $0x4,%eax
  80106f:	8b 30                	mov    (%eax),%esi
  801071:	85 f6                	test   %esi,%esi
  801073:	75 05                	jne    80107a <vprintfmt+0x1a6>
				p = "(null)";
  801075:	be d1 39 80 00       	mov    $0x8039d1,%esi
			if (width > 0 && padc != '-')
  80107a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107e:	7e 6d                	jle    8010ed <vprintfmt+0x219>
  801080:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801084:	74 67                	je     8010ed <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801086:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801089:	83 ec 08             	sub    $0x8,%esp
  80108c:	50                   	push   %eax
  80108d:	56                   	push   %esi
  80108e:	e8 1e 03 00 00       	call   8013b1 <strnlen>
  801093:	83 c4 10             	add    $0x10,%esp
  801096:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801099:	eb 16                	jmp    8010b1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80109b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80109f:	83 ec 08             	sub    $0x8,%esp
  8010a2:	ff 75 0c             	pushl  0xc(%ebp)
  8010a5:	50                   	push   %eax
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	ff d0                	call   *%eax
  8010ab:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010ae:	ff 4d e4             	decl   -0x1c(%ebp)
  8010b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010b5:	7f e4                	jg     80109b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b7:	eb 34                	jmp    8010ed <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010b9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010bd:	74 1c                	je     8010db <vprintfmt+0x207>
  8010bf:	83 fb 1f             	cmp    $0x1f,%ebx
  8010c2:	7e 05                	jle    8010c9 <vprintfmt+0x1f5>
  8010c4:	83 fb 7e             	cmp    $0x7e,%ebx
  8010c7:	7e 12                	jle    8010db <vprintfmt+0x207>
					putch('?', putdat);
  8010c9:	83 ec 08             	sub    $0x8,%esp
  8010cc:	ff 75 0c             	pushl  0xc(%ebp)
  8010cf:	6a 3f                	push   $0x3f
  8010d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d4:	ff d0                	call   *%eax
  8010d6:	83 c4 10             	add    $0x10,%esp
  8010d9:	eb 0f                	jmp    8010ea <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010db:	83 ec 08             	sub    $0x8,%esp
  8010de:	ff 75 0c             	pushl  0xc(%ebp)
  8010e1:	53                   	push   %ebx
  8010e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e5:	ff d0                	call   *%eax
  8010e7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010ea:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ed:	89 f0                	mov    %esi,%eax
  8010ef:	8d 70 01             	lea    0x1(%eax),%esi
  8010f2:	8a 00                	mov    (%eax),%al
  8010f4:	0f be d8             	movsbl %al,%ebx
  8010f7:	85 db                	test   %ebx,%ebx
  8010f9:	74 24                	je     80111f <vprintfmt+0x24b>
  8010fb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ff:	78 b8                	js     8010b9 <vprintfmt+0x1e5>
  801101:	ff 4d e0             	decl   -0x20(%ebp)
  801104:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801108:	79 af                	jns    8010b9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80110a:	eb 13                	jmp    80111f <vprintfmt+0x24b>
				putch(' ', putdat);
  80110c:	83 ec 08             	sub    $0x8,%esp
  80110f:	ff 75 0c             	pushl  0xc(%ebp)
  801112:	6a 20                	push   $0x20
  801114:	8b 45 08             	mov    0x8(%ebp),%eax
  801117:	ff d0                	call   *%eax
  801119:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80111c:	ff 4d e4             	decl   -0x1c(%ebp)
  80111f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801123:	7f e7                	jg     80110c <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801125:	e9 78 01 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80112a:	83 ec 08             	sub    $0x8,%esp
  80112d:	ff 75 e8             	pushl  -0x18(%ebp)
  801130:	8d 45 14             	lea    0x14(%ebp),%eax
  801133:	50                   	push   %eax
  801134:	e8 3c fd ff ff       	call   800e75 <getint>
  801139:	83 c4 10             	add    $0x10,%esp
  80113c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801142:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801145:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801148:	85 d2                	test   %edx,%edx
  80114a:	79 23                	jns    80116f <vprintfmt+0x29b>
				putch('-', putdat);
  80114c:	83 ec 08             	sub    $0x8,%esp
  80114f:	ff 75 0c             	pushl  0xc(%ebp)
  801152:	6a 2d                	push   $0x2d
  801154:	8b 45 08             	mov    0x8(%ebp),%eax
  801157:	ff d0                	call   *%eax
  801159:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80115c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801162:	f7 d8                	neg    %eax
  801164:	83 d2 00             	adc    $0x0,%edx
  801167:	f7 da                	neg    %edx
  801169:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80116c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80116f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801176:	e9 bc 00 00 00       	jmp    801237 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80117b:	83 ec 08             	sub    $0x8,%esp
  80117e:	ff 75 e8             	pushl  -0x18(%ebp)
  801181:	8d 45 14             	lea    0x14(%ebp),%eax
  801184:	50                   	push   %eax
  801185:	e8 84 fc ff ff       	call   800e0e <getuint>
  80118a:	83 c4 10             	add    $0x10,%esp
  80118d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801190:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801193:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80119a:	e9 98 00 00 00       	jmp    801237 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80119f:	83 ec 08             	sub    $0x8,%esp
  8011a2:	ff 75 0c             	pushl  0xc(%ebp)
  8011a5:	6a 58                	push   $0x58
  8011a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011aa:	ff d0                	call   *%eax
  8011ac:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011af:	83 ec 08             	sub    $0x8,%esp
  8011b2:	ff 75 0c             	pushl  0xc(%ebp)
  8011b5:	6a 58                	push   $0x58
  8011b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ba:	ff d0                	call   *%eax
  8011bc:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011bf:	83 ec 08             	sub    $0x8,%esp
  8011c2:	ff 75 0c             	pushl  0xc(%ebp)
  8011c5:	6a 58                	push   $0x58
  8011c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ca:	ff d0                	call   *%eax
  8011cc:	83 c4 10             	add    $0x10,%esp
			break;
  8011cf:	e9 ce 00 00 00       	jmp    8012a2 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011d4:	83 ec 08             	sub    $0x8,%esp
  8011d7:	ff 75 0c             	pushl  0xc(%ebp)
  8011da:	6a 30                	push   $0x30
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	ff d0                	call   *%eax
  8011e1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011e4:	83 ec 08             	sub    $0x8,%esp
  8011e7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ea:	6a 78                	push   $0x78
  8011ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ef:	ff d0                	call   *%eax
  8011f1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011f4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f7:	83 c0 04             	add    $0x4,%eax
  8011fa:	89 45 14             	mov    %eax,0x14(%ebp)
  8011fd:	8b 45 14             	mov    0x14(%ebp),%eax
  801200:	83 e8 04             	sub    $0x4,%eax
  801203:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801205:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801208:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80120f:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801216:	eb 1f                	jmp    801237 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801218:	83 ec 08             	sub    $0x8,%esp
  80121b:	ff 75 e8             	pushl  -0x18(%ebp)
  80121e:	8d 45 14             	lea    0x14(%ebp),%eax
  801221:	50                   	push   %eax
  801222:	e8 e7 fb ff ff       	call   800e0e <getuint>
  801227:	83 c4 10             	add    $0x10,%esp
  80122a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801230:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801237:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80123b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80123e:	83 ec 04             	sub    $0x4,%esp
  801241:	52                   	push   %edx
  801242:	ff 75 e4             	pushl  -0x1c(%ebp)
  801245:	50                   	push   %eax
  801246:	ff 75 f4             	pushl  -0xc(%ebp)
  801249:	ff 75 f0             	pushl  -0x10(%ebp)
  80124c:	ff 75 0c             	pushl  0xc(%ebp)
  80124f:	ff 75 08             	pushl  0x8(%ebp)
  801252:	e8 00 fb ff ff       	call   800d57 <printnum>
  801257:	83 c4 20             	add    $0x20,%esp
			break;
  80125a:	eb 46                	jmp    8012a2 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80125c:	83 ec 08             	sub    $0x8,%esp
  80125f:	ff 75 0c             	pushl  0xc(%ebp)
  801262:	53                   	push   %ebx
  801263:	8b 45 08             	mov    0x8(%ebp),%eax
  801266:	ff d0                	call   *%eax
  801268:	83 c4 10             	add    $0x10,%esp
			break;
  80126b:	eb 35                	jmp    8012a2 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80126d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801274:	eb 2c                	jmp    8012a2 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801276:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80127d:	eb 23                	jmp    8012a2 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80127f:	83 ec 08             	sub    $0x8,%esp
  801282:	ff 75 0c             	pushl  0xc(%ebp)
  801285:	6a 25                	push   $0x25
  801287:	8b 45 08             	mov    0x8(%ebp),%eax
  80128a:	ff d0                	call   *%eax
  80128c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80128f:	ff 4d 10             	decl   0x10(%ebp)
  801292:	eb 03                	jmp    801297 <vprintfmt+0x3c3>
  801294:	ff 4d 10             	decl   0x10(%ebp)
  801297:	8b 45 10             	mov    0x10(%ebp),%eax
  80129a:	48                   	dec    %eax
  80129b:	8a 00                	mov    (%eax),%al
  80129d:	3c 25                	cmp    $0x25,%al
  80129f:	75 f3                	jne    801294 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012a1:	90                   	nop
		}
	}
  8012a2:	e9 35 fc ff ff       	jmp    800edc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012a7:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012a8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012ab:	5b                   	pop    %ebx
  8012ac:	5e                   	pop    %esi
  8012ad:	5d                   	pop    %ebp
  8012ae:	c3                   	ret    

008012af <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012af:	55                   	push   %ebp
  8012b0:	89 e5                	mov    %esp,%ebp
  8012b2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012b5:	8d 45 10             	lea    0x10(%ebp),%eax
  8012b8:	83 c0 04             	add    $0x4,%eax
  8012bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012be:	8b 45 10             	mov    0x10(%ebp),%eax
  8012c1:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c4:	50                   	push   %eax
  8012c5:	ff 75 0c             	pushl  0xc(%ebp)
  8012c8:	ff 75 08             	pushl  0x8(%ebp)
  8012cb:	e8 04 fc ff ff       	call   800ed4 <vprintfmt>
  8012d0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012d3:	90                   	nop
  8012d4:	c9                   	leave  
  8012d5:	c3                   	ret    

008012d6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012d6:	55                   	push   %ebp
  8012d7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012dc:	8b 40 08             	mov    0x8(%eax),%eax
  8012df:	8d 50 01             	lea    0x1(%eax),%edx
  8012e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012e8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012eb:	8b 10                	mov    (%eax),%edx
  8012ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f0:	8b 40 04             	mov    0x4(%eax),%eax
  8012f3:	39 c2                	cmp    %eax,%edx
  8012f5:	73 12                	jae    801309 <sprintputch+0x33>
		*b->buf++ = ch;
  8012f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fa:	8b 00                	mov    (%eax),%eax
  8012fc:	8d 48 01             	lea    0x1(%eax),%ecx
  8012ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  801302:	89 0a                	mov    %ecx,(%edx)
  801304:	8b 55 08             	mov    0x8(%ebp),%edx
  801307:	88 10                	mov    %dl,(%eax)
}
  801309:	90                   	nop
  80130a:	5d                   	pop    %ebp
  80130b:	c3                   	ret    

0080130c <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80130c:	55                   	push   %ebp
  80130d:	89 e5                	mov    %esp,%ebp
  80130f:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801312:	8b 45 08             	mov    0x8(%ebp),%eax
  801315:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80131b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80131e:	8b 45 08             	mov    0x8(%ebp),%eax
  801321:	01 d0                	add    %edx,%eax
  801323:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801326:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80132d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801331:	74 06                	je     801339 <vsnprintf+0x2d>
  801333:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801337:	7f 07                	jg     801340 <vsnprintf+0x34>
		return -E_INVAL;
  801339:	b8 03 00 00 00       	mov    $0x3,%eax
  80133e:	eb 20                	jmp    801360 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801340:	ff 75 14             	pushl  0x14(%ebp)
  801343:	ff 75 10             	pushl  0x10(%ebp)
  801346:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801349:	50                   	push   %eax
  80134a:	68 d6 12 80 00       	push   $0x8012d6
  80134f:	e8 80 fb ff ff       	call   800ed4 <vprintfmt>
  801354:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801357:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80135a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80135d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801360:	c9                   	leave  
  801361:	c3                   	ret    

00801362 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801362:	55                   	push   %ebp
  801363:	89 e5                	mov    %esp,%ebp
  801365:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801368:	8d 45 10             	lea    0x10(%ebp),%eax
  80136b:	83 c0 04             	add    $0x4,%eax
  80136e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801371:	8b 45 10             	mov    0x10(%ebp),%eax
  801374:	ff 75 f4             	pushl  -0xc(%ebp)
  801377:	50                   	push   %eax
  801378:	ff 75 0c             	pushl  0xc(%ebp)
  80137b:	ff 75 08             	pushl  0x8(%ebp)
  80137e:	e8 89 ff ff ff       	call   80130c <vsnprintf>
  801383:	83 c4 10             	add    $0x10,%esp
  801386:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801389:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80138c:	c9                   	leave  
  80138d:	c3                   	ret    

0080138e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80138e:	55                   	push   %ebp
  80138f:	89 e5                	mov    %esp,%ebp
  801391:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801394:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80139b:	eb 06                	jmp    8013a3 <strlen+0x15>
		n++;
  80139d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013a0:	ff 45 08             	incl   0x8(%ebp)
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	84 c0                	test   %al,%al
  8013aa:	75 f1                	jne    80139d <strlen+0xf>
		n++;
	return n;
  8013ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013be:	eb 09                	jmp    8013c9 <strnlen+0x18>
		n++;
  8013c0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013c3:	ff 45 08             	incl   0x8(%ebp)
  8013c6:	ff 4d 0c             	decl   0xc(%ebp)
  8013c9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013cd:	74 09                	je     8013d8 <strnlen+0x27>
  8013cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d2:	8a 00                	mov    (%eax),%al
  8013d4:	84 c0                	test   %al,%al
  8013d6:	75 e8                	jne    8013c0 <strnlen+0xf>
		n++;
	return n;
  8013d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013db:	c9                   	leave  
  8013dc:	c3                   	ret    

008013dd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013dd:	55                   	push   %ebp
  8013de:	89 e5                	mov    %esp,%ebp
  8013e0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013e9:	90                   	nop
  8013ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ed:	8d 50 01             	lea    0x1(%eax),%edx
  8013f0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013f9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013fc:	8a 12                	mov    (%edx),%dl
  8013fe:	88 10                	mov    %dl,(%eax)
  801400:	8a 00                	mov    (%eax),%al
  801402:	84 c0                	test   %al,%al
  801404:	75 e4                	jne    8013ea <strcpy+0xd>
		/* do nothing */;
	return ret;
  801406:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801409:	c9                   	leave  
  80140a:	c3                   	ret    

0080140b <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80140b:	55                   	push   %ebp
  80140c:	89 e5                	mov    %esp,%ebp
  80140e:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801411:	8b 45 08             	mov    0x8(%ebp),%eax
  801414:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801417:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80141e:	eb 1f                	jmp    80143f <strncpy+0x34>
		*dst++ = *src;
  801420:	8b 45 08             	mov    0x8(%ebp),%eax
  801423:	8d 50 01             	lea    0x1(%eax),%edx
  801426:	89 55 08             	mov    %edx,0x8(%ebp)
  801429:	8b 55 0c             	mov    0xc(%ebp),%edx
  80142c:	8a 12                	mov    (%edx),%dl
  80142e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801430:	8b 45 0c             	mov    0xc(%ebp),%eax
  801433:	8a 00                	mov    (%eax),%al
  801435:	84 c0                	test   %al,%al
  801437:	74 03                	je     80143c <strncpy+0x31>
			src++;
  801439:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80143c:	ff 45 fc             	incl   -0x4(%ebp)
  80143f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801442:	3b 45 10             	cmp    0x10(%ebp),%eax
  801445:	72 d9                	jb     801420 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801447:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80144a:	c9                   	leave  
  80144b:	c3                   	ret    

0080144c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80144c:	55                   	push   %ebp
  80144d:	89 e5                	mov    %esp,%ebp
  80144f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801452:	8b 45 08             	mov    0x8(%ebp),%eax
  801455:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801458:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80145c:	74 30                	je     80148e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80145e:	eb 16                	jmp    801476 <strlcpy+0x2a>
			*dst++ = *src++;
  801460:	8b 45 08             	mov    0x8(%ebp),%eax
  801463:	8d 50 01             	lea    0x1(%eax),%edx
  801466:	89 55 08             	mov    %edx,0x8(%ebp)
  801469:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80146f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801472:	8a 12                	mov    (%edx),%dl
  801474:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801476:	ff 4d 10             	decl   0x10(%ebp)
  801479:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80147d:	74 09                	je     801488 <strlcpy+0x3c>
  80147f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801482:	8a 00                	mov    (%eax),%al
  801484:	84 c0                	test   %al,%al
  801486:	75 d8                	jne    801460 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801488:	8b 45 08             	mov    0x8(%ebp),%eax
  80148b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80148e:	8b 55 08             	mov    0x8(%ebp),%edx
  801491:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801494:	29 c2                	sub    %eax,%edx
  801496:	89 d0                	mov    %edx,%eax
}
  801498:	c9                   	leave  
  801499:	c3                   	ret    

0080149a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80149a:	55                   	push   %ebp
  80149b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80149d:	eb 06                	jmp    8014a5 <strcmp+0xb>
		p++, q++;
  80149f:	ff 45 08             	incl   0x8(%ebp)
  8014a2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8a 00                	mov    (%eax),%al
  8014aa:	84 c0                	test   %al,%al
  8014ac:	74 0e                	je     8014bc <strcmp+0x22>
  8014ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b1:	8a 10                	mov    (%eax),%dl
  8014b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b6:	8a 00                	mov    (%eax),%al
  8014b8:	38 c2                	cmp    %al,%dl
  8014ba:	74 e3                	je     80149f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bf:	8a 00                	mov    (%eax),%al
  8014c1:	0f b6 d0             	movzbl %al,%edx
  8014c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c7:	8a 00                	mov    (%eax),%al
  8014c9:	0f b6 c0             	movzbl %al,%eax
  8014cc:	29 c2                	sub    %eax,%edx
  8014ce:	89 d0                	mov    %edx,%eax
}
  8014d0:	5d                   	pop    %ebp
  8014d1:	c3                   	ret    

008014d2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014d2:	55                   	push   %ebp
  8014d3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014d5:	eb 09                	jmp    8014e0 <strncmp+0xe>
		n--, p++, q++;
  8014d7:	ff 4d 10             	decl   0x10(%ebp)
  8014da:	ff 45 08             	incl   0x8(%ebp)
  8014dd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e4:	74 17                	je     8014fd <strncmp+0x2b>
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8a 00                	mov    (%eax),%al
  8014eb:	84 c0                	test   %al,%al
  8014ed:	74 0e                	je     8014fd <strncmp+0x2b>
  8014ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f2:	8a 10                	mov    (%eax),%dl
  8014f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	38 c2                	cmp    %al,%dl
  8014fb:	74 da                	je     8014d7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801501:	75 07                	jne    80150a <strncmp+0x38>
		return 0;
  801503:	b8 00 00 00 00       	mov    $0x0,%eax
  801508:	eb 14                	jmp    80151e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80150a:	8b 45 08             	mov    0x8(%ebp),%eax
  80150d:	8a 00                	mov    (%eax),%al
  80150f:	0f b6 d0             	movzbl %al,%edx
  801512:	8b 45 0c             	mov    0xc(%ebp),%eax
  801515:	8a 00                	mov    (%eax),%al
  801517:	0f b6 c0             	movzbl %al,%eax
  80151a:	29 c2                	sub    %eax,%edx
  80151c:	89 d0                	mov    %edx,%eax
}
  80151e:	5d                   	pop    %ebp
  80151f:	c3                   	ret    

00801520 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801520:	55                   	push   %ebp
  801521:	89 e5                	mov    %esp,%ebp
  801523:	83 ec 04             	sub    $0x4,%esp
  801526:	8b 45 0c             	mov    0xc(%ebp),%eax
  801529:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152c:	eb 12                	jmp    801540 <strchr+0x20>
		if (*s == c)
  80152e:	8b 45 08             	mov    0x8(%ebp),%eax
  801531:	8a 00                	mov    (%eax),%al
  801533:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801536:	75 05                	jne    80153d <strchr+0x1d>
			return (char *) s;
  801538:	8b 45 08             	mov    0x8(%ebp),%eax
  80153b:	eb 11                	jmp    80154e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80153d:	ff 45 08             	incl   0x8(%ebp)
  801540:	8b 45 08             	mov    0x8(%ebp),%eax
  801543:	8a 00                	mov    (%eax),%al
  801545:	84 c0                	test   %al,%al
  801547:	75 e5                	jne    80152e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801549:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80154e:	c9                   	leave  
  80154f:	c3                   	ret    

00801550 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801550:	55                   	push   %ebp
  801551:	89 e5                	mov    %esp,%ebp
  801553:	83 ec 04             	sub    $0x4,%esp
  801556:	8b 45 0c             	mov    0xc(%ebp),%eax
  801559:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80155c:	eb 0d                	jmp    80156b <strfind+0x1b>
		if (*s == c)
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	8a 00                	mov    (%eax),%al
  801563:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801566:	74 0e                	je     801576 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801568:	ff 45 08             	incl   0x8(%ebp)
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	84 c0                	test   %al,%al
  801572:	75 ea                	jne    80155e <strfind+0xe>
  801574:	eb 01                	jmp    801577 <strfind+0x27>
		if (*s == c)
			break;
  801576:	90                   	nop
	return (char *) s;
  801577:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80157a:	c9                   	leave  
  80157b:	c3                   	ret    

0080157c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80157c:	55                   	push   %ebp
  80157d:	89 e5                	mov    %esp,%ebp
  80157f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801582:	8b 45 08             	mov    0x8(%ebp),%eax
  801585:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801588:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80158c:	76 63                	jbe    8015f1 <memset+0x75>
		uint64 data_block = c;
  80158e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801591:	99                   	cltd   
  801592:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801595:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801598:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80159e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015a2:	c1 e0 08             	shl    $0x8,%eax
  8015a5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015ae:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015b5:	c1 e0 10             	shl    $0x10,%eax
  8015b8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015bb:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c4:	89 c2                	mov    %eax,%edx
  8015c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8015cb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ce:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015d1:	eb 18                	jmp    8015eb <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015d3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015d6:	8d 41 08             	lea    0x8(%ecx),%eax
  8015d9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015df:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e2:	89 01                	mov    %eax,(%ecx)
  8015e4:	89 51 04             	mov    %edx,0x4(%ecx)
  8015e7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015eb:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015ef:	77 e2                	ja     8015d3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015f1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015f5:	74 23                	je     80161a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015fd:	eb 0e                	jmp    80160d <memset+0x91>
			*p8++ = (uint8)c;
  8015ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801602:	8d 50 01             	lea    0x1(%eax),%edx
  801605:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801608:	8b 55 0c             	mov    0xc(%ebp),%edx
  80160b:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80160d:	8b 45 10             	mov    0x10(%ebp),%eax
  801610:	8d 50 ff             	lea    -0x1(%eax),%edx
  801613:	89 55 10             	mov    %edx,0x10(%ebp)
  801616:	85 c0                	test   %eax,%eax
  801618:	75 e5                	jne    8015ff <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80161a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161d:	c9                   	leave  
  80161e:	c3                   	ret    

0080161f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80161f:	55                   	push   %ebp
  801620:	89 e5                	mov    %esp,%ebp
  801622:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801625:	8b 45 0c             	mov    0xc(%ebp),%eax
  801628:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80162b:	8b 45 08             	mov    0x8(%ebp),%eax
  80162e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801631:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801635:	76 24                	jbe    80165b <memcpy+0x3c>
		while(n >= 8){
  801637:	eb 1c                	jmp    801655 <memcpy+0x36>
			*d64 = *s64;
  801639:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80163c:	8b 50 04             	mov    0x4(%eax),%edx
  80163f:	8b 00                	mov    (%eax),%eax
  801641:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801644:	89 01                	mov    %eax,(%ecx)
  801646:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801649:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80164d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801651:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801655:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801659:	77 de                	ja     801639 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80165b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165f:	74 31                	je     801692 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801661:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801664:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801667:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80166a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80166d:	eb 16                	jmp    801685 <memcpy+0x66>
			*d8++ = *s8++;
  80166f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801672:	8d 50 01             	lea    0x1(%eax),%edx
  801675:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801678:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80167b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80167e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801681:	8a 12                	mov    (%edx),%dl
  801683:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801685:	8b 45 10             	mov    0x10(%ebp),%eax
  801688:	8d 50 ff             	lea    -0x1(%eax),%edx
  80168b:	89 55 10             	mov    %edx,0x10(%ebp)
  80168e:	85 c0                	test   %eax,%eax
  801690:	75 dd                	jne    80166f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801692:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801695:	c9                   	leave  
  801696:	c3                   	ret    

00801697 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801697:	55                   	push   %ebp
  801698:	89 e5                	mov    %esp,%ebp
  80169a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80169d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ac:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016af:	73 50                	jae    801701 <memmove+0x6a>
  8016b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b7:	01 d0                	add    %edx,%eax
  8016b9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016bc:	76 43                	jbe    801701 <memmove+0x6a>
		s += n;
  8016be:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ca:	eb 10                	jmp    8016dc <memmove+0x45>
			*--d = *--s;
  8016cc:	ff 4d f8             	decl   -0x8(%ebp)
  8016cf:	ff 4d fc             	decl   -0x4(%ebp)
  8016d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d5:	8a 10                	mov    (%eax),%dl
  8016d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016da:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016e5:	85 c0                	test   %eax,%eax
  8016e7:	75 e3                	jne    8016cc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016e9:	eb 23                	jmp    80170e <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016eb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ee:	8d 50 01             	lea    0x1(%eax),%edx
  8016f1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016f4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016fa:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016fd:	8a 12                	mov    (%edx),%dl
  8016ff:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801701:	8b 45 10             	mov    0x10(%ebp),%eax
  801704:	8d 50 ff             	lea    -0x1(%eax),%edx
  801707:	89 55 10             	mov    %edx,0x10(%ebp)
  80170a:	85 c0                	test   %eax,%eax
  80170c:	75 dd                	jne    8016eb <memmove+0x54>
			*d++ = *s++;

	return dst;
  80170e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801711:	c9                   	leave  
  801712:	c3                   	ret    

00801713 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801713:	55                   	push   %ebp
  801714:	89 e5                	mov    %esp,%ebp
  801716:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801719:	8b 45 08             	mov    0x8(%ebp),%eax
  80171c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80171f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801722:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801725:	eb 2a                	jmp    801751 <memcmp+0x3e>
		if (*s1 != *s2)
  801727:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80172a:	8a 10                	mov    (%eax),%dl
  80172c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172f:	8a 00                	mov    (%eax),%al
  801731:	38 c2                	cmp    %al,%dl
  801733:	74 16                	je     80174b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801735:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801738:	8a 00                	mov    (%eax),%al
  80173a:	0f b6 d0             	movzbl %al,%edx
  80173d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801740:	8a 00                	mov    (%eax),%al
  801742:	0f b6 c0             	movzbl %al,%eax
  801745:	29 c2                	sub    %eax,%edx
  801747:	89 d0                	mov    %edx,%eax
  801749:	eb 18                	jmp    801763 <memcmp+0x50>
		s1++, s2++;
  80174b:	ff 45 fc             	incl   -0x4(%ebp)
  80174e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801751:	8b 45 10             	mov    0x10(%ebp),%eax
  801754:	8d 50 ff             	lea    -0x1(%eax),%edx
  801757:	89 55 10             	mov    %edx,0x10(%ebp)
  80175a:	85 c0                	test   %eax,%eax
  80175c:	75 c9                	jne    801727 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80175e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801763:	c9                   	leave  
  801764:	c3                   	ret    

00801765 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801765:	55                   	push   %ebp
  801766:	89 e5                	mov    %esp,%ebp
  801768:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80176b:	8b 55 08             	mov    0x8(%ebp),%edx
  80176e:	8b 45 10             	mov    0x10(%ebp),%eax
  801771:	01 d0                	add    %edx,%eax
  801773:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801776:	eb 15                	jmp    80178d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801778:	8b 45 08             	mov    0x8(%ebp),%eax
  80177b:	8a 00                	mov    (%eax),%al
  80177d:	0f b6 d0             	movzbl %al,%edx
  801780:	8b 45 0c             	mov    0xc(%ebp),%eax
  801783:	0f b6 c0             	movzbl %al,%eax
  801786:	39 c2                	cmp    %eax,%edx
  801788:	74 0d                	je     801797 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80178a:	ff 45 08             	incl   0x8(%ebp)
  80178d:	8b 45 08             	mov    0x8(%ebp),%eax
  801790:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801793:	72 e3                	jb     801778 <memfind+0x13>
  801795:	eb 01                	jmp    801798 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801797:	90                   	nop
	return (void *) s;
  801798:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80179b:	c9                   	leave  
  80179c:	c3                   	ret    

0080179d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80179d:	55                   	push   %ebp
  80179e:	89 e5                	mov    %esp,%ebp
  8017a0:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017a3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017aa:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b1:	eb 03                	jmp    8017b6 <strtol+0x19>
		s++;
  8017b3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b9:	8a 00                	mov    (%eax),%al
  8017bb:	3c 20                	cmp    $0x20,%al
  8017bd:	74 f4                	je     8017b3 <strtol+0x16>
  8017bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c2:	8a 00                	mov    (%eax),%al
  8017c4:	3c 09                	cmp    $0x9,%al
  8017c6:	74 eb                	je     8017b3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	8a 00                	mov    (%eax),%al
  8017cd:	3c 2b                	cmp    $0x2b,%al
  8017cf:	75 05                	jne    8017d6 <strtol+0x39>
		s++;
  8017d1:	ff 45 08             	incl   0x8(%ebp)
  8017d4:	eb 13                	jmp    8017e9 <strtol+0x4c>
	else if (*s == '-')
  8017d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d9:	8a 00                	mov    (%eax),%al
  8017db:	3c 2d                	cmp    $0x2d,%al
  8017dd:	75 0a                	jne    8017e9 <strtol+0x4c>
		s++, neg = 1;
  8017df:	ff 45 08             	incl   0x8(%ebp)
  8017e2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017e9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ed:	74 06                	je     8017f5 <strtol+0x58>
  8017ef:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017f3:	75 20                	jne    801815 <strtol+0x78>
  8017f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f8:	8a 00                	mov    (%eax),%al
  8017fa:	3c 30                	cmp    $0x30,%al
  8017fc:	75 17                	jne    801815 <strtol+0x78>
  8017fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801801:	40                   	inc    %eax
  801802:	8a 00                	mov    (%eax),%al
  801804:	3c 78                	cmp    $0x78,%al
  801806:	75 0d                	jne    801815 <strtol+0x78>
		s += 2, base = 16;
  801808:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80180c:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801813:	eb 28                	jmp    80183d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801815:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801819:	75 15                	jne    801830 <strtol+0x93>
  80181b:	8b 45 08             	mov    0x8(%ebp),%eax
  80181e:	8a 00                	mov    (%eax),%al
  801820:	3c 30                	cmp    $0x30,%al
  801822:	75 0c                	jne    801830 <strtol+0x93>
		s++, base = 8;
  801824:	ff 45 08             	incl   0x8(%ebp)
  801827:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80182e:	eb 0d                	jmp    80183d <strtol+0xa0>
	else if (base == 0)
  801830:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801834:	75 07                	jne    80183d <strtol+0xa0>
		base = 10;
  801836:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80183d:	8b 45 08             	mov    0x8(%ebp),%eax
  801840:	8a 00                	mov    (%eax),%al
  801842:	3c 2f                	cmp    $0x2f,%al
  801844:	7e 19                	jle    80185f <strtol+0xc2>
  801846:	8b 45 08             	mov    0x8(%ebp),%eax
  801849:	8a 00                	mov    (%eax),%al
  80184b:	3c 39                	cmp    $0x39,%al
  80184d:	7f 10                	jg     80185f <strtol+0xc2>
			dig = *s - '0';
  80184f:	8b 45 08             	mov    0x8(%ebp),%eax
  801852:	8a 00                	mov    (%eax),%al
  801854:	0f be c0             	movsbl %al,%eax
  801857:	83 e8 30             	sub    $0x30,%eax
  80185a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185d:	eb 42                	jmp    8018a1 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	8a 00                	mov    (%eax),%al
  801864:	3c 60                	cmp    $0x60,%al
  801866:	7e 19                	jle    801881 <strtol+0xe4>
  801868:	8b 45 08             	mov    0x8(%ebp),%eax
  80186b:	8a 00                	mov    (%eax),%al
  80186d:	3c 7a                	cmp    $0x7a,%al
  80186f:	7f 10                	jg     801881 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801871:	8b 45 08             	mov    0x8(%ebp),%eax
  801874:	8a 00                	mov    (%eax),%al
  801876:	0f be c0             	movsbl %al,%eax
  801879:	83 e8 57             	sub    $0x57,%eax
  80187c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187f:	eb 20                	jmp    8018a1 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801881:	8b 45 08             	mov    0x8(%ebp),%eax
  801884:	8a 00                	mov    (%eax),%al
  801886:	3c 40                	cmp    $0x40,%al
  801888:	7e 39                	jle    8018c3 <strtol+0x126>
  80188a:	8b 45 08             	mov    0x8(%ebp),%eax
  80188d:	8a 00                	mov    (%eax),%al
  80188f:	3c 5a                	cmp    $0x5a,%al
  801891:	7f 30                	jg     8018c3 <strtol+0x126>
			dig = *s - 'A' + 10;
  801893:	8b 45 08             	mov    0x8(%ebp),%eax
  801896:	8a 00                	mov    (%eax),%al
  801898:	0f be c0             	movsbl %al,%eax
  80189b:	83 e8 37             	sub    $0x37,%eax
  80189e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018a1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018a7:	7d 19                	jge    8018c2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018a9:	ff 45 08             	incl   0x8(%ebp)
  8018ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018af:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018b3:	89 c2                	mov    %eax,%edx
  8018b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b8:	01 d0                	add    %edx,%eax
  8018ba:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018bd:	e9 7b ff ff ff       	jmp    80183d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018c2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018c3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018c7:	74 08                	je     8018d1 <strtol+0x134>
		*endptr = (char *) s;
  8018c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8018cf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018d1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018d5:	74 07                	je     8018de <strtol+0x141>
  8018d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018da:	f7 d8                	neg    %eax
  8018dc:	eb 03                	jmp    8018e1 <strtol+0x144>
  8018de:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018e1:	c9                   	leave  
  8018e2:	c3                   	ret    

008018e3 <ltostr>:

void
ltostr(long value, char *str)
{
  8018e3:	55                   	push   %ebp
  8018e4:	89 e5                	mov    %esp,%ebp
  8018e6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018e9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018f0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018f7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018fb:	79 13                	jns    801910 <ltostr+0x2d>
	{
		neg = 1;
  8018fd:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801904:	8b 45 0c             	mov    0xc(%ebp),%eax
  801907:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80190a:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80190d:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801910:	8b 45 08             	mov    0x8(%ebp),%eax
  801913:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801918:	99                   	cltd   
  801919:	f7 f9                	idiv   %ecx
  80191b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80191e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801921:	8d 50 01             	lea    0x1(%eax),%edx
  801924:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801927:	89 c2                	mov    %eax,%edx
  801929:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192c:	01 d0                	add    %edx,%eax
  80192e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801931:	83 c2 30             	add    $0x30,%edx
  801934:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801936:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801939:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80193e:	f7 e9                	imul   %ecx
  801940:	c1 fa 02             	sar    $0x2,%edx
  801943:	89 c8                	mov    %ecx,%eax
  801945:	c1 f8 1f             	sar    $0x1f,%eax
  801948:	29 c2                	sub    %eax,%edx
  80194a:	89 d0                	mov    %edx,%eax
  80194c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80194f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801953:	75 bb                	jne    801910 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801955:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80195c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195f:	48                   	dec    %eax
  801960:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801963:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801967:	74 3d                	je     8019a6 <ltostr+0xc3>
		start = 1 ;
  801969:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801970:	eb 34                	jmp    8019a6 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801972:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801975:	8b 45 0c             	mov    0xc(%ebp),%eax
  801978:	01 d0                	add    %edx,%eax
  80197a:	8a 00                	mov    (%eax),%al
  80197c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80197f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801982:	8b 45 0c             	mov    0xc(%ebp),%eax
  801985:	01 c2                	add    %eax,%edx
  801987:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80198a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198d:	01 c8                	add    %ecx,%eax
  80198f:	8a 00                	mov    (%eax),%al
  801991:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801993:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801996:	8b 45 0c             	mov    0xc(%ebp),%eax
  801999:	01 c2                	add    %eax,%edx
  80199b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80199e:	88 02                	mov    %al,(%edx)
		start++ ;
  8019a0:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019a3:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019ac:	7c c4                	jl     801972 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019ae:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b4:	01 d0                	add    %edx,%eax
  8019b6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019b9:	90                   	nop
  8019ba:	c9                   	leave  
  8019bb:	c3                   	ret    

008019bc <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019bc:	55                   	push   %ebp
  8019bd:	89 e5                	mov    %esp,%ebp
  8019bf:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019c2:	ff 75 08             	pushl  0x8(%ebp)
  8019c5:	e8 c4 f9 ff ff       	call   80138e <strlen>
  8019ca:	83 c4 04             	add    $0x4,%esp
  8019cd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019d0:	ff 75 0c             	pushl  0xc(%ebp)
  8019d3:	e8 b6 f9 ff ff       	call   80138e <strlen>
  8019d8:	83 c4 04             	add    $0x4,%esp
  8019db:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019e5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019ec:	eb 17                	jmp    801a05 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f4:	01 c2                	add    %eax,%edx
  8019f6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fc:	01 c8                	add    %ecx,%eax
  8019fe:	8a 00                	mov    (%eax),%al
  801a00:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a02:	ff 45 fc             	incl   -0x4(%ebp)
  801a05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a08:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a0b:	7c e1                	jl     8019ee <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a0d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a14:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a1b:	eb 1f                	jmp    801a3c <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a1d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a20:	8d 50 01             	lea    0x1(%eax),%edx
  801a23:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a26:	89 c2                	mov    %eax,%edx
  801a28:	8b 45 10             	mov    0x10(%ebp),%eax
  801a2b:	01 c2                	add    %eax,%edx
  801a2d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a30:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a33:	01 c8                	add    %ecx,%eax
  801a35:	8a 00                	mov    (%eax),%al
  801a37:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a39:	ff 45 f8             	incl   -0x8(%ebp)
  801a3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a3f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a42:	7c d9                	jl     801a1d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a44:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a47:	8b 45 10             	mov    0x10(%ebp),%eax
  801a4a:	01 d0                	add    %edx,%eax
  801a4c:	c6 00 00             	movb   $0x0,(%eax)
}
  801a4f:	90                   	nop
  801a50:	c9                   	leave  
  801a51:	c3                   	ret    

00801a52 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a52:	55                   	push   %ebp
  801a53:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a55:	8b 45 14             	mov    0x14(%ebp),%eax
  801a58:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a5e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a61:	8b 00                	mov    (%eax),%eax
  801a63:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a6a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6d:	01 d0                	add    %edx,%eax
  801a6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a75:	eb 0c                	jmp    801a83 <strsplit+0x31>
			*string++ = 0;
  801a77:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7a:	8d 50 01             	lea    0x1(%eax),%edx
  801a7d:	89 55 08             	mov    %edx,0x8(%ebp)
  801a80:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a83:	8b 45 08             	mov    0x8(%ebp),%eax
  801a86:	8a 00                	mov    (%eax),%al
  801a88:	84 c0                	test   %al,%al
  801a8a:	74 18                	je     801aa4 <strsplit+0x52>
  801a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8f:	8a 00                	mov    (%eax),%al
  801a91:	0f be c0             	movsbl %al,%eax
  801a94:	50                   	push   %eax
  801a95:	ff 75 0c             	pushl  0xc(%ebp)
  801a98:	e8 83 fa ff ff       	call   801520 <strchr>
  801a9d:	83 c4 08             	add    $0x8,%esp
  801aa0:	85 c0                	test   %eax,%eax
  801aa2:	75 d3                	jne    801a77 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa7:	8a 00                	mov    (%eax),%al
  801aa9:	84 c0                	test   %al,%al
  801aab:	74 5a                	je     801b07 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801aad:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab0:	8b 00                	mov    (%eax),%eax
  801ab2:	83 f8 0f             	cmp    $0xf,%eax
  801ab5:	75 07                	jne    801abe <strsplit+0x6c>
		{
			return 0;
  801ab7:	b8 00 00 00 00       	mov    $0x0,%eax
  801abc:	eb 66                	jmp    801b24 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801abe:	8b 45 14             	mov    0x14(%ebp),%eax
  801ac1:	8b 00                	mov    (%eax),%eax
  801ac3:	8d 48 01             	lea    0x1(%eax),%ecx
  801ac6:	8b 55 14             	mov    0x14(%ebp),%edx
  801ac9:	89 0a                	mov    %ecx,(%edx)
  801acb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ad2:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad5:	01 c2                	add    %eax,%edx
  801ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ada:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801adc:	eb 03                	jmp    801ae1 <strsplit+0x8f>
			string++;
  801ade:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae4:	8a 00                	mov    (%eax),%al
  801ae6:	84 c0                	test   %al,%al
  801ae8:	74 8b                	je     801a75 <strsplit+0x23>
  801aea:	8b 45 08             	mov    0x8(%ebp),%eax
  801aed:	8a 00                	mov    (%eax),%al
  801aef:	0f be c0             	movsbl %al,%eax
  801af2:	50                   	push   %eax
  801af3:	ff 75 0c             	pushl  0xc(%ebp)
  801af6:	e8 25 fa ff ff       	call   801520 <strchr>
  801afb:	83 c4 08             	add    $0x8,%esp
  801afe:	85 c0                	test   %eax,%eax
  801b00:	74 dc                	je     801ade <strsplit+0x8c>
			string++;
	}
  801b02:	e9 6e ff ff ff       	jmp    801a75 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b07:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b08:	8b 45 14             	mov    0x14(%ebp),%eax
  801b0b:	8b 00                	mov    (%eax),%eax
  801b0d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b14:	8b 45 10             	mov    0x10(%ebp),%eax
  801b17:	01 d0                	add    %edx,%eax
  801b19:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b1f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b24:	c9                   	leave  
  801b25:	c3                   	ret    

00801b26 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b26:	55                   	push   %ebp
  801b27:	89 e5                	mov    %esp,%ebp
  801b29:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b32:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b39:	eb 4a                	jmp    801b85 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b3b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b41:	01 c2                	add    %eax,%edx
  801b43:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b46:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b49:	01 c8                	add    %ecx,%eax
  801b4b:	8a 00                	mov    (%eax),%al
  801b4d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b4f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b55:	01 d0                	add    %edx,%eax
  801b57:	8a 00                	mov    (%eax),%al
  801b59:	3c 40                	cmp    $0x40,%al
  801b5b:	7e 25                	jle    801b82 <str2lower+0x5c>
  801b5d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b63:	01 d0                	add    %edx,%eax
  801b65:	8a 00                	mov    (%eax),%al
  801b67:	3c 5a                	cmp    $0x5a,%al
  801b69:	7f 17                	jg     801b82 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b6b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b71:	01 d0                	add    %edx,%eax
  801b73:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b76:	8b 55 08             	mov    0x8(%ebp),%edx
  801b79:	01 ca                	add    %ecx,%edx
  801b7b:	8a 12                	mov    (%edx),%dl
  801b7d:	83 c2 20             	add    $0x20,%edx
  801b80:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b82:	ff 45 fc             	incl   -0x4(%ebp)
  801b85:	ff 75 0c             	pushl  0xc(%ebp)
  801b88:	e8 01 f8 ff ff       	call   80138e <strlen>
  801b8d:	83 c4 04             	add    $0x4,%esp
  801b90:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b93:	7f a6                	jg     801b3b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b95:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b98:	c9                   	leave  
  801b99:	c3                   	ret    

00801b9a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b9a:	55                   	push   %ebp
  801b9b:	89 e5                	mov    %esp,%ebp
  801b9d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801ba0:	a1 08 40 80 00       	mov    0x804008,%eax
  801ba5:	85 c0                	test   %eax,%eax
  801ba7:	74 2d                	je     801bd6 <uheap_init+0x3c>
	{
		buddy_init();
  801ba9:	e8 e8 0c 00 00       	call   802896 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bae:	e8 92 0b 00 00       	call   802745 <sys_get_uheap_strategy>
  801bb3:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801bb8:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801bbf:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bc2:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801bc9:	00 00 80 
		__firstTimeFlag = 0;
  801bcc:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801bd3:	00 00 00 
	}
}
  801bd6:	90                   	nop
  801bd7:	c9                   	leave  
  801bd8:	c3                   	ret    

00801bd9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801bd9:	55                   	push   %ebp
  801bda:	89 e5                	mov    %esp,%ebp
  801bdc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801bdf:	83 ec 0c             	sub    $0xc,%esp
  801be2:	68 00 10 00 00       	push   $0x1000
  801be7:	e8 52 01 00 00       	call   801d3e <malloc>
  801bec:	83 c4 10             	add    $0x10,%esp
  801bef:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801bf2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801bf6:	75 0a                	jne    801c02 <create_buddy_space+0x29>
			return NULL;
  801bf8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bfd:	e9 9f 00 00 00       	jmp    801ca1 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801c02:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c05:	a1 20 41 80 00       	mov    0x804120,%eax
  801c0a:	29 c2                	sub    %eax,%edx
  801c0c:	89 d0                	mov    %edx,%eax
  801c0e:	c1 e8 0c             	shr    $0xc,%eax
  801c11:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801c14:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c17:	01 c0                	add    %eax,%eax
  801c19:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801c20:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801c24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c27:	05 00 08 00 00       	add    $0x800,%eax
  801c2c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801c2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c32:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801c35:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c38:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801c3c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c40:	75 14                	jne    801c56 <create_buddy_space+0x7d>
  801c42:	83 ec 04             	sub    $0x4,%esp
  801c45:	68 48 3b 80 00       	push   $0x803b48
  801c4a:	6a 2f                	push   $0x2f
  801c4c:	68 6b 3b 80 00       	push   $0x803b6b
  801c51:	e8 91 ed ff ff       	call   8009e7 <_panic>
  801c56:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801c5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c5f:	89 50 02             	mov    %edx,0x2(%eax)
  801c62:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c65:	8b 40 02             	mov    0x2(%eax),%eax
  801c68:	85 c0                	test   %eax,%eax
  801c6a:	74 0d                	je     801c79 <create_buddy_space+0xa0>
  801c6c:	a1 10 41 80 00       	mov    0x804110,%eax
  801c71:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c74:	89 50 06             	mov    %edx,0x6(%eax)
  801c77:	eb 08                	jmp    801c81 <create_buddy_space+0xa8>
  801c79:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c7c:	a3 14 41 80 00       	mov    %eax,0x804114
  801c81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c84:	a3 10 41 80 00       	mov    %eax,0x804110
  801c89:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c8c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801c93:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801c98:	40                   	inc    %eax
  801c99:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801c9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ca1:	c9                   	leave  
  801ca2:	c3                   	ret    

00801ca3 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801ca3:	55                   	push   %ebp
  801ca4:	89 e5                	mov    %esp,%ebp
  801ca6:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cac:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801caf:	a1 20 41 80 00       	mov    0x804120,%eax
  801cb4:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cb7:	72 16                	jb     801ccf <delete_buddy_space+0x2c>
  801cb9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801cbe:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cc1:	73 0c                	jae    801ccf <delete_buddy_space+0x2c>
  801cc3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cc6:	25 ff 0f 00 00       	and    $0xfff,%eax
  801ccb:	85 c0                	test   %eax,%eax
  801ccd:	74 14                	je     801ce3 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801ccf:	ff 75 f4             	pushl  -0xc(%ebp)
  801cd2:	68 78 3b 80 00       	push   $0x803b78
  801cd7:	6a 3e                	push   $0x3e
  801cd9:	68 6b 3b 80 00       	push   $0x803b6b
  801cde:	e8 04 ed ff ff       	call   8009e7 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801ce3:	a1 20 41 80 00       	mov    0x804120,%eax
  801ce8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801ceb:	29 c2                	sub    %eax,%edx
  801ced:	89 d0                	mov    %edx,%eax
  801cef:	c1 e8 0c             	shr    $0xc,%eax
  801cf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801cf5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cf8:	01 c0                	add    %eax,%eax
  801cfa:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801d01:	c1 e8 1c             	shr    $0x1c,%eax
  801d04:	83 f8 02             	cmp    $0x2,%eax
  801d07:	74 14                	je     801d1d <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801d09:	ff 75 f4             	pushl  -0xc(%ebp)
  801d0c:	68 a4 3b 80 00       	push   $0x803ba4
  801d11:	6a 41                	push   $0x41
  801d13:	68 6b 3b 80 00       	push   $0x803b6b
  801d18:	e8 ca ec ff ff       	call   8009e7 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801d1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d20:	01 c0                	add    %eax,%eax
  801d22:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801d29:	01 00 00 10 
		free(va);
  801d2d:	83 ec 0c             	sub    $0xc,%esp
  801d30:	ff 75 08             	pushl  0x8(%ebp)
  801d33:	e8 8e 02 00 00       	call   801fc6 <free>
  801d38:	83 c4 10             	add    $0x10,%esp
}
  801d3b:	90                   	nop
  801d3c:	c9                   	leave  
  801d3d:	c3                   	ret    

00801d3e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d3e:	55                   	push   %ebp
  801d3f:	89 e5                	mov    %esp,%ebp
  801d41:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d44:	e8 51 fe ff ff       	call   801b9a <uheap_init>
	if (size == 0) return NULL ;
  801d49:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d4d:	75 0a                	jne    801d59 <malloc+0x1b>
  801d4f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d54:	e9 6b 02 00 00       	jmp    801fc4 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801d59:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801d60:	77 13                	ja     801d75 <malloc+0x37>
			return alloc_block(size);
  801d62:	83 ec 0c             	sub    $0xc,%esp
  801d65:	ff 75 08             	pushl  0x8(%ebp)
  801d68:	e8 e4 0b 00 00       	call   802951 <alloc_block>
  801d6d:	83 c4 10             	add    $0x10,%esp
  801d70:	e9 4f 02 00 00       	jmp    801fc4 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801d75:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d7c:	76 0a                	jbe    801d88 <malloc+0x4a>
			return NULL;
  801d7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d83:	e9 3c 02 00 00       	jmp    801fc4 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801d88:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d8f:	8b 55 08             	mov    0x8(%ebp),%edx
  801d92:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d95:	01 d0                	add    %edx,%eax
  801d97:	48                   	dec    %eax
  801d98:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d9b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d9e:	ba 00 00 00 00       	mov    $0x0,%edx
  801da3:	f7 75 d4             	divl   -0x2c(%ebp)
  801da6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801da9:	29 d0                	sub    %edx,%eax
  801dab:	c1 e8 0c             	shr    $0xc,%eax
  801dae:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801db1:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801db8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801dbb:	01 c0                	add    %eax,%eax
  801dbd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801dc0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801dc3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dca:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dcd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801dd4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801ddb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801de2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801de9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801df0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801df7:	eb 64                	jmp    801e5d <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801df9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dfc:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e01:	01 c0                	add    %eax,%eax
  801e03:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e0a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801e0f:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801e12:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e15:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e18:	75 0e                	jne    801e28 <malloc+0xea>
			{
				exLink = cur;
  801e1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1d:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801e20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e23:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801e26:	eb 3b                	jmp    801e63 <malloc+0x125>
			}
			if (len > wLen)
  801e28:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e2b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801e2e:	76 12                	jbe    801e42 <malloc+0x104>
			{
				wLen = len;
  801e30:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801e36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e39:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801e3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e3f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801e42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e45:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801e48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e50:	01 c0                	add    %eax,%eax
  801e52:	40                   	inc    %eax
  801e53:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e5a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801e5d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e61:	75 96                	jne    801df9 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801e63:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e67:	74 4f                	je     801eb8 <malloc+0x17a>
		{
			idx = exLink - 1;
  801e69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e6c:	48                   	dec    %eax
  801e6d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801e70:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e74:	75 1c                	jne    801e92 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801e76:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e79:	01 c0                	add    %eax,%eax
  801e7b:	40                   	inc    %eax
  801e7c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801e83:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801e86:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801e8d:	e9 e2 00 00 00       	jmp    801f74 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801e92:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e95:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e9a:	01 c0                	add    %eax,%eax
  801e9c:	8d 50 01             	lea    0x1(%eax),%edx
  801e9f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ea2:	01 c0                	add    %eax,%eax
  801ea4:	40                   	inc    %eax
  801ea5:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801eac:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801eb3:	e9 bc 00 00 00       	jmp    801f74 <malloc+0x236>
		}
		else if (wLen > need)
  801eb8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ebb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801ebe:	76 77                	jbe    801f37 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801ec0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ec3:	48                   	dec    %eax
  801ec4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801ec7:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801eca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ecd:	01 d0                	add    %edx,%eax
  801ecf:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801ed2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ed5:	01 c0                	add    %eax,%eax
  801ed7:	89 c2                	mov    %eax,%edx
  801ed9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801edc:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801edf:	0d 00 00 00 30       	or     $0x30000000,%eax
  801ee4:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801eeb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801eee:	01 c0                	add    %eax,%eax
  801ef0:	8d 50 01             	lea    0x1(%eax),%edx
  801ef3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ef6:	01 c0                	add    %eax,%eax
  801ef8:	40                   	inc    %eax
  801ef9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f00:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801f07:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801f0b:	75 12                	jne    801f1f <malloc+0x1e1>
				__uhm[head] = r + 1;
  801f0d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801f10:	8d 50 01             	lea    0x1(%eax),%edx
  801f13:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f16:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f1d:	eb 55                	jmp    801f74 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801f1f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f22:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801f27:	01 c0                	add    %eax,%eax
  801f29:	40                   	inc    %eax
  801f2a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801f2d:	42                   	inc    %edx
  801f2e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f35:	eb 3d                	jmp    801f74 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801f37:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801f3d:	a1 20 41 80 00       	mov    0x804120,%eax
  801f42:	29 c2                	sub    %eax,%edx
  801f44:	89 d0                	mov    %edx,%eax
  801f46:	c1 e8 0c             	shr    $0xc,%eax
  801f49:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801f4c:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801f4f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f52:	01 d0                	add    %edx,%eax
  801f54:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f57:	76 07                	jbe    801f60 <malloc+0x222>
				return NULL;
  801f59:	b8 00 00 00 00       	mov    $0x0,%eax
  801f5e:	eb 64                	jmp    801fc4 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801f60:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f63:	c1 e0 0c             	shl    $0xc,%eax
  801f66:	89 c2                	mov    %eax,%edx
  801f68:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f6d:	01 d0                	add    %edx,%eax
  801f6f:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801f74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f77:	01 c0                	add    %eax,%eax
  801f79:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801f7c:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801f82:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801f89:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f8c:	01 c0                	add    %eax,%eax
  801f8e:	40                   	inc    %eax
  801f8f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f96:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801f9a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f9d:	c1 e0 0c             	shl    $0xc,%eax
  801fa0:	89 c2                	mov    %eax,%edx
  801fa2:	a1 20 41 80 00       	mov    0x804120,%eax
  801fa7:	01 d0                	add    %edx,%eax
  801fa9:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801fac:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801faf:	c1 e0 0c             	shl    $0xc,%eax
  801fb2:	83 ec 08             	sub    $0x8,%esp
  801fb5:	50                   	push   %eax
  801fb6:	ff 75 b8             	pushl  -0x48(%ebp)
  801fb9:	e8 bc 08 00 00       	call   80287a <sys_allocate_user_mem>
  801fbe:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801fc1:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801fc4:	c9                   	leave  
  801fc5:	c3                   	ret    

00801fc6 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fc6:	55                   	push   %ebp
  801fc7:	89 e5                	mov    %esp,%ebp
  801fc9:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801fcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801fd2:	a1 20 41 80 00       	mov    0x804120,%eax
  801fd7:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801fda:	72 0a                	jb     801fe6 <free+0x20>
  801fdc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801fe1:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801fe4:	72 17                	jb     801ffd <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801fe6:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fe9:	68 d8 3b 80 00       	push   $0x803bd8
  801fee:	68 a8 00 00 00       	push   $0xa8
  801ff3:	68 6b 3b 80 00       	push   $0x803b6b
  801ff8:	e8 ea e9 ff ff       	call   8009e7 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801ffd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802000:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802003:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802006:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80200b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  80200e:	a1 20 41 80 00       	mov    0x804120,%eax
  802013:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802016:	29 c2                	sub    %eax,%edx
  802018:	89 d0                	mov    %edx,%eax
  80201a:	c1 e8 0c             	shr    $0xc,%eax
  80201d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  802020:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802023:	01 c0                	add    %eax,%eax
  802025:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80202c:	c1 e8 1c             	shr    $0x1c,%eax
  80202f:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  802032:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  802036:	75 1b                	jne    802053 <free+0x8d>
  802038:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80203b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80203e:	74 13                	je     802053 <free+0x8d>
		{
			free_block(virtual_address);
  802040:	83 ec 0c             	sub    $0xc,%esp
  802043:	ff 75 08             	pushl  0x8(%ebp)
  802046:	e8 d5 0b 00 00       	call   802c20 <free_block>
  80204b:	83 c4 10             	add    $0x10,%esp
			return;
  80204e:	e9 58 02 00 00       	jmp    8022ab <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  802053:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802057:	75 08                	jne    802061 <free+0x9b>
  802059:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80205c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80205f:	74 17                	je     802078 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  802061:	ff 75 d4             	pushl  -0x2c(%ebp)
  802064:	68 d8 3b 80 00       	push   $0x803bd8
  802069:	68 b4 00 00 00       	push   $0xb4
  80206e:	68 6b 3b 80 00       	push   $0x803b6b
  802073:	e8 6f e9 ff ff       	call   8009e7 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802078:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80207b:	01 c0                	add    %eax,%eax
  80207d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802084:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802089:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80208c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80208f:	c1 e0 0c             	shl    $0xc,%eax
  802092:	83 ec 08             	sub    $0x8,%esp
  802095:	50                   	push   %eax
  802096:	ff 75 d4             	pushl  -0x2c(%ebp)
  802099:	e8 c0 07 00 00       	call   80285e <sys_free_user_mem>
  80209e:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8020a1:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  8020a8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8020ab:	01 c0                	add    %eax,%eax
  8020ad:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8020b0:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8020b6:	a1 20 41 80 00       	mov    0x804120,%eax
  8020bb:	29 c2                	sub    %eax,%edx
  8020bd:	89 d0                	mov    %edx,%eax
  8020bf:	c1 e8 0c             	shr    $0xc,%eax
  8020c2:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8020c5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8020cc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8020d3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8020d6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020dd:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8020e0:	eb 21                	jmp    802103 <free+0x13d>
		{
			pp = prv;
  8020e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8020e8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8020ee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020f1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8020f6:	01 c0                	add    %eax,%eax
  8020f8:	40                   	inc    %eax
  8020f9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802100:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  802103:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802107:	74 09                	je     802112 <free+0x14c>
  802109:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80210c:	48                   	dec    %eax
  80210d:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802110:	72 d0                	jb     8020e2 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  802112:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802115:	01 c0                	add    %eax,%eax
  802117:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80211e:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  802122:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802125:	01 c0                	add    %eax,%eax
  802127:	40                   	inc    %eax
  802128:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80212f:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  802133:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802136:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802139:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80213c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80213f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802142:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802145:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802148:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  80214b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80214f:	74 6b                	je     8021bc <free+0x1f6>
  802151:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802154:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802157:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80215a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80215d:	01 d0                	add    %edx,%eax
  80215f:	39 c1                	cmp    %eax,%ecx
  802161:	75 59                	jne    8021bc <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802163:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802166:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80216b:	01 c0                	add    %eax,%eax
  80216d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802174:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802179:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  80217c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80217f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802184:	01 c0                	add    %eax,%eax
  802186:	40                   	inc    %eax
  802187:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80218e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  802191:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802194:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802199:	01 c0                	add    %eax,%eax
  80219b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021a2:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  8021a6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8021a9:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021ae:	01 c0                	add    %eax,%eax
  8021b0:	40                   	inc    %eax
  8021b1:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021b8:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8021bc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8021c0:	74 44                	je     802206 <free+0x240>
  8021c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021c5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021ca:	01 c0                	add    %eax,%eax
  8021cc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021d3:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021d8:	89 c2                	mov    %eax,%edx
  8021da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021dd:	01 d0                	add    %edx,%eax
  8021df:	48                   	dec    %eax
  8021e0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021e3:	75 21                	jne    802206 <free+0x240>
		{
			start = prv - 1;
  8021e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e8:	48                   	dec    %eax
  8021e9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8021ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021ef:	01 c0                	add    %eax,%eax
  8021f1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021f8:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021fd:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  802200:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802203:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  802206:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802209:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80220c:	01 d0                	add    %edx,%eax
  80220e:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  802211:	75 3e                	jne    802251 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  802213:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802216:	01 c0                	add    %eax,%eax
  802218:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80221f:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  802223:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802226:	01 c0                	add    %eax,%eax
  802228:	40                   	inc    %eax
  802229:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802230:	00 00 00 00 
			link = 0;
  802234:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  80223b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80223e:	c1 e0 0c             	shl    $0xc,%eax
  802241:	89 c2                	mov    %eax,%edx
  802243:	a1 20 41 80 00       	mov    0x804120,%eax
  802248:	01 d0                	add    %edx,%eax
  80224a:	a3 4c 40 80 00       	mov    %eax,0x80404c
  80224f:	eb 2e                	jmp    80227f <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  802251:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802254:	01 c0                	add    %eax,%eax
  802256:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802259:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  80225f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  802266:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802269:	01 c0                	add    %eax,%eax
  80226b:	8d 50 01             	lea    0x1(%eax),%edx
  80226e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802271:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  802278:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80227b:	40                   	inc    %eax
  80227c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  80227f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802283:	75 0f                	jne    802294 <free+0x2ce>
			__uhm[head] = link;
  802285:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802288:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80228b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802292:	eb 17                	jmp    8022ab <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  802294:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802297:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80229c:	01 c0                	add    %eax,%eax
  80229e:	8d 50 01             	lea    0x1(%eax),%edx
  8022a1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8022a4:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  8022ab:	c9                   	leave  
  8022ac:	c3                   	ret    

008022ad <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022ad:	55                   	push   %ebp
  8022ae:	89 e5                	mov    %esp,%ebp
  8022b0:	83 ec 18             	sub    $0x18,%esp
  8022b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8022b6:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022b9:	e8 dc f8 ff ff       	call   801b9a <uheap_init>
	if (size == 0) return NULL ;
  8022be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022c2:	75 07                	jne    8022cb <smalloc+0x1e>
  8022c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c9:	eb 17                	jmp    8022e2 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8022cb:	83 ec 04             	sub    $0x4,%esp
  8022ce:	68 fc 3b 80 00       	push   $0x803bfc
  8022d3:	68 fa 00 00 00       	push   $0xfa
  8022d8:	68 6b 3b 80 00       	push   $0x803b6b
  8022dd:	e8 05 e7 ff ff       	call   8009e7 <_panic>
}
  8022e2:	c9                   	leave  
  8022e3:	c3                   	ret    

008022e4 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022e4:	55                   	push   %ebp
  8022e5:	89 e5                	mov    %esp,%ebp
  8022e7:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022ea:	e8 ab f8 ff ff       	call   801b9a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8022ef:	83 ec 04             	sub    $0x4,%esp
  8022f2:	68 24 3c 80 00       	push   $0x803c24
  8022f7:	68 0a 01 00 00       	push   $0x10a
  8022fc:	68 6b 3b 80 00       	push   $0x803b6b
  802301:	e8 e1 e6 ff ff       	call   8009e7 <_panic>

00802306 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802306:	55                   	push   %ebp
  802307:	89 e5                	mov    %esp,%ebp
  802309:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80230c:	83 ec 04             	sub    $0x4,%esp
  80230f:	68 48 3c 80 00       	push   $0x803c48
  802314:	68 19 01 00 00       	push   $0x119
  802319:	68 6b 3b 80 00       	push   $0x803b6b
  80231e:	e8 c4 e6 ff ff       	call   8009e7 <_panic>

00802323 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802323:	55                   	push   %ebp
  802324:	89 e5                	mov    %esp,%ebp
  802326:	57                   	push   %edi
  802327:	56                   	push   %esi
  802328:	53                   	push   %ebx
  802329:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80232c:	8b 45 08             	mov    0x8(%ebp),%eax
  80232f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802332:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802335:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802338:	8b 7d 18             	mov    0x18(%ebp),%edi
  80233b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80233e:	cd 30                	int    $0x30
  802340:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802343:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802346:	83 c4 10             	add    $0x10,%esp
  802349:	5b                   	pop    %ebx
  80234a:	5e                   	pop    %esi
  80234b:	5f                   	pop    %edi
  80234c:	5d                   	pop    %ebp
  80234d:	c3                   	ret    

0080234e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80234e:	55                   	push   %ebp
  80234f:	89 e5                	mov    %esp,%ebp
  802351:	83 ec 04             	sub    $0x4,%esp
  802354:	8b 45 10             	mov    0x10(%ebp),%eax
  802357:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80235a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80235d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802361:	8b 45 08             	mov    0x8(%ebp),%eax
  802364:	6a 00                	push   $0x0
  802366:	51                   	push   %ecx
  802367:	52                   	push   %edx
  802368:	ff 75 0c             	pushl  0xc(%ebp)
  80236b:	50                   	push   %eax
  80236c:	6a 00                	push   $0x0
  80236e:	e8 b0 ff ff ff       	call   802323 <syscall>
  802373:	83 c4 18             	add    $0x18,%esp
}
  802376:	90                   	nop
  802377:	c9                   	leave  
  802378:	c3                   	ret    

00802379 <sys_cgetc>:

int
sys_cgetc(void)
{
  802379:	55                   	push   %ebp
  80237a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80237c:	6a 00                	push   $0x0
  80237e:	6a 00                	push   $0x0
  802380:	6a 00                	push   $0x0
  802382:	6a 00                	push   $0x0
  802384:	6a 00                	push   $0x0
  802386:	6a 02                	push   $0x2
  802388:	e8 96 ff ff ff       	call   802323 <syscall>
  80238d:	83 c4 18             	add    $0x18,%esp
}
  802390:	c9                   	leave  
  802391:	c3                   	ret    

00802392 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802392:	55                   	push   %ebp
  802393:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802395:	6a 00                	push   $0x0
  802397:	6a 00                	push   $0x0
  802399:	6a 00                	push   $0x0
  80239b:	6a 00                	push   $0x0
  80239d:	6a 00                	push   $0x0
  80239f:	6a 03                	push   $0x3
  8023a1:	e8 7d ff ff ff       	call   802323 <syscall>
  8023a6:	83 c4 18             	add    $0x18,%esp
}
  8023a9:	90                   	nop
  8023aa:	c9                   	leave  
  8023ab:	c3                   	ret    

008023ac <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023ac:	55                   	push   %ebp
  8023ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023af:	6a 00                	push   $0x0
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 00                	push   $0x0
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 04                	push   $0x4
  8023bb:	e8 63 ff ff ff       	call   802323 <syscall>
  8023c0:	83 c4 18             	add    $0x18,%esp
}
  8023c3:	90                   	nop
  8023c4:	c9                   	leave  
  8023c5:	c3                   	ret    

008023c6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023c6:	55                   	push   %ebp
  8023c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023cf:	6a 00                	push   $0x0
  8023d1:	6a 00                	push   $0x0
  8023d3:	6a 00                	push   $0x0
  8023d5:	52                   	push   %edx
  8023d6:	50                   	push   %eax
  8023d7:	6a 08                	push   $0x8
  8023d9:	e8 45 ff ff ff       	call   802323 <syscall>
  8023de:	83 c4 18             	add    $0x18,%esp
}
  8023e1:	c9                   	leave  
  8023e2:	c3                   	ret    

008023e3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023e3:	55                   	push   %ebp
  8023e4:	89 e5                	mov    %esp,%ebp
  8023e6:	56                   	push   %esi
  8023e7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023e8:	8b 75 18             	mov    0x18(%ebp),%esi
  8023eb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023ee:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f7:	56                   	push   %esi
  8023f8:	53                   	push   %ebx
  8023f9:	51                   	push   %ecx
  8023fa:	52                   	push   %edx
  8023fb:	50                   	push   %eax
  8023fc:	6a 09                	push   $0x9
  8023fe:	e8 20 ff ff ff       	call   802323 <syscall>
  802403:	83 c4 18             	add    $0x18,%esp
}
  802406:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802409:	5b                   	pop    %ebx
  80240a:	5e                   	pop    %esi
  80240b:	5d                   	pop    %ebp
  80240c:	c3                   	ret    

0080240d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80240d:	55                   	push   %ebp
  80240e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802410:	6a 00                	push   $0x0
  802412:	6a 00                	push   $0x0
  802414:	6a 00                	push   $0x0
  802416:	6a 00                	push   $0x0
  802418:	ff 75 08             	pushl  0x8(%ebp)
  80241b:	6a 0a                	push   $0xa
  80241d:	e8 01 ff ff ff       	call   802323 <syscall>
  802422:	83 c4 18             	add    $0x18,%esp
}
  802425:	c9                   	leave  
  802426:	c3                   	ret    

00802427 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802427:	55                   	push   %ebp
  802428:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80242a:	6a 00                	push   $0x0
  80242c:	6a 00                	push   $0x0
  80242e:	6a 00                	push   $0x0
  802430:	ff 75 0c             	pushl  0xc(%ebp)
  802433:	ff 75 08             	pushl  0x8(%ebp)
  802436:	6a 0b                	push   $0xb
  802438:	e8 e6 fe ff ff       	call   802323 <syscall>
  80243d:	83 c4 18             	add    $0x18,%esp
}
  802440:	c9                   	leave  
  802441:	c3                   	ret    

00802442 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802442:	55                   	push   %ebp
  802443:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	6a 00                	push   $0x0
  80244b:	6a 00                	push   $0x0
  80244d:	6a 00                	push   $0x0
  80244f:	6a 0c                	push   $0xc
  802451:	e8 cd fe ff ff       	call   802323 <syscall>
  802456:	83 c4 18             	add    $0x18,%esp
}
  802459:	c9                   	leave  
  80245a:	c3                   	ret    

0080245b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80245b:	55                   	push   %ebp
  80245c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	6a 00                	push   $0x0
  802468:	6a 0d                	push   $0xd
  80246a:	e8 b4 fe ff ff       	call   802323 <syscall>
  80246f:	83 c4 18             	add    $0x18,%esp
}
  802472:	c9                   	leave  
  802473:	c3                   	ret    

00802474 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	6a 0e                	push   $0xe
  802483:	e8 9b fe ff ff       	call   802323 <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	c9                   	leave  
  80248c:	c3                   	ret    

0080248d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80248d:	55                   	push   %ebp
  80248e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 0f                	push   $0xf
  80249c:	e8 82 fe ff ff       	call   802323 <syscall>
  8024a1:	83 c4 18             	add    $0x18,%esp
}
  8024a4:	c9                   	leave  
  8024a5:	c3                   	ret    

008024a6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024a6:	55                   	push   %ebp
  8024a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024a9:	6a 00                	push   $0x0
  8024ab:	6a 00                	push   $0x0
  8024ad:	6a 00                	push   $0x0
  8024af:	6a 00                	push   $0x0
  8024b1:	ff 75 08             	pushl  0x8(%ebp)
  8024b4:	6a 10                	push   $0x10
  8024b6:	e8 68 fe ff ff       	call   802323 <syscall>
  8024bb:	83 c4 18             	add    $0x18,%esp
}
  8024be:	c9                   	leave  
  8024bf:	c3                   	ret    

008024c0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024c0:	55                   	push   %ebp
  8024c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 00                	push   $0x0
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 11                	push   $0x11
  8024cf:	e8 4f fe ff ff       	call   802323 <syscall>
  8024d4:	83 c4 18             	add    $0x18,%esp
}
  8024d7:	90                   	nop
  8024d8:	c9                   	leave  
  8024d9:	c3                   	ret    

008024da <sys_cputc>:

void
sys_cputc(const char c)
{
  8024da:	55                   	push   %ebp
  8024db:	89 e5                	mov    %esp,%ebp
  8024dd:	83 ec 04             	sub    $0x4,%esp
  8024e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024e6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 00                	push   $0x0
  8024ee:	6a 00                	push   $0x0
  8024f0:	6a 00                	push   $0x0
  8024f2:	50                   	push   %eax
  8024f3:	6a 01                	push   $0x1
  8024f5:	e8 29 fe ff ff       	call   802323 <syscall>
  8024fa:	83 c4 18             	add    $0x18,%esp
}
  8024fd:	90                   	nop
  8024fe:	c9                   	leave  
  8024ff:	c3                   	ret    

00802500 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802500:	55                   	push   %ebp
  802501:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 00                	push   $0x0
  802509:	6a 00                	push   $0x0
  80250b:	6a 00                	push   $0x0
  80250d:	6a 14                	push   $0x14
  80250f:	e8 0f fe ff ff       	call   802323 <syscall>
  802514:	83 c4 18             	add    $0x18,%esp
}
  802517:	90                   	nop
  802518:	c9                   	leave  
  802519:	c3                   	ret    

0080251a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80251a:	55                   	push   %ebp
  80251b:	89 e5                	mov    %esp,%ebp
  80251d:	83 ec 04             	sub    $0x4,%esp
  802520:	8b 45 10             	mov    0x10(%ebp),%eax
  802523:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802526:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802529:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80252d:	8b 45 08             	mov    0x8(%ebp),%eax
  802530:	6a 00                	push   $0x0
  802532:	51                   	push   %ecx
  802533:	52                   	push   %edx
  802534:	ff 75 0c             	pushl  0xc(%ebp)
  802537:	50                   	push   %eax
  802538:	6a 15                	push   $0x15
  80253a:	e8 e4 fd ff ff       	call   802323 <syscall>
  80253f:	83 c4 18             	add    $0x18,%esp
}
  802542:	c9                   	leave  
  802543:	c3                   	ret    

00802544 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802544:	55                   	push   %ebp
  802545:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802547:	8b 55 10             	mov    0x10(%ebp),%edx
  80254a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	52                   	push   %edx
  802552:	50                   	push   %eax
  802553:	ff 75 08             	pushl  0x8(%ebp)
  802556:	6a 16                	push   $0x16
  802558:	e8 c6 fd ff ff       	call   802323 <syscall>
  80255d:	83 c4 18             	add    $0x18,%esp
}
  802560:	c9                   	leave  
  802561:	c3                   	ret    

00802562 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802562:	55                   	push   %ebp
  802563:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802565:	8b 55 0c             	mov    0xc(%ebp),%edx
  802568:	8b 45 08             	mov    0x8(%ebp),%eax
  80256b:	6a 00                	push   $0x0
  80256d:	6a 00                	push   $0x0
  80256f:	6a 00                	push   $0x0
  802571:	52                   	push   %edx
  802572:	50                   	push   %eax
  802573:	6a 17                	push   $0x17
  802575:	e8 a9 fd ff ff       	call   802323 <syscall>
  80257a:	83 c4 18             	add    $0x18,%esp
}
  80257d:	c9                   	leave  
  80257e:	c3                   	ret    

0080257f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80257f:	55                   	push   %ebp
  802580:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802582:	8b 55 0c             	mov    0xc(%ebp),%edx
  802585:	8b 45 08             	mov    0x8(%ebp),%eax
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	52                   	push   %edx
  80258f:	50                   	push   %eax
  802590:	6a 18                	push   $0x18
  802592:	e8 8c fd ff ff       	call   802323 <syscall>
  802597:	83 c4 18             	add    $0x18,%esp
}
  80259a:	c9                   	leave  
  80259b:	c3                   	ret    

0080259c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80259c:	55                   	push   %ebp
  80259d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80259f:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a2:	6a 00                	push   $0x0
  8025a4:	ff 75 14             	pushl  0x14(%ebp)
  8025a7:	ff 75 10             	pushl  0x10(%ebp)
  8025aa:	ff 75 0c             	pushl  0xc(%ebp)
  8025ad:	50                   	push   %eax
  8025ae:	6a 19                	push   $0x19
  8025b0:	e8 6e fd ff ff       	call   802323 <syscall>
  8025b5:	83 c4 18             	add    $0x18,%esp
}
  8025b8:	c9                   	leave  
  8025b9:	c3                   	ret    

008025ba <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025ba:	55                   	push   %ebp
  8025bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	50                   	push   %eax
  8025c9:	6a 1a                	push   $0x1a
  8025cb:	e8 53 fd ff ff       	call   802323 <syscall>
  8025d0:	83 c4 18             	add    $0x18,%esp
}
  8025d3:	90                   	nop
  8025d4:	c9                   	leave  
  8025d5:	c3                   	ret    

008025d6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025d6:	55                   	push   %ebp
  8025d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	50                   	push   %eax
  8025e5:	6a 1b                	push   $0x1b
  8025e7:	e8 37 fd ff ff       	call   802323 <syscall>
  8025ec:	83 c4 18             	add    $0x18,%esp
}
  8025ef:	c9                   	leave  
  8025f0:	c3                   	ret    

008025f1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025f1:	55                   	push   %ebp
  8025f2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	6a 00                	push   $0x0
  8025fe:	6a 05                	push   $0x5
  802600:	e8 1e fd ff ff       	call   802323 <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	c9                   	leave  
  802609:	c3                   	ret    

0080260a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80260a:	55                   	push   %ebp
  80260b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 00                	push   $0x0
  802617:	6a 06                	push   $0x6
  802619:	e8 05 fd ff ff       	call   802323 <syscall>
  80261e:	83 c4 18             	add    $0x18,%esp
}
  802621:	c9                   	leave  
  802622:	c3                   	ret    

00802623 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802626:	6a 00                	push   $0x0
  802628:	6a 00                	push   $0x0
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	6a 07                	push   $0x7
  802632:	e8 ec fc ff ff       	call   802323 <syscall>
  802637:	83 c4 18             	add    $0x18,%esp
}
  80263a:	c9                   	leave  
  80263b:	c3                   	ret    

0080263c <sys_exit_env>:


void sys_exit_env(void)
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	6a 00                	push   $0x0
  802649:	6a 1c                	push   $0x1c
  80264b:	e8 d3 fc ff ff       	call   802323 <syscall>
  802650:	83 c4 18             	add    $0x18,%esp
}
  802653:	90                   	nop
  802654:	c9                   	leave  
  802655:	c3                   	ret    

00802656 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802656:	55                   	push   %ebp
  802657:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802659:	6a 00                	push   $0x0
  80265b:	6a 00                	push   $0x0
  80265d:	ff 75 10             	pushl  0x10(%ebp)
  802660:	ff 75 0c             	pushl  0xc(%ebp)
  802663:	ff 75 08             	pushl  0x8(%ebp)
  802666:	6a 13                	push   $0x13
  802668:	e8 b6 fc ff ff       	call   802323 <syscall>
  80266d:	83 c4 18             	add    $0x18,%esp
	return ;
  802670:	90                   	nop
}
  802671:	c9                   	leave  
  802672:	c3                   	ret    

00802673 <sys_rcr2>:
uint32 sys_rcr2()
{
  802673:	55                   	push   %ebp
  802674:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	6a 1e                	push   $0x1e
  802682:	e8 9c fc ff ff       	call   802323 <syscall>
  802687:	83 c4 18             	add    $0x18,%esp
}
  80268a:	c9                   	leave  
  80268b:	c3                   	ret    

0080268c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80268c:	55                   	push   %ebp
  80268d:	89 e5                	mov    %esp,%ebp
  80268f:	83 ec 04             	sub    $0x4,%esp
  802692:	8b 45 08             	mov    0x8(%ebp),%eax
  802695:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802698:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80269c:	6a 00                	push   $0x0
  80269e:	6a 00                	push   $0x0
  8026a0:	6a 00                	push   $0x0
  8026a2:	6a 00                	push   $0x0
  8026a4:	50                   	push   %eax
  8026a5:	6a 1f                	push   $0x1f
  8026a7:	e8 77 fc ff ff       	call   802323 <syscall>
  8026ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8026af:	90                   	nop
}
  8026b0:	c9                   	leave  
  8026b1:	c3                   	ret    

008026b2 <rsttst>:
void rsttst()
{
  8026b2:	55                   	push   %ebp
  8026b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 00                	push   $0x0
  8026bb:	6a 00                	push   $0x0
  8026bd:	6a 00                	push   $0x0
  8026bf:	6a 21                	push   $0x21
  8026c1:	e8 5d fc ff ff       	call   802323 <syscall>
  8026c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c9:	90                   	nop
}
  8026ca:	c9                   	leave  
  8026cb:	c3                   	ret    

008026cc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026cc:	55                   	push   %ebp
  8026cd:	89 e5                	mov    %esp,%ebp
  8026cf:	83 ec 04             	sub    $0x4,%esp
  8026d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8026d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026d8:	8b 55 18             	mov    0x18(%ebp),%edx
  8026db:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026df:	52                   	push   %edx
  8026e0:	50                   	push   %eax
  8026e1:	ff 75 10             	pushl  0x10(%ebp)
  8026e4:	ff 75 0c             	pushl  0xc(%ebp)
  8026e7:	ff 75 08             	pushl  0x8(%ebp)
  8026ea:	6a 20                	push   $0x20
  8026ec:	e8 32 fc ff ff       	call   802323 <syscall>
  8026f1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026f4:	90                   	nop
}
  8026f5:	c9                   	leave  
  8026f6:	c3                   	ret    

008026f7 <chktst>:
void chktst(uint32 n)
{
  8026f7:	55                   	push   %ebp
  8026f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026fa:	6a 00                	push   $0x0
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	ff 75 08             	pushl  0x8(%ebp)
  802705:	6a 22                	push   $0x22
  802707:	e8 17 fc ff ff       	call   802323 <syscall>
  80270c:	83 c4 18             	add    $0x18,%esp
	return ;
  80270f:	90                   	nop
}
  802710:	c9                   	leave  
  802711:	c3                   	ret    

00802712 <inctst>:

void inctst()
{
  802712:	55                   	push   %ebp
  802713:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	6a 00                	push   $0x0
  80271f:	6a 23                	push   $0x23
  802721:	e8 fd fb ff ff       	call   802323 <syscall>
  802726:	83 c4 18             	add    $0x18,%esp
	return ;
  802729:	90                   	nop
}
  80272a:	c9                   	leave  
  80272b:	c3                   	ret    

0080272c <gettst>:
uint32 gettst()
{
  80272c:	55                   	push   %ebp
  80272d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	6a 00                	push   $0x0
  802735:	6a 00                	push   $0x0
  802737:	6a 00                	push   $0x0
  802739:	6a 24                	push   $0x24
  80273b:	e8 e3 fb ff ff       	call   802323 <syscall>
  802740:	83 c4 18             	add    $0x18,%esp
}
  802743:	c9                   	leave  
  802744:	c3                   	ret    

00802745 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802745:	55                   	push   %ebp
  802746:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 25                	push   $0x25
  802754:	e8 ca fb ff ff       	call   802323 <syscall>
  802759:	83 c4 18             	add    $0x18,%esp
  80275c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802761:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802766:	c9                   	leave  
  802767:	c3                   	ret    

00802768 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802768:	55                   	push   %ebp
  802769:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80276b:	8b 45 08             	mov    0x8(%ebp),%eax
  80276e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802773:	6a 00                	push   $0x0
  802775:	6a 00                	push   $0x0
  802777:	6a 00                	push   $0x0
  802779:	6a 00                	push   $0x0
  80277b:	ff 75 08             	pushl  0x8(%ebp)
  80277e:	6a 26                	push   $0x26
  802780:	e8 9e fb ff ff       	call   802323 <syscall>
  802785:	83 c4 18             	add    $0x18,%esp
	return ;
  802788:	90                   	nop
}
  802789:	c9                   	leave  
  80278a:	c3                   	ret    

0080278b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80278b:	55                   	push   %ebp
  80278c:	89 e5                	mov    %esp,%ebp
  80278e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80278f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802792:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802795:	8b 55 0c             	mov    0xc(%ebp),%edx
  802798:	8b 45 08             	mov    0x8(%ebp),%eax
  80279b:	6a 00                	push   $0x0
  80279d:	53                   	push   %ebx
  80279e:	51                   	push   %ecx
  80279f:	52                   	push   %edx
  8027a0:	50                   	push   %eax
  8027a1:	6a 27                	push   $0x27
  8027a3:	e8 7b fb ff ff       	call   802323 <syscall>
  8027a8:	83 c4 18             	add    $0x18,%esp
}
  8027ab:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027ae:	c9                   	leave  
  8027af:	c3                   	ret    

008027b0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027b0:	55                   	push   %ebp
  8027b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b9:	6a 00                	push   $0x0
  8027bb:	6a 00                	push   $0x0
  8027bd:	6a 00                	push   $0x0
  8027bf:	52                   	push   %edx
  8027c0:	50                   	push   %eax
  8027c1:	6a 28                	push   $0x28
  8027c3:	e8 5b fb ff ff       	call   802323 <syscall>
  8027c8:	83 c4 18             	add    $0x18,%esp
}
  8027cb:	c9                   	leave  
  8027cc:	c3                   	ret    

008027cd <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027cd:	55                   	push   %ebp
  8027ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027d0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d9:	6a 00                	push   $0x0
  8027db:	51                   	push   %ecx
  8027dc:	ff 75 10             	pushl  0x10(%ebp)
  8027df:	52                   	push   %edx
  8027e0:	50                   	push   %eax
  8027e1:	6a 29                	push   $0x29
  8027e3:	e8 3b fb ff ff       	call   802323 <syscall>
  8027e8:	83 c4 18             	add    $0x18,%esp
}
  8027eb:	c9                   	leave  
  8027ec:	c3                   	ret    

008027ed <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8027ed:	55                   	push   %ebp
  8027ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	ff 75 10             	pushl  0x10(%ebp)
  8027f7:	ff 75 0c             	pushl  0xc(%ebp)
  8027fa:	ff 75 08             	pushl  0x8(%ebp)
  8027fd:	6a 12                	push   $0x12
  8027ff:	e8 1f fb ff ff       	call   802323 <syscall>
  802804:	83 c4 18             	add    $0x18,%esp
	return ;
  802807:	90                   	nop
}
  802808:	c9                   	leave  
  802809:	c3                   	ret    

0080280a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80280a:	55                   	push   %ebp
  80280b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80280d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802810:	8b 45 08             	mov    0x8(%ebp),%eax
  802813:	6a 00                	push   $0x0
  802815:	6a 00                	push   $0x0
  802817:	6a 00                	push   $0x0
  802819:	52                   	push   %edx
  80281a:	50                   	push   %eax
  80281b:	6a 2a                	push   $0x2a
  80281d:	e8 01 fb ff ff       	call   802323 <syscall>
  802822:	83 c4 18             	add    $0x18,%esp
	return;
  802825:	90                   	nop
}
  802826:	c9                   	leave  
  802827:	c3                   	ret    

00802828 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802828:	55                   	push   %ebp
  802829:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80282b:	6a 00                	push   $0x0
  80282d:	6a 00                	push   $0x0
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 2b                	push   $0x2b
  802837:	e8 e7 fa ff ff       	call   802323 <syscall>
  80283c:	83 c4 18             	add    $0x18,%esp
}
  80283f:	c9                   	leave  
  802840:	c3                   	ret    

00802841 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802841:	55                   	push   %ebp
  802842:	89 e5                	mov    %esp,%ebp
  802844:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802847:	83 ec 04             	sub    $0x4,%esp
  80284a:	68 6c 3c 80 00       	push   $0x803c6c
  80284f:	68 0a 01 00 00       	push   $0x10a
  802854:	68 7c 3c 80 00       	push   $0x803c7c
  802859:	e8 89 e1 ff ff       	call   8009e7 <_panic>

0080285e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80285e:	55                   	push   %ebp
  80285f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802861:	6a 00                	push   $0x0
  802863:	6a 00                	push   $0x0
  802865:	6a 00                	push   $0x0
  802867:	ff 75 0c             	pushl  0xc(%ebp)
  80286a:	ff 75 08             	pushl  0x8(%ebp)
  80286d:	6a 33                	push   $0x33
  80286f:	e8 af fa ff ff       	call   802323 <syscall>
  802874:	83 c4 18             	add    $0x18,%esp
	return;
  802877:	90                   	nop
}
  802878:	c9                   	leave  
  802879:	c3                   	ret    

0080287a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80287a:	55                   	push   %ebp
  80287b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80287d:	6a 00                	push   $0x0
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	ff 75 0c             	pushl  0xc(%ebp)
  802886:	ff 75 08             	pushl  0x8(%ebp)
  802889:	6a 34                	push   $0x34
  80288b:	e8 93 fa ff ff       	call   802323 <syscall>
  802890:	83 c4 18             	add    $0x18,%esp
	return ;
  802893:	90                   	nop
}
  802894:	c9                   	leave  
  802895:	c3                   	ret    

00802896 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802896:	55                   	push   %ebp
  802897:	89 e5                	mov    %esp,%ebp
  802899:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80289c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028a3:	eb 36                	jmp    8028db <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a8:	c1 e0 04             	shl    $0x4,%eax
  8028ab:	05 60 40 80 00       	add    $0x804060,%eax
  8028b0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028b9:	c1 e0 04             	shl    $0x4,%eax
  8028bc:	05 64 40 80 00       	add    $0x804064,%eax
  8028c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ca:	c1 e0 04             	shl    $0x4,%eax
  8028cd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028d2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028d8:	ff 45 fc             	incl   -0x4(%ebp)
  8028db:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028df:	7e c4                	jle    8028a5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028e1:	90                   	nop
  8028e2:	c9                   	leave  
  8028e3:	c3                   	ret    

008028e4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028e4:	55                   	push   %ebp
  8028e5:	89 e5                	mov    %esp,%ebp
  8028e7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028ea:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028f1:	eb 24                	jmp    802917 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f6:	c1 e0 04             	shl    $0x4,%eax
  8028f9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028fe:	8b 00                	mov    (%eax),%eax
  802900:	83 ec 04             	sub    $0x4,%esp
  802903:	50                   	push   %eax
  802904:	ff 75 f4             	pushl  -0xc(%ebp)
  802907:	68 8c 3c 80 00       	push   $0x803c8c
  80290c:	e8 a4 e3 ff ff       	call   800cb5 <cprintf>
  802911:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802914:	ff 45 f4             	incl   -0xc(%ebp)
  802917:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80291b:	7e d6                	jle    8028f3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80291d:	90                   	nop
  80291e:	c9                   	leave  
  80291f:	c3                   	ret    

00802920 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802920:	55                   	push   %ebp
  802921:	89 e5                	mov    %esp,%ebp
  802923:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802926:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80292a:	75 07                	jne    802933 <get_block_size+0x13>
			return 0;
  80292c:	b8 00 00 00 00       	mov    $0x0,%eax
  802931:	eb 1c                	jmp    80294f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802933:	8b 45 08             	mov    0x8(%ebp),%eax
  802936:	83 e8 0a             	sub    $0xa,%eax
  802939:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80293c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80293f:	8a 00                	mov    (%eax),%al
  802941:	0f b6 c0             	movzbl %al,%eax
  802944:	ba 01 00 00 00       	mov    $0x1,%edx
  802949:	88 c1                	mov    %al,%cl
  80294b:	d3 e2                	shl    %cl,%edx
  80294d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80294f:	c9                   	leave  
  802950:	c3                   	ret    

00802951 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802951:	55                   	push   %ebp
  802952:	89 e5                	mov    %esp,%ebp
  802954:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802957:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80295b:	75 0a                	jne    802967 <alloc_block+0x16>
			return NULL;
  80295d:	b8 00 00 00 00       	mov    $0x0,%eax
  802962:	e9 b7 02 00 00       	jmp    802c1e <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802967:	8b 45 08             	mov    0x8(%ebp),%eax
  80296a:	83 c0 0a             	add    $0xa,%eax
  80296d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802970:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802977:	eb 03                	jmp    80297c <alloc_block+0x2b>
		{
			target_level++;
  802979:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80297c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80297f:	ba 01 00 00 00       	mov    $0x1,%edx
  802984:	88 c1                	mov    %al,%cl
  802986:	d3 e2                	shl    %cl,%edx
  802988:	89 d0                	mov    %edx,%eax
  80298a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80298d:	72 ea                	jb     802979 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80298f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802993:	7e 0a                	jle    80299f <alloc_block+0x4e>
			return NULL;
  802995:	b8 00 00 00 00       	mov    $0x0,%eax
  80299a:	e9 7f 02 00 00       	jmp    802c1e <alloc_block+0x2cd>

		int current_level = target_level;
  80299f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a2:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8029a5:	eb 03                	jmp    8029aa <alloc_block+0x59>
		{
			current_level++;
  8029a7:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  8029aa:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029ae:	7f 11                	jg     8029c1 <alloc_block+0x70>
  8029b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b3:	c1 e0 04             	shl    $0x4,%eax
  8029b6:	05 60 40 80 00       	add    $0x804060,%eax
  8029bb:	8b 00                	mov    (%eax),%eax
  8029bd:	85 c0                	test   %eax,%eax
  8029bf:	74 e6                	je     8029a7 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8029c1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029c5:	0f 8e 94 00 00 00    	jle    802a5f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8029cb:	e8 09 f2 ff ff       	call   801bd9 <create_buddy_space>
  8029d0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8029d3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029d7:	75 0a                	jne    8029e3 <alloc_block+0x92>
				return NULL;
  8029d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8029de:	e9 3b 02 00 00       	jmp    802c1e <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8029e3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029e6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8029e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029ec:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8029ef:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029f2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8029f6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029fa:	75 14                	jne    802a10 <alloc_block+0xbf>
  8029fc:	83 ec 04             	sub    $0x4,%esp
  8029ff:	68 9c 3c 80 00       	push   $0x803c9c
  802a04:	6a 5b                	push   $0x5b
  802a06:	68 bf 3c 80 00       	push   $0x803cbf
  802a0b:	e8 d7 df ff ff       	call   8009e7 <_panic>
  802a10:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802a16:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a19:	89 50 02             	mov    %edx,0x2(%eax)
  802a1c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1f:	8b 40 02             	mov    0x2(%eax),%eax
  802a22:	85 c0                	test   %eax,%eax
  802a24:	74 0d                	je     802a33 <alloc_block+0xe2>
  802a26:	a1 10 41 80 00       	mov    0x804110,%eax
  802a2b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a2e:	89 50 06             	mov    %edx,0x6(%eax)
  802a31:	eb 08                	jmp    802a3b <alloc_block+0xea>
  802a33:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a36:	a3 14 41 80 00       	mov    %eax,0x804114
  802a3b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a3e:	a3 10 41 80 00       	mov    %eax,0x804110
  802a43:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a46:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a4d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a52:	40                   	inc    %eax
  802a53:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802a58:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802a5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a62:	c1 e0 04             	shl    $0x4,%eax
  802a65:	05 60 40 80 00       	add    $0x804060,%eax
  802a6a:	8b 00                	mov    (%eax),%eax
  802a6c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802a6f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802a73:	75 14                	jne    802a89 <alloc_block+0x138>
  802a75:	83 ec 04             	sub    $0x4,%esp
  802a78:	68 d7 3c 80 00       	push   $0x803cd7
  802a7d:	6a 60                	push   $0x60
  802a7f:	68 bf 3c 80 00       	push   $0x803cbf
  802a84:	e8 5e df ff ff       	call   8009e7 <_panic>
  802a89:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a8c:	8b 40 02             	mov    0x2(%eax),%eax
  802a8f:	85 c0                	test   %eax,%eax
  802a91:	74 11                	je     802aa4 <alloc_block+0x153>
  802a93:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a96:	8b 40 02             	mov    0x2(%eax),%eax
  802a99:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a9c:	8b 52 06             	mov    0x6(%edx),%edx
  802a9f:	89 50 06             	mov    %edx,0x6(%eax)
  802aa2:	eb 14                	jmp    802ab8 <alloc_block+0x167>
  802aa4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aa7:	8b 40 06             	mov    0x6(%eax),%eax
  802aaa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802aad:	c1 e2 04             	shl    $0x4,%edx
  802ab0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802ab6:	89 02                	mov    %eax,(%edx)
  802ab8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802abb:	8b 40 06             	mov    0x6(%eax),%eax
  802abe:	85 c0                	test   %eax,%eax
  802ac0:	74 11                	je     802ad3 <alloc_block+0x182>
  802ac2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ac5:	8b 40 06             	mov    0x6(%eax),%eax
  802ac8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802acb:	8b 52 02             	mov    0x2(%edx),%edx
  802ace:	89 50 02             	mov    %edx,0x2(%eax)
  802ad1:	eb 14                	jmp    802ae7 <alloc_block+0x196>
  802ad3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ad6:	8b 40 02             	mov    0x2(%eax),%eax
  802ad9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802adc:	c1 e2 04             	shl    $0x4,%edx
  802adf:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802ae5:	89 02                	mov    %eax,(%edx)
  802ae7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aea:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802af1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802af4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802afb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802afe:	c1 e0 04             	shl    $0x4,%eax
  802b01:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b06:	8b 00                	mov    (%eax),%eax
  802b08:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b0e:	c1 e0 04             	shl    $0x4,%eax
  802b11:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b16:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802b18:	e9 de 00 00 00       	jmp    802bfb <alloc_block+0x2aa>
		{
			current_level--;
  802b1d:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802b20:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b23:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802b26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b29:	ba 01 00 00 00       	mov    $0x1,%edx
  802b2e:	88 c1                	mov    %al,%cl
  802b30:	d3 e2                	shl    %cl,%edx
  802b32:	89 d0                	mov    %edx,%eax
  802b34:	89 c2                	mov    %eax,%edx
  802b36:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b39:	01 d0                	add    %edx,%eax
  802b3b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802b3e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b41:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802b44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b47:	88 c2                	mov    %al,%dl
  802b49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b4c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802b4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b51:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802b55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b58:	88 c2                	mov    %al,%dl
  802b5a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b5d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802b5f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b62:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802b66:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b6a:	75 14                	jne    802b80 <alloc_block+0x22f>
  802b6c:	83 ec 04             	sub    $0x4,%esp
  802b6f:	68 9c 3c 80 00       	push   $0x803c9c
  802b74:	6a 70                	push   $0x70
  802b76:	68 bf 3c 80 00       	push   $0x803cbf
  802b7b:	e8 67 de ff ff       	call   8009e7 <_panic>
  802b80:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b83:	c1 e0 04             	shl    $0x4,%eax
  802b86:	05 60 40 80 00       	add    $0x804060,%eax
  802b8b:	8b 10                	mov    (%eax),%edx
  802b8d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b90:	89 50 02             	mov    %edx,0x2(%eax)
  802b93:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b96:	8b 40 02             	mov    0x2(%eax),%eax
  802b99:	85 c0                	test   %eax,%eax
  802b9b:	74 15                	je     802bb2 <alloc_block+0x261>
  802b9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba0:	c1 e0 04             	shl    $0x4,%eax
  802ba3:	05 60 40 80 00       	add    $0x804060,%eax
  802ba8:	8b 00                	mov    (%eax),%eax
  802baa:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bad:	89 50 06             	mov    %edx,0x6(%eax)
  802bb0:	eb 11                	jmp    802bc3 <alloc_block+0x272>
  802bb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb5:	c1 e0 04             	shl    $0x4,%eax
  802bb8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bbe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc1:	89 02                	mov    %eax,(%edx)
  802bc3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc6:	c1 e0 04             	shl    $0x4,%eax
  802bc9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bcf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd2:	89 02                	mov    %eax,(%edx)
  802bd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be1:	c1 e0 04             	shl    $0x4,%eax
  802be4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802be9:	8b 00                	mov    (%eax),%eax
  802beb:	8d 50 01             	lea    0x1(%eax),%edx
  802bee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bf1:	c1 e0 04             	shl    $0x4,%eax
  802bf4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bf9:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802bfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bfe:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c01:	0f 8f 16 ff ff ff    	jg     802b1d <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802c07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c0a:	88 c2                	mov    %al,%dl
  802c0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c0f:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802c11:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c14:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802c18:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c1b:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802c1e:	c9                   	leave  
  802c1f:	c3                   	ret    

00802c20 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802c20:	55                   	push   %ebp
  802c21:	89 e5                	mov    %esp,%ebp
  802c23:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802c26:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c2a:	0f 84 6e 03 00 00    	je     802f9e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802c30:	8b 45 08             	mov    0x8(%ebp),%eax
  802c33:	83 e8 0a             	sub    $0xa,%eax
  802c36:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802c39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c3c:	8a 40 01             	mov    0x1(%eax),%al
  802c3f:	84 c0                	test   %al,%al
  802c41:	0f 85 5a 03 00 00    	jne    802fa1 <free_block+0x381>
			return;

		int current_level = block->level;
  802c47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c4a:	8a 00                	mov    (%eax),%al
  802c4c:	0f b6 c0             	movzbl %al,%eax
  802c4f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802c52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c55:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802c59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802c5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c62:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802c65:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c68:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c6d:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802c70:	e9 34 01 00 00       	jmp    802da9 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802c75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c78:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802c7b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802c7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c81:	ba 01 00 00 00       	mov    $0x1,%edx
  802c86:	88 c1                	mov    %al,%cl
  802c88:	d3 e2                	shl    %cl,%edx
  802c8a:	89 d0                	mov    %edx,%eax
  802c8c:	33 45 e0             	xor    -0x20(%ebp),%eax
  802c8f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802c92:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802c95:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c98:	01 d0                	add    %edx,%eax
  802c9a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802c9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ca0:	05 00 10 00 00       	add    $0x1000,%eax
  802ca5:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802ca8:	0f 86 07 01 00 00    	jbe    802db5 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802cae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802cb1:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802cb4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb7:	8a 40 01             	mov    0x1(%eax),%al
  802cba:	84 c0                	test   %al,%al
  802cbc:	0f 84 f4 00 00 00    	je     802db6 <free_block+0x196>
  802cc2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cc5:	8a 00                	mov    (%eax),%al
  802cc7:	0f b6 c0             	movzbl %al,%eax
  802cca:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ccd:	0f 85 e3 00 00 00    	jne    802db6 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802cd3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802cd7:	75 17                	jne    802cf0 <free_block+0xd0>
  802cd9:	83 ec 04             	sub    $0x4,%esp
  802cdc:	68 d7 3c 80 00       	push   $0x803cd7
  802ce1:	68 9f 00 00 00       	push   $0x9f
  802ce6:	68 bf 3c 80 00       	push   $0x803cbf
  802ceb:	e8 f7 dc ff ff       	call   8009e7 <_panic>
  802cf0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cf3:	8b 40 02             	mov    0x2(%eax),%eax
  802cf6:	85 c0                	test   %eax,%eax
  802cf8:	74 11                	je     802d0b <free_block+0xeb>
  802cfa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cfd:	8b 40 02             	mov    0x2(%eax),%eax
  802d00:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d03:	8b 52 06             	mov    0x6(%edx),%edx
  802d06:	89 50 06             	mov    %edx,0x6(%eax)
  802d09:	eb 14                	jmp    802d1f <free_block+0xff>
  802d0b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d0e:	8b 40 06             	mov    0x6(%eax),%eax
  802d11:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d14:	c1 e2 04             	shl    $0x4,%edx
  802d17:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d1d:	89 02                	mov    %eax,(%edx)
  802d1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d22:	8b 40 06             	mov    0x6(%eax),%eax
  802d25:	85 c0                	test   %eax,%eax
  802d27:	74 11                	je     802d3a <free_block+0x11a>
  802d29:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d2c:	8b 40 06             	mov    0x6(%eax),%eax
  802d2f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d32:	8b 52 02             	mov    0x2(%edx),%edx
  802d35:	89 50 02             	mov    %edx,0x2(%eax)
  802d38:	eb 14                	jmp    802d4e <free_block+0x12e>
  802d3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d3d:	8b 40 02             	mov    0x2(%eax),%eax
  802d40:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d43:	c1 e2 04             	shl    $0x4,%edx
  802d46:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d4c:	89 02                	mov    %eax,(%edx)
  802d4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d51:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d5b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d65:	c1 e0 04             	shl    $0x4,%eax
  802d68:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d6d:	8b 00                	mov    (%eax),%eax
  802d6f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d75:	c1 e0 04             	shl    $0x4,%eax
  802d78:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d7d:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802d7f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d82:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d85:	39 c2                	cmp    %eax,%edx
  802d87:	73 06                	jae    802d8f <free_block+0x16f>
				{
					block = buddy;
  802d89:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802d8f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802d92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d95:	88 c2                	mov    %al,%dl
  802d97:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802d9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d9f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802da3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802da6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802da9:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802dad:	0f 8e c2 fe ff ff    	jle    802c75 <free_block+0x55>
  802db3:	eb 01                	jmp    802db6 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802db5:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802db6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802dba:	0f 85 44 01 00 00    	jne    802f04 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802dc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc3:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802dc6:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802dc9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802dcc:	80 f4 08             	xor    $0x8,%ah
  802dcf:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802dd2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802dd5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dd8:	01 d0                	add    %edx,%eax
  802dda:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802ddd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de0:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802de3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de6:	8a 40 01             	mov    0x1(%eax),%al
  802de9:	84 c0                	test   %al,%al
  802deb:	0f 84 a9 00 00 00    	je     802e9a <free_block+0x27a>
  802df1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802df4:	8a 00                	mov    (%eax),%al
  802df6:	3c 0b                	cmp    $0xb,%al
  802df8:	0f 85 9c 00 00 00    	jne    802e9a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802dfe:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802e02:	75 17                	jne    802e1b <free_block+0x1fb>
  802e04:	83 ec 04             	sub    $0x4,%esp
  802e07:	68 d7 3c 80 00       	push   $0x803cd7
  802e0c:	68 bb 00 00 00       	push   $0xbb
  802e11:	68 bf 3c 80 00       	push   $0x803cbf
  802e16:	e8 cc db ff ff       	call   8009e7 <_panic>
  802e1b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e1e:	8b 40 02             	mov    0x2(%eax),%eax
  802e21:	85 c0                	test   %eax,%eax
  802e23:	74 11                	je     802e36 <free_block+0x216>
  802e25:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e28:	8b 40 02             	mov    0x2(%eax),%eax
  802e2b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e2e:	8b 52 06             	mov    0x6(%edx),%edx
  802e31:	89 50 06             	mov    %edx,0x6(%eax)
  802e34:	eb 0b                	jmp    802e41 <free_block+0x221>
  802e36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e39:	8b 40 06             	mov    0x6(%eax),%eax
  802e3c:	a3 14 41 80 00       	mov    %eax,0x804114
  802e41:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e44:	8b 40 06             	mov    0x6(%eax),%eax
  802e47:	85 c0                	test   %eax,%eax
  802e49:	74 11                	je     802e5c <free_block+0x23c>
  802e4b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e4e:	8b 40 06             	mov    0x6(%eax),%eax
  802e51:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e54:	8b 52 02             	mov    0x2(%edx),%edx
  802e57:	89 50 02             	mov    %edx,0x2(%eax)
  802e5a:	eb 0b                	jmp    802e67 <free_block+0x247>
  802e5c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e5f:	8b 40 02             	mov    0x2(%eax),%eax
  802e62:	a3 10 41 80 00       	mov    %eax,0x804110
  802e67:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e6a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e71:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e74:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e7b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802e80:	48                   	dec    %eax
  802e81:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802e86:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e89:	83 ec 0c             	sub    $0xc,%esp
  802e8c:	50                   	push   %eax
  802e8d:	e8 11 ee ff ff       	call   801ca3 <delete_buddy_space>
  802e92:	83 c4 10             	add    $0x10,%esp
  802e95:	e9 08 01 00 00       	jmp    802fa2 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802e9a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e9e:	75 17                	jne    802eb7 <free_block+0x297>
  802ea0:	83 ec 04             	sub    $0x4,%esp
  802ea3:	68 f8 3c 80 00       	push   $0x803cf8
  802ea8:	68 c0 00 00 00       	push   $0xc0
  802ead:	68 bf 3c 80 00       	push   $0x803cbf
  802eb2:	e8 30 db ff ff       	call   8009e7 <_panic>
  802eb7:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802ebd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec0:	89 50 06             	mov    %edx,0x6(%eax)
  802ec3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec6:	8b 40 06             	mov    0x6(%eax),%eax
  802ec9:	85 c0                	test   %eax,%eax
  802ecb:	74 0d                	je     802eda <free_block+0x2ba>
  802ecd:	a1 14 41 80 00       	mov    0x804114,%eax
  802ed2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ed5:	89 50 02             	mov    %edx,0x2(%eax)
  802ed8:	eb 08                	jmp    802ee2 <free_block+0x2c2>
  802eda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802edd:	a3 10 41 80 00       	mov    %eax,0x804110
  802ee2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee5:	a3 14 41 80 00       	mov    %eax,0x804114
  802eea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eed:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ef4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802ef9:	40                   	inc    %eax
  802efa:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802eff:	e9 9e 00 00 00       	jmp    802fa2 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802f04:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f08:	75 17                	jne    802f21 <free_block+0x301>
  802f0a:	83 ec 04             	sub    $0x4,%esp
  802f0d:	68 f8 3c 80 00       	push   $0x803cf8
  802f12:	68 c5 00 00 00       	push   $0xc5
  802f17:	68 bf 3c 80 00       	push   $0x803cbf
  802f1c:	e8 c6 da ff ff       	call   8009e7 <_panic>
  802f21:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f24:	c1 e0 04             	shl    $0x4,%eax
  802f27:	05 64 40 80 00       	add    $0x804064,%eax
  802f2c:	8b 10                	mov    (%eax),%edx
  802f2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f31:	89 50 06             	mov    %edx,0x6(%eax)
  802f34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f37:	8b 40 06             	mov    0x6(%eax),%eax
  802f3a:	85 c0                	test   %eax,%eax
  802f3c:	74 15                	je     802f53 <free_block+0x333>
  802f3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f41:	c1 e0 04             	shl    $0x4,%eax
  802f44:	05 64 40 80 00       	add    $0x804064,%eax
  802f49:	8b 00                	mov    (%eax),%eax
  802f4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f4e:	89 50 02             	mov    %edx,0x2(%eax)
  802f51:	eb 11                	jmp    802f64 <free_block+0x344>
  802f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f56:	c1 e0 04             	shl    $0x4,%eax
  802f59:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802f5f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f62:	89 02                	mov    %eax,(%edx)
  802f64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f67:	c1 e0 04             	shl    $0x4,%eax
  802f6a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802f70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f73:	89 02                	mov    %eax,(%edx)
  802f75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f78:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f82:	c1 e0 04             	shl    $0x4,%eax
  802f85:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f8a:	8b 00                	mov    (%eax),%eax
  802f8c:	8d 50 01             	lea    0x1(%eax),%edx
  802f8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f92:	c1 e0 04             	shl    $0x4,%eax
  802f95:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f9a:	89 10                	mov    %edx,(%eax)
  802f9c:	eb 04                	jmp    802fa2 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802f9e:	90                   	nop
  802f9f:	eb 01                	jmp    802fa2 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802fa1:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802fa2:	c9                   	leave  
  802fa3:	c3                   	ret    

00802fa4 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802fa4:	55                   	push   %ebp
  802fa5:	89 e5                	mov    %esp,%ebp
  802fa7:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802faa:	83 ec 04             	sub    $0x4,%esp
  802fad:	68 1c 3d 80 00       	push   $0x803d1c
  802fb2:	68 d6 00 00 00       	push   $0xd6
  802fb7:	68 bf 3c 80 00       	push   $0x803cbf
  802fbc:	e8 26 da ff ff       	call   8009e7 <_panic>
  802fc1:	66 90                	xchg   %ax,%ax
  802fc3:	90                   	nop

00802fc4 <__udivdi3>:
  802fc4:	55                   	push   %ebp
  802fc5:	57                   	push   %edi
  802fc6:	56                   	push   %esi
  802fc7:	53                   	push   %ebx
  802fc8:	83 ec 1c             	sub    $0x1c,%esp
  802fcb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fcf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fd3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fd7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fdb:	89 ca                	mov    %ecx,%edx
  802fdd:	89 f8                	mov    %edi,%eax
  802fdf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802fe3:	85 f6                	test   %esi,%esi
  802fe5:	75 2d                	jne    803014 <__udivdi3+0x50>
  802fe7:	39 cf                	cmp    %ecx,%edi
  802fe9:	77 65                	ja     803050 <__udivdi3+0x8c>
  802feb:	89 fd                	mov    %edi,%ebp
  802fed:	85 ff                	test   %edi,%edi
  802fef:	75 0b                	jne    802ffc <__udivdi3+0x38>
  802ff1:	b8 01 00 00 00       	mov    $0x1,%eax
  802ff6:	31 d2                	xor    %edx,%edx
  802ff8:	f7 f7                	div    %edi
  802ffa:	89 c5                	mov    %eax,%ebp
  802ffc:	31 d2                	xor    %edx,%edx
  802ffe:	89 c8                	mov    %ecx,%eax
  803000:	f7 f5                	div    %ebp
  803002:	89 c1                	mov    %eax,%ecx
  803004:	89 d8                	mov    %ebx,%eax
  803006:	f7 f5                	div    %ebp
  803008:	89 cf                	mov    %ecx,%edi
  80300a:	89 fa                	mov    %edi,%edx
  80300c:	83 c4 1c             	add    $0x1c,%esp
  80300f:	5b                   	pop    %ebx
  803010:	5e                   	pop    %esi
  803011:	5f                   	pop    %edi
  803012:	5d                   	pop    %ebp
  803013:	c3                   	ret    
  803014:	39 ce                	cmp    %ecx,%esi
  803016:	77 28                	ja     803040 <__udivdi3+0x7c>
  803018:	0f bd fe             	bsr    %esi,%edi
  80301b:	83 f7 1f             	xor    $0x1f,%edi
  80301e:	75 40                	jne    803060 <__udivdi3+0x9c>
  803020:	39 ce                	cmp    %ecx,%esi
  803022:	72 0a                	jb     80302e <__udivdi3+0x6a>
  803024:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803028:	0f 87 9e 00 00 00    	ja     8030cc <__udivdi3+0x108>
  80302e:	b8 01 00 00 00       	mov    $0x1,%eax
  803033:	89 fa                	mov    %edi,%edx
  803035:	83 c4 1c             	add    $0x1c,%esp
  803038:	5b                   	pop    %ebx
  803039:	5e                   	pop    %esi
  80303a:	5f                   	pop    %edi
  80303b:	5d                   	pop    %ebp
  80303c:	c3                   	ret    
  80303d:	8d 76 00             	lea    0x0(%esi),%esi
  803040:	31 ff                	xor    %edi,%edi
  803042:	31 c0                	xor    %eax,%eax
  803044:	89 fa                	mov    %edi,%edx
  803046:	83 c4 1c             	add    $0x1c,%esp
  803049:	5b                   	pop    %ebx
  80304a:	5e                   	pop    %esi
  80304b:	5f                   	pop    %edi
  80304c:	5d                   	pop    %ebp
  80304d:	c3                   	ret    
  80304e:	66 90                	xchg   %ax,%ax
  803050:	89 d8                	mov    %ebx,%eax
  803052:	f7 f7                	div    %edi
  803054:	31 ff                	xor    %edi,%edi
  803056:	89 fa                	mov    %edi,%edx
  803058:	83 c4 1c             	add    $0x1c,%esp
  80305b:	5b                   	pop    %ebx
  80305c:	5e                   	pop    %esi
  80305d:	5f                   	pop    %edi
  80305e:	5d                   	pop    %ebp
  80305f:	c3                   	ret    
  803060:	bd 20 00 00 00       	mov    $0x20,%ebp
  803065:	89 eb                	mov    %ebp,%ebx
  803067:	29 fb                	sub    %edi,%ebx
  803069:	89 f9                	mov    %edi,%ecx
  80306b:	d3 e6                	shl    %cl,%esi
  80306d:	89 c5                	mov    %eax,%ebp
  80306f:	88 d9                	mov    %bl,%cl
  803071:	d3 ed                	shr    %cl,%ebp
  803073:	89 e9                	mov    %ebp,%ecx
  803075:	09 f1                	or     %esi,%ecx
  803077:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80307b:	89 f9                	mov    %edi,%ecx
  80307d:	d3 e0                	shl    %cl,%eax
  80307f:	89 c5                	mov    %eax,%ebp
  803081:	89 d6                	mov    %edx,%esi
  803083:	88 d9                	mov    %bl,%cl
  803085:	d3 ee                	shr    %cl,%esi
  803087:	89 f9                	mov    %edi,%ecx
  803089:	d3 e2                	shl    %cl,%edx
  80308b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80308f:	88 d9                	mov    %bl,%cl
  803091:	d3 e8                	shr    %cl,%eax
  803093:	09 c2                	or     %eax,%edx
  803095:	89 d0                	mov    %edx,%eax
  803097:	89 f2                	mov    %esi,%edx
  803099:	f7 74 24 0c          	divl   0xc(%esp)
  80309d:	89 d6                	mov    %edx,%esi
  80309f:	89 c3                	mov    %eax,%ebx
  8030a1:	f7 e5                	mul    %ebp
  8030a3:	39 d6                	cmp    %edx,%esi
  8030a5:	72 19                	jb     8030c0 <__udivdi3+0xfc>
  8030a7:	74 0b                	je     8030b4 <__udivdi3+0xf0>
  8030a9:	89 d8                	mov    %ebx,%eax
  8030ab:	31 ff                	xor    %edi,%edi
  8030ad:	e9 58 ff ff ff       	jmp    80300a <__udivdi3+0x46>
  8030b2:	66 90                	xchg   %ax,%ax
  8030b4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030b8:	89 f9                	mov    %edi,%ecx
  8030ba:	d3 e2                	shl    %cl,%edx
  8030bc:	39 c2                	cmp    %eax,%edx
  8030be:	73 e9                	jae    8030a9 <__udivdi3+0xe5>
  8030c0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8030c3:	31 ff                	xor    %edi,%edi
  8030c5:	e9 40 ff ff ff       	jmp    80300a <__udivdi3+0x46>
  8030ca:	66 90                	xchg   %ax,%ax
  8030cc:	31 c0                	xor    %eax,%eax
  8030ce:	e9 37 ff ff ff       	jmp    80300a <__udivdi3+0x46>
  8030d3:	90                   	nop

008030d4 <__umoddi3>:
  8030d4:	55                   	push   %ebp
  8030d5:	57                   	push   %edi
  8030d6:	56                   	push   %esi
  8030d7:	53                   	push   %ebx
  8030d8:	83 ec 1c             	sub    $0x1c,%esp
  8030db:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030df:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030e3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030e7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030eb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030ef:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030f3:	89 f3                	mov    %esi,%ebx
  8030f5:	89 fa                	mov    %edi,%edx
  8030f7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030fb:	89 34 24             	mov    %esi,(%esp)
  8030fe:	85 c0                	test   %eax,%eax
  803100:	75 1a                	jne    80311c <__umoddi3+0x48>
  803102:	39 f7                	cmp    %esi,%edi
  803104:	0f 86 a2 00 00 00    	jbe    8031ac <__umoddi3+0xd8>
  80310a:	89 c8                	mov    %ecx,%eax
  80310c:	89 f2                	mov    %esi,%edx
  80310e:	f7 f7                	div    %edi
  803110:	89 d0                	mov    %edx,%eax
  803112:	31 d2                	xor    %edx,%edx
  803114:	83 c4 1c             	add    $0x1c,%esp
  803117:	5b                   	pop    %ebx
  803118:	5e                   	pop    %esi
  803119:	5f                   	pop    %edi
  80311a:	5d                   	pop    %ebp
  80311b:	c3                   	ret    
  80311c:	39 f0                	cmp    %esi,%eax
  80311e:	0f 87 ac 00 00 00    	ja     8031d0 <__umoddi3+0xfc>
  803124:	0f bd e8             	bsr    %eax,%ebp
  803127:	83 f5 1f             	xor    $0x1f,%ebp
  80312a:	0f 84 ac 00 00 00    	je     8031dc <__umoddi3+0x108>
  803130:	bf 20 00 00 00       	mov    $0x20,%edi
  803135:	29 ef                	sub    %ebp,%edi
  803137:	89 fe                	mov    %edi,%esi
  803139:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80313d:	89 e9                	mov    %ebp,%ecx
  80313f:	d3 e0                	shl    %cl,%eax
  803141:	89 d7                	mov    %edx,%edi
  803143:	89 f1                	mov    %esi,%ecx
  803145:	d3 ef                	shr    %cl,%edi
  803147:	09 c7                	or     %eax,%edi
  803149:	89 e9                	mov    %ebp,%ecx
  80314b:	d3 e2                	shl    %cl,%edx
  80314d:	89 14 24             	mov    %edx,(%esp)
  803150:	89 d8                	mov    %ebx,%eax
  803152:	d3 e0                	shl    %cl,%eax
  803154:	89 c2                	mov    %eax,%edx
  803156:	8b 44 24 08          	mov    0x8(%esp),%eax
  80315a:	d3 e0                	shl    %cl,%eax
  80315c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803160:	8b 44 24 08          	mov    0x8(%esp),%eax
  803164:	89 f1                	mov    %esi,%ecx
  803166:	d3 e8                	shr    %cl,%eax
  803168:	09 d0                	or     %edx,%eax
  80316a:	d3 eb                	shr    %cl,%ebx
  80316c:	89 da                	mov    %ebx,%edx
  80316e:	f7 f7                	div    %edi
  803170:	89 d3                	mov    %edx,%ebx
  803172:	f7 24 24             	mull   (%esp)
  803175:	89 c6                	mov    %eax,%esi
  803177:	89 d1                	mov    %edx,%ecx
  803179:	39 d3                	cmp    %edx,%ebx
  80317b:	0f 82 87 00 00 00    	jb     803208 <__umoddi3+0x134>
  803181:	0f 84 91 00 00 00    	je     803218 <__umoddi3+0x144>
  803187:	8b 54 24 04          	mov    0x4(%esp),%edx
  80318b:	29 f2                	sub    %esi,%edx
  80318d:	19 cb                	sbb    %ecx,%ebx
  80318f:	89 d8                	mov    %ebx,%eax
  803191:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803195:	d3 e0                	shl    %cl,%eax
  803197:	89 e9                	mov    %ebp,%ecx
  803199:	d3 ea                	shr    %cl,%edx
  80319b:	09 d0                	or     %edx,%eax
  80319d:	89 e9                	mov    %ebp,%ecx
  80319f:	d3 eb                	shr    %cl,%ebx
  8031a1:	89 da                	mov    %ebx,%edx
  8031a3:	83 c4 1c             	add    $0x1c,%esp
  8031a6:	5b                   	pop    %ebx
  8031a7:	5e                   	pop    %esi
  8031a8:	5f                   	pop    %edi
  8031a9:	5d                   	pop    %ebp
  8031aa:	c3                   	ret    
  8031ab:	90                   	nop
  8031ac:	89 fd                	mov    %edi,%ebp
  8031ae:	85 ff                	test   %edi,%edi
  8031b0:	75 0b                	jne    8031bd <__umoddi3+0xe9>
  8031b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8031b7:	31 d2                	xor    %edx,%edx
  8031b9:	f7 f7                	div    %edi
  8031bb:	89 c5                	mov    %eax,%ebp
  8031bd:	89 f0                	mov    %esi,%eax
  8031bf:	31 d2                	xor    %edx,%edx
  8031c1:	f7 f5                	div    %ebp
  8031c3:	89 c8                	mov    %ecx,%eax
  8031c5:	f7 f5                	div    %ebp
  8031c7:	89 d0                	mov    %edx,%eax
  8031c9:	e9 44 ff ff ff       	jmp    803112 <__umoddi3+0x3e>
  8031ce:	66 90                	xchg   %ax,%ax
  8031d0:	89 c8                	mov    %ecx,%eax
  8031d2:	89 f2                	mov    %esi,%edx
  8031d4:	83 c4 1c             	add    $0x1c,%esp
  8031d7:	5b                   	pop    %ebx
  8031d8:	5e                   	pop    %esi
  8031d9:	5f                   	pop    %edi
  8031da:	5d                   	pop    %ebp
  8031db:	c3                   	ret    
  8031dc:	3b 04 24             	cmp    (%esp),%eax
  8031df:	72 06                	jb     8031e7 <__umoddi3+0x113>
  8031e1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031e5:	77 0f                	ja     8031f6 <__umoddi3+0x122>
  8031e7:	89 f2                	mov    %esi,%edx
  8031e9:	29 f9                	sub    %edi,%ecx
  8031eb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031ef:	89 14 24             	mov    %edx,(%esp)
  8031f2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031f6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031fa:	8b 14 24             	mov    (%esp),%edx
  8031fd:	83 c4 1c             	add    $0x1c,%esp
  803200:	5b                   	pop    %ebx
  803201:	5e                   	pop    %esi
  803202:	5f                   	pop    %edi
  803203:	5d                   	pop    %ebp
  803204:	c3                   	ret    
  803205:	8d 76 00             	lea    0x0(%esi),%esi
  803208:	2b 04 24             	sub    (%esp),%eax
  80320b:	19 fa                	sbb    %edi,%edx
  80320d:	89 d1                	mov    %edx,%ecx
  80320f:	89 c6                	mov    %eax,%esi
  803211:	e9 71 ff ff ff       	jmp    803187 <__umoddi3+0xb3>
  803216:	66 90                	xchg   %ax,%ax
  803218:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80321c:	72 ea                	jb     803208 <__umoddi3+0x134>
  80321e:	89 d9                	mov    %ebx,%ecx
  803220:	e9 62 ff ff ff       	jmp    803187 <__umoddi3+0xb3>
