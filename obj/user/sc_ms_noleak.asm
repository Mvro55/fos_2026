
obj/user/sc_ms_noleak:     file format elf32-i386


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
  800031:	e8 25 07 00 00       	call   80075b <libmain>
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
  800041:	e8 3c 23 00 00       	call   802382 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 20 32 80 00       	push   $0x803220
  80004e:	e8 52 0c 00 00       	call   800ca5 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 22 32 80 00       	push   $0x803222
  80005e:	e8 42 0c 00 00       	call   800ca5 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 38 32 80 00       	push   $0x803238
  80006e:	e8 32 0c 00 00       	call   800ca5 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 22 32 80 00       	push   $0x803222
  80007e:	e8 22 0c 00 00       	call   800ca5 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 20 32 80 00       	push   $0x803220
  80008e:	e8 12 0c 00 00       	call   800ca5 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		int NumOfElements = 100000 ;
  800096:	c7 45 f0 a0 86 01 00 	movl   $0x186a0,-0x10(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a3:	68 50 32 80 00       	push   $0x803250
  8000a8:	e8 f8 0b 00 00       	call   800ca5 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 74 32 80 00       	push   $0x803274
  8000b8:	e8 e8 0b 00 00       	call   800ca5 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 96 32 80 00       	push   $0x803296
  8000c8:	e8 d8 0b 00 00       	call   800ca5 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 a4 32 80 00       	push   $0x8032a4
  8000d8:	e8 c8 0b 00 00       	call   800ca5 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 b3 32 80 00       	push   $0x8032b3
  8000e8:	e8 b8 0b 00 00       	call   800ca5 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 c3 32 80 00       	push   $0x8032c3
  8000f8:	e8 a8 0b 00 00       	call   800ca5 <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
			//Chose = getchar() ;
			Chose = 'c';
  800100:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  800104:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 08 06 00 00       	call   800719 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 fb 05 00 00       	call   800719 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		//2012: lock the interrupt
		sys_unlock_cons();
  800133:	e8 64 22 00 00       	call   80239c <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 e7 1b 00 00       	call   801d2e <malloc>
  800147:	83 c4 10             	add    $0x10,%esp
  80014a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80014d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800151:	83 f8 62             	cmp    $0x62,%eax
  800154:	74 1d                	je     800173 <_main+0x13b>
  800156:	83 f8 63             	cmp    $0x63,%eax
  800159:	74 2b                	je     800186 <_main+0x14e>
  80015b:	83 f8 61             	cmp    $0x61,%eax
  80015e:	75 39                	jne    800199 <_main+0x161>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 f0             	pushl  -0x10(%ebp)
  800166:	ff 75 ec             	pushl  -0x14(%ebp)
  800169:	e8 f5 01 00 00       	call   800363 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f0             	pushl  -0x10(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 13 02 00 00       	call   800394 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f0             	pushl  -0x10(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 35 02 00 00       	call   8003c9 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f0             	pushl  -0x10(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 22 02 00 00       	call   8003c9 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001aa:	83 ec 04             	sub    $0x4,%esp
  8001ad:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b0:	6a 01                	push   $0x1
  8001b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b5:	e8 ee 02 00 00       	call   8004a8 <MSort>
  8001ba:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bd:	e8 c0 21 00 00       	call   802382 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c2:	83 ec 0c             	sub    $0xc,%esp
  8001c5:	68 cc 32 80 00       	push   $0x8032cc
  8001ca:	e8 d6 0a 00 00       	call   800ca5 <cprintf>
  8001cf:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d2:	e8 c5 21 00 00       	call   80239c <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d7:	83 ec 08             	sub    $0x8,%esp
  8001da:	ff 75 f0             	pushl  -0x10(%ebp)
  8001dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e0:	e8 d4 00 00 00       	call   8002b9 <CheckSorted>
  8001e5:	83 c4 10             	add    $0x10,%esp
  8001e8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001eb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ef:	75 14                	jne    800205 <_main+0x1cd>
  8001f1:	83 ec 04             	sub    $0x4,%esp
  8001f4:	68 00 33 80 00       	push   $0x803300
  8001f9:	6a 4e                	push   $0x4e
  8001fb:	68 22 33 80 00       	push   $0x803322
  800200:	e8 d2 07 00 00       	call   8009d7 <_panic>
		else
		{
			sys_lock_cons();
  800205:	e8 78 21 00 00       	call   802382 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 38 33 80 00       	push   $0x803338
  800212:	e8 8e 0a 00 00       	call   800ca5 <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 6c 33 80 00       	push   $0x80336c
  800222:	e8 7e 0a 00 00       	call   800ca5 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 a0 33 80 00       	push   $0x8033a0
  800232:	e8 6e 0a 00 00       	call   800ca5 <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80023a:	e8 5d 21 00 00       	call   80239c <sys_unlock_cons>
		}

		free(Elements) ;
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	e8 6c 1d 00 00       	call   801fb6 <free>
  80024a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024d:	e8 30 21 00 00       	call   802382 <sys_lock_cons>
			Chose = 0 ;
  800252:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800256:	eb 3e                	jmp    800296 <_main+0x25e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	68 d2 33 80 00       	push   $0x8033d2
  800260:	e8 40 0a 00 00       	call   800ca5 <cprintf>
  800265:	83 c4 10             	add    $0x10,%esp
				Chose = 'n' ;
  800268:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80026c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	50                   	push   %eax
  800274:	e8 a0 04 00 00       	call   800719 <cputchar>
  800279:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80027c:	83 ec 0c             	sub    $0xc,%esp
  80027f:	6a 0a                	push   $0xa
  800281:	e8 93 04 00 00       	call   800719 <cputchar>
  800286:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	6a 0a                	push   $0xa
  80028e:	e8 86 04 00 00       	call   800719 <cputchar>
  800293:	83 c4 10             	add    $0x10,%esp

		free(Elements) ;

		sys_lock_cons();
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800296:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029a:	74 06                	je     8002a2 <_main+0x26a>
  80029c:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002a0:	75 b6                	jne    800258 <_main+0x220>
				Chose = 'n' ;
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		sys_unlock_cons();
  8002a2:	e8 f5 20 00 00       	call   80239c <sys_unlock_cons>

	} while (Chose == 'y');
  8002a7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002ab:	0f 84 90 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002b1:	e8 4c 24 00 00       	call   802702 <inctst>

}
  8002b6:	90                   	nop
  8002b7:	c9                   	leave  
  8002b8:	c3                   	ret    

008002b9 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002b9:	55                   	push   %ebp
  8002ba:	89 e5                	mov    %esp,%ebp
  8002bc:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002bf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002c6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002cd:	eb 33                	jmp    800302 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	01 d0                	add    %edx,%eax
  8002de:	8b 10                	mov    (%eax),%edx
  8002e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002e3:	40                   	inc    %eax
  8002e4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ee:	01 c8                	add    %ecx,%eax
  8002f0:	8b 00                	mov    (%eax),%eax
  8002f2:	39 c2                	cmp    %eax,%edx
  8002f4:	7e 09                	jle    8002ff <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002fd:	eb 0c                	jmp    80030b <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002ff:	ff 45 f8             	incl   -0x8(%ebp)
  800302:	8b 45 0c             	mov    0xc(%ebp),%eax
  800305:	48                   	dec    %eax
  800306:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800309:	7f c4                	jg     8002cf <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  80030b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80030e:	c9                   	leave  
  80030f:	c3                   	ret    

00800310 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800310:	55                   	push   %ebp
  800311:	89 e5                	mov    %esp,%ebp
  800313:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800316:	8b 45 0c             	mov    0xc(%ebp),%eax
  800319:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800320:	8b 45 08             	mov    0x8(%ebp),%eax
  800323:	01 d0                	add    %edx,%eax
  800325:	8b 00                	mov    (%eax),%eax
  800327:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80032a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800334:	8b 45 08             	mov    0x8(%ebp),%eax
  800337:	01 c2                	add    %eax,%edx
  800339:	8b 45 10             	mov    0x10(%ebp),%eax
  80033c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800343:	8b 45 08             	mov    0x8(%ebp),%eax
  800346:	01 c8                	add    %ecx,%eax
  800348:	8b 00                	mov    (%eax),%eax
  80034a:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80034c:	8b 45 10             	mov    0x10(%ebp),%eax
  80034f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800356:	8b 45 08             	mov    0x8(%ebp),%eax
  800359:	01 c2                	add    %eax,%edx
  80035b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80035e:	89 02                	mov    %eax,(%edx)
}
  800360:	90                   	nop
  800361:	c9                   	leave  
  800362:	c3                   	ret    

00800363 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800363:	55                   	push   %ebp
  800364:	89 e5                	mov    %esp,%ebp
  800366:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800369:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800370:	eb 17                	jmp    800389 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800372:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800375:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80037c:	8b 45 08             	mov    0x8(%ebp),%eax
  80037f:	01 c2                	add    %eax,%edx
  800381:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800384:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800386:	ff 45 fc             	incl   -0x4(%ebp)
  800389:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80038c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80038f:	7c e1                	jl     800372 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800391:	90                   	nop
  800392:	c9                   	leave  
  800393:	c3                   	ret    

00800394 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800394:	55                   	push   %ebp
  800395:	89 e5                	mov    %esp,%ebp
  800397:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80039a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003a1:	eb 1b                	jmp    8003be <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8003b0:	01 c2                	add    %eax,%edx
  8003b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b5:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003b8:	48                   	dec    %eax
  8003b9:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003bb:	ff 45 fc             	incl   -0x4(%ebp)
  8003be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003c1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003c4:	7c dd                	jl     8003a3 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003c6:	90                   	nop
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003cf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003d2:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003d7:	f7 e9                	imul   %ecx
  8003d9:	c1 f9 1f             	sar    $0x1f,%ecx
  8003dc:	89 d0                	mov    %edx,%eax
  8003de:	29 c8                	sub    %ecx,%eax
  8003e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003e3:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003e7:	75 07                	jne    8003f0 <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003e9:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003f0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f7:	eb 1e                	jmp    800417 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800403:	8b 45 08             	mov    0x8(%ebp),%eax
  800406:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	99                   	cltd   
  80040d:	f7 7d f8             	idivl  -0x8(%ebp)
  800410:	89 d0                	mov    %edx,%eax
  800412:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800414:	ff 45 fc             	incl   -0x4(%ebp)
  800417:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80041a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80041d:	7c da                	jl     8003f9 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041f:	90                   	nop
  800420:	c9                   	leave  
  800421:	c3                   	ret    

00800422 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800422:	55                   	push   %ebp
  800423:	89 e5                	mov    %esp,%ebp
  800425:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800428:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800436:	eb 42                	jmp    80047a <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800438:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80043b:	99                   	cltd   
  80043c:	f7 7d f0             	idivl  -0x10(%ebp)
  80043f:	89 d0                	mov    %edx,%eax
  800441:	85 c0                	test   %eax,%eax
  800443:	75 10                	jne    800455 <PrintElements+0x33>
			cprintf("\n");
  800445:	83 ec 0c             	sub    $0xc,%esp
  800448:	68 20 32 80 00       	push   $0x803220
  80044d:	e8 53 08 00 00       	call   800ca5 <cprintf>
  800452:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800458:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	01 d0                	add    %edx,%eax
  800464:	8b 00                	mov    (%eax),%eax
  800466:	83 ec 08             	sub    $0x8,%esp
  800469:	50                   	push   %eax
  80046a:	68 f0 33 80 00       	push   $0x8033f0
  80046f:	e8 31 08 00 00       	call   800ca5 <cprintf>
  800474:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800477:	ff 45 f4             	incl   -0xc(%ebp)
  80047a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047d:	48                   	dec    %eax
  80047e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800481:	7f b5                	jg     800438 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800483:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800486:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048d:	8b 45 08             	mov    0x8(%ebp),%eax
  800490:	01 d0                	add    %edx,%eax
  800492:	8b 00                	mov    (%eax),%eax
  800494:	83 ec 08             	sub    $0x8,%esp
  800497:	50                   	push   %eax
  800498:	68 f5 33 80 00       	push   $0x8033f5
  80049d:	e8 03 08 00 00       	call   800ca5 <cprintf>
  8004a2:	83 c4 10             	add    $0x10,%esp

}
  8004a5:	90                   	nop
  8004a6:	c9                   	leave  
  8004a7:	c3                   	ret    

008004a8 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a8:	55                   	push   %ebp
  8004a9:	89 e5                	mov    %esp,%ebp
  8004ab:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b4:	7d 54                	jge    80050a <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004bc:	01 d0                	add    %edx,%eax
  8004be:	89 c2                	mov    %eax,%edx
  8004c0:	c1 ea 1f             	shr    $0x1f,%edx
  8004c3:	01 d0                	add    %edx,%eax
  8004c5:	d1 f8                	sar    %eax
  8004c7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004ca:	83 ec 04             	sub    $0x4,%esp
  8004cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d0:	ff 75 0c             	pushl  0xc(%ebp)
  8004d3:	ff 75 08             	pushl  0x8(%ebp)
  8004d6:	e8 cd ff ff ff       	call   8004a8 <MSort>
  8004db:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e1:	40                   	inc    %eax
  8004e2:	83 ec 04             	sub    $0x4,%esp
  8004e5:	ff 75 10             	pushl  0x10(%ebp)
  8004e8:	50                   	push   %eax
  8004e9:	ff 75 08             	pushl  0x8(%ebp)
  8004ec:	e8 b7 ff ff ff       	call   8004a8 <MSort>
  8004f1:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f4:	ff 75 10             	pushl  0x10(%ebp)
  8004f7:	ff 75 f4             	pushl  -0xc(%ebp)
  8004fa:	ff 75 0c             	pushl  0xc(%ebp)
  8004fd:	ff 75 08             	pushl  0x8(%ebp)
  800500:	e8 08 00 00 00       	call   80050d <Merge>
  800505:	83 c4 10             	add    $0x10,%esp
  800508:	eb 01                	jmp    80050b <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80050a:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  80050b:	c9                   	leave  
  80050c:	c3                   	ret    

0080050d <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80050d:	55                   	push   %ebp
  80050e:	89 e5                	mov    %esp,%ebp
  800510:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800513:	8b 45 10             	mov    0x10(%ebp),%eax
  800516:	2b 45 0c             	sub    0xc(%ebp),%eax
  800519:	40                   	inc    %eax
  80051a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80051d:	8b 45 14             	mov    0x14(%ebp),%eax
  800520:	2b 45 10             	sub    0x10(%ebp),%eax
  800523:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800526:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80052d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800534:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800537:	c1 e0 02             	shl    $0x2,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	50                   	push   %eax
  80053e:	e8 eb 17 00 00       	call   801d2e <malloc>
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	c1 e0 02             	shl    $0x2,%eax
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	50                   	push   %eax
  800553:	e8 d6 17 00 00       	call   801d2e <malloc>
  800558:	83 c4 10             	add    $0x10,%esp
  80055b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800565:	eb 2f                	jmp    800596 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800567:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80056a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800571:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800574:	01 c2                	add    %eax,%edx
  800576:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800579:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057c:	01 c8                	add    %ecx,%eax
  80057e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800583:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	01 c8                	add    %ecx,%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800593:	ff 45 ec             	incl   -0x14(%ebp)
  800596:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800599:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80059c:	7c c9                	jl     800567 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a5:	eb 2a                	jmp    8005d1 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b4:	01 c2                	add    %eax,%edx
  8005b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005bc:	01 c8                	add    %ecx,%eax
  8005be:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c8:	01 c8                	add    %ecx,%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ce:	ff 45 e8             	incl   -0x18(%ebp)
  8005d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d7:	7c ce                	jl     8005a7 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005df:	e9 0a 01 00 00       	jmp    8006ee <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005ea:	0f 8d 95 00 00 00    	jge    800685 <Merge+0x178>
  8005f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f6:	0f 8d 89 00 00 00    	jge    800685 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800606:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800609:	01 d0                	add    %edx,%eax
  80060b:	8b 10                	mov    (%eax),%edx
  80060d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800610:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800617:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80061a:	01 c8                	add    %ecx,%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	39 c2                	cmp    %eax,%edx
  800620:	7d 33                	jge    800655 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800622:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800625:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80062a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800631:	8b 45 08             	mov    0x8(%ebp),%eax
  800634:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800637:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80063a:	8d 50 01             	lea    0x1(%eax),%edx
  80063d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800640:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800647:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80064a:	01 d0                	add    %edx,%eax
  80064c:	8b 00                	mov    (%eax),%eax
  80064e:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800650:	e9 96 00 00 00       	jmp    8006eb <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800655:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800658:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80065d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80066a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066d:	8d 50 01             	lea    0x1(%eax),%edx
  800670:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800673:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80067a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80067d:	01 d0                	add    %edx,%eax
  80067f:	8b 00                	mov    (%eax),%eax
  800681:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800683:	eb 66                	jmp    8006eb <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800685:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800688:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80068b:	7d 30                	jge    8006bd <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80068d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800690:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800695:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a5:	8d 50 01             	lea    0x1(%eax),%edx
  8006a8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b5:	01 d0                	add    %edx,%eax
  8006b7:	8b 00                	mov    (%eax),%eax
  8006b9:	89 01                	mov    %eax,(%ecx)
  8006bb:	eb 2e                	jmp    8006eb <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006c0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d5:	8d 50 01             	lea    0x1(%eax),%edx
  8006d8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e5:	01 d0                	add    %edx,%eax
  8006e7:	8b 00                	mov    (%eax),%eax
  8006e9:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006eb:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006f1:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f4:	0f 8e ea fe ff ff    	jle    8005e4 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  8006fa:	83 ec 0c             	sub    $0xc,%esp
  8006fd:	ff 75 d8             	pushl  -0x28(%ebp)
  800700:	e8 b1 18 00 00       	call   801fb6 <free>
  800705:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800708:	83 ec 0c             	sub    $0xc,%esp
  80070b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80070e:	e8 a3 18 00 00       	call   801fb6 <free>
  800713:	83 c4 10             	add    $0x10,%esp

}
  800716:	90                   	nop
  800717:	c9                   	leave  
  800718:	c3                   	ret    

00800719 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800719:	55                   	push   %ebp
  80071a:	89 e5                	mov    %esp,%ebp
  80071c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80071f:	8b 45 08             	mov    0x8(%ebp),%eax
  800722:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800725:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800729:	83 ec 0c             	sub    $0xc,%esp
  80072c:	50                   	push   %eax
  80072d:	e8 98 1d 00 00       	call   8024ca <sys_cputc>
  800732:	83 c4 10             	add    $0x10,%esp
}
  800735:	90                   	nop
  800736:	c9                   	leave  
  800737:	c3                   	ret    

00800738 <getchar>:


int
getchar(void)
{
  800738:	55                   	push   %ebp
  800739:	89 e5                	mov    %esp,%ebp
  80073b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80073e:	e8 26 1c 00 00       	call   802369 <sys_cgetc>
  800743:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800746:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80074a:	74 f2                	je     80073e <getchar+0x6>
	return c;
  80074c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80074f:	c9                   	leave  
  800750:	c3                   	ret    

00800751 <iscons>:

int iscons(int fdnum)
{
  800751:	55                   	push   %ebp
  800752:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800754:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800759:	5d                   	pop    %ebp
  80075a:	c3                   	ret    

0080075b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80075b:	55                   	push   %ebp
  80075c:	89 e5                	mov    %esp,%ebp
  80075e:	57                   	push   %edi
  80075f:	56                   	push   %esi
  800760:	53                   	push   %ebx
  800761:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800767:	e8 8e 1e 00 00       	call   8025fa <sys_getenvindex>
  80076c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80076f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800772:	89 d0                	mov    %edx,%eax
  800774:	c1 e0 03             	shl    $0x3,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	c1 e0 06             	shl    $0x6,%eax
  80077c:	01 d0                	add    %edx,%eax
  80077e:	c1 e0 03             	shl    $0x3,%eax
  800781:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800786:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80078b:	a1 24 40 80 00       	mov    0x804024,%eax
  800790:	8a 40 10             	mov    0x10(%eax),%al
  800793:	84 c0                	test   %al,%al
  800795:	74 0d                	je     8007a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800797:	a1 24 40 80 00       	mov    0x804024,%eax
  80079c:	83 c0 10             	add    $0x10,%eax
  80079f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007a8:	7e 0a                	jle    8007b4 <libmain+0x59>
		binaryname = argv[0];
  8007aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ad:	8b 00                	mov    (%eax),%eax
  8007af:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	ff 75 08             	pushl  0x8(%ebp)
  8007bd:	e8 76 f8 ff ff       	call   800038 <_main>
  8007c2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007c5:	a1 00 40 80 00       	mov    0x804000,%eax
  8007ca:	85 c0                	test   %eax,%eax
  8007cc:	0f 84 d3 01 00 00    	je     8009a5 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007d8:	bb 77 35 80 00       	mov    $0x803577,%ebx
  8007dd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007e2:	89 c7                	mov    %eax,%edi
  8007e4:	89 de                	mov    %ebx,%esi
  8007e6:	89 d1                	mov    %edx,%ecx
  8007e8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007ea:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007f0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007f5:	b0 00                	mov    $0x0,%al
  8007f7:	89 d7                	mov    %edx,%edi
  8007f9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007fb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800802:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800805:	83 ec 08             	sub    $0x8,%esp
  800808:	50                   	push   %eax
  800809:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80080f:	50                   	push   %eax
  800810:	e8 e5 1f 00 00       	call   8027fa <sys_utilities>
  800815:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800818:	e8 65 1b 00 00       	call   802382 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 14 34 80 00       	push   $0x803414
  800825:	e8 7b 04 00 00       	call   800ca5 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80082d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800830:	85 c0                	test   %eax,%eax
  800832:	74 58                	je     80088c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800834:	e8 df 1f 00 00       	call   802818 <sys_get_optimal_num_faults>
  800839:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80083c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800842:	bb db 35 80 00       	mov    $0x8035db,%ebx
  800847:	ba 11 00 00 00       	mov    $0x11,%edx
  80084c:	89 c7                	mov    %eax,%edi
  80084e:	89 de                	mov    %ebx,%esi
  800850:	89 d1                	mov    %edx,%ecx
  800852:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800854:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800857:	b9 53 00 00 00       	mov    $0x53,%ecx
  80085c:	b0 00                	mov    $0x0,%al
  80085e:	89 d7                	mov    %edx,%edi
  800860:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800862:	83 ec 08             	sub    $0x8,%esp
  800865:	ff 75 dc             	pushl  -0x24(%ebp)
  800868:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086e:	50                   	push   %eax
  80086f:	e8 86 1f 00 00       	call   8027fa <sys_utilities>
  800874:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 dc             	pushl  -0x24(%ebp)
  80087d:	68 3c 34 80 00       	push   $0x80343c
  800882:	e8 1e 04 00 00       	call   800ca5 <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	eb 59                	jmp    8008e5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80088c:	a1 24 40 80 00       	mov    0x804024,%eax
  800891:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  800897:	a1 24 40 80 00       	mov    0x804024,%eax
  80089c:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008a2:	83 ec 04             	sub    $0x4,%esp
  8008a5:	52                   	push   %edx
  8008a6:	50                   	push   %eax
  8008a7:	68 60 34 80 00       	push   $0x803460
  8008ac:	e8 f4 03 00 00       	call   800ca5 <cprintf>
  8008b1:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008b4:	a1 24 40 80 00       	mov    0x804024,%eax
  8008b9:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8008bf:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c4:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8008ca:	a1 24 40 80 00       	mov    0x804024,%eax
  8008cf:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8008d5:	51                   	push   %ecx
  8008d6:	52                   	push   %edx
  8008d7:	50                   	push   %eax
  8008d8:	68 8c 34 80 00       	push   $0x80348c
  8008dd:	e8 c3 03 00 00       	call   800ca5 <cprintf>
  8008e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008e5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ea:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	50                   	push   %eax
  8008f4:	68 e9 34 80 00       	push   $0x8034e9
  8008f9:	e8 a7 03 00 00       	call   800ca5 <cprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800901:	83 ec 0c             	sub    $0xc,%esp
  800904:	68 02 35 80 00       	push   $0x803502
  800909:	e8 97 03 00 00       	call   800ca5 <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800911:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800918:	eb 28                	jmp    800942 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80091a:	a1 24 40 80 00       	mov    0x804024,%eax
  80091f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800922:	81 c2 74 04 00 00    	add    $0x474,%edx
  800928:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80092b:	83 ec 04             	sub    $0x4,%esp
  80092e:	50                   	push   %eax
  80092f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800932:	68 1e 35 80 00       	push   $0x80351e
  800937:	e8 69 03 00 00       	call   800ca5 <cprintf>
  80093c:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093f:	ff 45 e4             	incl   -0x1c(%ebp)
  800942:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  800946:	7e d2                	jle    80091a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800948:	83 ec 0c             	sub    $0xc,%esp
  80094b:	68 2d 35 80 00       	push   $0x80352d
  800950:	e8 50 03 00 00       	call   800ca5 <cprintf>
  800955:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800958:	a1 24 40 80 00       	mov    0x804024,%eax
  80095d:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800963:	83 ec 08             	sub    $0x8,%esp
  800966:	50                   	push   %eax
  800967:	68 34 35 80 00       	push   $0x803534
  80096c:	e8 34 03 00 00       	call   800ca5 <cprintf>
  800971:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800974:	a1 24 40 80 00       	mov    0x804024,%eax
  800979:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  80097f:	83 ec 08             	sub    $0x8,%esp
  800982:	50                   	push   %eax
  800983:	68 54 35 80 00       	push   $0x803554
  800988:	e8 18 03 00 00       	call   800ca5 <cprintf>
  80098d:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800990:	83 ec 0c             	sub    $0xc,%esp
  800993:	68 14 34 80 00       	push   $0x803414
  800998:	e8 08 03 00 00       	call   800ca5 <cprintf>
  80099d:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009a0:	e8 f7 19 00 00       	call   80239c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009a5:	e8 1f 00 00 00       	call   8009c9 <exit>
}
  8009aa:	90                   	nop
  8009ab:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009ae:	5b                   	pop    %ebx
  8009af:	5e                   	pop    %esi
  8009b0:	5f                   	pop    %edi
  8009b1:	5d                   	pop    %ebp
  8009b2:	c3                   	ret    

008009b3 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009b3:	55                   	push   %ebp
  8009b4:	89 e5                	mov    %esp,%ebp
  8009b6:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009b9:	83 ec 0c             	sub    $0xc,%esp
  8009bc:	6a 00                	push   $0x0
  8009be:	e8 03 1c 00 00       	call   8025c6 <sys_destroy_env>
  8009c3:	83 c4 10             	add    $0x10,%esp
}
  8009c6:	90                   	nop
  8009c7:	c9                   	leave  
  8009c8:	c3                   	ret    

008009c9 <exit>:

void
exit(void)
{
  8009c9:	55                   	push   %ebp
  8009ca:	89 e5                	mov    %esp,%ebp
  8009cc:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009cf:	e8 58 1c 00 00       	call   80262c <sys_exit_env>
}
  8009d4:	90                   	nop
  8009d5:	c9                   	leave  
  8009d6:	c3                   	ret    

008009d7 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009d7:	55                   	push   %ebp
  8009d8:	89 e5                	mov    %esp,%ebp
  8009da:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009dd:	8d 45 10             	lea    0x10(%ebp),%eax
  8009e0:	83 c0 04             	add    $0x4,%eax
  8009e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009e6:	a1 28 41 80 00       	mov    0x804128,%eax
  8009eb:	85 c0                	test   %eax,%eax
  8009ed:	74 16                	je     800a05 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009ef:	a1 28 41 80 00       	mov    0x804128,%eax
  8009f4:	83 ec 08             	sub    $0x8,%esp
  8009f7:	50                   	push   %eax
  8009f8:	68 40 36 80 00       	push   $0x803640
  8009fd:	e8 a3 02 00 00       	call   800ca5 <cprintf>
  800a02:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a05:	a1 04 40 80 00       	mov    0x804004,%eax
  800a0a:	83 ec 0c             	sub    $0xc,%esp
  800a0d:	ff 75 0c             	pushl  0xc(%ebp)
  800a10:	ff 75 08             	pushl  0x8(%ebp)
  800a13:	50                   	push   %eax
  800a14:	68 48 36 80 00       	push   $0x803648
  800a19:	6a 74                	push   $0x74
  800a1b:	e8 b2 02 00 00       	call   800cd2 <cprintf_colored>
  800a20:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a23:	8b 45 10             	mov    0x10(%ebp),%eax
  800a26:	83 ec 08             	sub    $0x8,%esp
  800a29:	ff 75 f4             	pushl  -0xc(%ebp)
  800a2c:	50                   	push   %eax
  800a2d:	e8 04 02 00 00       	call   800c36 <vcprintf>
  800a32:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a35:	83 ec 08             	sub    $0x8,%esp
  800a38:	6a 00                	push   $0x0
  800a3a:	68 70 36 80 00       	push   $0x803670
  800a3f:	e8 f2 01 00 00       	call   800c36 <vcprintf>
  800a44:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a47:	e8 7d ff ff ff       	call   8009c9 <exit>

	// should not return here
	while (1) ;
  800a4c:	eb fe                	jmp    800a4c <_panic+0x75>

00800a4e <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a4e:	55                   	push   %ebp
  800a4f:	89 e5                	mov    %esp,%ebp
  800a51:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a54:	a1 24 40 80 00       	mov    0x804024,%eax
  800a59:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a62:	39 c2                	cmp    %eax,%edx
  800a64:	74 14                	je     800a7a <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a66:	83 ec 04             	sub    $0x4,%esp
  800a69:	68 74 36 80 00       	push   $0x803674
  800a6e:	6a 26                	push   $0x26
  800a70:	68 c0 36 80 00       	push   $0x8036c0
  800a75:	e8 5d ff ff ff       	call   8009d7 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a7a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a81:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a88:	e9 c5 00 00 00       	jmp    800b52 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a90:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a97:	8b 45 08             	mov    0x8(%ebp),%eax
  800a9a:	01 d0                	add    %edx,%eax
  800a9c:	8b 00                	mov    (%eax),%eax
  800a9e:	85 c0                	test   %eax,%eax
  800aa0:	75 08                	jne    800aaa <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800aa2:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800aa5:	e9 a5 00 00 00       	jmp    800b4f <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800aaa:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ab1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ab8:	eb 69                	jmp    800b23 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800aba:	a1 24 40 80 00       	mov    0x804024,%eax
  800abf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ac5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ac8:	89 d0                	mov    %edx,%eax
  800aca:	01 c0                	add    %eax,%eax
  800acc:	01 d0                	add    %edx,%eax
  800ace:	c1 e0 03             	shl    $0x3,%eax
  800ad1:	01 c8                	add    %ecx,%eax
  800ad3:	8a 40 04             	mov    0x4(%eax),%al
  800ad6:	84 c0                	test   %al,%al
  800ad8:	75 46                	jne    800b20 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ada:	a1 24 40 80 00       	mov    0x804024,%eax
  800adf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ae5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ae8:	89 d0                	mov    %edx,%eax
  800aea:	01 c0                	add    %eax,%eax
  800aec:	01 d0                	add    %edx,%eax
  800aee:	c1 e0 03             	shl    $0x3,%eax
  800af1:	01 c8                	add    %ecx,%eax
  800af3:	8b 00                	mov    (%eax),%eax
  800af5:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800af8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800afb:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b00:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b02:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b05:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800b0f:	01 c8                	add    %ecx,%eax
  800b11:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b13:	39 c2                	cmp    %eax,%edx
  800b15:	75 09                	jne    800b20 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b17:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b1e:	eb 15                	jmp    800b35 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b20:	ff 45 e8             	incl   -0x18(%ebp)
  800b23:	a1 24 40 80 00       	mov    0x804024,%eax
  800b28:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b2e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b31:	39 c2                	cmp    %eax,%edx
  800b33:	77 85                	ja     800aba <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b35:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b39:	75 14                	jne    800b4f <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b3b:	83 ec 04             	sub    $0x4,%esp
  800b3e:	68 cc 36 80 00       	push   $0x8036cc
  800b43:	6a 3a                	push   $0x3a
  800b45:	68 c0 36 80 00       	push   $0x8036c0
  800b4a:	e8 88 fe ff ff       	call   8009d7 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b4f:	ff 45 f0             	incl   -0x10(%ebp)
  800b52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b55:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b58:	0f 8c 2f ff ff ff    	jl     800a8d <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b5e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b65:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b6c:	eb 26                	jmp    800b94 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b6e:	a1 24 40 80 00       	mov    0x804024,%eax
  800b73:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b79:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b7c:	89 d0                	mov    %edx,%eax
  800b7e:	01 c0                	add    %eax,%eax
  800b80:	01 d0                	add    %edx,%eax
  800b82:	c1 e0 03             	shl    $0x3,%eax
  800b85:	01 c8                	add    %ecx,%eax
  800b87:	8a 40 04             	mov    0x4(%eax),%al
  800b8a:	3c 01                	cmp    $0x1,%al
  800b8c:	75 03                	jne    800b91 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b8e:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b91:	ff 45 e0             	incl   -0x20(%ebp)
  800b94:	a1 24 40 80 00       	mov    0x804024,%eax
  800b99:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b9f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ba2:	39 c2                	cmp    %eax,%edx
  800ba4:	77 c8                	ja     800b6e <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800ba6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800ba9:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bac:	74 14                	je     800bc2 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bae:	83 ec 04             	sub    $0x4,%esp
  800bb1:	68 20 37 80 00       	push   $0x803720
  800bb6:	6a 44                	push   $0x44
  800bb8:	68 c0 36 80 00       	push   $0x8036c0
  800bbd:	e8 15 fe ff ff       	call   8009d7 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bc2:	90                   	nop
  800bc3:	c9                   	leave  
  800bc4:	c3                   	ret    

00800bc5 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bc5:	55                   	push   %ebp
  800bc6:	89 e5                	mov    %esp,%ebp
  800bc8:	53                   	push   %ebx
  800bc9:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcf:	8b 00                	mov    (%eax),%eax
  800bd1:	8d 48 01             	lea    0x1(%eax),%ecx
  800bd4:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bd7:	89 0a                	mov    %ecx,(%edx)
  800bd9:	8b 55 08             	mov    0x8(%ebp),%edx
  800bdc:	88 d1                	mov    %dl,%cl
  800bde:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be1:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be8:	8b 00                	mov    (%eax),%eax
  800bea:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bef:	75 30                	jne    800c21 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bf1:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800bf7:	a0 40 40 80 00       	mov    0x804040,%al
  800bfc:	0f b6 c0             	movzbl %al,%eax
  800bff:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c02:	8b 09                	mov    (%ecx),%ecx
  800c04:	89 cb                	mov    %ecx,%ebx
  800c06:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c09:	83 c1 08             	add    $0x8,%ecx
  800c0c:	52                   	push   %edx
  800c0d:	50                   	push   %eax
  800c0e:	53                   	push   %ebx
  800c0f:	51                   	push   %ecx
  800c10:	e8 29 17 00 00       	call   80233e <sys_cputs>
  800c15:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c18:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c1b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c24:	8b 40 04             	mov    0x4(%eax),%eax
  800c27:	8d 50 01             	lea    0x1(%eax),%edx
  800c2a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c2d:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c30:	90                   	nop
  800c31:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c34:	c9                   	leave  
  800c35:	c3                   	ret    

00800c36 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c36:	55                   	push   %ebp
  800c37:	89 e5                	mov    %esp,%ebp
  800c39:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c3f:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c46:	00 00 00 
	b.cnt = 0;
  800c49:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c50:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c53:	ff 75 0c             	pushl  0xc(%ebp)
  800c56:	ff 75 08             	pushl  0x8(%ebp)
  800c59:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c5f:	50                   	push   %eax
  800c60:	68 c5 0b 80 00       	push   $0x800bc5
  800c65:	e8 5a 02 00 00       	call   800ec4 <vprintfmt>
  800c6a:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c6d:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c73:	a0 40 40 80 00       	mov    0x804040,%al
  800c78:	0f b6 c0             	movzbl %al,%eax
  800c7b:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c81:	52                   	push   %edx
  800c82:	50                   	push   %eax
  800c83:	51                   	push   %ecx
  800c84:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c8a:	83 c0 08             	add    $0x8,%eax
  800c8d:	50                   	push   %eax
  800c8e:	e8 ab 16 00 00       	call   80233e <sys_cputs>
  800c93:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c96:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c9d:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ca3:	c9                   	leave  
  800ca4:	c3                   	ret    

00800ca5 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800ca5:	55                   	push   %ebp
  800ca6:	89 e5                	mov    %esp,%ebp
  800ca8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cab:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800cb2:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc1:	50                   	push   %eax
  800cc2:	e8 6f ff ff ff       	call   800c36 <vcprintf>
  800cc7:	83 c4 10             	add    $0x10,%esp
  800cca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800ccd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd0:	c9                   	leave  
  800cd1:	c3                   	ret    

00800cd2 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cd2:	55                   	push   %ebp
  800cd3:	89 e5                	mov    %esp,%ebp
  800cd5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cd8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	c1 e0 08             	shl    $0x8,%eax
  800ce5:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800cea:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ced:	83 c0 04             	add    $0x4,%eax
  800cf0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cf6:	83 ec 08             	sub    $0x8,%esp
  800cf9:	ff 75 f4             	pushl  -0xc(%ebp)
  800cfc:	50                   	push   %eax
  800cfd:	e8 34 ff ff ff       	call   800c36 <vcprintf>
  800d02:	83 c4 10             	add    $0x10,%esp
  800d05:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d08:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800d0f:	07 00 00 

	return cnt;
  800d12:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d15:	c9                   	leave  
  800d16:	c3                   	ret    

00800d17 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d17:	55                   	push   %ebp
  800d18:	89 e5                	mov    %esp,%ebp
  800d1a:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d1d:	e8 60 16 00 00       	call   802382 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d22:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d25:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	83 ec 08             	sub    $0x8,%esp
  800d2e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d31:	50                   	push   %eax
  800d32:	e8 ff fe ff ff       	call   800c36 <vcprintf>
  800d37:	83 c4 10             	add    $0x10,%esp
  800d3a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d3d:	e8 5a 16 00 00       	call   80239c <sys_unlock_cons>
	return cnt;
  800d42:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d45:	c9                   	leave  
  800d46:	c3                   	ret    

00800d47 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d47:	55                   	push   %ebp
  800d48:	89 e5                	mov    %esp,%ebp
  800d4a:	53                   	push   %ebx
  800d4b:	83 ec 14             	sub    $0x14,%esp
  800d4e:	8b 45 10             	mov    0x10(%ebp),%eax
  800d51:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d54:	8b 45 14             	mov    0x14(%ebp),%eax
  800d57:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d5a:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5d:	ba 00 00 00 00       	mov    $0x0,%edx
  800d62:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d65:	77 55                	ja     800dbc <printnum+0x75>
  800d67:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d6a:	72 05                	jb     800d71 <printnum+0x2a>
  800d6c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d6f:	77 4b                	ja     800dbc <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d71:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d74:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d77:	8b 45 18             	mov    0x18(%ebp),%eax
  800d7a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d7f:	52                   	push   %edx
  800d80:	50                   	push   %eax
  800d81:	ff 75 f4             	pushl  -0xc(%ebp)
  800d84:	ff 75 f0             	pushl  -0x10(%ebp)
  800d87:	e8 28 22 00 00       	call   802fb4 <__udivdi3>
  800d8c:	83 c4 10             	add    $0x10,%esp
  800d8f:	83 ec 04             	sub    $0x4,%esp
  800d92:	ff 75 20             	pushl  0x20(%ebp)
  800d95:	53                   	push   %ebx
  800d96:	ff 75 18             	pushl  0x18(%ebp)
  800d99:	52                   	push   %edx
  800d9a:	50                   	push   %eax
  800d9b:	ff 75 0c             	pushl  0xc(%ebp)
  800d9e:	ff 75 08             	pushl  0x8(%ebp)
  800da1:	e8 a1 ff ff ff       	call   800d47 <printnum>
  800da6:	83 c4 20             	add    $0x20,%esp
  800da9:	eb 1a                	jmp    800dc5 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dab:	83 ec 08             	sub    $0x8,%esp
  800dae:	ff 75 0c             	pushl  0xc(%ebp)
  800db1:	ff 75 20             	pushl  0x20(%ebp)
  800db4:	8b 45 08             	mov    0x8(%ebp),%eax
  800db7:	ff d0                	call   *%eax
  800db9:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dbc:	ff 4d 1c             	decl   0x1c(%ebp)
  800dbf:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dc3:	7f e6                	jg     800dab <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dc5:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dc8:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dd0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dd3:	53                   	push   %ebx
  800dd4:	51                   	push   %ecx
  800dd5:	52                   	push   %edx
  800dd6:	50                   	push   %eax
  800dd7:	e8 e8 22 00 00       	call   8030c4 <__umoddi3>
  800ddc:	83 c4 10             	add    $0x10,%esp
  800ddf:	05 94 39 80 00       	add    $0x803994,%eax
  800de4:	8a 00                	mov    (%eax),%al
  800de6:	0f be c0             	movsbl %al,%eax
  800de9:	83 ec 08             	sub    $0x8,%esp
  800dec:	ff 75 0c             	pushl  0xc(%ebp)
  800def:	50                   	push   %eax
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	ff d0                	call   *%eax
  800df5:	83 c4 10             	add    $0x10,%esp
}
  800df8:	90                   	nop
  800df9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dfc:	c9                   	leave  
  800dfd:	c3                   	ret    

00800dfe <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dfe:	55                   	push   %ebp
  800dff:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e01:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e05:	7e 1c                	jle    800e23 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e07:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0a:	8b 00                	mov    (%eax),%eax
  800e0c:	8d 50 08             	lea    0x8(%eax),%edx
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e12:	89 10                	mov    %edx,(%eax)
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	8b 00                	mov    (%eax),%eax
  800e19:	83 e8 08             	sub    $0x8,%eax
  800e1c:	8b 50 04             	mov    0x4(%eax),%edx
  800e1f:	8b 00                	mov    (%eax),%eax
  800e21:	eb 40                	jmp    800e63 <getuint+0x65>
	else if (lflag)
  800e23:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e27:	74 1e                	je     800e47 <getuint+0x49>
		return va_arg(*ap, unsigned long);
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
  800e45:	eb 1c                	jmp    800e63 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	8b 00                	mov    (%eax),%eax
  800e4c:	8d 50 04             	lea    0x4(%eax),%edx
  800e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e52:	89 10                	mov    %edx,(%eax)
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8b 00                	mov    (%eax),%eax
  800e59:	83 e8 04             	sub    $0x4,%eax
  800e5c:	8b 00                	mov    (%eax),%eax
  800e5e:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e63:	5d                   	pop    %ebp
  800e64:	c3                   	ret    

00800e65 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e65:	55                   	push   %ebp
  800e66:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e68:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e6c:	7e 1c                	jle    800e8a <getint+0x25>
		return va_arg(*ap, long long);
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8b 00                	mov    (%eax),%eax
  800e73:	8d 50 08             	lea    0x8(%eax),%edx
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	89 10                	mov    %edx,(%eax)
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	8b 00                	mov    (%eax),%eax
  800e80:	83 e8 08             	sub    $0x8,%eax
  800e83:	8b 50 04             	mov    0x4(%eax),%edx
  800e86:	8b 00                	mov    (%eax),%eax
  800e88:	eb 38                	jmp    800ec2 <getint+0x5d>
	else if (lflag)
  800e8a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e8e:	74 1a                	je     800eaa <getint+0x45>
		return va_arg(*ap, long);
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8b 00                	mov    (%eax),%eax
  800e95:	8d 50 04             	lea    0x4(%eax),%edx
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	89 10                	mov    %edx,(%eax)
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	8b 00                	mov    (%eax),%eax
  800ea2:	83 e8 04             	sub    $0x4,%eax
  800ea5:	8b 00                	mov    (%eax),%eax
  800ea7:	99                   	cltd   
  800ea8:	eb 18                	jmp    800ec2 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8b 00                	mov    (%eax),%eax
  800eaf:	8d 50 04             	lea    0x4(%eax),%edx
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	89 10                	mov    %edx,(%eax)
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8b 00                	mov    (%eax),%eax
  800ebc:	83 e8 04             	sub    $0x4,%eax
  800ebf:	8b 00                	mov    (%eax),%eax
  800ec1:	99                   	cltd   
}
  800ec2:	5d                   	pop    %ebp
  800ec3:	c3                   	ret    

00800ec4 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ec4:	55                   	push   %ebp
  800ec5:	89 e5                	mov    %esp,%ebp
  800ec7:	56                   	push   %esi
  800ec8:	53                   	push   %ebx
  800ec9:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ecc:	eb 17                	jmp    800ee5 <vprintfmt+0x21>
			if (ch == '\0')
  800ece:	85 db                	test   %ebx,%ebx
  800ed0:	0f 84 c1 03 00 00    	je     801297 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ed6:	83 ec 08             	sub    $0x8,%esp
  800ed9:	ff 75 0c             	pushl  0xc(%ebp)
  800edc:	53                   	push   %ebx
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	ff d0                	call   *%eax
  800ee2:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ee5:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee8:	8d 50 01             	lea    0x1(%eax),%edx
  800eeb:	89 55 10             	mov    %edx,0x10(%ebp)
  800eee:	8a 00                	mov    (%eax),%al
  800ef0:	0f b6 d8             	movzbl %al,%ebx
  800ef3:	83 fb 25             	cmp    $0x25,%ebx
  800ef6:	75 d6                	jne    800ece <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ef8:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800efc:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f03:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f0a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f11:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f18:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1b:	8d 50 01             	lea    0x1(%eax),%edx
  800f1e:	89 55 10             	mov    %edx,0x10(%ebp)
  800f21:	8a 00                	mov    (%eax),%al
  800f23:	0f b6 d8             	movzbl %al,%ebx
  800f26:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f29:	83 f8 5b             	cmp    $0x5b,%eax
  800f2c:	0f 87 3d 03 00 00    	ja     80126f <vprintfmt+0x3ab>
  800f32:	8b 04 85 b8 39 80 00 	mov    0x8039b8(,%eax,4),%eax
  800f39:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f3b:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f3f:	eb d7                	jmp    800f18 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f41:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f45:	eb d1                	jmp    800f18 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f47:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f4e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f51:	89 d0                	mov    %edx,%eax
  800f53:	c1 e0 02             	shl    $0x2,%eax
  800f56:	01 d0                	add    %edx,%eax
  800f58:	01 c0                	add    %eax,%eax
  800f5a:	01 d8                	add    %ebx,%eax
  800f5c:	83 e8 30             	sub    $0x30,%eax
  800f5f:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f62:	8b 45 10             	mov    0x10(%ebp),%eax
  800f65:	8a 00                	mov    (%eax),%al
  800f67:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f6a:	83 fb 2f             	cmp    $0x2f,%ebx
  800f6d:	7e 3e                	jle    800fad <vprintfmt+0xe9>
  800f6f:	83 fb 39             	cmp    $0x39,%ebx
  800f72:	7f 39                	jg     800fad <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f74:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f77:	eb d5                	jmp    800f4e <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f79:	8b 45 14             	mov    0x14(%ebp),%eax
  800f7c:	83 c0 04             	add    $0x4,%eax
  800f7f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f82:	8b 45 14             	mov    0x14(%ebp),%eax
  800f85:	83 e8 04             	sub    $0x4,%eax
  800f88:	8b 00                	mov    (%eax),%eax
  800f8a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f8d:	eb 1f                	jmp    800fae <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f93:	79 83                	jns    800f18 <vprintfmt+0x54>
				width = 0;
  800f95:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f9c:	e9 77 ff ff ff       	jmp    800f18 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fa1:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fa8:	e9 6b ff ff ff       	jmp    800f18 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fad:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fb2:	0f 89 60 ff ff ff    	jns    800f18 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fb8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fbb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fbe:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fc5:	e9 4e ff ff ff       	jmp    800f18 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fca:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fcd:	e9 46 ff ff ff       	jmp    800f18 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fd2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd5:	83 c0 04             	add    $0x4,%eax
  800fd8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fdb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fde:	83 e8 04             	sub    $0x4,%eax
  800fe1:	8b 00                	mov    (%eax),%eax
  800fe3:	83 ec 08             	sub    $0x8,%esp
  800fe6:	ff 75 0c             	pushl  0xc(%ebp)
  800fe9:	50                   	push   %eax
  800fea:	8b 45 08             	mov    0x8(%ebp),%eax
  800fed:	ff d0                	call   *%eax
  800fef:	83 c4 10             	add    $0x10,%esp
			break;
  800ff2:	e9 9b 02 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ff7:	8b 45 14             	mov    0x14(%ebp),%eax
  800ffa:	83 c0 04             	add    $0x4,%eax
  800ffd:	89 45 14             	mov    %eax,0x14(%ebp)
  801000:	8b 45 14             	mov    0x14(%ebp),%eax
  801003:	83 e8 04             	sub    $0x4,%eax
  801006:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801008:	85 db                	test   %ebx,%ebx
  80100a:	79 02                	jns    80100e <vprintfmt+0x14a>
				err = -err;
  80100c:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80100e:	83 fb 64             	cmp    $0x64,%ebx
  801011:	7f 0b                	jg     80101e <vprintfmt+0x15a>
  801013:	8b 34 9d 00 38 80 00 	mov    0x803800(,%ebx,4),%esi
  80101a:	85 f6                	test   %esi,%esi
  80101c:	75 19                	jne    801037 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80101e:	53                   	push   %ebx
  80101f:	68 a5 39 80 00       	push   $0x8039a5
  801024:	ff 75 0c             	pushl  0xc(%ebp)
  801027:	ff 75 08             	pushl  0x8(%ebp)
  80102a:	e8 70 02 00 00       	call   80129f <printfmt>
  80102f:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801032:	e9 5b 02 00 00       	jmp    801292 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801037:	56                   	push   %esi
  801038:	68 ae 39 80 00       	push   $0x8039ae
  80103d:	ff 75 0c             	pushl  0xc(%ebp)
  801040:	ff 75 08             	pushl  0x8(%ebp)
  801043:	e8 57 02 00 00       	call   80129f <printfmt>
  801048:	83 c4 10             	add    $0x10,%esp
			break;
  80104b:	e9 42 02 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801050:	8b 45 14             	mov    0x14(%ebp),%eax
  801053:	83 c0 04             	add    $0x4,%eax
  801056:	89 45 14             	mov    %eax,0x14(%ebp)
  801059:	8b 45 14             	mov    0x14(%ebp),%eax
  80105c:	83 e8 04             	sub    $0x4,%eax
  80105f:	8b 30                	mov    (%eax),%esi
  801061:	85 f6                	test   %esi,%esi
  801063:	75 05                	jne    80106a <vprintfmt+0x1a6>
				p = "(null)";
  801065:	be b1 39 80 00       	mov    $0x8039b1,%esi
			if (width > 0 && padc != '-')
  80106a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106e:	7e 6d                	jle    8010dd <vprintfmt+0x219>
  801070:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801074:	74 67                	je     8010dd <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801076:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801079:	83 ec 08             	sub    $0x8,%esp
  80107c:	50                   	push   %eax
  80107d:	56                   	push   %esi
  80107e:	e8 1e 03 00 00       	call   8013a1 <strnlen>
  801083:	83 c4 10             	add    $0x10,%esp
  801086:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801089:	eb 16                	jmp    8010a1 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80108b:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80108f:	83 ec 08             	sub    $0x8,%esp
  801092:	ff 75 0c             	pushl  0xc(%ebp)
  801095:	50                   	push   %eax
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	ff d0                	call   *%eax
  80109b:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80109e:	ff 4d e4             	decl   -0x1c(%ebp)
  8010a1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010a5:	7f e4                	jg     80108b <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010a7:	eb 34                	jmp    8010dd <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010a9:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010ad:	74 1c                	je     8010cb <vprintfmt+0x207>
  8010af:	83 fb 1f             	cmp    $0x1f,%ebx
  8010b2:	7e 05                	jle    8010b9 <vprintfmt+0x1f5>
  8010b4:	83 fb 7e             	cmp    $0x7e,%ebx
  8010b7:	7e 12                	jle    8010cb <vprintfmt+0x207>
					putch('?', putdat);
  8010b9:	83 ec 08             	sub    $0x8,%esp
  8010bc:	ff 75 0c             	pushl  0xc(%ebp)
  8010bf:	6a 3f                	push   $0x3f
  8010c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c4:	ff d0                	call   *%eax
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	eb 0f                	jmp    8010da <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010cb:	83 ec 08             	sub    $0x8,%esp
  8010ce:	ff 75 0c             	pushl  0xc(%ebp)
  8010d1:	53                   	push   %ebx
  8010d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d5:	ff d0                	call   *%eax
  8010d7:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010da:	ff 4d e4             	decl   -0x1c(%ebp)
  8010dd:	89 f0                	mov    %esi,%eax
  8010df:	8d 70 01             	lea    0x1(%eax),%esi
  8010e2:	8a 00                	mov    (%eax),%al
  8010e4:	0f be d8             	movsbl %al,%ebx
  8010e7:	85 db                	test   %ebx,%ebx
  8010e9:	74 24                	je     80110f <vprintfmt+0x24b>
  8010eb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010ef:	78 b8                	js     8010a9 <vprintfmt+0x1e5>
  8010f1:	ff 4d e0             	decl   -0x20(%ebp)
  8010f4:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010f8:	79 af                	jns    8010a9 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010fa:	eb 13                	jmp    80110f <vprintfmt+0x24b>
				putch(' ', putdat);
  8010fc:	83 ec 08             	sub    $0x8,%esp
  8010ff:	ff 75 0c             	pushl  0xc(%ebp)
  801102:	6a 20                	push   $0x20
  801104:	8b 45 08             	mov    0x8(%ebp),%eax
  801107:	ff d0                	call   *%eax
  801109:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80110c:	ff 4d e4             	decl   -0x1c(%ebp)
  80110f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801113:	7f e7                	jg     8010fc <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801115:	e9 78 01 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80111a:	83 ec 08             	sub    $0x8,%esp
  80111d:	ff 75 e8             	pushl  -0x18(%ebp)
  801120:	8d 45 14             	lea    0x14(%ebp),%eax
  801123:	50                   	push   %eax
  801124:	e8 3c fd ff ff       	call   800e65 <getint>
  801129:	83 c4 10             	add    $0x10,%esp
  80112c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80112f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801132:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801135:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801138:	85 d2                	test   %edx,%edx
  80113a:	79 23                	jns    80115f <vprintfmt+0x29b>
				putch('-', putdat);
  80113c:	83 ec 08             	sub    $0x8,%esp
  80113f:	ff 75 0c             	pushl  0xc(%ebp)
  801142:	6a 2d                	push   $0x2d
  801144:	8b 45 08             	mov    0x8(%ebp),%eax
  801147:	ff d0                	call   *%eax
  801149:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80114c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80114f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801152:	f7 d8                	neg    %eax
  801154:	83 d2 00             	adc    $0x0,%edx
  801157:	f7 da                	neg    %edx
  801159:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80115c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80115f:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801166:	e9 bc 00 00 00       	jmp    801227 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80116b:	83 ec 08             	sub    $0x8,%esp
  80116e:	ff 75 e8             	pushl  -0x18(%ebp)
  801171:	8d 45 14             	lea    0x14(%ebp),%eax
  801174:	50                   	push   %eax
  801175:	e8 84 fc ff ff       	call   800dfe <getuint>
  80117a:	83 c4 10             	add    $0x10,%esp
  80117d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801180:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801183:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80118a:	e9 98 00 00 00       	jmp    801227 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 58                	push   $0x58
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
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
			break;
  8011bf:	e9 ce 00 00 00       	jmp    801292 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011c4:	83 ec 08             	sub    $0x8,%esp
  8011c7:	ff 75 0c             	pushl  0xc(%ebp)
  8011ca:	6a 30                	push   $0x30
  8011cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011cf:	ff d0                	call   *%eax
  8011d1:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011d4:	83 ec 08             	sub    $0x8,%esp
  8011d7:	ff 75 0c             	pushl  0xc(%ebp)
  8011da:	6a 78                	push   $0x78
  8011dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8011df:	ff d0                	call   *%eax
  8011e1:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011e7:	83 c0 04             	add    $0x4,%eax
  8011ea:	89 45 14             	mov    %eax,0x14(%ebp)
  8011ed:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f0:	83 e8 04             	sub    $0x4,%eax
  8011f3:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011ff:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801206:	eb 1f                	jmp    801227 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801208:	83 ec 08             	sub    $0x8,%esp
  80120b:	ff 75 e8             	pushl  -0x18(%ebp)
  80120e:	8d 45 14             	lea    0x14(%ebp),%eax
  801211:	50                   	push   %eax
  801212:	e8 e7 fb ff ff       	call   800dfe <getuint>
  801217:	83 c4 10             	add    $0x10,%esp
  80121a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80121d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801220:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801227:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80122b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80122e:	83 ec 04             	sub    $0x4,%esp
  801231:	52                   	push   %edx
  801232:	ff 75 e4             	pushl  -0x1c(%ebp)
  801235:	50                   	push   %eax
  801236:	ff 75 f4             	pushl  -0xc(%ebp)
  801239:	ff 75 f0             	pushl  -0x10(%ebp)
  80123c:	ff 75 0c             	pushl  0xc(%ebp)
  80123f:	ff 75 08             	pushl  0x8(%ebp)
  801242:	e8 00 fb ff ff       	call   800d47 <printnum>
  801247:	83 c4 20             	add    $0x20,%esp
			break;
  80124a:	eb 46                	jmp    801292 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80124c:	83 ec 08             	sub    $0x8,%esp
  80124f:	ff 75 0c             	pushl  0xc(%ebp)
  801252:	53                   	push   %ebx
  801253:	8b 45 08             	mov    0x8(%ebp),%eax
  801256:	ff d0                	call   *%eax
  801258:	83 c4 10             	add    $0x10,%esp
			break;
  80125b:	eb 35                	jmp    801292 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80125d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801264:	eb 2c                	jmp    801292 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801266:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80126d:	eb 23                	jmp    801292 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80126f:	83 ec 08             	sub    $0x8,%esp
  801272:	ff 75 0c             	pushl  0xc(%ebp)
  801275:	6a 25                	push   $0x25
  801277:	8b 45 08             	mov    0x8(%ebp),%eax
  80127a:	ff d0                	call   *%eax
  80127c:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80127f:	ff 4d 10             	decl   0x10(%ebp)
  801282:	eb 03                	jmp    801287 <vprintfmt+0x3c3>
  801284:	ff 4d 10             	decl   0x10(%ebp)
  801287:	8b 45 10             	mov    0x10(%ebp),%eax
  80128a:	48                   	dec    %eax
  80128b:	8a 00                	mov    (%eax),%al
  80128d:	3c 25                	cmp    $0x25,%al
  80128f:	75 f3                	jne    801284 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801291:	90                   	nop
		}
	}
  801292:	e9 35 fc ff ff       	jmp    800ecc <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801297:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801298:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80129b:	5b                   	pop    %ebx
  80129c:	5e                   	pop    %esi
  80129d:	5d                   	pop    %ebp
  80129e:	c3                   	ret    

0080129f <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80129f:	55                   	push   %ebp
  8012a0:	89 e5                	mov    %esp,%ebp
  8012a2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012a5:	8d 45 10             	lea    0x10(%ebp),%eax
  8012a8:	83 c0 04             	add    $0x4,%eax
  8012ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b1:	ff 75 f4             	pushl  -0xc(%ebp)
  8012b4:	50                   	push   %eax
  8012b5:	ff 75 0c             	pushl  0xc(%ebp)
  8012b8:	ff 75 08             	pushl  0x8(%ebp)
  8012bb:	e8 04 fc ff ff       	call   800ec4 <vprintfmt>
  8012c0:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012c3:	90                   	nop
  8012c4:	c9                   	leave  
  8012c5:	c3                   	ret    

008012c6 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012c6:	55                   	push   %ebp
  8012c7:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cc:	8b 40 08             	mov    0x8(%eax),%eax
  8012cf:	8d 50 01             	lea    0x1(%eax),%edx
  8012d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d5:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012d8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012db:	8b 10                	mov    (%eax),%edx
  8012dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e0:	8b 40 04             	mov    0x4(%eax),%eax
  8012e3:	39 c2                	cmp    %eax,%edx
  8012e5:	73 12                	jae    8012f9 <sprintputch+0x33>
		*b->buf++ = ch;
  8012e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ea:	8b 00                	mov    (%eax),%eax
  8012ec:	8d 48 01             	lea    0x1(%eax),%ecx
  8012ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012f2:	89 0a                	mov    %ecx,(%edx)
  8012f4:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f7:	88 10                	mov    %dl,(%eax)
}
  8012f9:	90                   	nop
  8012fa:	5d                   	pop    %ebp
  8012fb:	c3                   	ret    

008012fc <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012fc:	55                   	push   %ebp
  8012fd:	89 e5                	mov    %esp,%ebp
  8012ff:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801302:	8b 45 08             	mov    0x8(%ebp),%eax
  801305:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80130e:	8b 45 08             	mov    0x8(%ebp),%eax
  801311:	01 d0                	add    %edx,%eax
  801313:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801316:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80131d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801321:	74 06                	je     801329 <vsnprintf+0x2d>
  801323:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801327:	7f 07                	jg     801330 <vsnprintf+0x34>
		return -E_INVAL;
  801329:	b8 03 00 00 00       	mov    $0x3,%eax
  80132e:	eb 20                	jmp    801350 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801330:	ff 75 14             	pushl  0x14(%ebp)
  801333:	ff 75 10             	pushl  0x10(%ebp)
  801336:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801339:	50                   	push   %eax
  80133a:	68 c6 12 80 00       	push   $0x8012c6
  80133f:	e8 80 fb ff ff       	call   800ec4 <vprintfmt>
  801344:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801347:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80134a:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80134d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801350:	c9                   	leave  
  801351:	c3                   	ret    

00801352 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801352:	55                   	push   %ebp
  801353:	89 e5                	mov    %esp,%ebp
  801355:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801358:	8d 45 10             	lea    0x10(%ebp),%eax
  80135b:	83 c0 04             	add    $0x4,%eax
  80135e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801361:	8b 45 10             	mov    0x10(%ebp),%eax
  801364:	ff 75 f4             	pushl  -0xc(%ebp)
  801367:	50                   	push   %eax
  801368:	ff 75 0c             	pushl  0xc(%ebp)
  80136b:	ff 75 08             	pushl  0x8(%ebp)
  80136e:	e8 89 ff ff ff       	call   8012fc <vsnprintf>
  801373:	83 c4 10             	add    $0x10,%esp
  801376:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801379:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80137c:	c9                   	leave  
  80137d:	c3                   	ret    

0080137e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80137e:	55                   	push   %ebp
  80137f:	89 e5                	mov    %esp,%ebp
  801381:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801384:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138b:	eb 06                	jmp    801393 <strlen+0x15>
		n++;
  80138d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801390:	ff 45 08             	incl   0x8(%ebp)
  801393:	8b 45 08             	mov    0x8(%ebp),%eax
  801396:	8a 00                	mov    (%eax),%al
  801398:	84 c0                	test   %al,%al
  80139a:	75 f1                	jne    80138d <strlen+0xf>
		n++;
	return n;
  80139c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80139f:	c9                   	leave  
  8013a0:	c3                   	ret    

008013a1 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013a1:	55                   	push   %ebp
  8013a2:	89 e5                	mov    %esp,%ebp
  8013a4:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013a7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ae:	eb 09                	jmp    8013b9 <strnlen+0x18>
		n++;
  8013b0:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b3:	ff 45 08             	incl   0x8(%ebp)
  8013b6:	ff 4d 0c             	decl   0xc(%ebp)
  8013b9:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013bd:	74 09                	je     8013c8 <strnlen+0x27>
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	8a 00                	mov    (%eax),%al
  8013c4:	84 c0                	test   %al,%al
  8013c6:	75 e8                	jne    8013b0 <strnlen+0xf>
		n++;
	return n;
  8013c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013cb:	c9                   	leave  
  8013cc:	c3                   	ret    

008013cd <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013cd:	55                   	push   %ebp
  8013ce:	89 e5                	mov    %esp,%ebp
  8013d0:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013d9:	90                   	nop
  8013da:	8b 45 08             	mov    0x8(%ebp),%eax
  8013dd:	8d 50 01             	lea    0x1(%eax),%edx
  8013e0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013e9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013ec:	8a 12                	mov    (%edx),%dl
  8013ee:	88 10                	mov    %dl,(%eax)
  8013f0:	8a 00                	mov    (%eax),%al
  8013f2:	84 c0                	test   %al,%al
  8013f4:	75 e4                	jne    8013da <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013f9:	c9                   	leave  
  8013fa:	c3                   	ret    

008013fb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013fb:	55                   	push   %ebp
  8013fc:	89 e5                	mov    %esp,%ebp
  8013fe:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801401:	8b 45 08             	mov    0x8(%ebp),%eax
  801404:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801407:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80140e:	eb 1f                	jmp    80142f <strncpy+0x34>
		*dst++ = *src;
  801410:	8b 45 08             	mov    0x8(%ebp),%eax
  801413:	8d 50 01             	lea    0x1(%eax),%edx
  801416:	89 55 08             	mov    %edx,0x8(%ebp)
  801419:	8b 55 0c             	mov    0xc(%ebp),%edx
  80141c:	8a 12                	mov    (%edx),%dl
  80141e:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801420:	8b 45 0c             	mov    0xc(%ebp),%eax
  801423:	8a 00                	mov    (%eax),%al
  801425:	84 c0                	test   %al,%al
  801427:	74 03                	je     80142c <strncpy+0x31>
			src++;
  801429:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80142c:	ff 45 fc             	incl   -0x4(%ebp)
  80142f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801432:	3b 45 10             	cmp    0x10(%ebp),%eax
  801435:	72 d9                	jb     801410 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801437:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80143a:	c9                   	leave  
  80143b:	c3                   	ret    

0080143c <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80143c:	55                   	push   %ebp
  80143d:	89 e5                	mov    %esp,%ebp
  80143f:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801442:	8b 45 08             	mov    0x8(%ebp),%eax
  801445:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801448:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144c:	74 30                	je     80147e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80144e:	eb 16                	jmp    801466 <strlcpy+0x2a>
			*dst++ = *src++;
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	8d 50 01             	lea    0x1(%eax),%edx
  801456:	89 55 08             	mov    %edx,0x8(%ebp)
  801459:	8b 55 0c             	mov    0xc(%ebp),%edx
  80145c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80145f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801462:	8a 12                	mov    (%edx),%dl
  801464:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801466:	ff 4d 10             	decl   0x10(%ebp)
  801469:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80146d:	74 09                	je     801478 <strlcpy+0x3c>
  80146f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801472:	8a 00                	mov    (%eax),%al
  801474:	84 c0                	test   %al,%al
  801476:	75 d8                	jne    801450 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801478:	8b 45 08             	mov    0x8(%ebp),%eax
  80147b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80147e:	8b 55 08             	mov    0x8(%ebp),%edx
  801481:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801484:	29 c2                	sub    %eax,%edx
  801486:	89 d0                	mov    %edx,%eax
}
  801488:	c9                   	leave  
  801489:	c3                   	ret    

0080148a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80148a:	55                   	push   %ebp
  80148b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80148d:	eb 06                	jmp    801495 <strcmp+0xb>
		p++, q++;
  80148f:	ff 45 08             	incl   0x8(%ebp)
  801492:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	84 c0                	test   %al,%al
  80149c:	74 0e                	je     8014ac <strcmp+0x22>
  80149e:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a1:	8a 10                	mov    (%eax),%dl
  8014a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	38 c2                	cmp    %al,%dl
  8014aa:	74 e3                	je     80148f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	8a 00                	mov    (%eax),%al
  8014b1:	0f b6 d0             	movzbl %al,%edx
  8014b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	0f b6 c0             	movzbl %al,%eax
  8014bc:	29 c2                	sub    %eax,%edx
  8014be:	89 d0                	mov    %edx,%eax
}
  8014c0:	5d                   	pop    %ebp
  8014c1:	c3                   	ret    

008014c2 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014c2:	55                   	push   %ebp
  8014c3:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014c5:	eb 09                	jmp    8014d0 <strncmp+0xe>
		n--, p++, q++;
  8014c7:	ff 4d 10             	decl   0x10(%ebp)
  8014ca:	ff 45 08             	incl   0x8(%ebp)
  8014cd:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d4:	74 17                	je     8014ed <strncmp+0x2b>
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	8a 00                	mov    (%eax),%al
  8014db:	84 c0                	test   %al,%al
  8014dd:	74 0e                	je     8014ed <strncmp+0x2b>
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	8a 10                	mov    (%eax),%dl
  8014e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	38 c2                	cmp    %al,%dl
  8014eb:	74 da                	je     8014c7 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014ed:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014f1:	75 07                	jne    8014fa <strncmp+0x38>
		return 0;
  8014f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8014f8:	eb 14                	jmp    80150e <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8014fd:	8a 00                	mov    (%eax),%al
  8014ff:	0f b6 d0             	movzbl %al,%edx
  801502:	8b 45 0c             	mov    0xc(%ebp),%eax
  801505:	8a 00                	mov    (%eax),%al
  801507:	0f b6 c0             	movzbl %al,%eax
  80150a:	29 c2                	sub    %eax,%edx
  80150c:	89 d0                	mov    %edx,%eax
}
  80150e:	5d                   	pop    %ebp
  80150f:	c3                   	ret    

00801510 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801510:	55                   	push   %ebp
  801511:	89 e5                	mov    %esp,%ebp
  801513:	83 ec 04             	sub    $0x4,%esp
  801516:	8b 45 0c             	mov    0xc(%ebp),%eax
  801519:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80151c:	eb 12                	jmp    801530 <strchr+0x20>
		if (*s == c)
  80151e:	8b 45 08             	mov    0x8(%ebp),%eax
  801521:	8a 00                	mov    (%eax),%al
  801523:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801526:	75 05                	jne    80152d <strchr+0x1d>
			return (char *) s;
  801528:	8b 45 08             	mov    0x8(%ebp),%eax
  80152b:	eb 11                	jmp    80153e <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80152d:	ff 45 08             	incl   0x8(%ebp)
  801530:	8b 45 08             	mov    0x8(%ebp),%eax
  801533:	8a 00                	mov    (%eax),%al
  801535:	84 c0                	test   %al,%al
  801537:	75 e5                	jne    80151e <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801539:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80153e:	c9                   	leave  
  80153f:	c3                   	ret    

00801540 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801540:	55                   	push   %ebp
  801541:	89 e5                	mov    %esp,%ebp
  801543:	83 ec 04             	sub    $0x4,%esp
  801546:	8b 45 0c             	mov    0xc(%ebp),%eax
  801549:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80154c:	eb 0d                	jmp    80155b <strfind+0x1b>
		if (*s == c)
  80154e:	8b 45 08             	mov    0x8(%ebp),%eax
  801551:	8a 00                	mov    (%eax),%al
  801553:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801556:	74 0e                	je     801566 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801558:	ff 45 08             	incl   0x8(%ebp)
  80155b:	8b 45 08             	mov    0x8(%ebp),%eax
  80155e:	8a 00                	mov    (%eax),%al
  801560:	84 c0                	test   %al,%al
  801562:	75 ea                	jne    80154e <strfind+0xe>
  801564:	eb 01                	jmp    801567 <strfind+0x27>
		if (*s == c)
			break;
  801566:	90                   	nop
	return (char *) s;
  801567:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80156a:	c9                   	leave  
  80156b:	c3                   	ret    

0080156c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80156c:	55                   	push   %ebp
  80156d:	89 e5                	mov    %esp,%ebp
  80156f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801572:	8b 45 08             	mov    0x8(%ebp),%eax
  801575:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801578:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80157c:	76 63                	jbe    8015e1 <memset+0x75>
		uint64 data_block = c;
  80157e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801581:	99                   	cltd   
  801582:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801585:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801588:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80158b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801592:	c1 e0 08             	shl    $0x8,%eax
  801595:	09 45 f0             	or     %eax,-0x10(%ebp)
  801598:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80159b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80159e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a1:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015a5:	c1 e0 10             	shl    $0x10,%eax
  8015a8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015ab:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015ae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b4:	89 c2                	mov    %eax,%edx
  8015b6:	b8 00 00 00 00       	mov    $0x0,%eax
  8015bb:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015be:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015c1:	eb 18                	jmp    8015db <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015c3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015c6:	8d 41 08             	lea    0x8(%ecx),%eax
  8015c9:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015cf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015d2:	89 01                	mov    %eax,(%ecx)
  8015d4:	89 51 04             	mov    %edx,0x4(%ecx)
  8015d7:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015df:	77 e2                	ja     8015c3 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015e5:	74 23                	je     80160a <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ea:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015ed:	eb 0e                	jmp    8015fd <memset+0x91>
			*p8++ = (uint8)c;
  8015ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015f2:	8d 50 01             	lea    0x1(%eax),%edx
  8015f5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015fb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801600:	8d 50 ff             	lea    -0x1(%eax),%edx
  801603:	89 55 10             	mov    %edx,0x10(%ebp)
  801606:	85 c0                	test   %eax,%eax
  801608:	75 e5                	jne    8015ef <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80160a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
  801612:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801615:	8b 45 0c             	mov    0xc(%ebp),%eax
  801618:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801621:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801625:	76 24                	jbe    80164b <memcpy+0x3c>
		while(n >= 8){
  801627:	eb 1c                	jmp    801645 <memcpy+0x36>
			*d64 = *s64;
  801629:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162c:	8b 50 04             	mov    0x4(%eax),%edx
  80162f:	8b 00                	mov    (%eax),%eax
  801631:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801634:	89 01                	mov    %eax,(%ecx)
  801636:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801639:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80163d:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801641:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801645:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801649:	77 de                	ja     801629 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80164b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80164f:	74 31                	je     801682 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801651:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801654:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801657:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80165a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80165d:	eb 16                	jmp    801675 <memcpy+0x66>
			*d8++ = *s8++;
  80165f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801662:	8d 50 01             	lea    0x1(%eax),%edx
  801665:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801668:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80166b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80166e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801671:	8a 12                	mov    (%edx),%dl
  801673:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801675:	8b 45 10             	mov    0x10(%ebp),%eax
  801678:	8d 50 ff             	lea    -0x1(%eax),%edx
  80167b:	89 55 10             	mov    %edx,0x10(%ebp)
  80167e:	85 c0                	test   %eax,%eax
  801680:	75 dd                	jne    80165f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801682:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801685:	c9                   	leave  
  801686:	c3                   	ret    

00801687 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801687:	55                   	push   %ebp
  801688:	89 e5                	mov    %esp,%ebp
  80168a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80168d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801690:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801693:	8b 45 08             	mov    0x8(%ebp),%eax
  801696:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801699:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80169f:	73 50                	jae    8016f1 <memmove+0x6a>
  8016a1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a7:	01 d0                	add    %edx,%eax
  8016a9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016ac:	76 43                	jbe    8016f1 <memmove+0x6a>
		s += n;
  8016ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b1:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b7:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ba:	eb 10                	jmp    8016cc <memmove+0x45>
			*--d = *--s;
  8016bc:	ff 4d f8             	decl   -0x8(%ebp)
  8016bf:	ff 4d fc             	decl   -0x4(%ebp)
  8016c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c5:	8a 10                	mov    (%eax),%dl
  8016c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ca:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016cc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d5:	85 c0                	test   %eax,%eax
  8016d7:	75 e3                	jne    8016bc <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016d9:	eb 23                	jmp    8016fe <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016db:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016de:	8d 50 01             	lea    0x1(%eax),%edx
  8016e1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016e4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016e7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ea:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016ed:	8a 12                	mov    (%edx),%dl
  8016ef:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016f7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016fa:	85 c0                	test   %eax,%eax
  8016fc:	75 dd                	jne    8016db <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016fe:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801701:	c9                   	leave  
  801702:	c3                   	ret    

00801703 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801703:	55                   	push   %ebp
  801704:	89 e5                	mov    %esp,%ebp
  801706:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80170f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801712:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801715:	eb 2a                	jmp    801741 <memcmp+0x3e>
		if (*s1 != *s2)
  801717:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80171a:	8a 10                	mov    (%eax),%dl
  80171c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171f:	8a 00                	mov    (%eax),%al
  801721:	38 c2                	cmp    %al,%dl
  801723:	74 16                	je     80173b <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801725:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801728:	8a 00                	mov    (%eax),%al
  80172a:	0f b6 d0             	movzbl %al,%edx
  80172d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801730:	8a 00                	mov    (%eax),%al
  801732:	0f b6 c0             	movzbl %al,%eax
  801735:	29 c2                	sub    %eax,%edx
  801737:	89 d0                	mov    %edx,%eax
  801739:	eb 18                	jmp    801753 <memcmp+0x50>
		s1++, s2++;
  80173b:	ff 45 fc             	incl   -0x4(%ebp)
  80173e:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801741:	8b 45 10             	mov    0x10(%ebp),%eax
  801744:	8d 50 ff             	lea    -0x1(%eax),%edx
  801747:	89 55 10             	mov    %edx,0x10(%ebp)
  80174a:	85 c0                	test   %eax,%eax
  80174c:	75 c9                	jne    801717 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80174e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801753:	c9                   	leave  
  801754:	c3                   	ret    

00801755 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801755:	55                   	push   %ebp
  801756:	89 e5                	mov    %esp,%ebp
  801758:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80175b:	8b 55 08             	mov    0x8(%ebp),%edx
  80175e:	8b 45 10             	mov    0x10(%ebp),%eax
  801761:	01 d0                	add    %edx,%eax
  801763:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801766:	eb 15                	jmp    80177d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801768:	8b 45 08             	mov    0x8(%ebp),%eax
  80176b:	8a 00                	mov    (%eax),%al
  80176d:	0f b6 d0             	movzbl %al,%edx
  801770:	8b 45 0c             	mov    0xc(%ebp),%eax
  801773:	0f b6 c0             	movzbl %al,%eax
  801776:	39 c2                	cmp    %eax,%edx
  801778:	74 0d                	je     801787 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80177a:	ff 45 08             	incl   0x8(%ebp)
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
  801780:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801783:	72 e3                	jb     801768 <memfind+0x13>
  801785:	eb 01                	jmp    801788 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801787:	90                   	nop
	return (void *) s;
  801788:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80178b:	c9                   	leave  
  80178c:	c3                   	ret    

0080178d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80178d:	55                   	push   %ebp
  80178e:	89 e5                	mov    %esp,%ebp
  801790:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801793:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80179a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017a1:	eb 03                	jmp    8017a6 <strtol+0x19>
		s++;
  8017a3:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 20                	cmp    $0x20,%al
  8017ad:	74 f4                	je     8017a3 <strtol+0x16>
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	8a 00                	mov    (%eax),%al
  8017b4:	3c 09                	cmp    $0x9,%al
  8017b6:	74 eb                	je     8017a3 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bb:	8a 00                	mov    (%eax),%al
  8017bd:	3c 2b                	cmp    $0x2b,%al
  8017bf:	75 05                	jne    8017c6 <strtol+0x39>
		s++;
  8017c1:	ff 45 08             	incl   0x8(%ebp)
  8017c4:	eb 13                	jmp    8017d9 <strtol+0x4c>
	else if (*s == '-')
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	3c 2d                	cmp    $0x2d,%al
  8017cd:	75 0a                	jne    8017d9 <strtol+0x4c>
		s++, neg = 1;
  8017cf:	ff 45 08             	incl   0x8(%ebp)
  8017d2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017dd:	74 06                	je     8017e5 <strtol+0x58>
  8017df:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017e3:	75 20                	jne    801805 <strtol+0x78>
  8017e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e8:	8a 00                	mov    (%eax),%al
  8017ea:	3c 30                	cmp    $0x30,%al
  8017ec:	75 17                	jne    801805 <strtol+0x78>
  8017ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f1:	40                   	inc    %eax
  8017f2:	8a 00                	mov    (%eax),%al
  8017f4:	3c 78                	cmp    $0x78,%al
  8017f6:	75 0d                	jne    801805 <strtol+0x78>
		s += 2, base = 16;
  8017f8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017fc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801803:	eb 28                	jmp    80182d <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801805:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801809:	75 15                	jne    801820 <strtol+0x93>
  80180b:	8b 45 08             	mov    0x8(%ebp),%eax
  80180e:	8a 00                	mov    (%eax),%al
  801810:	3c 30                	cmp    $0x30,%al
  801812:	75 0c                	jne    801820 <strtol+0x93>
		s++, base = 8;
  801814:	ff 45 08             	incl   0x8(%ebp)
  801817:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80181e:	eb 0d                	jmp    80182d <strtol+0xa0>
	else if (base == 0)
  801820:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801824:	75 07                	jne    80182d <strtol+0xa0>
		base = 10;
  801826:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80182d:	8b 45 08             	mov    0x8(%ebp),%eax
  801830:	8a 00                	mov    (%eax),%al
  801832:	3c 2f                	cmp    $0x2f,%al
  801834:	7e 19                	jle    80184f <strtol+0xc2>
  801836:	8b 45 08             	mov    0x8(%ebp),%eax
  801839:	8a 00                	mov    (%eax),%al
  80183b:	3c 39                	cmp    $0x39,%al
  80183d:	7f 10                	jg     80184f <strtol+0xc2>
			dig = *s - '0';
  80183f:	8b 45 08             	mov    0x8(%ebp),%eax
  801842:	8a 00                	mov    (%eax),%al
  801844:	0f be c0             	movsbl %al,%eax
  801847:	83 e8 30             	sub    $0x30,%eax
  80184a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80184d:	eb 42                	jmp    801891 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80184f:	8b 45 08             	mov    0x8(%ebp),%eax
  801852:	8a 00                	mov    (%eax),%al
  801854:	3c 60                	cmp    $0x60,%al
  801856:	7e 19                	jle    801871 <strtol+0xe4>
  801858:	8b 45 08             	mov    0x8(%ebp),%eax
  80185b:	8a 00                	mov    (%eax),%al
  80185d:	3c 7a                	cmp    $0x7a,%al
  80185f:	7f 10                	jg     801871 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801861:	8b 45 08             	mov    0x8(%ebp),%eax
  801864:	8a 00                	mov    (%eax),%al
  801866:	0f be c0             	movsbl %al,%eax
  801869:	83 e8 57             	sub    $0x57,%eax
  80186c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80186f:	eb 20                	jmp    801891 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801871:	8b 45 08             	mov    0x8(%ebp),%eax
  801874:	8a 00                	mov    (%eax),%al
  801876:	3c 40                	cmp    $0x40,%al
  801878:	7e 39                	jle    8018b3 <strtol+0x126>
  80187a:	8b 45 08             	mov    0x8(%ebp),%eax
  80187d:	8a 00                	mov    (%eax),%al
  80187f:	3c 5a                	cmp    $0x5a,%al
  801881:	7f 30                	jg     8018b3 <strtol+0x126>
			dig = *s - 'A' + 10;
  801883:	8b 45 08             	mov    0x8(%ebp),%eax
  801886:	8a 00                	mov    (%eax),%al
  801888:	0f be c0             	movsbl %al,%eax
  80188b:	83 e8 37             	sub    $0x37,%eax
  80188e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801891:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801894:	3b 45 10             	cmp    0x10(%ebp),%eax
  801897:	7d 19                	jge    8018b2 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801899:	ff 45 08             	incl   0x8(%ebp)
  80189c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80189f:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018a3:	89 c2                	mov    %eax,%edx
  8018a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a8:	01 d0                	add    %edx,%eax
  8018aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018ad:	e9 7b ff ff ff       	jmp    80182d <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018b2:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018b3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018b7:	74 08                	je     8018c1 <strtol+0x134>
		*endptr = (char *) s;
  8018b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018bc:	8b 55 08             	mov    0x8(%ebp),%edx
  8018bf:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018c1:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018c5:	74 07                	je     8018ce <strtol+0x141>
  8018c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ca:	f7 d8                	neg    %eax
  8018cc:	eb 03                	jmp    8018d1 <strtol+0x144>
  8018ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018d1:	c9                   	leave  
  8018d2:	c3                   	ret    

008018d3 <ltostr>:

void
ltostr(long value, char *str)
{
  8018d3:	55                   	push   %ebp
  8018d4:	89 e5                	mov    %esp,%ebp
  8018d6:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018e7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018eb:	79 13                	jns    801900 <ltostr+0x2d>
	{
		neg = 1;
  8018ed:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018fa:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018fd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801900:	8b 45 08             	mov    0x8(%ebp),%eax
  801903:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801908:	99                   	cltd   
  801909:	f7 f9                	idiv   %ecx
  80190b:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80190e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801911:	8d 50 01             	lea    0x1(%eax),%edx
  801914:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801917:	89 c2                	mov    %eax,%edx
  801919:	8b 45 0c             	mov    0xc(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801921:	83 c2 30             	add    $0x30,%edx
  801924:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801926:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801929:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80192e:	f7 e9                	imul   %ecx
  801930:	c1 fa 02             	sar    $0x2,%edx
  801933:	89 c8                	mov    %ecx,%eax
  801935:	c1 f8 1f             	sar    $0x1f,%eax
  801938:	29 c2                	sub    %eax,%edx
  80193a:	89 d0                	mov    %edx,%eax
  80193c:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80193f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801943:	75 bb                	jne    801900 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801945:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80194c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80194f:	48                   	dec    %eax
  801950:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801953:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801957:	74 3d                	je     801996 <ltostr+0xc3>
		start = 1 ;
  801959:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801960:	eb 34                	jmp    801996 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801962:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801965:	8b 45 0c             	mov    0xc(%ebp),%eax
  801968:	01 d0                	add    %edx,%eax
  80196a:	8a 00                	mov    (%eax),%al
  80196c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80196f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801972:	8b 45 0c             	mov    0xc(%ebp),%eax
  801975:	01 c2                	add    %eax,%edx
  801977:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80197a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197d:	01 c8                	add    %ecx,%eax
  80197f:	8a 00                	mov    (%eax),%al
  801981:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801983:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801986:	8b 45 0c             	mov    0xc(%ebp),%eax
  801989:	01 c2                	add    %eax,%edx
  80198b:	8a 45 eb             	mov    -0x15(%ebp),%al
  80198e:	88 02                	mov    %al,(%edx)
		start++ ;
  801990:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801993:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801996:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801999:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80199c:	7c c4                	jl     801962 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80199e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a4:	01 d0                	add    %edx,%eax
  8019a6:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019a9:	90                   	nop
  8019aa:	c9                   	leave  
  8019ab:	c3                   	ret    

008019ac <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019ac:	55                   	push   %ebp
  8019ad:	89 e5                	mov    %esp,%ebp
  8019af:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019b2:	ff 75 08             	pushl  0x8(%ebp)
  8019b5:	e8 c4 f9 ff ff       	call   80137e <strlen>
  8019ba:	83 c4 04             	add    $0x4,%esp
  8019bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019c0:	ff 75 0c             	pushl  0xc(%ebp)
  8019c3:	e8 b6 f9 ff ff       	call   80137e <strlen>
  8019c8:	83 c4 04             	add    $0x4,%esp
  8019cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019dc:	eb 17                	jmp    8019f5 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019de:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019e4:	01 c2                	add    %eax,%edx
  8019e6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019ec:	01 c8                	add    %ecx,%eax
  8019ee:	8a 00                	mov    (%eax),%al
  8019f0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019f2:	ff 45 fc             	incl   -0x4(%ebp)
  8019f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019fb:	7c e1                	jl     8019de <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019fd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a04:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a0b:	eb 1f                	jmp    801a2c <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a0d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a10:	8d 50 01             	lea    0x1(%eax),%edx
  801a13:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a16:	89 c2                	mov    %eax,%edx
  801a18:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1b:	01 c2                	add    %eax,%edx
  801a1d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a23:	01 c8                	add    %ecx,%eax
  801a25:	8a 00                	mov    (%eax),%al
  801a27:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a29:	ff 45 f8             	incl   -0x8(%ebp)
  801a2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a2f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a32:	7c d9                	jl     801a0d <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a34:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a37:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3a:	01 d0                	add    %edx,%eax
  801a3c:	c6 00 00             	movb   $0x0,(%eax)
}
  801a3f:	90                   	nop
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a45:	8b 45 14             	mov    0x14(%ebp),%eax
  801a48:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a4e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a51:	8b 00                	mov    (%eax),%eax
  801a53:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a5a:	8b 45 10             	mov    0x10(%ebp),%eax
  801a5d:	01 d0                	add    %edx,%eax
  801a5f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a65:	eb 0c                	jmp    801a73 <strsplit+0x31>
			*string++ = 0;
  801a67:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6a:	8d 50 01             	lea    0x1(%eax),%edx
  801a6d:	89 55 08             	mov    %edx,0x8(%ebp)
  801a70:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a73:	8b 45 08             	mov    0x8(%ebp),%eax
  801a76:	8a 00                	mov    (%eax),%al
  801a78:	84 c0                	test   %al,%al
  801a7a:	74 18                	je     801a94 <strsplit+0x52>
  801a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7f:	8a 00                	mov    (%eax),%al
  801a81:	0f be c0             	movsbl %al,%eax
  801a84:	50                   	push   %eax
  801a85:	ff 75 0c             	pushl  0xc(%ebp)
  801a88:	e8 83 fa ff ff       	call   801510 <strchr>
  801a8d:	83 c4 08             	add    $0x8,%esp
  801a90:	85 c0                	test   %eax,%eax
  801a92:	75 d3                	jne    801a67 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	8a 00                	mov    (%eax),%al
  801a99:	84 c0                	test   %al,%al
  801a9b:	74 5a                	je     801af7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a9d:	8b 45 14             	mov    0x14(%ebp),%eax
  801aa0:	8b 00                	mov    (%eax),%eax
  801aa2:	83 f8 0f             	cmp    $0xf,%eax
  801aa5:	75 07                	jne    801aae <strsplit+0x6c>
		{
			return 0;
  801aa7:	b8 00 00 00 00       	mov    $0x0,%eax
  801aac:	eb 66                	jmp    801b14 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801aae:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab1:	8b 00                	mov    (%eax),%eax
  801ab3:	8d 48 01             	lea    0x1(%eax),%ecx
  801ab6:	8b 55 14             	mov    0x14(%ebp),%edx
  801ab9:	89 0a                	mov    %ecx,(%edx)
  801abb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac2:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac5:	01 c2                	add    %eax,%edx
  801ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aca:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801acc:	eb 03                	jmp    801ad1 <strsplit+0x8f>
			string++;
  801ace:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad4:	8a 00                	mov    (%eax),%al
  801ad6:	84 c0                	test   %al,%al
  801ad8:	74 8b                	je     801a65 <strsplit+0x23>
  801ada:	8b 45 08             	mov    0x8(%ebp),%eax
  801add:	8a 00                	mov    (%eax),%al
  801adf:	0f be c0             	movsbl %al,%eax
  801ae2:	50                   	push   %eax
  801ae3:	ff 75 0c             	pushl  0xc(%ebp)
  801ae6:	e8 25 fa ff ff       	call   801510 <strchr>
  801aeb:	83 c4 08             	add    $0x8,%esp
  801aee:	85 c0                	test   %eax,%eax
  801af0:	74 dc                	je     801ace <strsplit+0x8c>
			string++;
	}
  801af2:	e9 6e ff ff ff       	jmp    801a65 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801af7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801af8:	8b 45 14             	mov    0x14(%ebp),%eax
  801afb:	8b 00                	mov    (%eax),%eax
  801afd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b04:	8b 45 10             	mov    0x10(%ebp),%eax
  801b07:	01 d0                	add    %edx,%eax
  801b09:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b0f:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b14:	c9                   	leave  
  801b15:	c3                   	ret    

00801b16 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b16:	55                   	push   %ebp
  801b17:	89 e5                	mov    %esp,%ebp
  801b19:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b22:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b29:	eb 4a                	jmp    801b75 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b2b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	01 c2                	add    %eax,%edx
  801b33:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b39:	01 c8                	add    %ecx,%eax
  801b3b:	8a 00                	mov    (%eax),%al
  801b3d:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b3f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b42:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b45:	01 d0                	add    %edx,%eax
  801b47:	8a 00                	mov    (%eax),%al
  801b49:	3c 40                	cmp    $0x40,%al
  801b4b:	7e 25                	jle    801b72 <str2lower+0x5c>
  801b4d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	3c 5a                	cmp    $0x5a,%al
  801b59:	7f 17                	jg     801b72 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b61:	01 d0                	add    %edx,%eax
  801b63:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b66:	8b 55 08             	mov    0x8(%ebp),%edx
  801b69:	01 ca                	add    %ecx,%edx
  801b6b:	8a 12                	mov    (%edx),%dl
  801b6d:	83 c2 20             	add    $0x20,%edx
  801b70:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b72:	ff 45 fc             	incl   -0x4(%ebp)
  801b75:	ff 75 0c             	pushl  0xc(%ebp)
  801b78:	e8 01 f8 ff ff       	call   80137e <strlen>
  801b7d:	83 c4 04             	add    $0x4,%esp
  801b80:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b83:	7f a6                	jg     801b2b <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b85:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b88:	c9                   	leave  
  801b89:	c3                   	ret    

00801b8a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b8a:	55                   	push   %ebp
  801b8b:	89 e5                	mov    %esp,%ebp
  801b8d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b90:	a1 08 40 80 00       	mov    0x804008,%eax
  801b95:	85 c0                	test   %eax,%eax
  801b97:	74 2d                	je     801bc6 <uheap_init+0x3c>
	{
		buddy_init();
  801b99:	e8 e8 0c 00 00       	call   802886 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b9e:	e8 92 0b 00 00       	call   802735 <sys_get_uheap_strategy>
  801ba3:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801ba8:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801baf:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bb2:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801bb9:	00 00 80 
		__firstTimeFlag = 0;
  801bbc:	c7 05 08 40 80 00 00 	movl   $0x0,0x804008
  801bc3:	00 00 00 
	}
}
  801bc6:	90                   	nop
  801bc7:	c9                   	leave  
  801bc8:	c3                   	ret    

00801bc9 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801bc9:	55                   	push   %ebp
  801bca:	89 e5                	mov    %esp,%ebp
  801bcc:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  801bcf:	83 ec 0c             	sub    $0xc,%esp
  801bd2:	68 00 10 00 00       	push   $0x1000
  801bd7:	e8 52 01 00 00       	call   801d2e <malloc>
  801bdc:	83 c4 10             	add    $0x10,%esp
  801bdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  801be2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801be6:	75 0a                	jne    801bf2 <create_buddy_space+0x29>
			return NULL;
  801be8:	b8 00 00 00 00       	mov    $0x0,%eax
  801bed:	e9 9f 00 00 00       	jmp    801c91 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  801bf2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bf5:	a1 20 41 80 00       	mov    0x804120,%eax
  801bfa:	29 c2                	sub    %eax,%edx
  801bfc:	89 d0                	mov    %edx,%eax
  801bfe:	c1 e8 0c             	shr    $0xc,%eax
  801c01:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  801c04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c07:	01 c0                	add    %eax,%eax
  801c09:	c7 04 85 40 41 80 00 	movl   $0x20000001,0x804140(,%eax,4)
  801c10:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  801c14:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c17:	05 00 08 00 00       	add    $0x800,%eax
  801c1c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  801c1f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c22:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  801c25:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c28:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  801c2c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c30:	75 14                	jne    801c46 <create_buddy_space+0x7d>
  801c32:	83 ec 04             	sub    $0x4,%esp
  801c35:	68 28 3b 80 00       	push   $0x803b28
  801c3a:	6a 2f                	push   $0x2f
  801c3c:	68 4b 3b 80 00       	push   $0x803b4b
  801c41:	e8 91 ed ff ff       	call   8009d7 <_panic>
  801c46:	8b 15 10 41 80 00    	mov    0x804110,%edx
  801c4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c4f:	89 50 02             	mov    %edx,0x2(%eax)
  801c52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c55:	8b 40 02             	mov    0x2(%eax),%eax
  801c58:	85 c0                	test   %eax,%eax
  801c5a:	74 0d                	je     801c69 <create_buddy_space+0xa0>
  801c5c:	a1 10 41 80 00       	mov    0x804110,%eax
  801c61:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801c64:	89 50 06             	mov    %edx,0x6(%eax)
  801c67:	eb 08                	jmp    801c71 <create_buddy_space+0xa8>
  801c69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c6c:	a3 14 41 80 00       	mov    %eax,0x804114
  801c71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c74:	a3 10 41 80 00       	mov    %eax,0x804110
  801c79:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801c7c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  801c83:	a1 1c 41 80 00       	mov    0x80411c,%eax
  801c88:	40                   	inc    %eax
  801c89:	a3 1c 41 80 00       	mov    %eax,0x80411c
		return p;
  801c8e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801c91:	c9                   	leave  
  801c92:	c3                   	ret    

00801c93 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801c93:	55                   	push   %ebp
  801c94:	89 e5                	mov    %esp,%ebp
  801c96:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  801c99:	8b 45 08             	mov    0x8(%ebp),%eax
  801c9c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  801c9f:	a1 20 41 80 00       	mov    0x804120,%eax
  801ca4:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801ca7:	72 16                	jb     801cbf <delete_buddy_space+0x2c>
  801ca9:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801cae:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  801cb1:	73 0c                	jae    801cbf <delete_buddy_space+0x2c>
  801cb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cb6:	25 ff 0f 00 00       	and    $0xfff,%eax
  801cbb:	85 c0                	test   %eax,%eax
  801cbd:	74 14                	je     801cd3 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  801cbf:	ff 75 f4             	pushl  -0xc(%ebp)
  801cc2:	68 58 3b 80 00       	push   $0x803b58
  801cc7:	6a 3e                	push   $0x3e
  801cc9:	68 4b 3b 80 00       	push   $0x803b4b
  801cce:	e8 04 ed ff ff       	call   8009d7 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  801cd3:	a1 20 41 80 00       	mov    0x804120,%eax
  801cd8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801cdb:	29 c2                	sub    %eax,%edx
  801cdd:	89 d0                	mov    %edx,%eax
  801cdf:	c1 e8 0c             	shr    $0xc,%eax
  801ce2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  801ce5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ce8:	01 c0                	add    %eax,%eax
  801cea:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801cf1:	c1 e8 1c             	shr    $0x1c,%eax
  801cf4:	83 f8 02             	cmp    $0x2,%eax
  801cf7:	74 14                	je     801d0d <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  801cf9:	ff 75 f4             	pushl  -0xc(%ebp)
  801cfc:	68 84 3b 80 00       	push   $0x803b84
  801d01:	6a 41                	push   $0x41
  801d03:	68 4b 3b 80 00       	push   $0x803b4b
  801d08:	e8 ca ec ff ff       	call   8009d7 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  801d0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d10:	01 c0                	add    %eax,%eax
  801d12:	c7 04 85 40 41 80 00 	movl   $0x10000001,0x804140(,%eax,4)
  801d19:	01 00 00 10 
		free(va);
  801d1d:	83 ec 0c             	sub    $0xc,%esp
  801d20:	ff 75 08             	pushl  0x8(%ebp)
  801d23:	e8 8e 02 00 00       	call   801fb6 <free>
  801d28:	83 c4 10             	add    $0x10,%esp
}
  801d2b:	90                   	nop
  801d2c:	c9                   	leave  
  801d2d:	c3                   	ret    

00801d2e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d2e:	55                   	push   %ebp
  801d2f:	89 e5                	mov    %esp,%ebp
  801d31:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d34:	e8 51 fe ff ff       	call   801b8a <uheap_init>
	if (size == 0) return NULL ;
  801d39:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d3d:	75 0a                	jne    801d49 <malloc+0x1b>
  801d3f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d44:	e9 6b 02 00 00       	jmp    801fb4 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  801d49:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  801d50:	77 13                	ja     801d65 <malloc+0x37>
			return alloc_block(size);
  801d52:	83 ec 0c             	sub    $0xc,%esp
  801d55:	ff 75 08             	pushl  0x8(%ebp)
  801d58:	e8 e4 0b 00 00       	call   802941 <alloc_block>
  801d5d:	83 c4 10             	add    $0x10,%esp
  801d60:	e9 4f 02 00 00       	jmp    801fb4 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  801d65:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d6c:	76 0a                	jbe    801d78 <malloc+0x4a>
			return NULL;
  801d6e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d73:	e9 3c 02 00 00       	jmp    801fb4 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  801d78:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  801d7f:	8b 55 08             	mov    0x8(%ebp),%edx
  801d82:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801d85:	01 d0                	add    %edx,%eax
  801d87:	48                   	dec    %eax
  801d88:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801d8b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d8e:	ba 00 00 00 00       	mov    $0x0,%edx
  801d93:	f7 75 d4             	divl   -0x2c(%ebp)
  801d96:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801d99:	29 d0                	sub    %edx,%eax
  801d9b:	c1 e8 0c             	shr    $0xc,%eax
  801d9e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  801da1:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  801da8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801dab:	01 c0                	add    %eax,%eax
  801dad:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  801db0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801db3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dba:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dbd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  801dc4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801dcb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801dd2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801dd9:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801de0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  801de7:	eb 64                	jmp    801e4d <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  801de9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dec:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801df1:	01 c0                	add    %eax,%eax
  801df3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801dfa:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  801dff:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  801e02:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e05:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801e08:	75 0e                	jne    801e18 <malloc+0xea>
			{
				exLink = cur;
  801e0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0d:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  801e10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e13:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  801e16:	eb 3b                	jmp    801e53 <malloc+0x125>
			}
			if (len > wLen)
  801e18:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e1b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801e1e:	76 12                	jbe    801e32 <malloc+0x104>
			{
				wLen = len;
  801e20:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801e23:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  801e26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e29:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  801e2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e2f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  801e32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  801e38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e40:	01 c0                	add    %eax,%eax
  801e42:	40                   	inc    %eax
  801e43:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e4a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  801e4d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e51:	75 96                	jne    801de9 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  801e53:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801e57:	74 4f                	je     801ea8 <malloc+0x17a>
		{
			idx = exLink - 1;
  801e59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e5c:	48                   	dec    %eax
  801e5d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  801e60:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  801e64:	75 1c                	jne    801e82 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  801e66:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e69:	01 c0                	add    %eax,%eax
  801e6b:	40                   	inc    %eax
  801e6c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801e73:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801e76:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801e7d:	e9 e2 00 00 00       	jmp    801f64 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  801e82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e85:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801e8a:	01 c0                	add    %eax,%eax
  801e8c:	8d 50 01             	lea    0x1(%eax),%edx
  801e8f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e92:	01 c0                	add    %eax,%eax
  801e94:	40                   	inc    %eax
  801e95:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e9c:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
  801ea3:	e9 bc 00 00 00       	jmp    801f64 <malloc+0x236>
		}
		else if (wLen > need)
  801ea8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801eab:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  801eae:	76 77                	jbe    801f27 <malloc+0x1f9>
		{
			idx = wLink - 1;
  801eb0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801eb3:	48                   	dec    %eax
  801eb4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  801eb7:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801eba:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801ebd:	01 d0                	add    %edx,%eax
  801ebf:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  801ec2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ec5:	01 c0                	add    %eax,%eax
  801ec7:	89 c2                	mov    %eax,%edx
  801ec9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ecc:	2b 45 cc             	sub    -0x34(%ebp),%eax
  801ecf:	0d 00 00 00 30       	or     $0x30000000,%eax
  801ed4:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  801edb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801ede:	01 c0                	add    %eax,%eax
  801ee0:	8d 50 01             	lea    0x1(%eax),%edx
  801ee3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ee6:	01 c0                	add    %eax,%eax
  801ee8:	40                   	inc    %eax
  801ee9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801ef0:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			if (wPrv == 0)
  801ef7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801efb:	75 12                	jne    801f0f <malloc+0x1e1>
				__uhm[head] = r + 1;
  801efd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801f00:	8d 50 01             	lea    0x1(%eax),%edx
  801f03:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801f06:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f0d:	eb 55                	jmp    801f64 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  801f0f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801f12:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  801f17:	01 c0                	add    %eax,%eax
  801f19:	40                   	inc    %eax
  801f1a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  801f1d:	42                   	inc    %edx
  801f1e:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  801f25:	eb 3d                	jmp    801f64 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  801f27:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801f2d:	a1 20 41 80 00       	mov    0x804120,%eax
  801f32:	29 c2                	sub    %eax,%edx
  801f34:	89 d0                	mov    %edx,%eax
  801f36:	c1 e8 0c             	shr    $0xc,%eax
  801f39:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  801f3c:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801f3f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f42:	01 d0                	add    %edx,%eax
  801f44:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801f47:	76 07                	jbe    801f50 <malloc+0x222>
				return NULL;
  801f49:	b8 00 00 00 00       	mov    $0x0,%eax
  801f4e:	eb 64                	jmp    801fb4 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  801f50:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f53:	c1 e0 0c             	shl    $0xc,%eax
  801f56:	89 c2                	mov    %eax,%edx
  801f58:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f5d:	01 d0                	add    %edx,%eax
  801f5f:	a3 4c 40 80 00       	mov    %eax,0x80404c
		}

		__uhm[2 * idx] = need | (1u << 28);
  801f64:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f67:	01 c0                	add    %eax,%eax
  801f69:	8b 55 cc             	mov    -0x34(%ebp),%edx
  801f6c:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  801f72:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  801f79:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f7c:	01 c0                	add    %eax,%eax
  801f7e:	40                   	inc    %eax
  801f7f:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  801f86:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  801f8a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f8d:	c1 e0 0c             	shl    $0xc,%eax
  801f90:	89 c2                	mov    %eax,%edx
  801f92:	a1 20 41 80 00       	mov    0x804120,%eax
  801f97:	01 d0                	add    %edx,%eax
  801f99:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  801f9c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f9f:	c1 e0 0c             	shl    $0xc,%eax
  801fa2:	83 ec 08             	sub    $0x8,%esp
  801fa5:	50                   	push   %eax
  801fa6:	ff 75 b8             	pushl  -0x48(%ebp)
  801fa9:	e8 bc 08 00 00       	call   80286a <sys_allocate_user_mem>
  801fae:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  801fb1:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  801fb4:	c9                   	leave  
  801fb5:	c3                   	ret    

00801fb6 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fb6:	55                   	push   %ebp
  801fb7:	89 e5                	mov    %esp,%ebp
  801fb9:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  801fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  801fc2:	a1 20 41 80 00       	mov    0x804120,%eax
  801fc7:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801fca:	72 0a                	jb     801fd6 <free+0x20>
  801fcc:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801fd1:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  801fd4:	72 17                	jb     801fed <free+0x37>
			panic("free(): invalid virtual address %x", va);
  801fd6:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fd9:	68 b8 3b 80 00       	push   $0x803bb8
  801fde:	68 a8 00 00 00       	push   $0xa8
  801fe3:	68 4b 3b 80 00       	push   $0x803b4b
  801fe8:	e8 ea e9 ff ff       	call   8009d7 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  801fed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801ff0:	89 45 d0             	mov    %eax,-0x30(%ebp)
  801ff3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801ff6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801ffb:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  801ffe:	a1 20 41 80 00       	mov    0x804120,%eax
  802003:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802006:	29 c2                	sub    %eax,%edx
  802008:	89 d0                	mov    %edx,%eax
  80200a:	c1 e8 0c             	shr    $0xc,%eax
  80200d:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  802010:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802013:	01 c0                	add    %eax,%eax
  802015:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80201c:	c1 e8 1c             	shr    $0x1c,%eax
  80201f:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  802022:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  802026:	75 1b                	jne    802043 <free+0x8d>
  802028:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80202b:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80202e:	74 13                	je     802043 <free+0x8d>
		{
			free_block(virtual_address);
  802030:	83 ec 0c             	sub    $0xc,%esp
  802033:	ff 75 08             	pushl  0x8(%ebp)
  802036:	e8 d5 0b 00 00       	call   802c10 <free_block>
  80203b:	83 c4 10             	add    $0x10,%esp
			return;
  80203e:	e9 58 02 00 00       	jmp    80229b <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  802043:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  802047:	75 08                	jne    802051 <free+0x9b>
  802049:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80204c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80204f:	74 17                	je     802068 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  802051:	ff 75 d4             	pushl  -0x2c(%ebp)
  802054:	68 b8 3b 80 00       	push   $0x803bb8
  802059:	68 b4 00 00 00       	push   $0xb4
  80205e:	68 4b 3b 80 00       	push   $0x803b4b
  802063:	e8 6f e9 ff ff       	call   8009d7 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  802068:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80206b:	01 c0                	add    %eax,%eax
  80206d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802074:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802079:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80207c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80207f:	c1 e0 0c             	shl    $0xc,%eax
  802082:	83 ec 08             	sub    $0x8,%esp
  802085:	50                   	push   %eax
  802086:	ff 75 d4             	pushl  -0x2c(%ebp)
  802089:	e8 c0 07 00 00       	call   80284e <sys_free_user_mem>
  80208e:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802091:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  802098:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80209b:	01 c0                	add    %eax,%eax
  80209d:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8020a0:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  8020a6:	a1 20 41 80 00       	mov    0x804120,%eax
  8020ab:	29 c2                	sub    %eax,%edx
  8020ad:	89 d0                	mov    %edx,%eax
  8020af:	c1 e8 0c             	shr    $0xc,%eax
  8020b2:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8020b5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8020bc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8020c3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8020c6:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020cd:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8020d0:	eb 21                	jmp    8020f3 <free+0x13d>
		{
			pp = prv;
  8020d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8020d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020db:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8020de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020e1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8020e6:	01 c0                	add    %eax,%eax
  8020e8:	40                   	inc    %eax
  8020e9:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020f0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8020f3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020f7:	74 09                	je     802102 <free+0x14c>
  8020f9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020fc:	48                   	dec    %eax
  8020fd:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  802100:	72 d0                	jb     8020d2 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  802102:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802105:	01 c0                	add    %eax,%eax
  802107:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80210e:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  802112:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802115:	01 c0                	add    %eax,%eax
  802117:	40                   	inc    %eax
  802118:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80211f:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  802123:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802126:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802129:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80212c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80212f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802132:	89 45 e0             	mov    %eax,-0x20(%ebp)
  802135:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802138:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  80213b:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80213f:	74 6b                	je     8021ac <free+0x1f6>
  802141:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802144:	8d 48 ff             	lea    -0x1(%eax),%ecx
  802147:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80214a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80214d:	01 d0                	add    %edx,%eax
  80214f:	39 c1                	cmp    %eax,%ecx
  802151:	75 59                	jne    8021ac <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802153:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802156:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80215b:	01 c0                	add    %eax,%eax
  80215d:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802164:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802169:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  80216c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80216f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802174:	01 c0                	add    %eax,%eax
  802176:	40                   	inc    %eax
  802177:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80217e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  802181:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802184:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802189:	01 c0                	add    %eax,%eax
  80218b:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802192:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  802196:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802199:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80219e:	01 c0                	add    %eax,%eax
  8021a0:	40                   	inc    %eax
  8021a1:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021a8:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8021ac:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8021b0:	74 44                	je     8021f6 <free+0x240>
  8021b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021b5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8021ba:	01 c0                	add    %eax,%eax
  8021bc:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021c3:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021c8:	89 c2                	mov    %eax,%edx
  8021ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021cd:	01 d0                	add    %edx,%eax
  8021cf:	48                   	dec    %eax
  8021d0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8021d3:	75 21                	jne    8021f6 <free+0x240>
		{
			start = prv - 1;
  8021d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021d8:	48                   	dec    %eax
  8021d9:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8021dc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8021df:	01 c0                	add    %eax,%eax
  8021e1:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8021e8:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8021ed:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8021f0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021f3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8021f6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8021f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021fc:	01 d0                	add    %edx,%eax
  8021fe:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  802201:	75 3e                	jne    802241 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  802203:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802206:	01 c0                	add    %eax,%eax
  802208:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  80220f:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  802213:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802216:	01 c0                	add    %eax,%eax
  802218:	40                   	inc    %eax
  802219:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802220:	00 00 00 00 
			link = 0;
  802224:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  80222b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80222e:	c1 e0 0c             	shl    $0xc,%eax
  802231:	89 c2                	mov    %eax,%edx
  802233:	a1 20 41 80 00       	mov    0x804120,%eax
  802238:	01 d0                	add    %edx,%eax
  80223a:	a3 4c 40 80 00       	mov    %eax,0x80404c
  80223f:	eb 2e                	jmp    80226f <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  802241:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802244:	01 c0                	add    %eax,%eax
  802246:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802249:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  80224f:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  802256:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802259:	01 c0                	add    %eax,%eax
  80225b:	8d 50 01             	lea    0x1(%eax),%edx
  80225e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802261:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
			link = start + 1;
  802268:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80226b:	40                   	inc    %eax
  80226c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  80226f:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802273:	75 0f                	jne    802284 <free+0x2ce>
			__uhm[head] = link;
  802275:	8b 45 b8             	mov    -0x48(%ebp),%eax
  802278:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80227b:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
  802282:	eb 17                	jmp    80229b <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  802284:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802287:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80228c:	01 c0                	add    %eax,%eax
  80228e:	8d 50 01             	lea    0x1(%eax),%edx
  802291:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802294:	89 04 95 40 41 80 00 	mov    %eax,0x804140(,%edx,4)
}
  80229b:	c9                   	leave  
  80229c:	c3                   	ret    

0080229d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80229d:	55                   	push   %ebp
  80229e:	89 e5                	mov    %esp,%ebp
  8022a0:	83 ec 18             	sub    $0x18,%esp
  8022a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8022a6:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022a9:	e8 dc f8 ff ff       	call   801b8a <uheap_init>
	if (size == 0) return NULL ;
  8022ae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022b2:	75 07                	jne    8022bb <smalloc+0x1e>
  8022b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022b9:	eb 17                	jmp    8022d2 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8022bb:	83 ec 04             	sub    $0x4,%esp
  8022be:	68 dc 3b 80 00       	push   $0x803bdc
  8022c3:	68 fa 00 00 00       	push   $0xfa
  8022c8:	68 4b 3b 80 00       	push   $0x803b4b
  8022cd:	e8 05 e7 ff ff       	call   8009d7 <_panic>
}
  8022d2:	c9                   	leave  
  8022d3:	c3                   	ret    

008022d4 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
  8022d7:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022da:	e8 ab f8 ff ff       	call   801b8a <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8022df:	83 ec 04             	sub    $0x4,%esp
  8022e2:	68 04 3c 80 00       	push   $0x803c04
  8022e7:	68 0a 01 00 00       	push   $0x10a
  8022ec:	68 4b 3b 80 00       	push   $0x803b4b
  8022f1:	e8 e1 e6 ff ff       	call   8009d7 <_panic>

008022f6 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8022f6:	55                   	push   %ebp
  8022f7:	89 e5                	mov    %esp,%ebp
  8022f9:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8022fc:	83 ec 04             	sub    $0x4,%esp
  8022ff:	68 28 3c 80 00       	push   $0x803c28
  802304:	68 19 01 00 00       	push   $0x119
  802309:	68 4b 3b 80 00       	push   $0x803b4b
  80230e:	e8 c4 e6 ff ff       	call   8009d7 <_panic>

00802313 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802313:	55                   	push   %ebp
  802314:	89 e5                	mov    %esp,%ebp
  802316:	57                   	push   %edi
  802317:	56                   	push   %esi
  802318:	53                   	push   %ebx
  802319:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80231c:	8b 45 08             	mov    0x8(%ebp),%eax
  80231f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802322:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802325:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802328:	8b 7d 18             	mov    0x18(%ebp),%edi
  80232b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80232e:	cd 30                	int    $0x30
  802330:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802333:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802336:	83 c4 10             	add    $0x10,%esp
  802339:	5b                   	pop    %ebx
  80233a:	5e                   	pop    %esi
  80233b:	5f                   	pop    %edi
  80233c:	5d                   	pop    %ebp
  80233d:	c3                   	ret    

0080233e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80233e:	55                   	push   %ebp
  80233f:	89 e5                	mov    %esp,%ebp
  802341:	83 ec 04             	sub    $0x4,%esp
  802344:	8b 45 10             	mov    0x10(%ebp),%eax
  802347:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80234a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80234d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802351:	8b 45 08             	mov    0x8(%ebp),%eax
  802354:	6a 00                	push   $0x0
  802356:	51                   	push   %ecx
  802357:	52                   	push   %edx
  802358:	ff 75 0c             	pushl  0xc(%ebp)
  80235b:	50                   	push   %eax
  80235c:	6a 00                	push   $0x0
  80235e:	e8 b0 ff ff ff       	call   802313 <syscall>
  802363:	83 c4 18             	add    $0x18,%esp
}
  802366:	90                   	nop
  802367:	c9                   	leave  
  802368:	c3                   	ret    

00802369 <sys_cgetc>:

int
sys_cgetc(void)
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80236c:	6a 00                	push   $0x0
  80236e:	6a 00                	push   $0x0
  802370:	6a 00                	push   $0x0
  802372:	6a 00                	push   $0x0
  802374:	6a 00                	push   $0x0
  802376:	6a 02                	push   $0x2
  802378:	e8 96 ff ff ff       	call   802313 <syscall>
  80237d:	83 c4 18             	add    $0x18,%esp
}
  802380:	c9                   	leave  
  802381:	c3                   	ret    

00802382 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802382:	55                   	push   %ebp
  802383:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802385:	6a 00                	push   $0x0
  802387:	6a 00                	push   $0x0
  802389:	6a 00                	push   $0x0
  80238b:	6a 00                	push   $0x0
  80238d:	6a 00                	push   $0x0
  80238f:	6a 03                	push   $0x3
  802391:	e8 7d ff ff ff       	call   802313 <syscall>
  802396:	83 c4 18             	add    $0x18,%esp
}
  802399:	90                   	nop
  80239a:	c9                   	leave  
  80239b:	c3                   	ret    

0080239c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80239c:	55                   	push   %ebp
  80239d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80239f:	6a 00                	push   $0x0
  8023a1:	6a 00                	push   $0x0
  8023a3:	6a 00                	push   $0x0
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 04                	push   $0x4
  8023ab:	e8 63 ff ff ff       	call   802313 <syscall>
  8023b0:	83 c4 18             	add    $0x18,%esp
}
  8023b3:	90                   	nop
  8023b4:	c9                   	leave  
  8023b5:	c3                   	ret    

008023b6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023b6:	55                   	push   %ebp
  8023b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023bf:	6a 00                	push   $0x0
  8023c1:	6a 00                	push   $0x0
  8023c3:	6a 00                	push   $0x0
  8023c5:	52                   	push   %edx
  8023c6:	50                   	push   %eax
  8023c7:	6a 08                	push   $0x8
  8023c9:	e8 45 ff ff ff       	call   802313 <syscall>
  8023ce:	83 c4 18             	add    $0x18,%esp
}
  8023d1:	c9                   	leave  
  8023d2:	c3                   	ret    

008023d3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023d3:	55                   	push   %ebp
  8023d4:	89 e5                	mov    %esp,%ebp
  8023d6:	56                   	push   %esi
  8023d7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023d8:	8b 75 18             	mov    0x18(%ebp),%esi
  8023db:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023de:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e7:	56                   	push   %esi
  8023e8:	53                   	push   %ebx
  8023e9:	51                   	push   %ecx
  8023ea:	52                   	push   %edx
  8023eb:	50                   	push   %eax
  8023ec:	6a 09                	push   $0x9
  8023ee:	e8 20 ff ff ff       	call   802313 <syscall>
  8023f3:	83 c4 18             	add    $0x18,%esp
}
  8023f6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023f9:	5b                   	pop    %ebx
  8023fa:	5e                   	pop    %esi
  8023fb:	5d                   	pop    %ebp
  8023fc:	c3                   	ret    

008023fd <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8023fd:	55                   	push   %ebp
  8023fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802400:	6a 00                	push   $0x0
  802402:	6a 00                	push   $0x0
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	ff 75 08             	pushl  0x8(%ebp)
  80240b:	6a 0a                	push   $0xa
  80240d:	e8 01 ff ff ff       	call   802313 <syscall>
  802412:	83 c4 18             	add    $0x18,%esp
}
  802415:	c9                   	leave  
  802416:	c3                   	ret    

00802417 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802417:	55                   	push   %ebp
  802418:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80241a:	6a 00                	push   $0x0
  80241c:	6a 00                	push   $0x0
  80241e:	6a 00                	push   $0x0
  802420:	ff 75 0c             	pushl  0xc(%ebp)
  802423:	ff 75 08             	pushl  0x8(%ebp)
  802426:	6a 0b                	push   $0xb
  802428:	e8 e6 fe ff ff       	call   802313 <syscall>
  80242d:	83 c4 18             	add    $0x18,%esp
}
  802430:	c9                   	leave  
  802431:	c3                   	ret    

00802432 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802432:	55                   	push   %ebp
  802433:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802435:	6a 00                	push   $0x0
  802437:	6a 00                	push   $0x0
  802439:	6a 00                	push   $0x0
  80243b:	6a 00                	push   $0x0
  80243d:	6a 00                	push   $0x0
  80243f:	6a 0c                	push   $0xc
  802441:	e8 cd fe ff ff       	call   802313 <syscall>
  802446:	83 c4 18             	add    $0x18,%esp
}
  802449:	c9                   	leave  
  80244a:	c3                   	ret    

0080244b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80244b:	55                   	push   %ebp
  80244c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80244e:	6a 00                	push   $0x0
  802450:	6a 00                	push   $0x0
  802452:	6a 00                	push   $0x0
  802454:	6a 00                	push   $0x0
  802456:	6a 00                	push   $0x0
  802458:	6a 0d                	push   $0xd
  80245a:	e8 b4 fe ff ff       	call   802313 <syscall>
  80245f:	83 c4 18             	add    $0x18,%esp
}
  802462:	c9                   	leave  
  802463:	c3                   	ret    

00802464 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802464:	55                   	push   %ebp
  802465:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802467:	6a 00                	push   $0x0
  802469:	6a 00                	push   $0x0
  80246b:	6a 00                	push   $0x0
  80246d:	6a 00                	push   $0x0
  80246f:	6a 00                	push   $0x0
  802471:	6a 0e                	push   $0xe
  802473:	e8 9b fe ff ff       	call   802313 <syscall>
  802478:	83 c4 18             	add    $0x18,%esp
}
  80247b:	c9                   	leave  
  80247c:	c3                   	ret    

0080247d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80247d:	55                   	push   %ebp
  80247e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	6a 00                	push   $0x0
  802488:	6a 00                	push   $0x0
  80248a:	6a 0f                	push   $0xf
  80248c:	e8 82 fe ff ff       	call   802313 <syscall>
  802491:	83 c4 18             	add    $0x18,%esp
}
  802494:	c9                   	leave  
  802495:	c3                   	ret    

00802496 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802496:	55                   	push   %ebp
  802497:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	6a 00                	push   $0x0
  8024a1:	ff 75 08             	pushl  0x8(%ebp)
  8024a4:	6a 10                	push   $0x10
  8024a6:	e8 68 fe ff ff       	call   802313 <syscall>
  8024ab:	83 c4 18             	add    $0x18,%esp
}
  8024ae:	c9                   	leave  
  8024af:	c3                   	ret    

008024b0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024b0:	55                   	push   %ebp
  8024b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 11                	push   $0x11
  8024bf:	e8 4f fe ff ff       	call   802313 <syscall>
  8024c4:	83 c4 18             	add    $0x18,%esp
}
  8024c7:	90                   	nop
  8024c8:	c9                   	leave  
  8024c9:	c3                   	ret    

008024ca <sys_cputc>:

void
sys_cputc(const char c)
{
  8024ca:	55                   	push   %ebp
  8024cb:	89 e5                	mov    %esp,%ebp
  8024cd:	83 ec 04             	sub    $0x4,%esp
  8024d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024d6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	50                   	push   %eax
  8024e3:	6a 01                	push   $0x1
  8024e5:	e8 29 fe ff ff       	call   802313 <syscall>
  8024ea:	83 c4 18             	add    $0x18,%esp
}
  8024ed:	90                   	nop
  8024ee:	c9                   	leave  
  8024ef:	c3                   	ret    

008024f0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8024f0:	55                   	push   %ebp
  8024f1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8024f3:	6a 00                	push   $0x0
  8024f5:	6a 00                	push   $0x0
  8024f7:	6a 00                	push   $0x0
  8024f9:	6a 00                	push   $0x0
  8024fb:	6a 00                	push   $0x0
  8024fd:	6a 14                	push   $0x14
  8024ff:	e8 0f fe ff ff       	call   802313 <syscall>
  802504:	83 c4 18             	add    $0x18,%esp
}
  802507:	90                   	nop
  802508:	c9                   	leave  
  802509:	c3                   	ret    

0080250a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80250a:	55                   	push   %ebp
  80250b:	89 e5                	mov    %esp,%ebp
  80250d:	83 ec 04             	sub    $0x4,%esp
  802510:	8b 45 10             	mov    0x10(%ebp),%eax
  802513:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802516:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802519:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80251d:	8b 45 08             	mov    0x8(%ebp),%eax
  802520:	6a 00                	push   $0x0
  802522:	51                   	push   %ecx
  802523:	52                   	push   %edx
  802524:	ff 75 0c             	pushl  0xc(%ebp)
  802527:	50                   	push   %eax
  802528:	6a 15                	push   $0x15
  80252a:	e8 e4 fd ff ff       	call   802313 <syscall>
  80252f:	83 c4 18             	add    $0x18,%esp
}
  802532:	c9                   	leave  
  802533:	c3                   	ret    

00802534 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802534:	55                   	push   %ebp
  802535:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802537:	8b 55 10             	mov    0x10(%ebp),%edx
  80253a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	52                   	push   %edx
  802542:	50                   	push   %eax
  802543:	ff 75 08             	pushl  0x8(%ebp)
  802546:	6a 16                	push   $0x16
  802548:	e8 c6 fd ff ff       	call   802313 <syscall>
  80254d:	83 c4 18             	add    $0x18,%esp
}
  802550:	c9                   	leave  
  802551:	c3                   	ret    

00802552 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802552:	55                   	push   %ebp
  802553:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802555:	8b 55 0c             	mov    0xc(%ebp),%edx
  802558:	8b 45 08             	mov    0x8(%ebp),%eax
  80255b:	6a 00                	push   $0x0
  80255d:	6a 00                	push   $0x0
  80255f:	6a 00                	push   $0x0
  802561:	52                   	push   %edx
  802562:	50                   	push   %eax
  802563:	6a 17                	push   $0x17
  802565:	e8 a9 fd ff ff       	call   802313 <syscall>
  80256a:	83 c4 18             	add    $0x18,%esp
}
  80256d:	c9                   	leave  
  80256e:	c3                   	ret    

0080256f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80256f:	55                   	push   %ebp
  802570:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802572:	8b 55 0c             	mov    0xc(%ebp),%edx
  802575:	8b 45 08             	mov    0x8(%ebp),%eax
  802578:	6a 00                	push   $0x0
  80257a:	6a 00                	push   $0x0
  80257c:	6a 00                	push   $0x0
  80257e:	52                   	push   %edx
  80257f:	50                   	push   %eax
  802580:	6a 18                	push   $0x18
  802582:	e8 8c fd ff ff       	call   802313 <syscall>
  802587:	83 c4 18             	add    $0x18,%esp
}
  80258a:	c9                   	leave  
  80258b:	c3                   	ret    

0080258c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80258c:	55                   	push   %ebp
  80258d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80258f:	8b 45 08             	mov    0x8(%ebp),%eax
  802592:	6a 00                	push   $0x0
  802594:	ff 75 14             	pushl  0x14(%ebp)
  802597:	ff 75 10             	pushl  0x10(%ebp)
  80259a:	ff 75 0c             	pushl  0xc(%ebp)
  80259d:	50                   	push   %eax
  80259e:	6a 19                	push   $0x19
  8025a0:	e8 6e fd ff ff       	call   802313 <syscall>
  8025a5:	83 c4 18             	add    $0x18,%esp
}
  8025a8:	c9                   	leave  
  8025a9:	c3                   	ret    

008025aa <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025aa:	55                   	push   %ebp
  8025ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	6a 00                	push   $0x0
  8025b6:	6a 00                	push   $0x0
  8025b8:	50                   	push   %eax
  8025b9:	6a 1a                	push   $0x1a
  8025bb:	e8 53 fd ff ff       	call   802313 <syscall>
  8025c0:	83 c4 18             	add    $0x18,%esp
}
  8025c3:	90                   	nop
  8025c4:	c9                   	leave  
  8025c5:	c3                   	ret    

008025c6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025c6:	55                   	push   %ebp
  8025c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 00                	push   $0x0
  8025d0:	6a 00                	push   $0x0
  8025d2:	6a 00                	push   $0x0
  8025d4:	50                   	push   %eax
  8025d5:	6a 1b                	push   $0x1b
  8025d7:	e8 37 fd ff ff       	call   802313 <syscall>
  8025dc:	83 c4 18             	add    $0x18,%esp
}
  8025df:	c9                   	leave  
  8025e0:	c3                   	ret    

008025e1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025e1:	55                   	push   %ebp
  8025e2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025e4:	6a 00                	push   $0x0
  8025e6:	6a 00                	push   $0x0
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 05                	push   $0x5
  8025f0:	e8 1e fd ff ff       	call   802313 <syscall>
  8025f5:	83 c4 18             	add    $0x18,%esp
}
  8025f8:	c9                   	leave  
  8025f9:	c3                   	ret    

008025fa <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8025fa:	55                   	push   %ebp
  8025fb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 00                	push   $0x0
  802601:	6a 00                	push   $0x0
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 06                	push   $0x6
  802609:	e8 05 fd ff ff       	call   802313 <syscall>
  80260e:	83 c4 18             	add    $0x18,%esp
}
  802611:	c9                   	leave  
  802612:	c3                   	ret    

00802613 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802613:	55                   	push   %ebp
  802614:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802616:	6a 00                	push   $0x0
  802618:	6a 00                	push   $0x0
  80261a:	6a 00                	push   $0x0
  80261c:	6a 00                	push   $0x0
  80261e:	6a 00                	push   $0x0
  802620:	6a 07                	push   $0x7
  802622:	e8 ec fc ff ff       	call   802313 <syscall>
  802627:	83 c4 18             	add    $0x18,%esp
}
  80262a:	c9                   	leave  
  80262b:	c3                   	ret    

0080262c <sys_exit_env>:


void sys_exit_env(void)
{
  80262c:	55                   	push   %ebp
  80262d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 1c                	push   $0x1c
  80263b:	e8 d3 fc ff ff       	call   802313 <syscall>
  802640:	83 c4 18             	add    $0x18,%esp
}
  802643:	90                   	nop
  802644:	c9                   	leave  
  802645:	c3                   	ret    

00802646 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802646:	55                   	push   %ebp
  802647:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	ff 75 10             	pushl  0x10(%ebp)
  802650:	ff 75 0c             	pushl  0xc(%ebp)
  802653:	ff 75 08             	pushl  0x8(%ebp)
  802656:	6a 13                	push   $0x13
  802658:	e8 b6 fc ff ff       	call   802313 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
	return ;
  802660:	90                   	nop
}
  802661:	c9                   	leave  
  802662:	c3                   	ret    

00802663 <sys_rcr2>:
uint32 sys_rcr2()
{
  802663:	55                   	push   %ebp
  802664:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 1e                	push   $0x1e
  802672:	e8 9c fc ff ff       	call   802313 <syscall>
  802677:	83 c4 18             	add    $0x18,%esp
}
  80267a:	c9                   	leave  
  80267b:	c3                   	ret    

0080267c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
  80267f:	83 ec 04             	sub    $0x4,%esp
  802682:	8b 45 08             	mov    0x8(%ebp),%eax
  802685:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802688:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	6a 00                	push   $0x0
  802692:	6a 00                	push   $0x0
  802694:	50                   	push   %eax
  802695:	6a 1f                	push   $0x1f
  802697:	e8 77 fc ff ff       	call   802313 <syscall>
  80269c:	83 c4 18             	add    $0x18,%esp
	return ;
  80269f:	90                   	nop
}
  8026a0:	c9                   	leave  
  8026a1:	c3                   	ret    

008026a2 <rsttst>:
void rsttst()
{
  8026a2:	55                   	push   %ebp
  8026a3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 21                	push   $0x21
  8026b1:	e8 5d fc ff ff       	call   802313 <syscall>
  8026b6:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b9:	90                   	nop
}
  8026ba:	c9                   	leave  
  8026bb:	c3                   	ret    

008026bc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026bc:	55                   	push   %ebp
  8026bd:	89 e5                	mov    %esp,%ebp
  8026bf:	83 ec 04             	sub    $0x4,%esp
  8026c2:	8b 45 14             	mov    0x14(%ebp),%eax
  8026c5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026c8:	8b 55 18             	mov    0x18(%ebp),%edx
  8026cb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026cf:	52                   	push   %edx
  8026d0:	50                   	push   %eax
  8026d1:	ff 75 10             	pushl  0x10(%ebp)
  8026d4:	ff 75 0c             	pushl  0xc(%ebp)
  8026d7:	ff 75 08             	pushl  0x8(%ebp)
  8026da:	6a 20                	push   $0x20
  8026dc:	e8 32 fc ff ff       	call   802313 <syscall>
  8026e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026e4:	90                   	nop
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <chktst>:
void chktst(uint32 n)
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	ff 75 08             	pushl  0x8(%ebp)
  8026f5:	6a 22                	push   $0x22
  8026f7:	e8 17 fc ff ff       	call   802313 <syscall>
  8026fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ff:	90                   	nop
}
  802700:	c9                   	leave  
  802701:	c3                   	ret    

00802702 <inctst>:

void inctst()
{
  802702:	55                   	push   %ebp
  802703:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 23                	push   $0x23
  802711:	e8 fd fb ff ff       	call   802313 <syscall>
  802716:	83 c4 18             	add    $0x18,%esp
	return ;
  802719:	90                   	nop
}
  80271a:	c9                   	leave  
  80271b:	c3                   	ret    

0080271c <gettst>:
uint32 gettst()
{
  80271c:	55                   	push   %ebp
  80271d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80271f:	6a 00                	push   $0x0
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	6a 24                	push   $0x24
  80272b:	e8 e3 fb ff ff       	call   802313 <syscall>
  802730:	83 c4 18             	add    $0x18,%esp
}
  802733:	c9                   	leave  
  802734:	c3                   	ret    

00802735 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802735:	55                   	push   %ebp
  802736:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	6a 25                	push   $0x25
  802744:	e8 ca fb ff ff       	call   802313 <syscall>
  802749:	83 c4 18             	add    $0x18,%esp
  80274c:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802751:	a1 48 40 80 00       	mov    0x804048,%eax
}
  802756:	c9                   	leave  
  802757:	c3                   	ret    

00802758 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802758:	55                   	push   %ebp
  802759:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80275b:	8b 45 08             	mov    0x8(%ebp),%eax
  80275e:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	ff 75 08             	pushl  0x8(%ebp)
  80276e:	6a 26                	push   $0x26
  802770:	e8 9e fb ff ff       	call   802313 <syscall>
  802775:	83 c4 18             	add    $0x18,%esp
	return ;
  802778:	90                   	nop
}
  802779:	c9                   	leave  
  80277a:	c3                   	ret    

0080277b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80277b:	55                   	push   %ebp
  80277c:	89 e5                	mov    %esp,%ebp
  80277e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80277f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802782:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802785:	8b 55 0c             	mov    0xc(%ebp),%edx
  802788:	8b 45 08             	mov    0x8(%ebp),%eax
  80278b:	6a 00                	push   $0x0
  80278d:	53                   	push   %ebx
  80278e:	51                   	push   %ecx
  80278f:	52                   	push   %edx
  802790:	50                   	push   %eax
  802791:	6a 27                	push   $0x27
  802793:	e8 7b fb ff ff       	call   802313 <syscall>
  802798:	83 c4 18             	add    $0x18,%esp
}
  80279b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80279e:	c9                   	leave  
  80279f:	c3                   	ret    

008027a0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027a0:	55                   	push   %ebp
  8027a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a9:	6a 00                	push   $0x0
  8027ab:	6a 00                	push   $0x0
  8027ad:	6a 00                	push   $0x0
  8027af:	52                   	push   %edx
  8027b0:	50                   	push   %eax
  8027b1:	6a 28                	push   $0x28
  8027b3:	e8 5b fb ff ff       	call   802313 <syscall>
  8027b8:	83 c4 18             	add    $0x18,%esp
}
  8027bb:	c9                   	leave  
  8027bc:	c3                   	ret    

008027bd <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027bd:	55                   	push   %ebp
  8027be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027c0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	6a 00                	push   $0x0
  8027cb:	51                   	push   %ecx
  8027cc:	ff 75 10             	pushl  0x10(%ebp)
  8027cf:	52                   	push   %edx
  8027d0:	50                   	push   %eax
  8027d1:	6a 29                	push   $0x29
  8027d3:	e8 3b fb ff ff       	call   802313 <syscall>
  8027d8:	83 c4 18             	add    $0x18,%esp
}
  8027db:	c9                   	leave  
  8027dc:	c3                   	ret    

008027dd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8027dd:	55                   	push   %ebp
  8027de:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	ff 75 10             	pushl  0x10(%ebp)
  8027e7:	ff 75 0c             	pushl  0xc(%ebp)
  8027ea:	ff 75 08             	pushl  0x8(%ebp)
  8027ed:	6a 12                	push   $0x12
  8027ef:	e8 1f fb ff ff       	call   802313 <syscall>
  8027f4:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f7:	90                   	nop
}
  8027f8:	c9                   	leave  
  8027f9:	c3                   	ret    

008027fa <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8027fa:	55                   	push   %ebp
  8027fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8027fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  802800:	8b 45 08             	mov    0x8(%ebp),%eax
  802803:	6a 00                	push   $0x0
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	52                   	push   %edx
  80280a:	50                   	push   %eax
  80280b:	6a 2a                	push   $0x2a
  80280d:	e8 01 fb ff ff       	call   802313 <syscall>
  802812:	83 c4 18             	add    $0x18,%esp
	return;
  802815:	90                   	nop
}
  802816:	c9                   	leave  
  802817:	c3                   	ret    

00802818 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802818:	55                   	push   %ebp
  802819:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 2b                	push   $0x2b
  802827:	e8 e7 fa ff ff       	call   802313 <syscall>
  80282c:	83 c4 18             	add    $0x18,%esp
}
  80282f:	c9                   	leave  
  802830:	c3                   	ret    

00802831 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802831:	55                   	push   %ebp
  802832:	89 e5                	mov    %esp,%ebp
  802834:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802837:	83 ec 04             	sub    $0x4,%esp
  80283a:	68 4c 3c 80 00       	push   $0x803c4c
  80283f:	68 0a 01 00 00       	push   $0x10a
  802844:	68 5c 3c 80 00       	push   $0x803c5c
  802849:	e8 89 e1 ff ff       	call   8009d7 <_panic>

0080284e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80284e:	55                   	push   %ebp
  80284f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802851:	6a 00                	push   $0x0
  802853:	6a 00                	push   $0x0
  802855:	6a 00                	push   $0x0
  802857:	ff 75 0c             	pushl  0xc(%ebp)
  80285a:	ff 75 08             	pushl  0x8(%ebp)
  80285d:	6a 33                	push   $0x33
  80285f:	e8 af fa ff ff       	call   802313 <syscall>
  802864:	83 c4 18             	add    $0x18,%esp
	return;
  802867:	90                   	nop
}
  802868:	c9                   	leave  
  802869:	c3                   	ret    

0080286a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80286a:	55                   	push   %ebp
  80286b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80286d:	6a 00                	push   $0x0
  80286f:	6a 00                	push   $0x0
  802871:	6a 00                	push   $0x0
  802873:	ff 75 0c             	pushl  0xc(%ebp)
  802876:	ff 75 08             	pushl  0x8(%ebp)
  802879:	6a 34                	push   $0x34
  80287b:	e8 93 fa ff ff       	call   802313 <syscall>
  802880:	83 c4 18             	add    $0x18,%esp
	return ;
  802883:	90                   	nop
}
  802884:	c9                   	leave  
  802885:	c3                   	ret    

00802886 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802886:	55                   	push   %ebp
  802887:	89 e5                	mov    %esp,%ebp
  802889:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80288c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802893:	eb 36                	jmp    8028cb <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802895:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802898:	c1 e0 04             	shl    $0x4,%eax
  80289b:	05 60 40 80 00       	add    $0x804060,%eax
  8028a0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a9:	c1 e0 04             	shl    $0x4,%eax
  8028ac:	05 64 40 80 00       	add    $0x804064,%eax
  8028b1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ba:	c1 e0 04             	shl    $0x4,%eax
  8028bd:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028c2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028c8:	ff 45 fc             	incl   -0x4(%ebp)
  8028cb:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028cf:	7e c4                	jle    802895 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028d1:	90                   	nop
  8028d2:	c9                   	leave  
  8028d3:	c3                   	ret    

008028d4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028d4:	55                   	push   %ebp
  8028d5:	89 e5                	mov    %esp,%ebp
  8028d7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028da:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028e1:	eb 24                	jmp    802907 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028e6:	c1 e0 04             	shl    $0x4,%eax
  8028e9:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028ee:	8b 00                	mov    (%eax),%eax
  8028f0:	83 ec 04             	sub    $0x4,%esp
  8028f3:	50                   	push   %eax
  8028f4:	ff 75 f4             	pushl  -0xc(%ebp)
  8028f7:	68 6c 3c 80 00       	push   $0x803c6c
  8028fc:	e8 a4 e3 ff ff       	call   800ca5 <cprintf>
  802901:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802904:	ff 45 f4             	incl   -0xc(%ebp)
  802907:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80290b:	7e d6                	jle    8028e3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80290d:	90                   	nop
  80290e:	c9                   	leave  
  80290f:	c3                   	ret    

00802910 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802910:	55                   	push   %ebp
  802911:	89 e5                	mov    %esp,%ebp
  802913:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802916:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80291a:	75 07                	jne    802923 <get_block_size+0x13>
			return 0;
  80291c:	b8 00 00 00 00       	mov    $0x0,%eax
  802921:	eb 1c                	jmp    80293f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802923:	8b 45 08             	mov    0x8(%ebp),%eax
  802926:	83 e8 0a             	sub    $0xa,%eax
  802929:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80292c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80292f:	8a 00                	mov    (%eax),%al
  802931:	0f b6 c0             	movzbl %al,%eax
  802934:	ba 01 00 00 00       	mov    $0x1,%edx
  802939:	88 c1                	mov    %al,%cl
  80293b:	d3 e2                	shl    %cl,%edx
  80293d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80293f:	c9                   	leave  
  802940:	c3                   	ret    

00802941 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
  802944:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  802947:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80294b:	75 0a                	jne    802957 <alloc_block+0x16>
			return NULL;
  80294d:	b8 00 00 00 00       	mov    $0x0,%eax
  802952:	e9 b7 02 00 00       	jmp    802c0e <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  802957:	8b 45 08             	mov    0x8(%ebp),%eax
  80295a:	83 c0 0a             	add    $0xa,%eax
  80295d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  802960:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  802967:	eb 03                	jmp    80296c <alloc_block+0x2b>
		{
			target_level++;
  802969:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80296c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80296f:	ba 01 00 00 00       	mov    $0x1,%edx
  802974:	88 c1                	mov    %al,%cl
  802976:	d3 e2                	shl    %cl,%edx
  802978:	89 d0                	mov    %edx,%eax
  80297a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80297d:	72 ea                	jb     802969 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80297f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802983:	7e 0a                	jle    80298f <alloc_block+0x4e>
			return NULL;
  802985:	b8 00 00 00 00       	mov    $0x0,%eax
  80298a:	e9 7f 02 00 00       	jmp    802c0e <alloc_block+0x2cd>

		int current_level = target_level;
  80298f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802992:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  802995:	eb 03                	jmp    80299a <alloc_block+0x59>
		{
			current_level++;
  802997:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80299a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80299e:	7f 11                	jg     8029b1 <alloc_block+0x70>
  8029a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a3:	c1 e0 04             	shl    $0x4,%eax
  8029a6:	05 60 40 80 00       	add    $0x804060,%eax
  8029ab:	8b 00                	mov    (%eax),%eax
  8029ad:	85 c0                	test   %eax,%eax
  8029af:	74 e6                	je     802997 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8029b1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029b5:	0f 8e 94 00 00 00    	jle    802a4f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8029bb:	e8 09 f2 ff ff       	call   801bc9 <create_buddy_space>
  8029c0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8029c3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029c7:	75 0a                	jne    8029d3 <alloc_block+0x92>
				return NULL;
  8029c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8029ce:	e9 3b 02 00 00       	jmp    802c0e <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8029d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8029d6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8029d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029dc:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8029df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029e2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8029e6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029ea:	75 14                	jne    802a00 <alloc_block+0xbf>
  8029ec:	83 ec 04             	sub    $0x4,%esp
  8029ef:	68 7c 3c 80 00       	push   $0x803c7c
  8029f4:	6a 5b                	push   $0x5b
  8029f6:	68 9f 3c 80 00       	push   $0x803c9f
  8029fb:	e8 d7 df ff ff       	call   8009d7 <_panic>
  802a00:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802a06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a09:	89 50 02             	mov    %edx,0x2(%eax)
  802a0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a0f:	8b 40 02             	mov    0x2(%eax),%eax
  802a12:	85 c0                	test   %eax,%eax
  802a14:	74 0d                	je     802a23 <alloc_block+0xe2>
  802a16:	a1 10 41 80 00       	mov    0x804110,%eax
  802a1b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802a1e:	89 50 06             	mov    %edx,0x6(%eax)
  802a21:	eb 08                	jmp    802a2b <alloc_block+0xea>
  802a23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a26:	a3 14 41 80 00       	mov    %eax,0x804114
  802a2b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a2e:	a3 10 41 80 00       	mov    %eax,0x804110
  802a33:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a36:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a3d:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802a42:	40                   	inc    %eax
  802a43:	a3 1c 41 80 00       	mov    %eax,0x80411c
			current_level = BUDDY_UPPER_LEVEL;
  802a48:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  802a4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a52:	c1 e0 04             	shl    $0x4,%eax
  802a55:	05 60 40 80 00       	add    $0x804060,%eax
  802a5a:	8b 00                	mov    (%eax),%eax
  802a5c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  802a5f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802a63:	75 14                	jne    802a79 <alloc_block+0x138>
  802a65:	83 ec 04             	sub    $0x4,%esp
  802a68:	68 b7 3c 80 00       	push   $0x803cb7
  802a6d:	6a 60                	push   $0x60
  802a6f:	68 9f 3c 80 00       	push   $0x803c9f
  802a74:	e8 5e df ff ff       	call   8009d7 <_panic>
  802a79:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a7c:	8b 40 02             	mov    0x2(%eax),%eax
  802a7f:	85 c0                	test   %eax,%eax
  802a81:	74 11                	je     802a94 <alloc_block+0x153>
  802a83:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a86:	8b 40 02             	mov    0x2(%eax),%eax
  802a89:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802a8c:	8b 52 06             	mov    0x6(%edx),%edx
  802a8f:	89 50 06             	mov    %edx,0x6(%eax)
  802a92:	eb 14                	jmp    802aa8 <alloc_block+0x167>
  802a94:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802a97:	8b 40 06             	mov    0x6(%eax),%eax
  802a9a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802a9d:	c1 e2 04             	shl    $0x4,%edx
  802aa0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802aa6:	89 02                	mov    %eax,(%edx)
  802aa8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802aab:	8b 40 06             	mov    0x6(%eax),%eax
  802aae:	85 c0                	test   %eax,%eax
  802ab0:	74 11                	je     802ac3 <alloc_block+0x182>
  802ab2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ab5:	8b 40 06             	mov    0x6(%eax),%eax
  802ab8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802abb:	8b 52 02             	mov    0x2(%edx),%edx
  802abe:	89 50 02             	mov    %edx,0x2(%eax)
  802ac1:	eb 14                	jmp    802ad7 <alloc_block+0x196>
  802ac3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ac6:	8b 40 02             	mov    0x2(%eax),%eax
  802ac9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802acc:	c1 e2 04             	shl    $0x4,%edx
  802acf:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802ad5:	89 02                	mov    %eax,(%edx)
  802ad7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ada:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ae1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802ae4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aee:	c1 e0 04             	shl    $0x4,%eax
  802af1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802af6:	8b 00                	mov    (%eax),%eax
  802af8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802afb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802afe:	c1 e0 04             	shl    $0x4,%eax
  802b01:	05 6c 40 80 00       	add    $0x80406c,%eax
  802b06:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  802b08:	e9 de 00 00 00       	jmp    802beb <alloc_block+0x2aa>
		{
			current_level--;
  802b0d:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  802b10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b13:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  802b16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b19:	ba 01 00 00 00       	mov    $0x1,%edx
  802b1e:	88 c1                	mov    %al,%cl
  802b20:	d3 e2                	shl    %cl,%edx
  802b22:	89 d0                	mov    %edx,%eax
  802b24:	89 c2                	mov    %eax,%edx
  802b26:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b29:	01 d0                	add    %edx,%eax
  802b2b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802b2e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b31:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  802b34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b37:	88 c2                	mov    %al,%dl
  802b39:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b3c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  802b3e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802b41:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  802b45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b48:	88 c2                	mov    %al,%dl
  802b4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b4d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  802b4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b52:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  802b56:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b5a:	75 14                	jne    802b70 <alloc_block+0x22f>
  802b5c:	83 ec 04             	sub    $0x4,%esp
  802b5f:	68 7c 3c 80 00       	push   $0x803c7c
  802b64:	6a 70                	push   $0x70
  802b66:	68 9f 3c 80 00       	push   $0x803c9f
  802b6b:	e8 67 de ff ff       	call   8009d7 <_panic>
  802b70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b73:	c1 e0 04             	shl    $0x4,%eax
  802b76:	05 60 40 80 00       	add    $0x804060,%eax
  802b7b:	8b 10                	mov    (%eax),%edx
  802b7d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b80:	89 50 02             	mov    %edx,0x2(%eax)
  802b83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b86:	8b 40 02             	mov    0x2(%eax),%eax
  802b89:	85 c0                	test   %eax,%eax
  802b8b:	74 15                	je     802ba2 <alloc_block+0x261>
  802b8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b90:	c1 e0 04             	shl    $0x4,%eax
  802b93:	05 60 40 80 00       	add    $0x804060,%eax
  802b98:	8b 00                	mov    (%eax),%eax
  802b9a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b9d:	89 50 06             	mov    %edx,0x6(%eax)
  802ba0:	eb 11                	jmp    802bb3 <alloc_block+0x272>
  802ba2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ba5:	c1 e0 04             	shl    $0x4,%eax
  802ba8:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802bae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb1:	89 02                	mov    %eax,(%edx)
  802bb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb6:	c1 e0 04             	shl    $0x4,%eax
  802bb9:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802bbf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc2:	89 02                	mov    %eax,(%edx)
  802bc4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bd1:	c1 e0 04             	shl    $0x4,%eax
  802bd4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bd9:	8b 00                	mov    (%eax),%eax
  802bdb:	8d 50 01             	lea    0x1(%eax),%edx
  802bde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802be1:	c1 e0 04             	shl    $0x4,%eax
  802be4:	05 6c 40 80 00       	add    $0x80406c,%eax
  802be9:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  802beb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bee:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf1:	0f 8f 16 ff ff ff    	jg     802b0d <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  802bf7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bfa:	88 c2                	mov    %al,%dl
  802bfc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802bff:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  802c01:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c04:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  802c08:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802c0b:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  802c0e:	c9                   	leave  
  802c0f:	c3                   	ret    

00802c10 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802c10:	55                   	push   %ebp
  802c11:	89 e5                	mov    %esp,%ebp
  802c13:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  802c16:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c1a:	0f 84 6e 03 00 00    	je     802f8e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  802c20:	8b 45 08             	mov    0x8(%ebp),%eax
  802c23:	83 e8 0a             	sub    $0xa,%eax
  802c26:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  802c29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c2c:	8a 40 01             	mov    0x1(%eax),%al
  802c2f:	84 c0                	test   %al,%al
  802c31:	0f 85 5a 03 00 00    	jne    802f91 <free_block+0x381>
			return;

		int current_level = block->level;
  802c37:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c3a:	8a 00                	mov    (%eax),%al
  802c3c:	0f b6 c0             	movzbl %al,%eax
  802c3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  802c42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c45:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  802c49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c4c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  802c4f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c52:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802c55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802c58:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802c5d:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  802c60:	e9 34 01 00 00       	jmp    802d99 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  802c65:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c68:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802c6b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  802c6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c71:	ba 01 00 00 00       	mov    $0x1,%edx
  802c76:	88 c1                	mov    %al,%cl
  802c78:	d3 e2                	shl    %cl,%edx
  802c7a:	89 d0                	mov    %edx,%eax
  802c7c:	33 45 e0             	xor    -0x20(%ebp),%eax
  802c7f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802c82:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802c85:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802c88:	01 d0                	add    %edx,%eax
  802c8a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  802c8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c90:	05 00 10 00 00       	add    $0x1000,%eax
  802c95:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  802c98:	0f 86 07 01 00 00    	jbe    802da5 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802c9e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ca1:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  802ca4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ca7:	8a 40 01             	mov    0x1(%eax),%al
  802caa:	84 c0                	test   %al,%al
  802cac:	0f 84 f4 00 00 00    	je     802da6 <free_block+0x196>
  802cb2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cb5:	8a 00                	mov    (%eax),%al
  802cb7:	0f b6 c0             	movzbl %al,%eax
  802cba:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802cbd:	0f 85 e3 00 00 00    	jne    802da6 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  802cc3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802cc7:	75 17                	jne    802ce0 <free_block+0xd0>
  802cc9:	83 ec 04             	sub    $0x4,%esp
  802ccc:	68 b7 3c 80 00       	push   $0x803cb7
  802cd1:	68 9f 00 00 00       	push   $0x9f
  802cd6:	68 9f 3c 80 00       	push   $0x803c9f
  802cdb:	e8 f7 dc ff ff       	call   8009d7 <_panic>
  802ce0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ce3:	8b 40 02             	mov    0x2(%eax),%eax
  802ce6:	85 c0                	test   %eax,%eax
  802ce8:	74 11                	je     802cfb <free_block+0xeb>
  802cea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ced:	8b 40 02             	mov    0x2(%eax),%eax
  802cf0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802cf3:	8b 52 06             	mov    0x6(%edx),%edx
  802cf6:	89 50 06             	mov    %edx,0x6(%eax)
  802cf9:	eb 14                	jmp    802d0f <free_block+0xff>
  802cfb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cfe:	8b 40 06             	mov    0x6(%eax),%eax
  802d01:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d04:	c1 e2 04             	shl    $0x4,%edx
  802d07:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802d0d:	89 02                	mov    %eax,(%edx)
  802d0f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d12:	8b 40 06             	mov    0x6(%eax),%eax
  802d15:	85 c0                	test   %eax,%eax
  802d17:	74 11                	je     802d2a <free_block+0x11a>
  802d19:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d1c:	8b 40 06             	mov    0x6(%eax),%eax
  802d1f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d22:	8b 52 02             	mov    0x2(%edx),%edx
  802d25:	89 50 02             	mov    %edx,0x2(%eax)
  802d28:	eb 14                	jmp    802d3e <free_block+0x12e>
  802d2a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d2d:	8b 40 02             	mov    0x2(%eax),%eax
  802d30:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802d33:	c1 e2 04             	shl    $0x4,%edx
  802d36:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802d3c:	89 02                	mov    %eax,(%edx)
  802d3e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d41:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d4b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d55:	c1 e0 04             	shl    $0x4,%eax
  802d58:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d5d:	8b 00                	mov    (%eax),%eax
  802d5f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d65:	c1 e0 04             	shl    $0x4,%eax
  802d68:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d6d:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  802d6f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d72:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d75:	39 c2                	cmp    %eax,%edx
  802d77:	73 06                	jae    802d7f <free_block+0x16f>
				{
					block = buddy;
  802d79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d7c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  802d7f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  802d82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d85:	88 c2                	mov    %al,%dl
  802d87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d8a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  802d8c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d8f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  802d93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d96:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  802d99:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  802d9d:	0f 8e c2 fe ff ff    	jle    802c65 <free_block+0x55>
  802da3:	eb 01                	jmp    802da6 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  802da5:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  802da6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802daa:	0f 85 44 01 00 00    	jne    802ef4 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  802db0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db3:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  802db6:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802db9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802dbc:	80 f4 08             	xor    $0x8,%ah
  802dbf:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  802dc2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802dc5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dc8:	01 d0                	add    %edx,%eax
  802dca:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  802dcd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd0:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  802dd3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802dd6:	8a 40 01             	mov    0x1(%eax),%al
  802dd9:	84 c0                	test   %al,%al
  802ddb:	0f 84 a9 00 00 00    	je     802e8a <free_block+0x27a>
  802de1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802de4:	8a 00                	mov    (%eax),%al
  802de6:	3c 0b                	cmp    $0xb,%al
  802de8:	0f 85 9c 00 00 00    	jne    802e8a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  802dee:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  802df2:	75 17                	jne    802e0b <free_block+0x1fb>
  802df4:	83 ec 04             	sub    $0x4,%esp
  802df7:	68 b7 3c 80 00       	push   $0x803cb7
  802dfc:	68 bb 00 00 00       	push   $0xbb
  802e01:	68 9f 3c 80 00       	push   $0x803c9f
  802e06:	e8 cc db ff ff       	call   8009d7 <_panic>
  802e0b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e0e:	8b 40 02             	mov    0x2(%eax),%eax
  802e11:	85 c0                	test   %eax,%eax
  802e13:	74 11                	je     802e26 <free_block+0x216>
  802e15:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e18:	8b 40 02             	mov    0x2(%eax),%eax
  802e1b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e1e:	8b 52 06             	mov    0x6(%edx),%edx
  802e21:	89 50 06             	mov    %edx,0x6(%eax)
  802e24:	eb 0b                	jmp    802e31 <free_block+0x221>
  802e26:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e29:	8b 40 06             	mov    0x6(%eax),%eax
  802e2c:	a3 14 41 80 00       	mov    %eax,0x804114
  802e31:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e34:	8b 40 06             	mov    0x6(%eax),%eax
  802e37:	85 c0                	test   %eax,%eax
  802e39:	74 11                	je     802e4c <free_block+0x23c>
  802e3b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e3e:	8b 40 06             	mov    0x6(%eax),%eax
  802e41:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  802e44:	8b 52 02             	mov    0x2(%edx),%edx
  802e47:	89 50 02             	mov    %edx,0x2(%eax)
  802e4a:	eb 0b                	jmp    802e57 <free_block+0x247>
  802e4c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e4f:	8b 40 02             	mov    0x2(%eax),%eax
  802e52:	a3 10 41 80 00       	mov    %eax,0x804110
  802e57:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e5a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e61:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e64:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e6b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802e70:	48                   	dec    %eax
  802e71:	a3 1c 41 80 00       	mov    %eax,0x80411c
				delete_buddy_space((void *)page_start_va);
  802e76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e79:	83 ec 0c             	sub    $0xc,%esp
  802e7c:	50                   	push   %eax
  802e7d:	e8 11 ee ff ff       	call   801c93 <delete_buddy_space>
  802e82:	83 c4 10             	add    $0x10,%esp
  802e85:	e9 08 01 00 00       	jmp    802f92 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  802e8a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e8e:	75 17                	jne    802ea7 <free_block+0x297>
  802e90:	83 ec 04             	sub    $0x4,%esp
  802e93:	68 d8 3c 80 00       	push   $0x803cd8
  802e98:	68 c0 00 00 00       	push   $0xc0
  802e9d:	68 9f 3c 80 00       	push   $0x803c9f
  802ea2:	e8 30 db ff ff       	call   8009d7 <_panic>
  802ea7:	8b 15 14 41 80 00    	mov    0x804114,%edx
  802ead:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb0:	89 50 06             	mov    %edx,0x6(%eax)
  802eb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb6:	8b 40 06             	mov    0x6(%eax),%eax
  802eb9:	85 c0                	test   %eax,%eax
  802ebb:	74 0d                	je     802eca <free_block+0x2ba>
  802ebd:	a1 14 41 80 00       	mov    0x804114,%eax
  802ec2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ec5:	89 50 02             	mov    %edx,0x2(%eax)
  802ec8:	eb 08                	jmp    802ed2 <free_block+0x2c2>
  802eca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ecd:	a3 10 41 80 00       	mov    %eax,0x804110
  802ed2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed5:	a3 14 41 80 00       	mov    %eax,0x804114
  802eda:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802edd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ee4:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802ee9:	40                   	inc    %eax
  802eea:	a3 1c 41 80 00       	mov    %eax,0x80411c
  802eef:	e9 9e 00 00 00       	jmp    802f92 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  802ef4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802ef8:	75 17                	jne    802f11 <free_block+0x301>
  802efa:	83 ec 04             	sub    $0x4,%esp
  802efd:	68 d8 3c 80 00       	push   $0x803cd8
  802f02:	68 c5 00 00 00       	push   $0xc5
  802f07:	68 9f 3c 80 00       	push   $0x803c9f
  802f0c:	e8 c6 da ff ff       	call   8009d7 <_panic>
  802f11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f14:	c1 e0 04             	shl    $0x4,%eax
  802f17:	05 64 40 80 00       	add    $0x804064,%eax
  802f1c:	8b 10                	mov    (%eax),%edx
  802f1e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f21:	89 50 06             	mov    %edx,0x6(%eax)
  802f24:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f27:	8b 40 06             	mov    0x6(%eax),%eax
  802f2a:	85 c0                	test   %eax,%eax
  802f2c:	74 15                	je     802f43 <free_block+0x333>
  802f2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f31:	c1 e0 04             	shl    $0x4,%eax
  802f34:	05 64 40 80 00       	add    $0x804064,%eax
  802f39:	8b 00                	mov    (%eax),%eax
  802f3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f3e:	89 50 02             	mov    %edx,0x2(%eax)
  802f41:	eb 11                	jmp    802f54 <free_block+0x344>
  802f43:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f46:	c1 e0 04             	shl    $0x4,%eax
  802f49:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802f4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f52:	89 02                	mov    %eax,(%edx)
  802f54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f57:	c1 e0 04             	shl    $0x4,%eax
  802f5a:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802f60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f63:	89 02                	mov    %eax,(%edx)
  802f65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f68:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f72:	c1 e0 04             	shl    $0x4,%eax
  802f75:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f7a:	8b 00                	mov    (%eax),%eax
  802f7c:	8d 50 01             	lea    0x1(%eax),%edx
  802f7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f82:	c1 e0 04             	shl    $0x4,%eax
  802f85:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f8a:	89 10                	mov    %edx,(%eax)
  802f8c:	eb 04                	jmp    802f92 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  802f8e:	90                   	nop
  802f8f:	eb 01                	jmp    802f92 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  802f91:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  802f92:	c9                   	leave  
  802f93:	c3                   	ret    

00802f94 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f94:	55                   	push   %ebp
  802f95:	89 e5                	mov    %esp,%ebp
  802f97:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802f9a:	83 ec 04             	sub    $0x4,%esp
  802f9d:	68 fc 3c 80 00       	push   $0x803cfc
  802fa2:	68 d6 00 00 00       	push   $0xd6
  802fa7:	68 9f 3c 80 00       	push   $0x803c9f
  802fac:	e8 26 da ff ff       	call   8009d7 <_panic>
  802fb1:	66 90                	xchg   %ax,%ax
  802fb3:	90                   	nop

00802fb4 <__udivdi3>:
  802fb4:	55                   	push   %ebp
  802fb5:	57                   	push   %edi
  802fb6:	56                   	push   %esi
  802fb7:	53                   	push   %ebx
  802fb8:	83 ec 1c             	sub    $0x1c,%esp
  802fbb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fbf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fc3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802fc7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fcb:	89 ca                	mov    %ecx,%edx
  802fcd:	89 f8                	mov    %edi,%eax
  802fcf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802fd3:	85 f6                	test   %esi,%esi
  802fd5:	75 2d                	jne    803004 <__udivdi3+0x50>
  802fd7:	39 cf                	cmp    %ecx,%edi
  802fd9:	77 65                	ja     803040 <__udivdi3+0x8c>
  802fdb:	89 fd                	mov    %edi,%ebp
  802fdd:	85 ff                	test   %edi,%edi
  802fdf:	75 0b                	jne    802fec <__udivdi3+0x38>
  802fe1:	b8 01 00 00 00       	mov    $0x1,%eax
  802fe6:	31 d2                	xor    %edx,%edx
  802fe8:	f7 f7                	div    %edi
  802fea:	89 c5                	mov    %eax,%ebp
  802fec:	31 d2                	xor    %edx,%edx
  802fee:	89 c8                	mov    %ecx,%eax
  802ff0:	f7 f5                	div    %ebp
  802ff2:	89 c1                	mov    %eax,%ecx
  802ff4:	89 d8                	mov    %ebx,%eax
  802ff6:	f7 f5                	div    %ebp
  802ff8:	89 cf                	mov    %ecx,%edi
  802ffa:	89 fa                	mov    %edi,%edx
  802ffc:	83 c4 1c             	add    $0x1c,%esp
  802fff:	5b                   	pop    %ebx
  803000:	5e                   	pop    %esi
  803001:	5f                   	pop    %edi
  803002:	5d                   	pop    %ebp
  803003:	c3                   	ret    
  803004:	39 ce                	cmp    %ecx,%esi
  803006:	77 28                	ja     803030 <__udivdi3+0x7c>
  803008:	0f bd fe             	bsr    %esi,%edi
  80300b:	83 f7 1f             	xor    $0x1f,%edi
  80300e:	75 40                	jne    803050 <__udivdi3+0x9c>
  803010:	39 ce                	cmp    %ecx,%esi
  803012:	72 0a                	jb     80301e <__udivdi3+0x6a>
  803014:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803018:	0f 87 9e 00 00 00    	ja     8030bc <__udivdi3+0x108>
  80301e:	b8 01 00 00 00       	mov    $0x1,%eax
  803023:	89 fa                	mov    %edi,%edx
  803025:	83 c4 1c             	add    $0x1c,%esp
  803028:	5b                   	pop    %ebx
  803029:	5e                   	pop    %esi
  80302a:	5f                   	pop    %edi
  80302b:	5d                   	pop    %ebp
  80302c:	c3                   	ret    
  80302d:	8d 76 00             	lea    0x0(%esi),%esi
  803030:	31 ff                	xor    %edi,%edi
  803032:	31 c0                	xor    %eax,%eax
  803034:	89 fa                	mov    %edi,%edx
  803036:	83 c4 1c             	add    $0x1c,%esp
  803039:	5b                   	pop    %ebx
  80303a:	5e                   	pop    %esi
  80303b:	5f                   	pop    %edi
  80303c:	5d                   	pop    %ebp
  80303d:	c3                   	ret    
  80303e:	66 90                	xchg   %ax,%ax
  803040:	89 d8                	mov    %ebx,%eax
  803042:	f7 f7                	div    %edi
  803044:	31 ff                	xor    %edi,%edi
  803046:	89 fa                	mov    %edi,%edx
  803048:	83 c4 1c             	add    $0x1c,%esp
  80304b:	5b                   	pop    %ebx
  80304c:	5e                   	pop    %esi
  80304d:	5f                   	pop    %edi
  80304e:	5d                   	pop    %ebp
  80304f:	c3                   	ret    
  803050:	bd 20 00 00 00       	mov    $0x20,%ebp
  803055:	89 eb                	mov    %ebp,%ebx
  803057:	29 fb                	sub    %edi,%ebx
  803059:	89 f9                	mov    %edi,%ecx
  80305b:	d3 e6                	shl    %cl,%esi
  80305d:	89 c5                	mov    %eax,%ebp
  80305f:	88 d9                	mov    %bl,%cl
  803061:	d3 ed                	shr    %cl,%ebp
  803063:	89 e9                	mov    %ebp,%ecx
  803065:	09 f1                	or     %esi,%ecx
  803067:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80306b:	89 f9                	mov    %edi,%ecx
  80306d:	d3 e0                	shl    %cl,%eax
  80306f:	89 c5                	mov    %eax,%ebp
  803071:	89 d6                	mov    %edx,%esi
  803073:	88 d9                	mov    %bl,%cl
  803075:	d3 ee                	shr    %cl,%esi
  803077:	89 f9                	mov    %edi,%ecx
  803079:	d3 e2                	shl    %cl,%edx
  80307b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80307f:	88 d9                	mov    %bl,%cl
  803081:	d3 e8                	shr    %cl,%eax
  803083:	09 c2                	or     %eax,%edx
  803085:	89 d0                	mov    %edx,%eax
  803087:	89 f2                	mov    %esi,%edx
  803089:	f7 74 24 0c          	divl   0xc(%esp)
  80308d:	89 d6                	mov    %edx,%esi
  80308f:	89 c3                	mov    %eax,%ebx
  803091:	f7 e5                	mul    %ebp
  803093:	39 d6                	cmp    %edx,%esi
  803095:	72 19                	jb     8030b0 <__udivdi3+0xfc>
  803097:	74 0b                	je     8030a4 <__udivdi3+0xf0>
  803099:	89 d8                	mov    %ebx,%eax
  80309b:	31 ff                	xor    %edi,%edi
  80309d:	e9 58 ff ff ff       	jmp    802ffa <__udivdi3+0x46>
  8030a2:	66 90                	xchg   %ax,%ax
  8030a4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8030a8:	89 f9                	mov    %edi,%ecx
  8030aa:	d3 e2                	shl    %cl,%edx
  8030ac:	39 c2                	cmp    %eax,%edx
  8030ae:	73 e9                	jae    803099 <__udivdi3+0xe5>
  8030b0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8030b3:	31 ff                	xor    %edi,%edi
  8030b5:	e9 40 ff ff ff       	jmp    802ffa <__udivdi3+0x46>
  8030ba:	66 90                	xchg   %ax,%ax
  8030bc:	31 c0                	xor    %eax,%eax
  8030be:	e9 37 ff ff ff       	jmp    802ffa <__udivdi3+0x46>
  8030c3:	90                   	nop

008030c4 <__umoddi3>:
  8030c4:	55                   	push   %ebp
  8030c5:	57                   	push   %edi
  8030c6:	56                   	push   %esi
  8030c7:	53                   	push   %ebx
  8030c8:	83 ec 1c             	sub    $0x1c,%esp
  8030cb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030cf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030d3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030d7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030db:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030df:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030e3:	89 f3                	mov    %esi,%ebx
  8030e5:	89 fa                	mov    %edi,%edx
  8030e7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030eb:	89 34 24             	mov    %esi,(%esp)
  8030ee:	85 c0                	test   %eax,%eax
  8030f0:	75 1a                	jne    80310c <__umoddi3+0x48>
  8030f2:	39 f7                	cmp    %esi,%edi
  8030f4:	0f 86 a2 00 00 00    	jbe    80319c <__umoddi3+0xd8>
  8030fa:	89 c8                	mov    %ecx,%eax
  8030fc:	89 f2                	mov    %esi,%edx
  8030fe:	f7 f7                	div    %edi
  803100:	89 d0                	mov    %edx,%eax
  803102:	31 d2                	xor    %edx,%edx
  803104:	83 c4 1c             	add    $0x1c,%esp
  803107:	5b                   	pop    %ebx
  803108:	5e                   	pop    %esi
  803109:	5f                   	pop    %edi
  80310a:	5d                   	pop    %ebp
  80310b:	c3                   	ret    
  80310c:	39 f0                	cmp    %esi,%eax
  80310e:	0f 87 ac 00 00 00    	ja     8031c0 <__umoddi3+0xfc>
  803114:	0f bd e8             	bsr    %eax,%ebp
  803117:	83 f5 1f             	xor    $0x1f,%ebp
  80311a:	0f 84 ac 00 00 00    	je     8031cc <__umoddi3+0x108>
  803120:	bf 20 00 00 00       	mov    $0x20,%edi
  803125:	29 ef                	sub    %ebp,%edi
  803127:	89 fe                	mov    %edi,%esi
  803129:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80312d:	89 e9                	mov    %ebp,%ecx
  80312f:	d3 e0                	shl    %cl,%eax
  803131:	89 d7                	mov    %edx,%edi
  803133:	89 f1                	mov    %esi,%ecx
  803135:	d3 ef                	shr    %cl,%edi
  803137:	09 c7                	or     %eax,%edi
  803139:	89 e9                	mov    %ebp,%ecx
  80313b:	d3 e2                	shl    %cl,%edx
  80313d:	89 14 24             	mov    %edx,(%esp)
  803140:	89 d8                	mov    %ebx,%eax
  803142:	d3 e0                	shl    %cl,%eax
  803144:	89 c2                	mov    %eax,%edx
  803146:	8b 44 24 08          	mov    0x8(%esp),%eax
  80314a:	d3 e0                	shl    %cl,%eax
  80314c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803150:	8b 44 24 08          	mov    0x8(%esp),%eax
  803154:	89 f1                	mov    %esi,%ecx
  803156:	d3 e8                	shr    %cl,%eax
  803158:	09 d0                	or     %edx,%eax
  80315a:	d3 eb                	shr    %cl,%ebx
  80315c:	89 da                	mov    %ebx,%edx
  80315e:	f7 f7                	div    %edi
  803160:	89 d3                	mov    %edx,%ebx
  803162:	f7 24 24             	mull   (%esp)
  803165:	89 c6                	mov    %eax,%esi
  803167:	89 d1                	mov    %edx,%ecx
  803169:	39 d3                	cmp    %edx,%ebx
  80316b:	0f 82 87 00 00 00    	jb     8031f8 <__umoddi3+0x134>
  803171:	0f 84 91 00 00 00    	je     803208 <__umoddi3+0x144>
  803177:	8b 54 24 04          	mov    0x4(%esp),%edx
  80317b:	29 f2                	sub    %esi,%edx
  80317d:	19 cb                	sbb    %ecx,%ebx
  80317f:	89 d8                	mov    %ebx,%eax
  803181:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803185:	d3 e0                	shl    %cl,%eax
  803187:	89 e9                	mov    %ebp,%ecx
  803189:	d3 ea                	shr    %cl,%edx
  80318b:	09 d0                	or     %edx,%eax
  80318d:	89 e9                	mov    %ebp,%ecx
  80318f:	d3 eb                	shr    %cl,%ebx
  803191:	89 da                	mov    %ebx,%edx
  803193:	83 c4 1c             	add    $0x1c,%esp
  803196:	5b                   	pop    %ebx
  803197:	5e                   	pop    %esi
  803198:	5f                   	pop    %edi
  803199:	5d                   	pop    %ebp
  80319a:	c3                   	ret    
  80319b:	90                   	nop
  80319c:	89 fd                	mov    %edi,%ebp
  80319e:	85 ff                	test   %edi,%edi
  8031a0:	75 0b                	jne    8031ad <__umoddi3+0xe9>
  8031a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8031a7:	31 d2                	xor    %edx,%edx
  8031a9:	f7 f7                	div    %edi
  8031ab:	89 c5                	mov    %eax,%ebp
  8031ad:	89 f0                	mov    %esi,%eax
  8031af:	31 d2                	xor    %edx,%edx
  8031b1:	f7 f5                	div    %ebp
  8031b3:	89 c8                	mov    %ecx,%eax
  8031b5:	f7 f5                	div    %ebp
  8031b7:	89 d0                	mov    %edx,%eax
  8031b9:	e9 44 ff ff ff       	jmp    803102 <__umoddi3+0x3e>
  8031be:	66 90                	xchg   %ax,%ax
  8031c0:	89 c8                	mov    %ecx,%eax
  8031c2:	89 f2                	mov    %esi,%edx
  8031c4:	83 c4 1c             	add    $0x1c,%esp
  8031c7:	5b                   	pop    %ebx
  8031c8:	5e                   	pop    %esi
  8031c9:	5f                   	pop    %edi
  8031ca:	5d                   	pop    %ebp
  8031cb:	c3                   	ret    
  8031cc:	3b 04 24             	cmp    (%esp),%eax
  8031cf:	72 06                	jb     8031d7 <__umoddi3+0x113>
  8031d1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031d5:	77 0f                	ja     8031e6 <__umoddi3+0x122>
  8031d7:	89 f2                	mov    %esi,%edx
  8031d9:	29 f9                	sub    %edi,%ecx
  8031db:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031df:	89 14 24             	mov    %edx,(%esp)
  8031e2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031e6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031ea:	8b 14 24             	mov    (%esp),%edx
  8031ed:	83 c4 1c             	add    $0x1c,%esp
  8031f0:	5b                   	pop    %ebx
  8031f1:	5e                   	pop    %esi
  8031f2:	5f                   	pop    %edi
  8031f3:	5d                   	pop    %ebp
  8031f4:	c3                   	ret    
  8031f5:	8d 76 00             	lea    0x0(%esi),%esi
  8031f8:	2b 04 24             	sub    (%esp),%eax
  8031fb:	19 fa                	sbb    %edi,%edx
  8031fd:	89 d1                	mov    %edx,%ecx
  8031ff:	89 c6                	mov    %eax,%esi
  803201:	e9 71 ff ff ff       	jmp    803177 <__umoddi3+0xb3>
  803206:	66 90                	xchg   %ax,%ax
  803208:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80320c:	72 ea                	jb     8031f8 <__umoddi3+0x134>
  80320e:	89 d9                	mov    %ebx,%ecx
  803210:	e9 62 ff ff ff       	jmp    803177 <__umoddi3+0xb3>
