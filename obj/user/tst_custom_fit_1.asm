
obj/user/tst_custom_fit_1:     file format elf32-i386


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
  800031:	e8 f8 1f 00 00       	call   80202e <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <inRange>:

bool allocSpaceInBlockAlloc(int index, uint32 size, uint32 level, uint32 expectedVA);
int initial_block_allocations();

int inRange(int val, int min, int max)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
	return (val >= min && val <= max) ? 1 : 0;
  80003b:	8b 45 08             	mov    0x8(%ebp),%eax
  80003e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800041:	7c 0f                	jl     800052 <inRange+0x1a>
  800043:	8b 45 08             	mov    0x8(%ebp),%eax
  800046:	3b 45 10             	cmp    0x10(%ebp),%eax
  800049:	7f 07                	jg     800052 <inRange+0x1a>
  80004b:	b8 01 00 00 00       	mov    $0x1,%eax
  800050:	eb 05                	jmp    800057 <inRange+0x1f>
  800052:	b8 00 00 00 00       	mov    $0x0,%eax
}
  800057:	5d                   	pop    %ebp
  800058:	c3                   	ret    

00800059 <allocSpaceInPageAlloc>:

bool allocSpaceInPageAlloc(int index, uint32 size, bool writeData, uint32 expectedNumOfTables)
{
  800059:	55                   	push   %ebp
  80005a:	89 e5                	mov    %esp,%ebp
  80005c:	53                   	push   %ebx
  80005d:	83 ec 34             	sub    $0x34,%esp
	int correct = 1;
  800060:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int freeFrames = (int)sys_calculate_free_frames() ;
  800067:	e8 99 3c 00 00       	call   803d05 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 dc 3c 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 71 80 00 	mov    %edx,0x807160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 71 80 00 	mov    0x807160(,%eax,4),%edx
  800095:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800098:	01 d0                	add    %edx,%eax
  80009a:	48                   	dec    %eax
  80009b:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80009e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8000a1:	ba 00 00 00 00       	mov    $0x0,%edx
  8000a6:	f7 75 e4             	divl   -0x1c(%ebp)
  8000a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8000ac:	29 d0                	sub    %edx,%eax
  8000ae:	c1 e8 0c             	shr    $0xc,%eax
  8000b1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	{
		ptr_allocations[index] = malloc(requestedSizes[index]);
  8000b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8000b7:	8b 04 85 60 71 80 00 	mov    0x807160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 3a 35 00 00       	call   803601 <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 70 80 00 	mov    %edx,0x807020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 21 3c 00 00       	call   803d05 <sys_calculate_free_frames>
  8000e4:	29 c3                	sub    %eax,%ebx
  8000e6:	89 d8                	mov    %ebx,%eax
  8000e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*Block Alloc: max of 1 page & 1 table*/))
  8000eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8000ee:	83 c0 02             	add    $0x2,%eax
  8000f1:	89 c1                	mov    %eax,%ecx
  8000f3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8000f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8000f9:	83 ec 04             	sub    $0x4,%esp
  8000fc:	51                   	push   %ecx
  8000fd:	52                   	push   %edx
  8000fe:	50                   	push   %eax
  8000ff:	e8 34 ff ff ff       	call   800038 <inRange>
  800104:	83 c4 10             	add    $0x10,%esp
  800107:	85 c0                	test   %eax,%eax
  800109:	75 29                	jne    800134 <allocSpaceInPageAlloc+0xdb>
	{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong allocation in alloc#%d: unexpected number of pages that are allocated in memory! Expected = [%d, %d], Actual = %d\n", index, expectedNumOfFrames, expectedNumOfFrames+2, actualNumOfFrames);}
  80010b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800115:	83 c0 02             	add    $0x2,%eax
  800118:	83 ec 08             	sub    $0x8,%esp
  80011b:	ff 75 dc             	pushl  -0x24(%ebp)
  80011e:	50                   	push   %eax
  80011f:	ff 75 f0             	pushl  -0x10(%ebp)
  800122:	ff 75 08             	pushl  0x8(%ebp)
  800125:	68 00 4b 80 00       	push   $0x804b00
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 74 24 00 00       	call   8025a5 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 17 3c 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 7c 4b 80 00       	push   $0x804b7c
  800150:	6a 0c                	push   $0xc
  800152:	e8 4e 24 00 00       	call   8025a5 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 70 80 00 	mov    %edx,0x8070c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 8c 3b 00 00       	call   803d05 <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  800199:	89 c2                	mov    %eax,%edx
  80019b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80019e:	01 d0                	add    %edx,%eax
  8001a0:	c6 00 7f             	movb   $0x7f,(%eax)

		//Check allocation in RAM & Page File
		expectedNumOfFrames = 1; /*table already created in malloc due to marking the allocated pages*/ ;
  8001a3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		if(size > PAGE_SIZE)
  8001aa:	81 7d 0c 00 10 00 00 	cmpl   $0x1000,0xc(%ebp)
  8001b1:	76 03                	jbe    8001b6 <allocSpaceInPageAlloc+0x15d>
			expectedNumOfFrames++ ;
  8001b3:	ff 45 f0             	incl   -0x10(%ebp)

		actualNumOfFrames = (freeFrames - sys_calculate_free_frames()) ;
  8001b6:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8001b9:	e8 47 3b 00 00       	call   803d05 <sys_calculate_free_frames>
  8001be:	29 c3                	sub    %eax,%ebx
  8001c0:	89 d8                	mov    %ebx,%eax
  8001c2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*Block Alloc: max of 1 page & 1 table*/))
  8001c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8001c8:	83 c0 02             	add    $0x2,%eax
  8001cb:	89 c1                	mov    %eax,%ecx
  8001cd:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8001d0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8001d3:	83 ec 04             	sub    $0x4,%esp
  8001d6:	51                   	push   %ecx
  8001d7:	52                   	push   %edx
  8001d8:	50                   	push   %eax
  8001d9:	e8 5a fe ff ff       	call   800038 <inRange>
  8001de:	83 c4 10             	add    $0x10,%esp
  8001e1:	85 c0                	test   %eax,%eax
  8001e3:	75 22                	jne    800207 <allocSpaceInPageAlloc+0x1ae>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong fault handler in alloc#%d: pages are not loaded successfully into memory/WS. Expected diff in frames at least = %d, actual = %d\n", index, expectedNumOfFrames, actualNumOfFrames);}
  8001e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8001ec:	83 ec 0c             	sub    $0xc,%esp
  8001ef:	ff 75 dc             	pushl  -0x24(%ebp)
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 08             	pushl  0x8(%ebp)
  8001f8:	68 f4 4b 80 00       	push   $0x804bf4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 a1 23 00 00       	call   8025a5 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 44 3b 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 80 4c 80 00       	push   $0x804c80
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 74 23 00 00       	call   8025a5 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  80024f:	89 c2                	mov    %eax,%edx
  800251:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800254:	01 d0                	add    %edx,%eax
  800256:	89 45 d0             	mov    %eax,-0x30(%ebp)
  800259:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80025c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800261:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if (sys_check_WS_list(expectedVAs, expectedNumOfFrames, 0, 2) != 1)
  800264:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800267:	6a 02                	push   $0x2
  800269:	6a 00                	push   $0x0
  80026b:	50                   	push   %eax
  80026c:	8d 45 c8             	lea    -0x38(%ebp),%eax
  80026f:	50                   	push   %eax
  800270:	e8 1b 3e 00 00       	call   804090 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 f8 4c 80 00       	push   $0x804cf8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 0f 23 00 00       	call   8025a5 <cprintf_colored>
  800296:	83 c4 10             	add    $0x10,%esp
	}
	return correct;
  800299:	8b 45 f4             	mov    -0xc(%ebp),%eax

}
  80029c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80029f:	c9                   	leave  
  8002a0:	c3                   	ret    

008002a1 <freeSpaceInPageAlloc>:

bool freeSpaceInPageAlloc(int index, bool isDataWritten)
{
  8002a1:	55                   	push   %ebp
  8002a2:	89 e5                	mov    %esp,%ebp
  8002a4:	83 ec 38             	sub    $0x38,%esp
	int correct = 1;
  8002a7:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int freeFrames = (int)sys_calculate_free_frames() ;
  8002ae:	e8 52 3a 00 00       	call   803d05 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 95 3a 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 b8 35 00 00       	call   803889 <free>
  8002d1:	83 c4 10             	add    $0x10,%esp
	}

	uint32 expectedNumOfFrames = 0;
  8002d4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	if (isDataWritten)
  8002db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8002df:	74 1b                	je     8002fc <freeSpaceInPageAlloc+0x5b>
	{
		expectedNumOfFrames = 1;
  8002e1:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		if(requestedSizes[index] > PAGE_SIZE)
  8002e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8002eb:	8b 04 85 60 71 80 00 	mov    0x807160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 4f 3a 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 30 4d 80 00       	push   $0x804d30
  800318:	6a 0c                	push   $0xc
  80031a:	e8 86 22 00 00       	call   8025a5 <cprintf_colored>
  80031f:	83 c4 10             	add    $0x10,%esp

//	int actualNumOfFrames = (sys_calculate_free_frames() - freeFrames) ;
//	if (!inRange(actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames + 2 /*max of: 1 page for KERN Block Alloc (WSelement) + 1 page for USER block alloc (private DS) */))
//	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: WS pages in memory are not freed correctly. Actual: %d, Expected: [%d, %d]\n", index, actualNumOfFrames, expectedNumOfFrames, expectedNumOfFrames+2);}

	if (isDataWritten)
  800322:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800326:	0f 84 d5 00 00 00    	je     800401 <freeSpaceInPageAlloc+0x160>
	{
		char* byteArr = (char *) ptr_allocations[index];
  80032c:	8b 45 08             	mov    0x8(%ebp),%eax
  80032f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  800354:	89 c2                	mov    %eax,%edx
  800356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800359:	01 d0                	add    %edx,%eax
  80035b:	89 45 d8             	mov    %eax,-0x28(%ebp)
  80035e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800361:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800366:	89 45 cc             	mov    %eax,-0x34(%ebp)
		//Check Permeissions
		for (int i = 0; i < 2; ++i)
  800369:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800370:	eb 54                	jmp    8003c6 <freeSpaceInPageAlloc+0x125>
		{
			uint32 va = notExpectedVAs[i];
  800372:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800375:	8b 44 85 c8          	mov    -0x38(%ebp,%eax,4),%eax
  800379:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			uint32 perm = vpt[VPN(va)] & 0xFFF;
  80037c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80037f:	c1 e8 0c             	shr    $0xc,%eax
  800382:	8b 04 85 00 00 40 ef 	mov    -0x10c00000(,%eax,4),%eax
  800389:	25 ff 0f 00 00       	and    $0xfff,%eax
  80038e:	89 45 d0             	mov    %eax,-0x30(%ebp)
			if ((perm & PERM_PRESENT) || (perm & PERM_UHPAGE))
  800391:	8b 45 d0             	mov    -0x30(%ebp),%eax
  800394:	83 e0 01             	and    $0x1,%eax
  800397:	85 c0                	test   %eax,%eax
  800399:	75 0c                	jne    8003a7 <freeSpaceInPageAlloc+0x106>
  80039b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80039e:	25 00 04 00 00       	and    $0x400,%eax
  8003a3:	85 c0                	test   %eax,%eax
  8003a5:	74 1c                	je     8003c3 <freeSpaceInPageAlloc+0x122>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: page is not removed from memory\n", index);}
  8003a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ae:	83 ec 04             	sub    $0x4,%esp
  8003b1:	ff 75 08             	pushl  0x8(%ebp)
  8003b4:	68 7c 4d 80 00       	push   $0x804d7c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 e5 21 00 00       	call   8025a5 <cprintf_colored>
  8003c0:	83 c4 10             	add    $0x10,%esp
	if (isDataWritten)
	{
		char* byteArr = (char *) ptr_allocations[index];
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
		//Check Permeissions
		for (int i = 0; i < 2; ++i)
  8003c3:	ff 45 ec             	incl   -0x14(%ebp)
  8003c6:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  8003ca:	7e a6                	jle    800372 <freeSpaceInPageAlloc+0xd1>
			uint32 perm = vpt[VPN(va)] & 0xFFF;
			if ((perm & PERM_PRESENT) || (perm & PERM_UHPAGE))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 Wrong free in alloc#%d: page is not removed from memory\n", index);}
		}
		//Check WS
		if (sys_check_WS_list(notExpectedVAs, expectedNumOfFrames, 0, 3) != 1)
  8003cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003cf:	6a 03                	push   $0x3
  8003d1:	6a 00                	push   $0x0
  8003d3:	50                   	push   %eax
  8003d4:	8d 45 c8             	lea    -0x38(%ebp),%eax
  8003d7:	50                   	push   %eax
  8003d8:	e8 b3 3c 00 00       	call   804090 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 b8 4d 80 00       	push   $0x804db8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 a7 21 00 00       	call   8025a5 <cprintf_colored>
  8003fe:	83 c4 10             	add    $0x10,%esp
	}
	return correct;
  800401:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800404:	c9                   	leave  
  800405:	c3                   	ret    

00800406 <initial_page_allocations>:

int initial_page_allocations()
{
  800406:	55                   	push   %ebp
  800407:	89 e5                	mov    %esp,%ebp
  800409:	57                   	push   %edi
  80040a:	53                   	push   %ebx
  80040b:	81 ec 50 01 00 00    	sub    $0x150,%esp
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE FOR SOME
	 * IMPLEMENTATIONS TO DYNAMICALLY ALLOCATE SPECIAL DATA
	 * STRUCTURE TO MANAGE THE PAGE ALLOCATOR.
	 *********************************************************/
	//0. Alloc initial Buddy to be used for any further small allocations
	cprintf_colored(TEXT_cyan,"%~\n	1.0 Alloc initial Buddy to be used for any further small allocations\n");
  800411:	83 ec 08             	sub    $0x8,%esp
  800414:	68 f0 4d 80 00       	push   $0x804df0
  800419:	6a 03                	push   $0x3
  80041b:	e8 85 21 00 00       	call   8025a5 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 d4 31 00 00       	call   803601 <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 72 94 00 00 	movl   $0x1000,0x947248
  80044a:	10 00 00 

	//malloc some spaces
	int i, freeFrames, usedDiskPages, expectedNumOfTables ;
	uint32 size = 0;
  80044d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	char* ptr;
	int sums[20] = {0};
  800454:	8d 95 b4 fe ff ff    	lea    -0x14c(%ebp),%edx
  80045a:	b9 14 00 00 00       	mov    $0x14,%ecx
  80045f:	b8 00 00 00 00       	mov    $0x0,%eax
  800464:	89 d7                	mov    %edx,%edi
  800466:	f3 ab                	rep stos %eax,%es:(%edi)

	int eval = 0;
  800468:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool correct ;

	correct = 1;
  80046f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	//Create some areas in PAGE allocators
	cprintf_colored(TEXT_cyan,"%~\n	1.1 Create some areas in PAGE allocators\n");
  800476:	83 ec 08             	sub    $0x8,%esp
  800479:	68 3c 4e 80 00       	push   $0x804e3c
  80047e:	6a 03                	push   $0x3
  800480:	e8 20 21 00 00       	call   8025a5 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 72 94 00 00 	movl   $0x0,0x947250
  80048f:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800492:	c7 45 e0 00 10 00 00 	movl   $0x1000,-0x20(%ebp)
  800499:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80049c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80049f:	01 d0                	add    %edx,%eax
  8004a1:	48                   	dec    %eax
  8004a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8004a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004a8:	ba 00 00 00 00       	mov    $0x0,%edx
  8004ad:	f7 75 e0             	divl   -0x20(%ebp)
  8004b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8004b3:	29 d0                	sub    %edx,%eax
  8004b5:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 4*Mega - 4*kilo; /*since 1 page for Buddy is already allocated at the begin of UHEAP*/
  8004b8:	c7 45 e4 00 f0 3f 00 	movl   $0x3ff000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  8004bf:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8004c6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8004c9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8004cc:	01 d0                	add    %edx,%eax
  8004ce:	48                   	dec    %eax
  8004cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8004d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8004d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8004da:	f7 75 d8             	divl   -0x28(%ebp)
  8004dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8004e0:	29 d0                	sub    %edx,%eax
  8004e2:	89 c2                	mov    %eax,%edx
  8004e4:	a1 48 72 94 00       	mov    0x947248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 72 94 00       	mov    0x947250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 72 94 00       	mov    0x947250,%eax
  800516:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 72 94 00       	mov    0x947250,%eax
  80052e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800535:	a1 50 72 94 00       	mov    0x947250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 6c 4e 80 00       	push   $0x804e6c
  800547:	6a 0c                	push   $0xc
  800549:	e8 57 20 00 00       	call   8025a5 <cprintf_colored>
  80054e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800551:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800555:	74 04                	je     80055b <initial_page_allocations+0x155>
  800557:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  80055b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//3 MB
		allocIndex = 1;
  800562:	c7 05 50 72 94 00 01 	movl   $0x1,0x947250
  800569:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  80056c:	c7 45 cc 00 10 00 00 	movl   $0x1000,-0x34(%ebp)
  800573:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800576:	8b 45 cc             	mov    -0x34(%ebp),%eax
  800579:	01 d0                	add    %edx,%eax
  80057b:	48                   	dec    %eax
  80057c:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80057f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  800582:	ba 00 00 00 00       	mov    $0x0,%edx
  800587:	f7 75 cc             	divl   -0x34(%ebp)
  80058a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80058d:	29 d0                	sub    %edx,%eax
  80058f:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 3*Mega - kilo;
  800592:	c7 45 e4 00 fc 2f 00 	movl   $0x2ffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800599:	c7 45 c4 00 10 00 00 	movl   $0x1000,-0x3c(%ebp)
  8005a0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8005a3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8005a6:	01 d0                	add    %edx,%eax
  8005a8:	48                   	dec    %eax
  8005a9:	89 45 c0             	mov    %eax,-0x40(%ebp)
  8005ac:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8005af:	ba 00 00 00 00       	mov    $0x0,%edx
  8005b4:	f7 75 c4             	divl   -0x3c(%ebp)
  8005b7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8005ba:	29 d0                	sub    %edx,%eax
  8005bc:	89 c2                	mov    %eax,%edx
  8005be:	a1 48 72 94 00       	mov    0x947248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 72 94 00       	mov    0x947250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 72 94 00       	mov    0x947250,%eax
  8005f0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 72 94 00       	mov    0x947250,%eax
  800608:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80060f:	a1 50 72 94 00       	mov    0x947250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 6c 4e 80 00       	push   $0x804e6c
  800621:	6a 0c                	push   $0xc
  800623:	e8 7d 1f 00 00       	call   8025a5 <cprintf_colored>
  800628:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  80062b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80062f:	74 04                	je     800635 <initial_page_allocations+0x22f>
  800631:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800635:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//2 MB
		allocIndex = 2;
  80063c:	c7 05 50 72 94 00 02 	movl   $0x2,0x947250
  800643:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800646:	c7 45 bc 00 10 00 00 	movl   $0x1000,-0x44(%ebp)
  80064d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800650:	8b 45 bc             	mov    -0x44(%ebp),%eax
  800653:	01 d0                	add    %edx,%eax
  800655:	48                   	dec    %eax
  800656:	89 45 b8             	mov    %eax,-0x48(%ebp)
  800659:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80065c:	ba 00 00 00 00       	mov    $0x0,%edx
  800661:	f7 75 bc             	divl   -0x44(%ebp)
  800664:	8b 45 b8             	mov    -0x48(%ebp),%eax
  800667:	29 d0                	sub    %edx,%eax
  800669:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  80066c:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800673:	c7 45 b4 00 10 00 00 	movl   $0x1000,-0x4c(%ebp)
  80067a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80067d:	8b 45 b4             	mov    -0x4c(%ebp),%eax
  800680:	01 d0                	add    %edx,%eax
  800682:	48                   	dec    %eax
  800683:	89 45 b0             	mov    %eax,-0x50(%ebp)
  800686:	8b 45 b0             	mov    -0x50(%ebp),%eax
  800689:	ba 00 00 00 00       	mov    $0x0,%edx
  80068e:	f7 75 b4             	divl   -0x4c(%ebp)
  800691:	8b 45 b0             	mov    -0x50(%ebp),%eax
  800694:	29 d0                	sub    %edx,%eax
  800696:	89 c2                	mov    %eax,%edx
  800698:	a1 48 72 94 00       	mov    0x947248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 72 94 00       	mov    0x947250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 72 94 00       	mov    0x947250,%eax
  8006ca:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 72 94 00       	mov    0x947250,%eax
  8006e2:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8006e9:	a1 50 72 94 00       	mov    0x947250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 6c 4e 80 00       	push   $0x804e6c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 a3 1e 00 00       	call   8025a5 <cprintf_colored>
  800702:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800705:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800709:	74 04                	je     80070f <initial_page_allocations+0x309>
  80070b:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  80070f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//4 MB
		allocIndex = 3;
  800716:	c7 05 50 72 94 00 03 	movl   $0x3,0x947250
  80071d:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800720:	c7 45 ac 00 10 00 00 	movl   $0x1000,-0x54(%ebp)
  800727:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80072a:	8b 45 ac             	mov    -0x54(%ebp),%eax
  80072d:	01 d0                	add    %edx,%eax
  80072f:	48                   	dec    %eax
  800730:	89 45 a8             	mov    %eax,-0x58(%ebp)
  800733:	8b 45 a8             	mov    -0x58(%ebp),%eax
  800736:	ba 00 00 00 00       	mov    $0x0,%edx
  80073b:	f7 75 ac             	divl   -0x54(%ebp)
  80073e:	8b 45 a8             	mov    -0x58(%ebp),%eax
  800741:	29 d0                	sub    %edx,%eax
  800743:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 4*Mega - kilo;
  800746:	c7 45 e4 00 fc 3f 00 	movl   $0x3ffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  80074d:	c7 45 a4 00 10 00 00 	movl   $0x1000,-0x5c(%ebp)
  800754:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800757:	8b 45 a4             	mov    -0x5c(%ebp),%eax
  80075a:	01 d0                	add    %edx,%eax
  80075c:	48                   	dec    %eax
  80075d:	89 45 a0             	mov    %eax,-0x60(%ebp)
  800760:	8b 45 a0             	mov    -0x60(%ebp),%eax
  800763:	ba 00 00 00 00       	mov    $0x0,%edx
  800768:	f7 75 a4             	divl   -0x5c(%ebp)
  80076b:	8b 45 a0             	mov    -0x60(%ebp),%eax
  80076e:	29 d0                	sub    %edx,%eax
  800770:	89 c2                	mov    %eax,%edx
  800772:	a1 48 72 94 00       	mov    0x947248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 72 94 00       	mov    0x947250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 72 94 00       	mov    0x947250,%eax
  8007a4:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 72 94 00       	mov    0x947250,%eax
  8007bc:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  8007c3:	a1 50 72 94 00       	mov    0x947250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 6c 4e 80 00       	push   $0x804e6c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 c9 1d 00 00       	call   8025a5 <cprintf_colored>
  8007dc:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  8007df:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8007e3:	74 04                	je     8007e9 <initial_page_allocations+0x3e3>
  8007e5:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  8007e9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
//		cprintf("%~allocation#%d with size %x is DONE\n", allocIndex, size);

		//1 MB
		allocIndex = 4;
  8007f0:	c7 05 50 72 94 00 04 	movl   $0x4,0x947250
  8007f7:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8007fa:	c7 45 9c 00 10 00 00 	movl   $0x1000,-0x64(%ebp)
  800801:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800804:	8b 45 9c             	mov    -0x64(%ebp),%eax
  800807:	01 d0                	add    %edx,%eax
  800809:	48                   	dec    %eax
  80080a:	89 45 98             	mov    %eax,-0x68(%ebp)
  80080d:	8b 45 98             	mov    -0x68(%ebp),%eax
  800810:	ba 00 00 00 00       	mov    $0x0,%edx
  800815:	f7 75 9c             	divl   -0x64(%ebp)
  800818:	8b 45 98             	mov    -0x68(%ebp),%eax
  80081b:	29 d0                	sub    %edx,%eax
  80081d:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 3*kilo;
  800820:	c7 45 e4 00 f4 0f 00 	movl   $0xff400,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800827:	c7 45 94 00 10 00 00 	movl   $0x1000,-0x6c(%ebp)
  80082e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800831:	8b 45 94             	mov    -0x6c(%ebp),%eax
  800834:	01 d0                	add    %edx,%eax
  800836:	48                   	dec    %eax
  800837:	89 45 90             	mov    %eax,-0x70(%ebp)
  80083a:	8b 45 90             	mov    -0x70(%ebp),%eax
  80083d:	ba 00 00 00 00       	mov    $0x0,%edx
  800842:	f7 75 94             	divl   -0x6c(%ebp)
  800845:	8b 45 90             	mov    -0x70(%ebp),%eax
  800848:	29 d0                	sub    %edx,%eax
  80084a:	89 c2                	mov    %eax,%edx
  80084c:	a1 48 72 94 00       	mov    0x947248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 72 94 00       	mov    0x947250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 72 94 00       	mov    0x947250,%eax
  80087e:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 72 94 00       	mov    0x947250,%eax
  800896:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  80089d:	a1 50 72 94 00       	mov    0x947250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 6c 4e 80 00       	push   $0x804e6c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 ef 1c 00 00       	call   8025a5 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 72 94 00 05 	movl   $0x5,0x947250
  8008d1:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8008d4:	c7 45 8c 00 10 00 00 	movl   $0x1000,-0x74(%ebp)
  8008db:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008de:	8b 45 8c             	mov    -0x74(%ebp),%eax
  8008e1:	01 d0                	add    %edx,%eax
  8008e3:	48                   	dec    %eax
  8008e4:	89 45 88             	mov    %eax,-0x78(%ebp)
  8008e7:	8b 45 88             	mov    -0x78(%ebp),%eax
  8008ea:	ba 00 00 00 00       	mov    $0x0,%edx
  8008ef:	f7 75 8c             	divl   -0x74(%ebp)
  8008f2:	8b 45 88             	mov    -0x78(%ebp),%eax
  8008f5:	29 d0                	sub    %edx,%eax
  8008f7:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 2*kilo;
  8008fa:	c7 45 e4 00 f8 0f 00 	movl   $0xff800,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800901:	c7 45 84 00 10 00 00 	movl   $0x1000,-0x7c(%ebp)
  800908:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80090b:	8b 45 84             	mov    -0x7c(%ebp),%eax
  80090e:	01 d0                	add    %edx,%eax
  800910:	48                   	dec    %eax
  800911:	89 45 80             	mov    %eax,-0x80(%ebp)
  800914:	8b 45 80             	mov    -0x80(%ebp),%eax
  800917:	ba 00 00 00 00       	mov    $0x0,%edx
  80091c:	f7 75 84             	divl   -0x7c(%ebp)
  80091f:	8b 45 80             	mov    -0x80(%ebp),%eax
  800922:	29 d0                	sub    %edx,%eax
  800924:	89 c2                	mov    %eax,%edx
  800926:	a1 48 72 94 00       	mov    0x947248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 72 94 00       	mov    0x947250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 72 94 00       	mov    0x947250,%eax
  800958:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 72 94 00       	mov    0x947250,%eax
  800970:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800977:	a1 50 72 94 00       	mov    0x947250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 6c 4e 80 00       	push   $0x804e6c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 15 1c 00 00       	call   8025a5 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 72 94 00 06 	movl   $0x6,0x947250
  8009ab:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  8009ae:	c7 85 7c ff ff ff 00 	movl   $0x1000,-0x84(%ebp)
  8009b5:	10 00 00 
  8009b8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009bb:	8b 85 7c ff ff ff    	mov    -0x84(%ebp),%eax
  8009c1:	01 d0                	add    %edx,%eax
  8009c3:	48                   	dec    %eax
  8009c4:	89 85 78 ff ff ff    	mov    %eax,-0x88(%ebp)
  8009ca:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  8009d0:	ba 00 00 00 00       	mov    $0x0,%edx
  8009d5:	f7 b5 7c ff ff ff    	divl   -0x84(%ebp)
  8009db:	8b 85 78 ff ff ff    	mov    -0x88(%ebp),%eax
  8009e1:	29 d0                	sub    %edx,%eax
  8009e3:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 1*Mega - 1*kilo;
  8009e6:	c7 45 e4 00 fc 0f 00 	movl   $0xffc00,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  8009ed:	c7 85 74 ff ff ff 00 	movl   $0x1000,-0x8c(%ebp)
  8009f4:	10 00 00 
  8009f7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009fa:	8b 85 74 ff ff ff    	mov    -0x8c(%ebp),%eax
  800a00:	01 d0                	add    %edx,%eax
  800a02:	48                   	dec    %eax
  800a03:	89 85 70 ff ff ff    	mov    %eax,-0x90(%ebp)
  800a09:	8b 85 70 ff ff ff    	mov    -0x90(%ebp),%eax
  800a0f:	ba 00 00 00 00       	mov    $0x0,%edx
  800a14:	f7 b5 74 ff ff ff    	divl   -0x8c(%ebp)
  800a1a:	8b 85 70 ff ff ff    	mov    -0x90(%ebp),%eax
  800a20:	29 d0                	sub    %edx,%eax
  800a22:	89 c2                	mov    %eax,%edx
  800a24:	a1 48 72 94 00       	mov    0x947248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 72 94 00       	mov    0x947250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 72 94 00       	mov    0x947250,%eax
  800a56:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 72 94 00       	mov    0x947250,%eax
  800a6e:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800a75:	a1 50 72 94 00       	mov    0x947250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 6c 4e 80 00       	push   $0x804e6c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 17 1b 00 00       	call   8025a5 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 72 94 00 07 	movl   $0x7,0x947250
  800aa9:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800aac:	c7 85 6c ff ff ff 00 	movl   $0x1000,-0x94(%ebp)
  800ab3:	10 00 00 
  800ab6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800ab9:	8b 85 6c ff ff ff    	mov    -0x94(%ebp),%eax
  800abf:	01 d0                	add    %edx,%eax
  800ac1:	48                   	dec    %eax
  800ac2:	89 85 68 ff ff ff    	mov    %eax,-0x98(%ebp)
  800ac8:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  800ace:	ba 00 00 00 00       	mov    $0x0,%edx
  800ad3:	f7 b5 6c ff ff ff    	divl   -0x94(%ebp)
  800ad9:	8b 85 68 ff ff ff    	mov    -0x98(%ebp),%eax
  800adf:	29 d0                	sub    %edx,%eax
  800ae1:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  800ae4:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800aeb:	c7 85 64 ff ff ff 00 	movl   $0x1000,-0x9c(%ebp)
  800af2:	10 00 00 
  800af5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800af8:	8b 85 64 ff ff ff    	mov    -0x9c(%ebp),%eax
  800afe:	01 d0                	add    %edx,%eax
  800b00:	48                   	dec    %eax
  800b01:	89 85 60 ff ff ff    	mov    %eax,-0xa0(%ebp)
  800b07:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
  800b0d:	ba 00 00 00 00       	mov    $0x0,%edx
  800b12:	f7 b5 64 ff ff ff    	divl   -0x9c(%ebp)
  800b18:	8b 85 60 ff ff ff    	mov    -0xa0(%ebp),%eax
  800b1e:	29 d0                	sub    %edx,%eax
  800b20:	89 c2                	mov    %eax,%edx
  800b22:	a1 48 72 94 00       	mov    0x947248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 72 94 00       	mov    0x947250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 72 94 00       	mov    0x947250,%eax
  800b54:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 72 94 00       	mov    0x947250,%eax
  800b6c:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800b73:	a1 50 72 94 00       	mov    0x947250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 6c 4e 80 00       	push   $0x804e6c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 19 1a 00 00       	call   8025a5 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 72 94 00 08 	movl   $0x8,0x947250
  800ba7:	00 00 00 
		expectedVA += ROUNDUP(size, PAGE_SIZE);
  800baa:	c7 85 5c ff ff ff 00 	movl   $0x1000,-0xa4(%ebp)
  800bb1:	10 00 00 
  800bb4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800bb7:	8b 85 5c ff ff ff    	mov    -0xa4(%ebp),%eax
  800bbd:	01 d0                	add    %edx,%eax
  800bbf:	48                   	dec    %eax
  800bc0:	89 85 58 ff ff ff    	mov    %eax,-0xa8(%ebp)
  800bc6:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  800bcc:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd1:	f7 b5 5c ff ff ff    	divl   -0xa4(%ebp)
  800bd7:	8b 85 58 ff ff ff    	mov    -0xa8(%ebp),%eax
  800bdd:	29 d0                	sub    %edx,%eax
  800bdf:	01 45 e8             	add    %eax,-0x18(%ebp)
		size = 2*Mega ;
  800be2:	c7 45 e4 00 00 20 00 	movl   $0x200000,-0x1c(%ebp)
		totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800be9:	c7 85 54 ff ff ff 00 	movl   $0x1000,-0xac(%ebp)
  800bf0:	10 00 00 
  800bf3:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800bf6:	8b 85 54 ff ff ff    	mov    -0xac(%ebp),%eax
  800bfc:	01 d0                	add    %edx,%eax
  800bfe:	48                   	dec    %eax
  800bff:	89 85 50 ff ff ff    	mov    %eax,-0xb0(%ebp)
  800c05:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  800c0b:	ba 00 00 00 00       	mov    $0x0,%edx
  800c10:	f7 b5 54 ff ff ff    	divl   -0xac(%ebp)
  800c16:	8b 85 50 ff ff ff    	mov    -0xb0(%ebp),%eax
  800c1c:	29 d0                	sub    %edx,%eax
  800c1e:	89 c2                	mov    %eax,%edx
  800c20:	a1 48 72 94 00       	mov    0x947248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 72 94 00       	mov    %eax,0x947248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 72 94 00       	mov    0x947250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 72 94 00       	mov    0x947250,%eax
  800c52:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 72 94 00       	mov    0x947250,%eax
  800c6a:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800c71:	a1 50 72 94 00       	mov    0x947250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 6c 4e 80 00       	push   $0x804e6c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 1b 19 00 00       	call   8025a5 <cprintf_colored>
  800c8a:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800c8d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800c91:	74 04                	je     800c97 <initial_page_allocations+0x891>
  800c93:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800c97:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//ALLOCATIONS OF KILO BYTES
		{
			//3 KB
			allocIndex = 9;
  800c9e:	c7 05 50 72 94 00 09 	movl   $0x9,0x947250
  800ca5:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800ca8:	c7 85 4c ff ff ff 00 	movl   $0x1000,-0xb4(%ebp)
  800caf:	10 00 00 
  800cb2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800cb5:	8b 85 4c ff ff ff    	mov    -0xb4(%ebp),%eax
  800cbb:	01 d0                	add    %edx,%eax
  800cbd:	48                   	dec    %eax
  800cbe:	89 85 48 ff ff ff    	mov    %eax,-0xb8(%ebp)
  800cc4:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  800cca:	ba 00 00 00 00       	mov    $0x0,%edx
  800ccf:	f7 b5 4c ff ff ff    	divl   -0xb4(%ebp)
  800cd5:	8b 85 48 ff ff ff    	mov    -0xb8(%ebp),%eax
  800cdb:	29 d0                	sub    %edx,%eax
  800cdd:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 3*kilo ;
  800ce0:	c7 45 e4 00 0c 00 00 	movl   $0xc00,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800ce7:	c7 85 44 ff ff ff 00 	movl   $0x1000,-0xbc(%ebp)
  800cee:	10 00 00 
  800cf1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800cf4:	8b 85 44 ff ff ff    	mov    -0xbc(%ebp),%eax
  800cfa:	01 d0                	add    %edx,%eax
  800cfc:	48                   	dec    %eax
  800cfd:	89 85 40 ff ff ff    	mov    %eax,-0xc0(%ebp)
  800d03:	8b 85 40 ff ff ff    	mov    -0xc0(%ebp),%eax
  800d09:	ba 00 00 00 00       	mov    $0x0,%edx
  800d0e:	f7 b5 44 ff ff ff    	divl   -0xbc(%ebp)
  800d14:	8b 85 40 ff ff ff    	mov    -0xc0(%ebp),%eax
  800d1a:	29 d0                	sub    %edx,%eax
  800d1c:	89 c2                	mov    %eax,%edx
  800d1e:	a1 48 72 94 00       	mov    0x947248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 72 94 00       	mov    0x947250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 72 94 00       	mov    0x947250,%eax
  800d50:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 72 94 00       	mov    0x947250,%eax
  800d68:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800d6f:	a1 50 72 94 00       	mov    0x947250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 6c 4e 80 00       	push   $0x804e6c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 1d 18 00 00       	call   8025a5 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 72 94 00 0a 	movl   $0xa,0x947250
  800d92:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800d95:	c7 85 3c ff ff ff 00 	movl   $0x1000,-0xc4(%ebp)
  800d9c:	10 00 00 
  800d9f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800da2:	8b 85 3c ff ff ff    	mov    -0xc4(%ebp),%eax
  800da8:	01 d0                	add    %edx,%eax
  800daa:	48                   	dec    %eax
  800dab:	89 85 38 ff ff ff    	mov    %eax,-0xc8(%ebp)
  800db1:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800db7:	ba 00 00 00 00       	mov    $0x0,%edx
  800dbc:	f7 b5 3c ff ff ff    	divl   -0xc4(%ebp)
  800dc2:	8b 85 38 ff ff ff    	mov    -0xc8(%ebp),%eax
  800dc8:	29 d0                	sub    %edx,%eax
  800dca:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 5*kilo ;
  800dcd:	c7 45 e4 00 14 00 00 	movl   $0x1400,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800dd4:	c7 85 34 ff ff ff 00 	movl   $0x1000,-0xcc(%ebp)
  800ddb:	10 00 00 
  800dde:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800de1:	8b 85 34 ff ff ff    	mov    -0xcc(%ebp),%eax
  800de7:	01 d0                	add    %edx,%eax
  800de9:	48                   	dec    %eax
  800dea:	89 85 30 ff ff ff    	mov    %eax,-0xd0(%ebp)
  800df0:	8b 85 30 ff ff ff    	mov    -0xd0(%ebp),%eax
  800df6:	ba 00 00 00 00       	mov    $0x0,%edx
  800dfb:	f7 b5 34 ff ff ff    	divl   -0xcc(%ebp)
  800e01:	8b 85 30 ff ff ff    	mov    -0xd0(%ebp),%eax
  800e07:	29 d0                	sub    %edx,%eax
  800e09:	89 c2                	mov    %eax,%edx
  800e0b:	a1 48 72 94 00       	mov    0x947248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 72 94 00       	mov    0x947250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 72 94 00       	mov    0x947250,%eax
  800e3d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 72 94 00       	mov    0x947250,%eax
  800e55:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800e5c:	a1 50 72 94 00       	mov    0x947250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 6c 4e 80 00       	push   $0x804e6c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 30 17 00 00       	call   8025a5 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 72 94 00 0b 	movl   $0xb,0x947250
  800e7f:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800e82:	c7 85 2c ff ff ff 00 	movl   $0x1000,-0xd4(%ebp)
  800e89:	10 00 00 
  800e8c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800e8f:	8b 85 2c ff ff ff    	mov    -0xd4(%ebp),%eax
  800e95:	01 d0                	add    %edx,%eax
  800e97:	48                   	dec    %eax
  800e98:	89 85 28 ff ff ff    	mov    %eax,-0xd8(%ebp)
  800e9e:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
  800ea4:	ba 00 00 00 00       	mov    $0x0,%edx
  800ea9:	f7 b5 2c ff ff ff    	divl   -0xd4(%ebp)
  800eaf:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
  800eb5:	29 d0                	sub    %edx,%eax
  800eb7:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 3*kilo ;
  800eba:	c7 45 e4 00 0c 00 00 	movl   $0xc00,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800ec1:	c7 85 24 ff ff ff 00 	movl   $0x1000,-0xdc(%ebp)
  800ec8:	10 00 00 
  800ecb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800ece:	8b 85 24 ff ff ff    	mov    -0xdc(%ebp),%eax
  800ed4:	01 d0                	add    %edx,%eax
  800ed6:	48                   	dec    %eax
  800ed7:	89 85 20 ff ff ff    	mov    %eax,-0xe0(%ebp)
  800edd:	8b 85 20 ff ff ff    	mov    -0xe0(%ebp),%eax
  800ee3:	ba 00 00 00 00       	mov    $0x0,%edx
  800ee8:	f7 b5 24 ff ff ff    	divl   -0xdc(%ebp)
  800eee:	8b 85 20 ff ff ff    	mov    -0xe0(%ebp),%eax
  800ef4:	29 d0                	sub    %edx,%eax
  800ef6:	89 c2                	mov    %eax,%edx
  800ef8:	a1 48 72 94 00       	mov    0x947248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 72 94 00       	mov    0x947250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 72 94 00       	mov    0x947250,%eax
  800f2a:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 72 94 00       	mov    0x947250,%eax
  800f42:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  800f49:	a1 50 72 94 00       	mov    0x947250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 6c 4e 80 00       	push   $0x804e6c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 43 16 00 00       	call   8025a5 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 72 94 00 0c 	movl   $0xc,0x947250
  800f6c:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  800f6f:	c7 85 1c ff ff ff 00 	movl   $0x1000,-0xe4(%ebp)
  800f76:	10 00 00 
  800f79:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800f7c:	8b 85 1c ff ff ff    	mov    -0xe4(%ebp),%eax
  800f82:	01 d0                	add    %edx,%eax
  800f84:	48                   	dec    %eax
  800f85:	89 85 18 ff ff ff    	mov    %eax,-0xe8(%ebp)
  800f8b:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
  800f91:	ba 00 00 00 00       	mov    $0x0,%edx
  800f96:	f7 b5 1c ff ff ff    	divl   -0xe4(%ebp)
  800f9c:	8b 85 18 ff ff ff    	mov    -0xe8(%ebp),%eax
  800fa2:	29 d0                	sub    %edx,%eax
  800fa4:	01 45 e8             	add    %eax,-0x18(%ebp)
			size = 9*kilo ;
  800fa7:	c7 45 e4 00 24 00 00 	movl   $0x2400,-0x1c(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  800fae:	c7 85 14 ff ff ff 00 	movl   $0x1000,-0xec(%ebp)
  800fb5:	10 00 00 
  800fb8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800fbb:	8b 85 14 ff ff ff    	mov    -0xec(%ebp),%eax
  800fc1:	01 d0                	add    %edx,%eax
  800fc3:	48                   	dec    %eax
  800fc4:	89 85 10 ff ff ff    	mov    %eax,-0xf0(%ebp)
  800fca:	8b 85 10 ff ff ff    	mov    -0xf0(%ebp),%eax
  800fd0:	ba 00 00 00 00       	mov    $0x0,%edx
  800fd5:	f7 b5 14 ff ff ff    	divl   -0xec(%ebp)
  800fdb:	8b 85 10 ff ff ff    	mov    -0xf0(%ebp),%eax
  800fe1:	29 d0                	sub    %edx,%eax
  800fe3:	89 c2                	mov    %eax,%edx
  800fe5:	a1 48 72 94 00       	mov    0x947248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 72 94 00       	mov    %eax,0x947248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 72 94 00       	mov    0x947250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 72 94 00       	mov    0x947250,%eax
  801017:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 72 94 00       	mov    0x947250,%eax
  80102f:	8b 14 85 20 70 80 00 	mov    0x807020(,%eax,4),%edx
  801036:	a1 50 72 94 00       	mov    0x947250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 6c 4e 80 00       	push   $0x804e6c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 56 15 00 00       	call   8025a5 <cprintf_colored>
  80104f:	83 c4 20             	add    $0x20,%esp
		}
		if (correct) eval += 15;
  801052:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801056:	74 04                	je     80105c <initial_page_allocations+0xc56>
  801058:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
		correct = 1;
  80105c:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	}
	//Insufficient space
	cprintf_colored(TEXT_cyan,"%~\n	1.2 Insufficient Space\n");
  801063:	83 ec 08             	sub    $0x8,%esp
  801066:	68 be 4e 80 00       	push   $0x804ebe
  80106b:	6a 03                	push   $0x3
  80106d:	e8 33 15 00 00       	call   8025a5 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 72 94 00 0d 	movl   $0xd,0x947250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 7a 2c 00 00       	call   803d05 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 ba 2c 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 72 94 00       	mov    0x947248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 72 94 00    	mov    0x947250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 3b 25 00 00       	call   803601 <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 70 80 00 	mov    %eax,0x807020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 72 94 00       	mov    0x947250,%eax
  8010d5:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 72 94 00       	mov    0x947250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 dc 4e 80 00       	push   $0x804edc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 a9 14 00 00       	call   8025a5 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 4c 2c 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 72 94 00       	mov    0x947250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 18 4f 80 00       	push   $0x804f18
  801121:	6a 0c                	push   $0xc
  801123:	e8 7d 14 00 00       	call   8025a5 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 d5 2b 00 00       	call   803d05 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 72 94 00       	mov    0x947250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 88 4f 80 00       	push   $0x804f88
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 51 14 00 00       	call   8025a5 <cprintf_colored>
  801154:	83 c4 10             	add    $0x10,%esp
	}
	if (correct)	eval+=10 ;
  801157:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80115b:	74 04                	je     801161 <initial_page_allocations+0xd5b>
  80115d:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)

	return eval;
  801161:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801164:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801167:	5b                   	pop    %ebx
  801168:	5f                   	pop    %edi
  801169:	5d                   	pop    %ebp
  80116a:	c3                   	ret    

0080116b <allocSpaceInBlockAlloc>:
int numOfAllocBlocksPerSize[numOfLevels] = {0};
int numOfAllocPages = 0;
int numOfAllocBlocks = 0;

bool allocSpaceInBlockAlloc(int index, uint32 size, uint32 level, uint32 expectedVA)
{
  80116b:	55                   	push   %ebp
  80116c:	89 e5                	mov    %esp,%ebp
  80116e:	83 ec 28             	sub    $0x28,%esp
	int is_correct = 1;
  801171:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	void *va ;
	//allocate a new block with the curSize
	{
		va = malloc(size);
  801178:	83 ec 0c             	sub    $0xc,%esp
  80117b:	ff 75 0c             	pushl  0xc(%ebp)
  80117e:	e8 7e 24 00 00       	call   803601 <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 72 80 00 	mov    %edx,0x807200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 72 90 00       	add    $0x907200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 72 80 00 	mov    0x807200(,%eax,4),%edx
  8011b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011bb:	01 c0                	add    %eax,%eax
  8011bd:	01 c2                	add    %eax,%edx
  8011bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c2:	66 89 02             	mov    %ax,(%edx)
		startBlockVAs[index] = va;
		levelOfEachAllocBlock[index] = level;
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011c5:	ff 45 f0             	incl   -0x10(%ebp)
  8011c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011cb:	d1 e8                	shr    %eax
  8011cd:	89 c2                	mov    %eax,%edx
  8011cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011d2:	39 c2                	cmp    %eax,%edx
  8011d4:	77 d8                	ja     8011ae <allocSpaceInBlockAlloc+0x43>
	{
		startBlockVAs[index][i] = index;
	}

	numOfAllocBlocksPerSize[level]++ ;
  8011d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d9:	8b 04 85 00 72 94 00 	mov    0x947200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 72 94 00 	mov    %edx,0x947200(,%eax,4)

	if (is_correct && ROUNDDOWN((uint32)va, PAGE_SIZE) != expectedVA)
  8011ed:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8011f1:	74 41                	je     801234 <allocSpaceInBlockAlloc+0xc9>
  8011f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8011f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8011fc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801201:	3b 45 14             	cmp    0x14(%ebp),%eax
  801204:	74 2e                	je     801234 <allocSpaceInBlockAlloc+0xc9>
	{
		is_correct = 0;
  801206:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~allocSpaceInBlockAlloc() alloc%d: WRONG! VA is not correct. Expected VA = %x, Actual VA = %x\n", index, expectedVA, ROUNDDOWN((uint32)va, PAGE_SIZE));
  80120d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801210:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801213:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801216:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80121b:	83 ec 0c             	sub    $0xc,%esp
  80121e:	50                   	push   %eax
  80121f:	ff 75 14             	pushl  0x14(%ebp)
  801222:	ff 75 08             	pushl  0x8(%ebp)
  801225:	68 d0 4f 80 00       	push   $0x804fd0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 74 13 00 00       	call   8025a5 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 72 80 00 	mov    0x807200(,%eax,4),%eax
  80123e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  801241:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801244:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801249:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (sys_check_WS_list(expectedVAs, 1, 0, 2) != 1)
  80124c:	6a 02                	push   $0x2
  80124e:	6a 00                	push   $0x0
  801250:	6a 01                	push   $0x1
  801252:	8d 45 dc             	lea    -0x24(%ebp),%eax
  801255:	50                   	push   %eax
  801256:	e8 35 2e 00 00       	call   804090 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 30 50 80 00       	push   $0x805030
  801275:	6a 0c                	push   $0xc
  801277:	e8 29 13 00 00       	call   8025a5 <cprintf_colored>
  80127c:	83 c4 10             	add    $0x10,%esp

	return is_correct;
  80127f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801282:	c9                   	leave  
  801283:	c3                   	ret    

00801284 <initial_block_allocations>:

int initial_block_allocations()
{
  801284:	55                   	push   %ebp
  801285:	89 e5                	mov    %esp,%ebp
  801287:	53                   	push   %ebx
  801288:	83 ec 74             	sub    $0x74,%esp
	memset(numOfAllocBlocksPerSize, 0, numOfLevels * sizeof(int)) ;
  80128b:	83 ec 04             	sub    $0x4,%esp
  80128e:	6a 30                	push   $0x30
  801290:	6a 00                	push   $0x0
  801292:	68 00 72 94 00       	push   $0x947200
  801297:	e8 a3 1b 00 00       	call   802e3f <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 72 94 00 00 	movl   $0x0,0x947230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 49 2a 00 00       	call   803d05 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 8c 2a 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  8012c4:	89 45 c8             	mov    %eax,-0x38(%ebp)
	uint32 currentVA = USER_HEAP_START;
  8012c7:	c7 45 ec 00 00 00 80 	movl   $0x80000000,-0x14(%ebp)

	void *va ;
	int idx = 0, size = 0, level = 0;
  8012ce:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8012d5:	c7 45 c4 00 00 00 00 	movl   $0x0,-0x3c(%ebp)
  8012dc:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
	//====================================================================//
	/*0: Allocate two blocks with size 16B & 32B*/
	cprintf_colored(TEXT_cyan, "%~\n	1.0: 0: Allocate two blocks with size 16B & 32B\n\n") ;
  8012e3:	83 ec 08             	sub    $0x8,%esp
  8012e6:	68 74 50 80 00       	push   $0x805074
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 b3 12 00 00       	call   8025a5 <cprintf_colored>
  8012f2:	83 c4 10             	add    $0x10,%esp
	level = 4;
  8012f5:	c7 45 c0 04 00 00 00 	movl   $0x4,-0x40(%ebp)
	size = BLOCK_SIZE(level) - META_DATA_SIZE;
  8012fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8012ff:	ba 01 00 00 00       	mov    $0x1,%edx
  801304:	88 c1                	mov    %al,%cl
  801306:	d3 e2                	shl    %cl,%edx
  801308:	89 d0                	mov    %edx,%eax
  80130a:	83 e8 0a             	sub    $0xa,%eax
  80130d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	is_correct = allocSpaceInBlockAlloc(idx++, size, level, currentVA);
  801310:	8b 4d c0             	mov    -0x40(%ebp),%ecx
  801313:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  801316:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801319:	8d 58 01             	lea    0x1(%eax),%ebx
  80131c:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  80131f:	ff 75 ec             	pushl  -0x14(%ebp)
  801322:	51                   	push   %ecx
  801323:	52                   	push   %edx
  801324:	50                   	push   %eax
  801325:	e8 41 fe ff ff       	call   80116b <allocSpaceInBlockAlloc>
  80132a:	83 c4 10             	add    $0x10,%esp
  80132d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (!is_correct) panic("First block allocation FAILED!");
  801330:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801334:	75 17                	jne    80134d <initial_block_allocations+0xc9>
  801336:	83 ec 04             	sub    $0x4,%esp
  801339:	68 ac 50 80 00       	push   $0x8050ac
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 cb 50 80 00       	push   $0x8050cb
  801348:	e8 5d 0f 00 00       	call   8022aa <_panic>

	level = 5;
  80134d:	c7 45 c0 05 00 00 00 	movl   $0x5,-0x40(%ebp)
	size = BLOCK_SIZE(level) - META_DATA_SIZE;
  801354:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801357:	ba 01 00 00 00       	mov    $0x1,%edx
  80135c:	88 c1                	mov    %al,%cl
  80135e:	d3 e2                	shl    %cl,%edx
  801360:	89 d0                	mov    %edx,%eax
  801362:	83 e8 0a             	sub    $0xa,%eax
  801365:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	is_correct = allocSpaceInBlockAlloc(idx++, size, level, currentVA);
  801368:	8b 4d c0             	mov    -0x40(%ebp),%ecx
  80136b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80136e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801371:	8d 58 01             	lea    0x1(%eax),%ebx
  801374:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  801377:	ff 75 ec             	pushl  -0x14(%ebp)
  80137a:	51                   	push   %ecx
  80137b:	52                   	push   %edx
  80137c:	50                   	push   %eax
  80137d:	e8 e9 fd ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801382:	83 c4 10             	add    $0x10,%esp
  801385:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (!is_correct) panic("Second block allocation FAILED!");
  801388:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80138c:	75 17                	jne    8013a5 <initial_block_allocations+0x121>
  80138e:	83 ec 04             	sub    $0x4,%esp
  801391:	68 e8 50 80 00       	push   $0x8050e8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 cb 50 80 00       	push   $0x8050cb
  8013a0:	e8 05 0f 00 00       	call   8022aa <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 08 51 80 00       	push   $0x805108
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 f1 11 00 00       	call   8025a5 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 72 94 00       	mov    0x9472bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 72 94 00       	mov    0x9472ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 60 51 80 00       	push   $0x805160
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 b6 11 00 00       	call   8025a5 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 72 94 00       	mov    0x947210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 72 94 00       	mov    %eax,0x947210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 72 94 00       	mov    0x947214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 72 94 00       	mov    %eax,0x947214
	numOfAllocPages++;
  801408:	a1 30 72 94 00       	mov    0x947230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 72 94 00       	mov    %eax,0x947230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 ac 51 80 00       	push   $0x8051ac
  801425:	6a 03                	push   $0x3
  801427:	e8 79 11 00 00       	call   8025a5 <cprintf_colored>
  80142c:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
  80142f:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801436:	c7 45 e4 04 00 00 00 	movl   $0x4,-0x1c(%ebp)
  80143d:	eb 4d                	jmp    80148c <initial_block_allocations+0x208>
		{
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
  80143f:	83 7d e4 05          	cmpl   $0x5,-0x1c(%ebp)
  801443:	74 43                	je     801488 <initial_block_allocations+0x204>
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
  801445:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801448:	ba 01 00 00 00       	mov    $0x1,%edx
  80144d:	88 c1                	mov    %al,%cl
  80144f:	d3 e2                	shl    %cl,%edx
  801451:	89 d0                	mov    %edx,%eax
  801453:	83 e8 0a             	sub    $0xa,%eax
  801456:	89 45 b4             	mov    %eax,-0x4c(%ebp)
			bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
  801459:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
  80145c:	8b 55 b4             	mov    -0x4c(%ebp),%edx
  80145f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801462:	8d 58 01             	lea    0x1(%eax),%ebx
  801465:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  801468:	ff 75 ec             	pushl  -0x14(%ebp)
  80146b:	51                   	push   %ecx
  80146c:	52                   	push   %edx
  80146d:	50                   	push   %eax
  80146e:	e8 f8 fc ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801473:	83 c4 10             	add    $0x10,%esp
  801476:	89 45 b0             	mov    %eax,-0x50(%ebp)
			if (res == 0) { is_correct = 0; }
  801479:	83 7d b0 00          	cmpl   $0x0,-0x50(%ebp)
  80147d:	75 0a                	jne    801489 <initial_block_allocations+0x205>
  80147f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801486:	eb 01                	jmp    801489 <initial_block_allocations+0x205>
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
		{
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
  801488:	90                   	nop
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801489:	ff 45 e4             	incl   -0x1c(%ebp)
  80148c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  801490:	7e ad                	jle    80143f <initial_block_allocations+0x1bb>
			if (l == 5) continue; //skip this level since it has no free blocks due to the previous 16B & 32B alloc's
			int curSize = BLOCK_SIZE(l) - META_DATA_SIZE ;
			bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
			if (res == 0) { is_correct = 0; }
		}
		if (is_correct) eval += 20;
  801492:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801496:	74 04                	je     80149c <initial_block_allocations+0x218>
  801498:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	//====================================================================//
	/*3: For each possible block size, allocate all, except one, blocks from one page */
	cprintf_colored(TEXT_cyan, "%~\n	1.3: For each possible block size, allocate all, except one, blocks from one page\n\n") ;
  80149c:	83 ec 08             	sub    $0x8,%esp
  80149f:	68 ec 51 80 00       	push   $0x8051ec
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 fa 10 00 00       	call   8025a5 <cprintf_colored>
  8014ab:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  8014ae:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8014b5:	c7 45 e0 04 00 00 00 	movl   $0x4,-0x20(%ebp)
  8014bc:	eb 7d                	jmp    80153b <initial_block_allocations+0x2b7>
		{
			int curSize = BLOCK_SIZE(l)  ;
  8014be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8014c1:	ba 01 00 00 00       	mov    $0x1,%edx
  8014c6:	88 c1                	mov    %al,%cl
  8014c8:	d3 e2                	shl    %cl,%edx
  8014ca:	89 d0                	mov    %edx,%eax
  8014cc:	89 45 ac             	mov    %eax,-0x54(%ebp)
			int maxNumOfBlksAtCurPage = PAGE_SIZE / curSize;
  8014cf:	b8 00 10 00 00       	mov    $0x1000,%eax
  8014d4:	99                   	cltd   
  8014d5:	f7 7d ac             	idivl  -0x54(%ebp)
  8014d8:	89 45 a8             	mov    %eax,-0x58(%ebp)
			curSize -= META_DATA_SIZE;
  8014db:	8b 45 ac             	mov    -0x54(%ebp),%eax
  8014de:	83 e8 0a             	sub    $0xa,%eax
  8014e1:	89 45 ac             	mov    %eax,-0x54(%ebp)

			numOfAllocPages++; currentVA += PAGE_SIZE;
  8014e4:	a1 30 72 94 00       	mov    0x947230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 72 94 00       	mov    %eax,0x947230
  8014ef:	81 45 ec 00 10 00 00 	addl   $0x1000,-0x14(%ebp)

			for (int b = 0; b < maxNumOfBlksAtCurPage - 1; ++b)
  8014f6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
  8014fd:	eb 30                	jmp    80152f <initial_block_allocations+0x2ab>
			{
				bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
  8014ff:	8b 4d e0             	mov    -0x20(%ebp),%ecx
  801502:	8b 55 ac             	mov    -0x54(%ebp),%edx
  801505:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801508:	8d 58 01             	lea    0x1(%eax),%ebx
  80150b:	89 5d e8             	mov    %ebx,-0x18(%ebp)
  80150e:	ff 75 ec             	pushl  -0x14(%ebp)
  801511:	51                   	push   %ecx
  801512:	52                   	push   %edx
  801513:	50                   	push   %eax
  801514:	e8 52 fc ff ff       	call   80116b <allocSpaceInBlockAlloc>
  801519:	83 c4 10             	add    $0x10,%esp
  80151c:	89 45 a4             	mov    %eax,-0x5c(%ebp)
				if (res == 0) { is_correct = 0; }
  80151f:	83 7d a4 00          	cmpl   $0x0,-0x5c(%ebp)
  801523:	75 07                	jne    80152c <initial_block_allocations+0x2a8>
  801525:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			int maxNumOfBlksAtCurPage = PAGE_SIZE / curSize;
			curSize -= META_DATA_SIZE;

			numOfAllocPages++; currentVA += PAGE_SIZE;

			for (int b = 0; b < maxNumOfBlksAtCurPage - 1; ++b)
  80152c:	ff 45 dc             	incl   -0x24(%ebp)
  80152f:	8b 45 a8             	mov    -0x58(%ebp),%eax
  801532:	48                   	dec    %eax
  801533:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801536:	7f c7                	jg     8014ff <initial_block_allocations+0x27b>
	//====================================================================//
	/*3: For each possible block size, allocate all, except one, blocks from one page */
	cprintf_colored(TEXT_cyan, "%~\n	1.3: For each possible block size, allocate all, except one, blocks from one page\n\n") ;
	{
		is_correct = 1;
		for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  801538:	ff 45 e0             	incl   -0x20(%ebp)
  80153b:	83 7d e0 0b          	cmpl   $0xb,-0x20(%ebp)
  80153f:	0f 8e 79 ff ff ff    	jle    8014be <initial_block_allocations+0x23a>
				bool res = allocSpaceInBlockAlloc(idx++, curSize, l, currentVA);
				if (res == 0) { is_correct = 0; }
			}

		}
		if (is_correct) eval += 30;
  801545:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801549:	74 04                	je     80154f <initial_block_allocations+0x2cb>
  80154b:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)
	}

	//====================================================================//
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
  80154f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801552:	a3 34 72 94 00       	mov    %eax,0x947234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 44 52 80 00       	push   $0x805244
  80155f:	6a 03                	push   $0x3
  801561:	e8 3f 10 00 00       	call   8025a5 <cprintf_colored>
  801566:	83 c4 10             	add    $0x10,%esp
		is_correct = 1;
  801569:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		for (int b = 0; b < numOfAllocBlocks; ++b)
  801570:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
  801577:	e9 94 00 00 00       	jmp    801610 <initial_block_allocations+0x38c>
		{
			//check the content of the current block
			int sum = 0;
  80157c:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
			int curSize = BLOCK_SIZE(levelOfEachAllocBlock[b]) - META_DATA_SIZE;
  801583:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801586:	05 00 72 90 00       	add    $0x907200,%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	0f b6 c0             	movzbl %al,%eax
  801590:	ba 01 00 00 00       	mov    $0x1,%edx
  801595:	88 c1                	mov    %al,%cl
  801597:	d3 e2                	shl    %cl,%edx
  801599:	89 d0                	mov    %edx,%eax
  80159b:	83 e8 0a             	sub    $0xa,%eax
  80159e:	89 45 a0             	mov    %eax,-0x60(%ebp)

			for (int i = 0; i < curSize/2; ++i)
  8015a1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
  8015a8:	eb 1b                	jmp    8015c5 <initial_block_allocations+0x341>
			{
				sum += startBlockVAs[b][i] ;
  8015aa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8015ad:	8b 14 85 00 72 80 00 	mov    0x807200(,%eax,4),%edx
  8015b4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8015b7:	01 c0                	add    %eax,%eax
  8015b9:	01 d0                	add    %edx,%eax
  8015bb:	66 8b 00             	mov    (%eax),%ax
  8015be:	98                   	cwtl   
  8015bf:	01 45 d4             	add    %eax,-0x2c(%ebp)
		{
			//check the content of the current block
			int sum = 0;
			int curSize = BLOCK_SIZE(levelOfEachAllocBlock[b]) - META_DATA_SIZE;

			for (int i = 0; i < curSize/2; ++i)
  8015c2:	ff 45 d0             	incl   -0x30(%ebp)
  8015c5:	8b 45 a0             	mov    -0x60(%ebp),%eax
  8015c8:	89 c2                	mov    %eax,%edx
  8015ca:	c1 ea 1f             	shr    $0x1f,%edx
  8015cd:	01 d0                	add    %edx,%eax
  8015cf:	d1 f8                	sar    %eax
  8015d1:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8015d4:	7f d4                	jg     8015aa <initial_block_allocations+0x326>
			{
				sum += startBlockVAs[b][i] ;
			}
			if (is_correct && sum != b * curSize/2)
  8015d6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015da:	74 31                	je     80160d <initial_block_allocations+0x389>
  8015dc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8015df:	0f af 45 a0          	imul   -0x60(%ebp),%eax
  8015e3:	89 c2                	mov    %eax,%edx
  8015e5:	c1 ea 1f             	shr    $0x1f,%edx
  8015e8:	01 d0                	add    %edx,%eax
  8015ea:	d1 f8                	sar    %eax
  8015ec:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  8015ef:	74 1c                	je     80160d <initial_block_allocations+0x389>
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d wrong content\n", b); }
  8015f1:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8015f8:	83 ec 04             	sub    $0x4,%esp
  8015fb:	ff 75 d8             	pushl  -0x28(%ebp)
  8015fe:	68 6b 52 80 00       	push   $0x80526b
  801603:	6a 0c                	push   $0xc
  801605:	e8 9b 0f 00 00       	call   8025a5 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 72 94 00       	mov    0x947234,%eax
  801615:	39 45 d8             	cmp    %eax,-0x28(%ebp)
  801618:	0f 8c 5e ff ff ff    	jl     80157c <initial_block_allocations+0x2f8>
				sum += startBlockVAs[b][i] ;
			}
			if (is_correct && sum != b * curSize/2)
			{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d wrong content\n", b); }
		}
		if (is_correct) eval += 20;
  80161e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801622:	74 04                	je     801628 <initial_block_allocations+0x3a4>
  801624:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}
	//====================================================================//
	/*5: Check number of allocated pages */
	cprintf_colored(TEXT_cyan, "%~	1.5: Check number of allocated pages \n\n") ;
  801628:	83 ec 08             	sub    $0x8,%esp
  80162b:	68 80 52 80 00       	push   $0x805280
  801630:	6a 03                	push   $0x3
  801632:	e8 6e 0f 00 00       	call   8025a5 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 03 27 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 ac 52 80 00       	push   $0x8052ac
  801667:	6a 0c                	push   $0xc
  801669:	e8 37 0f 00 00       	call   8025a5 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 8c 26 00 00       	call   803d05 <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 72 94 00       	mov    0x947230,%eax
  801685:	89 c2                	mov    %eax,%edx
  801687:	8b 45 9c             	mov    -0x64(%ebp),%eax
  80168a:	01 d0                	add    %edx,%eax
  80168c:	89 45 90             	mov    %eax,-0x70(%ebp)
		int extraPages = 1;
  80168f:	c7 45 8c 01 00 00 00 	movl   $0x1,-0x74(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH: Max of 1 extra Buddy page for WS elements*/))
  801696:	8b 55 90             	mov    -0x70(%ebp),%edx
  801699:	8b 45 8c             	mov    -0x74(%ebp),%eax
  80169c:	01 d0                	add    %edx,%eax
  80169e:	83 ec 04             	sub    $0x4,%esp
  8016a1:	50                   	push   %eax
  8016a2:	ff 75 90             	pushl  -0x70(%ebp)
  8016a5:	ff 75 94             	pushl  -0x6c(%ebp)
  8016a8:	e8 8b e9 ff ff       	call   800038 <inRange>
  8016ad:	83 c4 10             	add    $0x10,%esp
  8016b0:	85 c0                	test   %eax,%eax
  8016b2:	75 28                	jne    8016dc <initial_block_allocations+0x458>
		{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Wrong allocation: invalid number of allocated pages! Expected = [%d, %d], Actual = %d\n", expected, expected + extraPages, diff); }
  8016b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8016bb:	8b 55 90             	mov    -0x70(%ebp),%edx
  8016be:	8b 45 8c             	mov    -0x74(%ebp),%eax
  8016c1:	01 d0                	add    %edx,%eax
  8016c3:	83 ec 0c             	sub    $0xc,%esp
  8016c6:	ff 75 94             	pushl  -0x6c(%ebp)
  8016c9:	50                   	push   %eax
  8016ca:	ff 75 90             	pushl  -0x70(%ebp)
  8016cd:	68 18 53 80 00       	push   $0x805318
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 cc 0e 00 00       	call   8025a5 <cprintf_colored>
  8016d9:	83 c4 20             	add    $0x20,%esp
		if (is_correct)	eval += 20;
  8016dc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8016e0:	74 04                	je     8016e6 <initial_block_allocations+0x462>
  8016e2:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}
	return eval;
  8016e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8016e9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8016ec:	c9                   	leave  
  8016ed:	c3                   	ret    

008016ee <_main>:
#include <user/tst_malloc_helpers.h>

extern volatile bool printStats;

void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	57                   	push   %edi
  8016f2:	81 ec e4 00 00 00    	sub    $0xe4,%esp
	printStats = 0;
  8016f8:	c7 05 00 70 80 00 00 	movl   $0x0,0x807000
  8016ff:	00 00 00 
#if USE_KHEAP

	sys_set_uheap_strategy(UHP_PLACE_CUSTOMFIT);
  801702:	83 ec 0c             	sub    $0xc,%esp
  801705:	6a 05                	push   $0x5
  801707:	e8 1f 29 00 00       	call   80402b <sys_set_uheap_strategy>
  80170c:	83 c4 10             	add    $0x10,%esp
	 *********************************************************/

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  80170f:	a1 38 72 94 00       	mov    0x947238,%eax
  801714:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80171a:	a1 38 72 94 00       	mov    0x947238,%eax
  80171f:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801725:	39 c2                	cmp    %eax,%edx
  801727:	72 14                	jb     80173d <_main+0x4f>
			panic("InitialWSError1: Please increase the WS size");
  801729:	83 ec 04             	sub    $0x4,%esp
  80172c:	68 70 53 80 00       	push   $0x805370
  801731:	6a 1b                	push   $0x1b
  801733:	68 9d 53 80 00       	push   $0x80539d
  801738:	e8 6d 0b 00 00       	call   8022aa <_panic>
	}
	/*=================================================*/
	int correct = 1;
  80173d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	int eval;
	int expectedNumOfTables;

	//1. Alloc some spaces in PAGE allocator
	cprintf_colored(TEXT_cyan,"%~\n1. Alloc some spaces in PAGE allocator\n");
  801744:	83 ec 08             	sub    $0x8,%esp
  801747:	68 b8 53 80 00       	push   $0x8053b8
  80174c:	6a 03                	push   $0x3
  80174e:	e8 52 0e 00 00       	call   8025a5 <cprintf_colored>
  801753:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801756:	e8 ab ec ff ff       	call   800406 <initial_page_allocations>
  80175b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if (eval != 100)
  80175e:	83 7d f0 64          	cmpl   $0x64,-0x10(%ebp)
  801762:	74 17                	je     80177b <_main+0x8d>
		{
			cprintf_colored(TEXT_TESTERR_CLR,"initial allocations are not correct!\nplease make sure the the kmalloc test is correct before testing the kfree\n");
  801764:	83 ec 08             	sub    $0x8,%esp
  801767:	68 e4 53 80 00       	push   $0x8053e4
  80176c:	6a 0c                	push   $0xc
  80176e:	e8 32 0e 00 00       	call   8025a5 <cprintf_colored>
  801773:	83 c4 10             	add    $0x10,%esp
			return ;
  801776:	e9 ae 08 00 00       	jmp    802029 <_main+0x93b>
		}
	}
	eval = 0;
  80177b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	//2. Free some allocations to create initial holes
	cprintf_colored(TEXT_cyan,"%~\n2. Free some allocations to create initial holes [5%]\n");
  801782:	83 ec 08             	sub    $0x8,%esp
  801785:	68 54 54 80 00       	push   $0x805454
  80178a:	6a 03                	push   $0x3
  80178c:	e8 14 0e 00 00       	call   8025a5 <cprintf_colored>
  801791:	83 c4 10             	add    $0x10,%esp
	correct = 1;
  801794:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	{
		//3 MB Hole
		correct = freeSpaceInPageAlloc(1, 1);
  80179b:	83 ec 08             	sub    $0x8,%esp
  80179e:	6a 01                	push   $0x1
  8017a0:	6a 01                	push   $0x1
  8017a2:	e8 fa ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017a7:	83 c4 10             	add    $0x10,%esp
  8017aa:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//2nd 4 MB Hole
		correct = freeSpaceInPageAlloc(3, 1);
  8017ad:	83 ec 08             	sub    $0x8,%esp
  8017b0:	6a 01                	push   $0x1
  8017b2:	6a 03                	push   $0x3
  8017b4:	e8 e8 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017b9:	83 c4 10             	add    $0x10,%esp
  8017bc:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//2nd 1 MB Hole
		correct = freeSpaceInPageAlloc(5, 1);
  8017bf:	83 ec 08             	sub    $0x8,%esp
  8017c2:	6a 01                	push   $0x1
  8017c4:	6a 05                	push   $0x5
  8017c6:	e8 d6 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017cb:	83 c4 10             	add    $0x10,%esp
  8017ce:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//2nd 2 MB Hole
		correct = freeSpaceInPageAlloc(7, 1);
  8017d1:	83 ec 08             	sub    $0x8,%esp
  8017d4:	6a 01                	push   $0x1
  8017d6:	6a 07                	push   $0x7
  8017d8:	e8 c4 ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  8017dd:	83 c4 10             	add    $0x10,%esp
  8017e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (correct) eval += 5;
  8017e3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8017e7:	74 04                	je     8017ed <_main+0xff>
  8017e9:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  8017ed:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//3. Check content of un-freed spaces
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
  8017f4:	8d 95 18 ff ff ff    	lea    -0xe8(%ebp),%edx
  8017fa:	b9 28 00 00 00       	mov    $0x28,%ecx
  8017ff:	b8 00 00 00 00       	mov    $0x0,%eax
  801804:	89 d7                	mov    %edx,%edi
  801806:	f3 ab                	rep stos %eax,%es:(%edi)
	cprintf_colored(TEXT_cyan,"%~\n3. Check content of un-freed spaces [5%]\n");
  801808:	83 ec 08             	sub    $0x8,%esp
  80180b:	68 90 54 80 00       	push   $0x805490
  801810:	6a 03                	push   $0x3
  801812:	e8 8e 0d 00 00       	call   8025a5 <cprintf_colored>
  801817:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 0; i < allocIndex; ++i)
  80181a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801821:	e9 c2 00 00 00       	jmp    8018e8 <_main+0x1fa>
		{
			//skip the freed spaces
			if (i == 1 || i == 3 || i == 5 || i == 7)
  801826:	83 7d ec 01          	cmpl   $0x1,-0x14(%ebp)
  80182a:	0f 84 b4 00 00 00    	je     8018e4 <_main+0x1f6>
  801830:	83 7d ec 03          	cmpl   $0x3,-0x14(%ebp)
  801834:	0f 84 aa 00 00 00    	je     8018e4 <_main+0x1f6>
  80183a:	83 7d ec 05          	cmpl   $0x5,-0x14(%ebp)
  80183e:	0f 84 a0 00 00 00    	je     8018e4 <_main+0x1f6>
  801844:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801848:	0f 84 96 00 00 00    	je     8018e4 <_main+0x1f6>
				continue;
			char* ptr = (char*)ptr_allocations[i];
  80184e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801851:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801858:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			sums[i] += ptr[0] ;
  80185b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80185e:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801865:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801868:	8a 00                	mov    (%eax),%al
  80186a:	0f be c0             	movsbl %al,%eax
  80186d:	01 c2                	add    %eax,%edx
  80186f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801872:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  801879:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80187c:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801883:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801886:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  80188d:	89 c1                	mov    %eax,%ecx
  80188f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801892:	01 c8                	add    %ecx,%eax
  801894:	8a 00                	mov    (%eax),%al
  801896:	0f be c0             	movsbl %al,%eax
  801899:	01 c2                	add    %eax,%edx
  80189b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80189e:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  8018a5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018a8:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  8018af:	3d fe 00 00 00       	cmp    $0xfe,%eax
  8018b4:	74 2f                	je     8018e5 <_main+0x1f7>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
  8018b6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8018bd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018c0:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  8018c7:	83 ec 0c             	sub    $0xc,%esp
  8018ca:	50                   	push   %eax
  8018cb:	68 fe 00 00 00       	push   $0xfe
  8018d0:	ff 75 ec             	pushl  -0x14(%ebp)
  8018d3:	68 c0 54 80 00       	push   $0x8054c0
  8018d8:	6a 0c                	push   $0xc
  8018da:	e8 c6 0c 00 00       	call   8025a5 <cprintf_colored>
  8018df:	83 c4 20             	add    $0x20,%esp
  8018e2:	eb 01                	jmp    8018e5 <_main+0x1f7>
	{
		for (int i = 0; i < allocIndex; ++i)
		{
			//skip the freed spaces
			if (i == 1 || i == 3 || i == 5 || i == 7)
				continue;
  8018e4:	90                   	nop

	//3. Check content of un-freed spaces
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
	cprintf_colored(TEXT_cyan,"%~\n3. Check content of un-freed spaces [5%]\n");
	{
		for (int i = 0; i < allocIndex; ++i)
  8018e5:	ff 45 ec             	incl   -0x14(%ebp)
  8018e8:	a1 50 72 94 00       	mov    0x947250,%eax
  8018ed:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8018f0:	0f 8c 30 ff ff ff    	jl     801826 <_main+0x138>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
		}
	}
	if (correct) eval += 5;
  8018f6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8018fa:	74 04                	je     801900 <_main+0x212>
  8018fc:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  801900:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//4. Check BREAK
	correct = 1;
  801907:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	uint32 expectedBreak = 0;
  80190e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n4. Check BREAK [5%]\n");
  801915:	83 ec 08             	sub    $0x8,%esp
  801918:	68 f9 54 80 00       	push   $0x8054f9
  80191d:	6a 03                	push   $0x3
  80191f:	e8 81 0c 00 00       	call   8025a5 <cprintf_colored>
  801924:	83 c4 10             	add    $0x10,%esp
	{
		expectedBreak = ACTUAL_PAGE_ALLOC_START + totalRequestedSize;
  801927:	a1 48 72 94 00       	mov    0x947248,%eax
  80192c:	05 00 00 00 80       	add    $0x80000000,%eax
  801931:	89 45 e0             	mov    %eax,-0x20(%ebp)
		if(uheapPageAllocBreak != expectedBreak)
  801934:	a1 54 72 94 00       	mov    0x947254,%eax
  801939:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80193c:	74 1f                	je     80195d <_main+0x26f>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  80193e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801945:	a1 54 72 94 00       	mov    0x947254,%eax
  80194a:	50                   	push   %eax
  80194b:	ff 75 e0             	pushl  -0x20(%ebp)
  80194e:	68 14 55 80 00       	push   $0x805514
  801953:	6a 0c                	push   $0xc
  801955:	e8 4b 0c 00 00       	call   8025a5 <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 5;
  80195d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801961:	74 04                	je     801967 <_main+0x279>
  801963:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  801967:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//5. Allocate after kfree [Test CUSTOM FIT]
	uint32 allocIndex,expectedVA, size = 0;
  80196e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n5. Allocate after free [Test CUSTOM FIT] [30%]\n");
  801975:	83 ec 08             	sub    $0x8,%esp
  801978:	68 4c 55 80 00       	push   $0x80554c
  80197d:	6a 03                	push   $0x3
  80197f:	e8 21 0c 00 00       	call   8025a5 <cprintf_colored>
  801984:	83 c4 10             	add    $0x10,%esp
	{
		//1 MB [EXACT FIT in 1MB Hole (alloc#5)]
		allocIndex = 14;
  801987:	c7 45 d8 0e 00 00 00 	movl   $0xe,-0x28(%ebp)
		size = 1*Mega - kilo;
  80198e:	c7 45 dc 00 fc 0f 00 	movl   $0xffc00,-0x24(%ebp)
		expectedNumOfTables = 0;
  801995:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80199c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80199f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019a2:	52                   	push   %edx
  8019a3:	6a 01                	push   $0x1
  8019a5:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a8:	50                   	push   %eax
  8019a9:	e8 ab e6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8019ae:	83 c4 10             	add    $0x10,%esp
  8019b1:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[5] ; //Address of 1MB Hole
  8019b4:	a1 34 70 80 00       	mov    0x807034,%eax
  8019b9:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8019bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019bf:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8019c6:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8019c9:	74 2a                	je     8019f5 <_main+0x307>
  8019cb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8019d2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8019d5:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  8019dc:	83 ec 0c             	sub    $0xc,%esp
  8019df:	50                   	push   %eax
  8019e0:	ff 75 d0             	pushl  -0x30(%ebp)
  8019e3:	ff 75 d8             	pushl  -0x28(%ebp)
  8019e6:	68 80 55 80 00       	push   $0x805580
  8019eb:	6a 0c                	push   $0xc
  8019ed:	e8 b3 0b 00 00       	call   8025a5 <cprintf_colored>
  8019f2:	83 c4 20             	add    $0x20,%esp

		//1MB + 4KB [WORST FIT in 4MB Hole (alloc#3)]
		allocIndex = 15;
  8019f5:	c7 45 d8 0f 00 00 00 	movl   $0xf,-0x28(%ebp)
		size = 1*Mega + 4*kilo;
  8019fc:	c7 45 dc 00 10 10 00 	movl   $0x101000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801a03:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801a0a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801a0d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a10:	52                   	push   %edx
  801a11:	6a 01                	push   $0x1
  801a13:	ff 75 dc             	pushl  -0x24(%ebp)
  801a16:	50                   	push   %eax
  801a17:	e8 3d e6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801a1c:	83 c4 10             	add    $0x10,%esp
  801a1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[3] ; //Address of 4MB Hole
  801a22:	a1 2c 70 80 00       	mov    0x80702c,%eax
  801a27:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801a2a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a2d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801a34:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801a37:	74 2a                	je     801a63 <_main+0x375>
  801a39:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801a40:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a43:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801a4a:	83 ec 0c             	sub    $0xc,%esp
  801a4d:	50                   	push   %eax
  801a4e:	ff 75 d0             	pushl  -0x30(%ebp)
  801a51:	ff 75 d8             	pushl  -0x28(%ebp)
  801a54:	68 80 55 80 00       	push   $0x805580
  801a59:	6a 0c                	push   $0xc
  801a5b:	e8 45 0b 00 00       	call   8025a5 <cprintf_colored>
  801a60:	83 c4 20             	add    $0x20,%esp

		//3MB - 4KB [EXACT FIT in remaining area of 4MB Hole (alloc#3)]
		allocIndex = 16;
  801a63:	c7 45 d8 10 00 00 00 	movl   $0x10,-0x28(%ebp)
		size = 3*Mega - 4*kilo;
  801a6a:	c7 45 dc 00 f0 2f 00 	movl   $0x2ff000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801a71:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801a78:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801a7b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a7e:	52                   	push   %edx
  801a7f:	6a 01                	push   $0x1
  801a81:	ff 75 dc             	pushl  -0x24(%ebp)
  801a84:	50                   	push   %eax
  801a85:	e8 cf e5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801a8a:	83 c4 10             	add    $0x10,%esp
  801a8d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[3] + 1*Mega + 4*kilo; //1MB.4KB after the Start Address of 4MB Hole
  801a90:	a1 2c 70 80 00       	mov    0x80702c,%eax
  801a95:	05 00 10 10 00       	add    $0x101000,%eax
  801a9a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801a9d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801aa0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801aa7:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801aaa:	74 2a                	je     801ad6 <_main+0x3e8>
  801aac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ab3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ab6:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801abd:	83 ec 0c             	sub    $0xc,%esp
  801ac0:	50                   	push   %eax
  801ac1:	ff 75 d0             	pushl  -0x30(%ebp)
  801ac4:	ff 75 d8             	pushl  -0x28(%ebp)
  801ac7:	68 80 55 80 00       	push   $0x805580
  801acc:	6a 0c                	push   $0xc
  801ace:	e8 d2 0a 00 00       	call   8025a5 <cprintf_colored>
  801ad3:	83 c4 20             	add    $0x20,%esp

		//1.5 MB [WORST FIT in 3MB Hole (alloc#1)]
		allocIndex = 17;
  801ad6:	c7 45 d8 11 00 00 00 	movl   $0x11,-0x28(%ebp)
		size = 1*Mega + Mega/2;
  801add:	c7 45 dc 00 00 18 00 	movl   $0x180000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801ae4:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801aeb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801aee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801af1:	52                   	push   %edx
  801af2:	6a 01                	push   $0x1
  801af4:	ff 75 dc             	pushl  -0x24(%ebp)
  801af7:	50                   	push   %eax
  801af8:	e8 5c e5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801afd:	83 c4 10             	add    $0x10,%esp
  801b00:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[1] ; //Address of 3MB Hole
  801b03:	a1 24 70 80 00       	mov    0x807024,%eax
  801b08:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801b0b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b0e:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801b15:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801b18:	74 2a                	je     801b44 <_main+0x456>
  801b1a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801b21:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b24:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801b2b:	83 ec 0c             	sub    $0xc,%esp
  801b2e:	50                   	push   %eax
  801b2f:	ff 75 d0             	pushl  -0x30(%ebp)
  801b32:	ff 75 d8             	pushl  -0x28(%ebp)
  801b35:	68 80 55 80 00       	push   $0x805580
  801b3a:	6a 0c                	push   $0xc
  801b3c:	e8 64 0a 00 00       	call   8025a5 <cprintf_colored>
  801b41:	83 c4 20             	add    $0x20,%esp

		//2.5 MB [EXTEND THE BREAK]
		allocIndex = 18;
  801b44:	c7 45 d8 12 00 00 00 	movl   $0x12,-0x28(%ebp)
		size = 2*Mega + Mega/2;
  801b4b:	c7 45 dc 00 00 28 00 	movl   $0x280000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801b52:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801b59:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801b5c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801b5f:	52                   	push   %edx
  801b60:	6a 01                	push   $0x1
  801b62:	ff 75 dc             	pushl  -0x24(%ebp)
  801b65:	50                   	push   %eax
  801b66:	e8 ee e4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801b6b:	83 c4 10             	add    $0x10,%esp
  801b6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = expectedBreak ;
  801b71:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b74:	89 45 d0             	mov    %eax,-0x30(%ebp)
		expectedBreak += ROUNDUP(size, PAGE_SIZE);
  801b77:	c7 45 cc 00 10 00 00 	movl   $0x1000,-0x34(%ebp)
  801b7e:	8b 55 dc             	mov    -0x24(%ebp),%edx
  801b81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b84:	01 d0                	add    %edx,%eax
  801b86:	48                   	dec    %eax
  801b87:	89 45 c8             	mov    %eax,-0x38(%ebp)
  801b8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b8d:	ba 00 00 00 00       	mov    $0x0,%edx
  801b92:	f7 75 cc             	divl   -0x34(%ebp)
  801b95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801b98:	29 d0                	sub    %edx,%eax
  801b9a:	01 45 e0             	add    %eax,-0x20(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA))
  801b9d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ba0:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801ba7:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801baa:	74 2a                	je     801bd6 <_main+0x4e8>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801bac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801bb3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801bb6:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801bbd:	83 ec 0c             	sub    $0xc,%esp
  801bc0:	50                   	push   %eax
  801bc1:	ff 75 d0             	pushl  -0x30(%ebp)
  801bc4:	ff 75 d8             	pushl  -0x28(%ebp)
  801bc7:	68 80 55 80 00       	push   $0x805580
  801bcc:	6a 0c                	push   $0xc
  801bce:	e8 d2 09 00 00       	call   8025a5 <cprintf_colored>
  801bd3:	83 c4 20             	add    $0x20,%esp
		if(uheapPageAllocBreak != expectedBreak)
  801bd6:	a1 54 72 94 00       	mov    0x947254,%eax
  801bdb:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801bde:	74 1f                	je     801bff <_main+0x511>
		{correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedBreak, uheapPageAllocBreak);}
  801be0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801be7:	a1 54 72 94 00       	mov    0x947254,%eax
  801bec:	50                   	push   %eax
  801bed:	ff 75 e0             	pushl  -0x20(%ebp)
  801bf0:	68 14 55 80 00       	push   $0x805514
  801bf5:	6a 0c                	push   $0xc
  801bf7:	e8 a9 09 00 00       	call   8025a5 <cprintf_colored>
  801bfc:	83 c4 10             	add    $0x10,%esp

		//Insufficient space
		allocIndex = 19;
  801bff:	c7 45 d8 13 00 00 00 	movl   $0x13,-0x28(%ebp)
		expectedVA = 0;
  801c06:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		int freeFrames = (int)sys_calculate_free_frames() ;
  801c0d:	e8 f3 20 00 00       	call   803d05 <sys_calculate_free_frames>
  801c12:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		int usedDiskFrames = (int)sys_pf_calculate_allocated_pages() ;
  801c15:	e8 36 21 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  801c1a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - expectedBreak ;
  801c1d:	b8 00 00 00 20       	mov    $0x20000000,%eax
  801c22:	2b 45 e0             	sub    -0x20(%ebp),%eax
  801c25:	89 45 bc             	mov    %eax,-0x44(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  801c28:	8b 45 bc             	mov    -0x44(%ebp),%eax
  801c2b:	40                   	inc    %eax
  801c2c:	83 ec 0c             	sub    $0xc,%esp
  801c2f:	50                   	push   %eax
  801c30:	e8 cc 19 00 00       	call   803601 <malloc>
  801c35:	83 c4 10             	add    $0x10,%esp
  801c38:	89 c2                	mov    %eax,%edx
  801c3a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c3d:	89 14 85 20 70 80 00 	mov    %edx,0x807020(,%eax,4)
		if (ptr_allocations[allocIndex] != NULL)
  801c44:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c47:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801c4e:	85 c0                	test   %eax,%eax
  801c50:	74 1c                	je     801c6e <_main+0x580>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  801c52:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c59:	83 ec 04             	sub    $0x4,%esp
  801c5c:	ff 75 d8             	pushl  -0x28(%ebp)
  801c5f:	68 d0 55 80 00       	push   $0x8055d0
  801c64:	6a 0c                	push   $0xc
  801c66:	e8 3a 09 00 00       	call   8025a5 <cprintf_colored>
  801c6b:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskFrames) != 0)
  801c6e:	e8 dd 20 00 00       	call   803d50 <sys_pf_calculate_allocated_pages>
  801c73:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  801c76:	74 1c                	je     801c94 <_main+0x5a6>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  801c78:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801c7f:	83 ec 04             	sub    $0x4,%esp
  801c82:	ff 75 d8             	pushl  -0x28(%ebp)
  801c85:	68 08 56 80 00       	push   $0x805608
  801c8a:	6a 0c                	push   $0xc
  801c8c:	e8 14 09 00 00       	call   8025a5 <cprintf_colored>
  801c91:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0)
  801c94:	e8 6c 20 00 00       	call   803d05 <sys_calculate_free_frames>
  801c99:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  801c9c:	74 1c                	je     801cba <_main+0x5cc>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  801c9e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801ca5:	83 ec 04             	sub    $0x4,%esp
  801ca8:	ff 75 d8             	pushl  -0x28(%ebp)
  801cab:	68 78 56 80 00       	push   $0x805678
  801cb0:	6a 0c                	push   $0xc
  801cb2:	e8 ee 08 00 00       	call   8025a5 <cprintf_colored>
  801cb7:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval+=30;
  801cba:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cbe:	74 04                	je     801cc4 <_main+0x5d6>
  801cc0:	83 45 f0 1e          	addl   $0x1e,-0x10(%ebp)
	correct = 1;
  801cc4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//6. Check content of newly allocated spaces
	cprintf_colored(TEXT_cyan,"%~\n6. Check content of newly allocated spaces [10%]\n");
  801ccb:	83 ec 08             	sub    $0x8,%esp
  801cce:	68 c0 56 80 00       	push   $0x8056c0
  801cd3:	6a 03                	push   $0x3
  801cd5:	e8 cb 08 00 00       	call   8025a5 <cprintf_colored>
  801cda:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 14; i < allocIndex; ++i)
  801cdd:	c7 45 e8 0e 00 00 00 	movl   $0xe,-0x18(%ebp)
  801ce4:	e9 97 00 00 00       	jmp    801d80 <_main+0x692>
		{
			char* ptr = (char*)ptr_allocations[i];
  801ce9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cec:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801cf3:	89 45 b8             	mov    %eax,-0x48(%ebp)
			sums[i] += ptr[0] ;
  801cf6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801cf9:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801d00:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d03:	8a 00                	mov    (%eax),%al
  801d05:	0f be c0             	movsbl %al,%eax
  801d08:	01 c2                	add    %eax,%edx
  801d0a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d0d:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  801d14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d17:	8b 94 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%edx
  801d1e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d21:	8b 04 85 c0 70 80 00 	mov    0x8070c0(,%eax,4),%eax
  801d28:	89 c1                	mov    %eax,%ecx
  801d2a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  801d2d:	01 c8                	add    %ecx,%eax
  801d2f:	8a 00                	mov    (%eax),%al
  801d31:	0f be c0             	movsbl %al,%eax
  801d34:	01 c2                	add    %eax,%edx
  801d36:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d39:	89 94 85 18 ff ff ff 	mov    %edx,-0xe8(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  801d40:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d43:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  801d4a:	3d fe 00 00 00       	cmp    $0xfe,%eax
  801d4f:	74 2c                	je     801d7d <_main+0x68f>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
  801d51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801d58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d5b:	8b 84 85 18 ff ff ff 	mov    -0xe8(%ebp,%eax,4),%eax
  801d62:	83 ec 0c             	sub    $0xc,%esp
  801d65:	50                   	push   %eax
  801d66:	68 fe 00 00 00       	push   $0xfe
  801d6b:	ff 75 e8             	pushl  -0x18(%ebp)
  801d6e:	68 c0 54 80 00       	push   $0x8054c0
  801d73:	6a 0c                	push   $0xc
  801d75:	e8 2b 08 00 00       	call   8025a5 <cprintf_colored>
  801d7a:	83 c4 20             	add    $0x20,%esp
	correct = 1;

	//6. Check content of newly allocated spaces
	cprintf_colored(TEXT_cyan,"%~\n6. Check content of newly allocated spaces [10%]\n");
	{
		for (int i = 14; i < allocIndex; ++i)
  801d7d:	ff 45 e8             	incl   -0x18(%ebp)
  801d80:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d83:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  801d86:	0f 82 5d ff ff ff    	jb     801ce9 <_main+0x5fb>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in alloc#%d. Expected = %d, Actual = %d\n", i, 2*maxByte, sums[i]); }
		}
	}
	if (correct) eval += 10;
  801d8c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d90:	74 04                	je     801d96 <_main+0x6a8>
  801d92:	83 45 f0 0a          	addl   $0xa,-0x10(%ebp)
	correct = 1;
  801d96:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//7. Free some allocations to create MERGED holes
	correct = 1;
  801d9d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n7. Free some allocations to create MERGED holes [5%]\n");
  801da4:	83 ec 08             	sub    $0x8,%esp
  801da7:	68 f8 56 80 00       	push   $0x8056f8
  801dac:	6a 03                	push   $0x3
  801dae:	e8 f2 07 00 00       	call   8025a5 <cprintf_colored>
  801db3:	83 c4 10             	add    $0x10,%esp
	{
		//Free new 3MB allocation inside the 4MB Hole
		correct = freeSpaceInPageAlloc(16,1);
  801db6:	83 ec 08             	sub    $0x8,%esp
  801db9:	6a 01                	push   $0x1
  801dbb:	6a 10                	push   $0x10
  801dbd:	e8 df e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801dc2:	83 c4 10             	add    $0x10,%esp
  801dc5:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free new 1MB allocation at the beginning of the 4MB Hole (should be MERGED with next 3MB) => 4MB HOLE
		correct = freeSpaceInPageAlloc(15,1);
  801dc8:	83 ec 08             	sub    $0x8,%esp
  801dcb:	6a 01                	push   $0x1
  801dcd:	6a 0f                	push   $0xf
  801dcf:	e8 cd e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801dd4:	83 c4 10             	add    $0x10,%esp
  801dd7:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free new 1MB allocation at the beginning of the 3MB Hole (should be MERGED with next 1.5MB) => 3MB HOLE
		correct = freeSpaceInPageAlloc(17,1);
  801dda:	83 ec 08             	sub    $0x8,%esp
  801ddd:	6a 01                	push   $0x1
  801ddf:	6a 11                	push   $0x11
  801de1:	e8 bb e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801de6:	83 c4 10             	add    $0x10,%esp
  801de9:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free new 1MB allocation at the 1MB Hole (NO MERGED)
		correct = freeSpaceInPageAlloc(14,1);
  801dec:	83 ec 08             	sub    $0x8,%esp
  801def:	6a 01                	push   $0x1
  801df1:	6a 0e                	push   $0xe
  801df3:	e8 a9 e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801df8:	83 c4 10             	add    $0x10,%esp
  801dfb:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free original 3rd 1MB allocation (should be MERGED with next 2MB hole and the prev 1MB hole) => 4MB HOLE
		correct = freeSpaceInPageAlloc(6,1);
  801dfe:	83 ec 08             	sub    $0x8,%esp
  801e01:	6a 01                	push   $0x1
  801e03:	6a 06                	push   $0x6
  801e05:	e8 97 e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801e0a:	83 c4 10             	add    $0x10,%esp
  801e0d:	89 45 f4             	mov    %eax,-0xc(%ebp)

		//Free original last 2MB allocation (should be MERGED with the prev 4MB created hole) => 6MB HOLE
		correct = freeSpaceInPageAlloc(8,1);
  801e10:	83 ec 08             	sub    $0x8,%esp
  801e13:	6a 01                	push   $0x1
  801e15:	6a 08                	push   $0x8
  801e17:	e8 85 e4 ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801e1c:	83 c4 10             	add    $0x10,%esp
  801e1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}
	if (correct) eval += 5;
  801e22:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801e26:	74 04                	je     801e2c <_main+0x73e>
  801e28:	83 45 f0 05          	addl   $0x5,-0x10(%ebp)
	correct = 1;
  801e2c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)

	//8. Allocate after kfree [Test CUSTOM FIT in MERGED FREE SPACES]
	cprintf_colored(TEXT_cyan,"%~\n8. Allocate after free [Test CUSTOM FIT in MERGED FREE SPACES] [40%]\n");
  801e33:	83 ec 08             	sub    $0x8,%esp
  801e36:	68 34 57 80 00       	push   $0x805734
  801e3b:	6a 03                	push   $0x3
  801e3d:	e8 63 07 00 00       	call   8025a5 <cprintf_colored>
  801e42:	83 c4 10             	add    $0x10,%esp
	{
		//3 MB [EXACT FIT in 3MB Hole]
		allocIndex = 20;
  801e45:	c7 45 d8 14 00 00 00 	movl   $0x14,-0x28(%ebp)
		size = 3*Mega - kilo;
  801e4c:	c7 45 dc 00 fc 2f 00 	movl   $0x2ffc00,-0x24(%ebp)
		expectedNumOfTables = 0;
  801e53:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801e5a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801e5d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e60:	52                   	push   %edx
  801e61:	6a 01                	push   $0x1
  801e63:	ff 75 dc             	pushl  -0x24(%ebp)
  801e66:	50                   	push   %eax
  801e67:	e8 ed e1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801e6c:	83 c4 10             	add    $0x10,%esp
  801e6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[1] ; //Address of 3MB Hole
  801e72:	a1 24 70 80 00       	mov    0x807024,%eax
  801e77:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801e7a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e7d:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801e84:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801e87:	74 2a                	je     801eb3 <_main+0x7c5>
  801e89:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801e90:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e93:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801e9a:	83 ec 0c             	sub    $0xc,%esp
  801e9d:	50                   	push   %eax
  801e9e:	ff 75 d0             	pushl  -0x30(%ebp)
  801ea1:	ff 75 d8             	pushl  -0x28(%ebp)
  801ea4:	68 80 55 80 00       	push   $0x805580
  801ea9:	6a 0c                	push   $0xc
  801eab:	e8 f5 06 00 00       	call   8025a5 <cprintf_colored>
  801eb0:	83 c4 20             	add    $0x20,%esp

		//3 MB [WORST FIT in 6MB Hole]
		allocIndex = 21;
  801eb3:	c7 45 d8 15 00 00 00 	movl   $0x15,-0x28(%ebp)
		size = 3*Mega - kilo;
  801eba:	c7 45 dc 00 fc 2f 00 	movl   $0x2ffc00,-0x24(%ebp)
		expectedNumOfTables = 0;
  801ec1:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801ec8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801ecb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801ece:	52                   	push   %edx
  801ecf:	6a 01                	push   $0x1
  801ed1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ed4:	50                   	push   %eax
  801ed5:	e8 7f e1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801eda:	83 c4 10             	add    $0x10,%esp
  801edd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[5] ; //Address of 6MB Hole
  801ee0:	a1 34 70 80 00       	mov    0x807034,%eax
  801ee5:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801ee8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801eeb:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801ef2:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801ef5:	74 2a                	je     801f21 <_main+0x833>
  801ef7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801efe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f01:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801f08:	83 ec 0c             	sub    $0xc,%esp
  801f0b:	50                   	push   %eax
  801f0c:	ff 75 d0             	pushl  -0x30(%ebp)
  801f0f:	ff 75 d8             	pushl  -0x28(%ebp)
  801f12:	68 80 55 80 00       	push   $0x805580
  801f17:	6a 0c                	push   $0xc
  801f19:	e8 87 06 00 00       	call   8025a5 <cprintf_colored>
  801f1e:	83 c4 20             	add    $0x20,%esp

		//3MB - 4KB [WORST FIT in 4MB Hole]
		allocIndex = 22;
  801f21:	c7 45 d8 16 00 00 00 	movl   $0x16,-0x28(%ebp)
		size = 3*Mega - 4*kilo;
  801f28:	c7 45 dc 00 f0 2f 00 	movl   $0x2ff000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801f2f:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801f36:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801f39:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f3c:	52                   	push   %edx
  801f3d:	6a 01                	push   $0x1
  801f3f:	ff 75 dc             	pushl  -0x24(%ebp)
  801f42:	50                   	push   %eax
  801f43:	e8 11 e1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801f48:	83 c4 10             	add    $0x10,%esp
  801f4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[3] ; //Address of 4MB Hole
  801f4e:	a1 2c 70 80 00       	mov    0x80702c,%eax
  801f53:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801f56:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f59:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801f60:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801f63:	74 2a                	je     801f8f <_main+0x8a1>
  801f65:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801f6c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801f6f:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801f76:	83 ec 0c             	sub    $0xc,%esp
  801f79:	50                   	push   %eax
  801f7a:	ff 75 d0             	pushl  -0x30(%ebp)
  801f7d:	ff 75 d8             	pushl  -0x28(%ebp)
  801f80:	68 80 55 80 00       	push   $0x805580
  801f85:	6a 0c                	push   $0xc
  801f87:	e8 19 06 00 00       	call   8025a5 <cprintf_colored>
  801f8c:	83 c4 20             	add    $0x20,%esp

		//3 MB [EXACT FIT in remaining of 6MB Hole]
		allocIndex = 23;
  801f8f:	c7 45 d8 17 00 00 00 	movl   $0x17,-0x28(%ebp)
		size = 3*Mega;
  801f96:	c7 45 dc 00 00 30 00 	movl   $0x300000,-0x24(%ebp)
		expectedNumOfTables = 0;
  801f9d:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  801fa4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  801fa7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801faa:	52                   	push   %edx
  801fab:	6a 01                	push   $0x1
  801fad:	ff 75 dc             	pushl  -0x24(%ebp)
  801fb0:	50                   	push   %eax
  801fb1:	e8 a3 e0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  801fb6:	83 c4 10             	add    $0x10,%esp
  801fb9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		expectedVA = (uint32)ptr_allocations[5] + 3*Mega ; //3MB after the start address of 6MB Hole
  801fbc:	a1 34 70 80 00       	mov    0x807034,%eax
  801fc1:	05 00 00 30 00       	add    $0x300000,%eax
  801fc6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801fc9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fcc:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801fd3:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  801fd6:	74 2a                	je     802002 <_main+0x914>
  801fd8:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  801fdf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801fe2:	8b 04 85 20 70 80 00 	mov    0x807020(,%eax,4),%eax
  801fe9:	83 ec 0c             	sub    $0xc,%esp
  801fec:	50                   	push   %eax
  801fed:	ff 75 d0             	pushl  -0x30(%ebp)
  801ff0:	ff 75 d8             	pushl  -0x28(%ebp)
  801ff3:	68 80 55 80 00       	push   $0x805580
  801ff8:	6a 0c                	push   $0xc
  801ffa:	e8 a6 05 00 00       	call   8025a5 <cprintf_colored>
  801fff:	83 c4 20             	add    $0x20,%esp
	}
	if (correct) eval += 40;
  802002:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802006:	74 04                	je     80200c <_main+0x91e>
  802008:	83 45 f0 28          	addl   $0x28,-0x10(%ebp)
	correct = 1;
  80200c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)


	cprintf_colored(TEXT_light_green, "%~\ntest CUSTOM FIT (1) [PAGE ALLOCATOR] completed. Eval = %d\n\n", eval);
  802013:	83 ec 04             	sub    $0x4,%esp
  802016:	ff 75 f0             	pushl  -0x10(%ebp)
  802019:	68 80 57 80 00       	push   $0x805780
  80201e:	6a 0a                	push   $0xa
  802020:	e8 80 05 00 00       	call   8025a5 <cprintf_colored>
  802025:	83 c4 10             	add    $0x10,%esp

	return;
  802028:	90                   	nop
#endif
}
  802029:	8b 7d fc             	mov    -0x4(%ebp),%edi
  80202c:	c9                   	leave  
  80202d:	c3                   	ret    

0080202e <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80202e:	55                   	push   %ebp
  80202f:	89 e5                	mov    %esp,%ebp
  802031:	57                   	push   %edi
  802032:	56                   	push   %esi
  802033:	53                   	push   %ebx
  802034:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80203a:	e8 8e 1e 00 00       	call   803ecd <sys_getenvindex>
  80203f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  802042:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802045:	89 d0                	mov    %edx,%eax
  802047:	c1 e0 03             	shl    $0x3,%eax
  80204a:	01 d0                	add    %edx,%eax
  80204c:	c1 e0 06             	shl    $0x6,%eax
  80204f:	01 d0                	add    %edx,%eax
  802051:	c1 e0 03             	shl    $0x3,%eax
  802054:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  802059:	a3 38 72 94 00       	mov    %eax,0x947238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80205e:	a1 38 72 94 00       	mov    0x947238,%eax
  802063:	8a 40 10             	mov    0x10(%eax),%al
  802066:	84 c0                	test   %al,%al
  802068:	74 0d                	je     802077 <libmain+0x49>
		binaryname = myEnv->prog_name;
  80206a:	a1 38 72 94 00       	mov    0x947238,%eax
  80206f:	83 c0 10             	add    $0x10,%eax
  802072:	a3 04 70 80 00       	mov    %eax,0x807004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  802077:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80207b:	7e 0a                	jle    802087 <libmain+0x59>
		binaryname = argv[0];
  80207d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802080:	8b 00                	mov    (%eax),%eax
  802082:	a3 04 70 80 00       	mov    %eax,0x807004

	// call user main routine
	_main(argc, argv);
  802087:	83 ec 08             	sub    $0x8,%esp
  80208a:	ff 75 0c             	pushl  0xc(%ebp)
  80208d:	ff 75 08             	pushl  0x8(%ebp)
  802090:	e8 59 f6 ff ff       	call   8016ee <_main>
  802095:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  802098:	a1 00 70 80 00       	mov    0x807000,%eax
  80209d:	85 c0                	test   %eax,%eax
  80209f:	0f 84 d3 01 00 00    	je     802278 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8020a5:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8020ab:	bb 3b 59 80 00       	mov    $0x80593b,%ebx
  8020b0:	ba 0e 00 00 00       	mov    $0xe,%edx
  8020b5:	89 c7                	mov    %eax,%edi
  8020b7:	89 de                	mov    %ebx,%esi
  8020b9:	89 d1                	mov    %edx,%ecx
  8020bb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8020bd:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8020c3:	b9 56 00 00 00       	mov    $0x56,%ecx
  8020c8:	b0 00                	mov    $0x0,%al
  8020ca:	89 d7                	mov    %edx,%edi
  8020cc:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8020ce:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8020d5:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8020d8:	83 ec 08             	sub    $0x8,%esp
  8020db:	50                   	push   %eax
  8020dc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8020e2:	50                   	push   %eax
  8020e3:	e8 e5 1f 00 00       	call   8040cd <sys_utilities>
  8020e8:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8020eb:	e8 65 1b 00 00       	call   803c55 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8020f0:	83 ec 0c             	sub    $0xc,%esp
  8020f3:	68 d8 57 80 00       	push   $0x8057d8
  8020f8:	e8 7b 04 00 00       	call   802578 <cprintf>
  8020fd:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  802100:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802103:	85 c0                	test   %eax,%eax
  802105:	74 58                	je     80215f <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  802107:	e8 df 1f 00 00       	call   8040eb <sys_get_optimal_num_faults>
  80210c:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80210f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  802115:	bb 9f 59 80 00       	mov    $0x80599f,%ebx
  80211a:	ba 11 00 00 00       	mov    $0x11,%edx
  80211f:	89 c7                	mov    %eax,%edi
  802121:	89 de                	mov    %ebx,%esi
  802123:	89 d1                	mov    %edx,%ecx
  802125:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  802127:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80212a:	b9 53 00 00 00       	mov    $0x53,%ecx
  80212f:	b0 00                	mov    $0x0,%al
  802131:	89 d7                	mov    %edx,%edi
  802133:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  802135:	83 ec 08             	sub    $0x8,%esp
  802138:	ff 75 dc             	pushl  -0x24(%ebp)
  80213b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  802141:	50                   	push   %eax
  802142:	e8 86 1f 00 00       	call   8040cd <sys_utilities>
  802147:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80214a:	83 ec 08             	sub    $0x8,%esp
  80214d:	ff 75 dc             	pushl  -0x24(%ebp)
  802150:	68 00 58 80 00       	push   $0x805800
  802155:	e8 1e 04 00 00       	call   802578 <cprintf>
  80215a:	83 c4 10             	add    $0x10,%esp
  80215d:	eb 59                	jmp    8021b8 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80215f:	a1 38 72 94 00       	mov    0x947238,%eax
  802164:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  80216a:	a1 38 72 94 00       	mov    0x947238,%eax
  80216f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  802175:	83 ec 04             	sub    $0x4,%esp
  802178:	52                   	push   %edx
  802179:	50                   	push   %eax
  80217a:	68 24 58 80 00       	push   $0x805824
  80217f:	e8 f4 03 00 00       	call   802578 <cprintf>
  802184:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  802187:	a1 38 72 94 00       	mov    0x947238,%eax
  80218c:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  802192:	a1 38 72 94 00       	mov    0x947238,%eax
  802197:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  80219d:	a1 38 72 94 00       	mov    0x947238,%eax
  8021a2:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8021a8:	51                   	push   %ecx
  8021a9:	52                   	push   %edx
  8021aa:	50                   	push   %eax
  8021ab:	68 50 58 80 00       	push   $0x805850
  8021b0:	e8 c3 03 00 00       	call   802578 <cprintf>
  8021b5:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8021b8:	a1 38 72 94 00       	mov    0x947238,%eax
  8021bd:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8021c3:	83 ec 08             	sub    $0x8,%esp
  8021c6:	50                   	push   %eax
  8021c7:	68 ad 58 80 00       	push   $0x8058ad
  8021cc:	e8 a7 03 00 00       	call   802578 <cprintf>
  8021d1:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8021d4:	83 ec 0c             	sub    $0xc,%esp
  8021d7:	68 c6 58 80 00       	push   $0x8058c6
  8021dc:	e8 97 03 00 00       	call   802578 <cprintf>
  8021e1:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8021e4:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8021eb:	eb 28                	jmp    802215 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8021ed:	a1 38 72 94 00       	mov    0x947238,%eax
  8021f2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8021f5:	81 c2 74 04 00 00    	add    $0x474,%edx
  8021fb:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8021fe:	83 ec 04             	sub    $0x4,%esp
  802201:	50                   	push   %eax
  802202:	ff 75 e4             	pushl  -0x1c(%ebp)
  802205:	68 e2 58 80 00       	push   $0x8058e2
  80220a:	e8 69 03 00 00       	call   802578 <cprintf>
  80220f:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  802212:	ff 45 e4             	incl   -0x1c(%ebp)
  802215:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  802219:	7e d2                	jle    8021ed <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80221b:	83 ec 0c             	sub    $0xc,%esp
  80221e:	68 f1 58 80 00       	push   $0x8058f1
  802223:	e8 50 03 00 00       	call   802578 <cprintf>
  802228:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80222b:	a1 38 72 94 00       	mov    0x947238,%eax
  802230:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  802236:	83 ec 08             	sub    $0x8,%esp
  802239:	50                   	push   %eax
  80223a:	68 f8 58 80 00       	push   $0x8058f8
  80223f:	e8 34 03 00 00       	call   802578 <cprintf>
  802244:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  802247:	a1 38 72 94 00       	mov    0x947238,%eax
  80224c:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  802252:	83 ec 08             	sub    $0x8,%esp
  802255:	50                   	push   %eax
  802256:	68 18 59 80 00       	push   $0x805918
  80225b:	e8 18 03 00 00       	call   802578 <cprintf>
  802260:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  802263:	83 ec 0c             	sub    $0xc,%esp
  802266:	68 d8 57 80 00       	push   $0x8057d8
  80226b:	e8 08 03 00 00       	call   802578 <cprintf>
  802270:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  802273:	e8 f7 19 00 00       	call   803c6f <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  802278:	e8 1f 00 00 00       	call   80229c <exit>
}
  80227d:	90                   	nop
  80227e:	8d 65 f4             	lea    -0xc(%ebp),%esp
  802281:	5b                   	pop    %ebx
  802282:	5e                   	pop    %esi
  802283:	5f                   	pop    %edi
  802284:	5d                   	pop    %ebp
  802285:	c3                   	ret    

00802286 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
  802289:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80228c:	83 ec 0c             	sub    $0xc,%esp
  80228f:	6a 00                	push   $0x0
  802291:	e8 03 1c 00 00       	call   803e99 <sys_destroy_env>
  802296:	83 c4 10             	add    $0x10,%esp
}
  802299:	90                   	nop
  80229a:	c9                   	leave  
  80229b:	c3                   	ret    

0080229c <exit>:

void
exit(void)
{
  80229c:	55                   	push   %ebp
  80229d:	89 e5                	mov    %esp,%ebp
  80229f:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8022a2:	e8 58 1c 00 00       	call   803eff <sys_exit_env>
}
  8022a7:	90                   	nop
  8022a8:	c9                   	leave  
  8022a9:	c3                   	ret    

008022aa <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8022aa:	55                   	push   %ebp
  8022ab:	89 e5                	mov    %esp,%ebp
  8022ad:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8022b0:	8d 45 10             	lea    0x10(%ebp),%eax
  8022b3:	83 c0 04             	add    $0x4,%eax
  8022b6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8022b9:	a1 28 73 94 00       	mov    0x947328,%eax
  8022be:	85 c0                	test   %eax,%eax
  8022c0:	74 16                	je     8022d8 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8022c2:	a1 28 73 94 00       	mov    0x947328,%eax
  8022c7:	83 ec 08             	sub    $0x8,%esp
  8022ca:	50                   	push   %eax
  8022cb:	68 04 5a 80 00       	push   $0x805a04
  8022d0:	e8 a3 02 00 00       	call   802578 <cprintf>
  8022d5:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8022d8:	a1 04 70 80 00       	mov    0x807004,%eax
  8022dd:	83 ec 0c             	sub    $0xc,%esp
  8022e0:	ff 75 0c             	pushl  0xc(%ebp)
  8022e3:	ff 75 08             	pushl  0x8(%ebp)
  8022e6:	50                   	push   %eax
  8022e7:	68 0c 5a 80 00       	push   $0x805a0c
  8022ec:	6a 74                	push   $0x74
  8022ee:	e8 b2 02 00 00       	call   8025a5 <cprintf_colored>
  8022f3:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8022f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8022f9:	83 ec 08             	sub    $0x8,%esp
  8022fc:	ff 75 f4             	pushl  -0xc(%ebp)
  8022ff:	50                   	push   %eax
  802300:	e8 04 02 00 00       	call   802509 <vcprintf>
  802305:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  802308:	83 ec 08             	sub    $0x8,%esp
  80230b:	6a 00                	push   $0x0
  80230d:	68 34 5a 80 00       	push   $0x805a34
  802312:	e8 f2 01 00 00       	call   802509 <vcprintf>
  802317:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80231a:	e8 7d ff ff ff       	call   80229c <exit>

	// should not return here
	while (1) ;
  80231f:	eb fe                	jmp    80231f <_panic+0x75>

00802321 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802321:	55                   	push   %ebp
  802322:	89 e5                	mov    %esp,%ebp
  802324:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  802327:	a1 38 72 94 00       	mov    0x947238,%eax
  80232c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802332:	8b 45 0c             	mov    0xc(%ebp),%eax
  802335:	39 c2                	cmp    %eax,%edx
  802337:	74 14                	je     80234d <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802339:	83 ec 04             	sub    $0x4,%esp
  80233c:	68 38 5a 80 00       	push   $0x805a38
  802341:	6a 26                	push   $0x26
  802343:	68 84 5a 80 00       	push   $0x805a84
  802348:	e8 5d ff ff ff       	call   8022aa <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  80234d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  802354:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80235b:	e9 c5 00 00 00       	jmp    802425 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802360:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802363:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80236a:	8b 45 08             	mov    0x8(%ebp),%eax
  80236d:	01 d0                	add    %edx,%eax
  80236f:	8b 00                	mov    (%eax),%eax
  802371:	85 c0                	test   %eax,%eax
  802373:	75 08                	jne    80237d <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  802375:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  802378:	e9 a5 00 00 00       	jmp    802422 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80237d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802384:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80238b:	eb 69                	jmp    8023f6 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80238d:	a1 38 72 94 00       	mov    0x947238,%eax
  802392:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802398:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80239b:	89 d0                	mov    %edx,%eax
  80239d:	01 c0                	add    %eax,%eax
  80239f:	01 d0                	add    %edx,%eax
  8023a1:	c1 e0 03             	shl    $0x3,%eax
  8023a4:	01 c8                	add    %ecx,%eax
  8023a6:	8a 40 04             	mov    0x4(%eax),%al
  8023a9:	84 c0                	test   %al,%al
  8023ab:	75 46                	jne    8023f3 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8023ad:	a1 38 72 94 00       	mov    0x947238,%eax
  8023b2:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8023b8:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8023bb:	89 d0                	mov    %edx,%eax
  8023bd:	01 c0                	add    %eax,%eax
  8023bf:	01 d0                	add    %edx,%eax
  8023c1:	c1 e0 03             	shl    $0x3,%eax
  8023c4:	01 c8                	add    %ecx,%eax
  8023c6:	8b 00                	mov    (%eax),%eax
  8023c8:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8023cb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8023ce:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8023d3:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8023d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8023df:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e2:	01 c8                	add    %ecx,%eax
  8023e4:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8023e6:	39 c2                	cmp    %eax,%edx
  8023e8:	75 09                	jne    8023f3 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8023ea:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8023f1:	eb 15                	jmp    802408 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8023f3:	ff 45 e8             	incl   -0x18(%ebp)
  8023f6:	a1 38 72 94 00       	mov    0x947238,%eax
  8023fb:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802401:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802404:	39 c2                	cmp    %eax,%edx
  802406:	77 85                	ja     80238d <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802408:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80240c:	75 14                	jne    802422 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80240e:	83 ec 04             	sub    $0x4,%esp
  802411:	68 90 5a 80 00       	push   $0x805a90
  802416:	6a 3a                	push   $0x3a
  802418:	68 84 5a 80 00       	push   $0x805a84
  80241d:	e8 88 fe ff ff       	call   8022aa <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802422:	ff 45 f0             	incl   -0x10(%ebp)
  802425:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802428:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80242b:	0f 8c 2f ff ff ff    	jl     802360 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802431:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802438:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80243f:	eb 26                	jmp    802467 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802441:	a1 38 72 94 00       	mov    0x947238,%eax
  802446:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  80244c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80244f:	89 d0                	mov    %edx,%eax
  802451:	01 c0                	add    %eax,%eax
  802453:	01 d0                	add    %edx,%eax
  802455:	c1 e0 03             	shl    $0x3,%eax
  802458:	01 c8                	add    %ecx,%eax
  80245a:	8a 40 04             	mov    0x4(%eax),%al
  80245d:	3c 01                	cmp    $0x1,%al
  80245f:	75 03                	jne    802464 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802461:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802464:	ff 45 e0             	incl   -0x20(%ebp)
  802467:	a1 38 72 94 00       	mov    0x947238,%eax
  80246c:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802472:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802475:	39 c2                	cmp    %eax,%edx
  802477:	77 c8                	ja     802441 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  802479:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80247c:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  80247f:	74 14                	je     802495 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  802481:	83 ec 04             	sub    $0x4,%esp
  802484:	68 e4 5a 80 00       	push   $0x805ae4
  802489:	6a 44                	push   $0x44
  80248b:	68 84 5a 80 00       	push   $0x805a84
  802490:	e8 15 fe ff ff       	call   8022aa <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802495:	90                   	nop
  802496:	c9                   	leave  
  802497:	c3                   	ret    

00802498 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  802498:	55                   	push   %ebp
  802499:	89 e5                	mov    %esp,%ebp
  80249b:	53                   	push   %ebx
  80249c:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80249f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024a2:	8b 00                	mov    (%eax),%eax
  8024a4:	8d 48 01             	lea    0x1(%eax),%ecx
  8024a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024aa:	89 0a                	mov    %ecx,(%edx)
  8024ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8024af:	88 d1                	mov    %dl,%cl
  8024b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024b4:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8024b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024bb:	8b 00                	mov    (%eax),%eax
  8024bd:	3d ff 00 00 00       	cmp    $0xff,%eax
  8024c2:	75 30                	jne    8024f4 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8024c4:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  8024ca:	a0 40 72 94 00       	mov    0x947240,%al
  8024cf:	0f b6 c0             	movzbl %al,%eax
  8024d2:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024d5:	8b 09                	mov    (%ecx),%ecx
  8024d7:	89 cb                	mov    %ecx,%ebx
  8024d9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8024dc:	83 c1 08             	add    $0x8,%ecx
  8024df:	52                   	push   %edx
  8024e0:	50                   	push   %eax
  8024e1:	53                   	push   %ebx
  8024e2:	51                   	push   %ecx
  8024e3:	e8 29 17 00 00       	call   803c11 <sys_cputs>
  8024e8:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  8024eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024ee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  8024f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024f7:	8b 40 04             	mov    0x4(%eax),%eax
  8024fa:	8d 50 01             	lea    0x1(%eax),%edx
  8024fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802500:	89 50 04             	mov    %edx,0x4(%eax)
}
  802503:	90                   	nop
  802504:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802507:	c9                   	leave  
  802508:	c3                   	ret    

00802509 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802509:	55                   	push   %ebp
  80250a:	89 e5                	mov    %esp,%ebp
  80250c:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802512:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802519:	00 00 00 
	b.cnt = 0;
  80251c:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802523:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  802526:	ff 75 0c             	pushl  0xc(%ebp)
  802529:	ff 75 08             	pushl  0x8(%ebp)
  80252c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802532:	50                   	push   %eax
  802533:	68 98 24 80 00       	push   $0x802498
  802538:	e8 5a 02 00 00       	call   802797 <vprintfmt>
  80253d:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802540:	8b 15 2c 73 94 00    	mov    0x94732c,%edx
  802546:	a0 40 72 94 00       	mov    0x947240,%al
  80254b:	0f b6 c0             	movzbl %al,%eax
  80254e:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  802554:	52                   	push   %edx
  802555:	50                   	push   %eax
  802556:	51                   	push   %ecx
  802557:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  80255d:	83 c0 08             	add    $0x8,%eax
  802560:	50                   	push   %eax
  802561:	e8 ab 16 00 00       	call   803c11 <sys_cputs>
  802566:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802569:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
	return b.cnt;
  802570:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  802576:	c9                   	leave  
  802577:	c3                   	ret    

00802578 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  802578:	55                   	push   %ebp
  802579:	89 e5                	mov    %esp,%ebp
  80257b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80257e:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	va_start(ap, fmt);
  802585:	8d 45 0c             	lea    0xc(%ebp),%eax
  802588:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80258b:	8b 45 08             	mov    0x8(%ebp),%eax
  80258e:	83 ec 08             	sub    $0x8,%esp
  802591:	ff 75 f4             	pushl  -0xc(%ebp)
  802594:	50                   	push   %eax
  802595:	e8 6f ff ff ff       	call   802509 <vcprintf>
  80259a:	83 c4 10             	add    $0x10,%esp
  80259d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8025a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025a3:	c9                   	leave  
  8025a4:	c3                   	ret    

008025a5 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8025a5:	55                   	push   %ebp
  8025a6:	89 e5                	mov    %esp,%ebp
  8025a8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8025ab:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8025b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b5:	c1 e0 08             	shl    $0x8,%eax
  8025b8:	a3 2c 73 94 00       	mov    %eax,0x94732c
	va_start(ap, fmt);
  8025bd:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025c0:	83 c0 04             	add    $0x4,%eax
  8025c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8025c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025c9:	83 ec 08             	sub    $0x8,%esp
  8025cc:	ff 75 f4             	pushl  -0xc(%ebp)
  8025cf:	50                   	push   %eax
  8025d0:	e8 34 ff ff ff       	call   802509 <vcprintf>
  8025d5:	83 c4 10             	add    $0x10,%esp
  8025d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  8025db:	c7 05 2c 73 94 00 00 	movl   $0x700,0x94732c
  8025e2:	07 00 00 

	return cnt;
  8025e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025e8:	c9                   	leave  
  8025e9:	c3                   	ret    

008025ea <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  8025ea:	55                   	push   %ebp
  8025eb:	89 e5                	mov    %esp,%ebp
  8025ed:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  8025f0:	e8 60 16 00 00       	call   803c55 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  8025f5:	8d 45 0c             	lea    0xc(%ebp),%eax
  8025f8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  8025fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fe:	83 ec 08             	sub    $0x8,%esp
  802601:	ff 75 f4             	pushl  -0xc(%ebp)
  802604:	50                   	push   %eax
  802605:	e8 ff fe ff ff       	call   802509 <vcprintf>
  80260a:	83 c4 10             	add    $0x10,%esp
  80260d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802610:	e8 5a 16 00 00       	call   803c6f <sys_unlock_cons>
	return cnt;
  802615:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802618:	c9                   	leave  
  802619:	c3                   	ret    

0080261a <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80261a:	55                   	push   %ebp
  80261b:	89 e5                	mov    %esp,%ebp
  80261d:	53                   	push   %ebx
  80261e:	83 ec 14             	sub    $0x14,%esp
  802621:	8b 45 10             	mov    0x10(%ebp),%eax
  802624:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802627:	8b 45 14             	mov    0x14(%ebp),%eax
  80262a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  80262d:	8b 45 18             	mov    0x18(%ebp),%eax
  802630:	ba 00 00 00 00       	mov    $0x0,%edx
  802635:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802638:	77 55                	ja     80268f <printnum+0x75>
  80263a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80263d:	72 05                	jb     802644 <printnum+0x2a>
  80263f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802642:	77 4b                	ja     80268f <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802644:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802647:	8d 58 ff             	lea    -0x1(%eax),%ebx
  80264a:	8b 45 18             	mov    0x18(%ebp),%eax
  80264d:	ba 00 00 00 00       	mov    $0x0,%edx
  802652:	52                   	push   %edx
  802653:	50                   	push   %eax
  802654:	ff 75 f4             	pushl  -0xc(%ebp)
  802657:	ff 75 f0             	pushl  -0x10(%ebp)
  80265a:	e8 25 22 00 00       	call   804884 <__udivdi3>
  80265f:	83 c4 10             	add    $0x10,%esp
  802662:	83 ec 04             	sub    $0x4,%esp
  802665:	ff 75 20             	pushl  0x20(%ebp)
  802668:	53                   	push   %ebx
  802669:	ff 75 18             	pushl  0x18(%ebp)
  80266c:	52                   	push   %edx
  80266d:	50                   	push   %eax
  80266e:	ff 75 0c             	pushl  0xc(%ebp)
  802671:	ff 75 08             	pushl  0x8(%ebp)
  802674:	e8 a1 ff ff ff       	call   80261a <printnum>
  802679:	83 c4 20             	add    $0x20,%esp
  80267c:	eb 1a                	jmp    802698 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80267e:	83 ec 08             	sub    $0x8,%esp
  802681:	ff 75 0c             	pushl  0xc(%ebp)
  802684:	ff 75 20             	pushl  0x20(%ebp)
  802687:	8b 45 08             	mov    0x8(%ebp),%eax
  80268a:	ff d0                	call   *%eax
  80268c:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80268f:	ff 4d 1c             	decl   0x1c(%ebp)
  802692:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802696:	7f e6                	jg     80267e <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802698:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80269b:	bb 00 00 00 00       	mov    $0x0,%ebx
  8026a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026a6:	53                   	push   %ebx
  8026a7:	51                   	push   %ecx
  8026a8:	52                   	push   %edx
  8026a9:	50                   	push   %eax
  8026aa:	e8 e5 22 00 00       	call   804994 <__umoddi3>
  8026af:	83 c4 10             	add    $0x10,%esp
  8026b2:	05 54 5d 80 00       	add    $0x805d54,%eax
  8026b7:	8a 00                	mov    (%eax),%al
  8026b9:	0f be c0             	movsbl %al,%eax
  8026bc:	83 ec 08             	sub    $0x8,%esp
  8026bf:	ff 75 0c             	pushl  0xc(%ebp)
  8026c2:	50                   	push   %eax
  8026c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c6:	ff d0                	call   *%eax
  8026c8:	83 c4 10             	add    $0x10,%esp
}
  8026cb:	90                   	nop
  8026cc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8026d4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8026d8:	7e 1c                	jle    8026f6 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8026da:	8b 45 08             	mov    0x8(%ebp),%eax
  8026dd:	8b 00                	mov    (%eax),%eax
  8026df:	8d 50 08             	lea    0x8(%eax),%edx
  8026e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e5:	89 10                	mov    %edx,(%eax)
  8026e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ea:	8b 00                	mov    (%eax),%eax
  8026ec:	83 e8 08             	sub    $0x8,%eax
  8026ef:	8b 50 04             	mov    0x4(%eax),%edx
  8026f2:	8b 00                	mov    (%eax),%eax
  8026f4:	eb 40                	jmp    802736 <getuint+0x65>
	else if (lflag)
  8026f6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8026fa:	74 1e                	je     80271a <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8026fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ff:	8b 00                	mov    (%eax),%eax
  802701:	8d 50 04             	lea    0x4(%eax),%edx
  802704:	8b 45 08             	mov    0x8(%ebp),%eax
  802707:	89 10                	mov    %edx,(%eax)
  802709:	8b 45 08             	mov    0x8(%ebp),%eax
  80270c:	8b 00                	mov    (%eax),%eax
  80270e:	83 e8 04             	sub    $0x4,%eax
  802711:	8b 00                	mov    (%eax),%eax
  802713:	ba 00 00 00 00       	mov    $0x0,%edx
  802718:	eb 1c                	jmp    802736 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80271a:	8b 45 08             	mov    0x8(%ebp),%eax
  80271d:	8b 00                	mov    (%eax),%eax
  80271f:	8d 50 04             	lea    0x4(%eax),%edx
  802722:	8b 45 08             	mov    0x8(%ebp),%eax
  802725:	89 10                	mov    %edx,(%eax)
  802727:	8b 45 08             	mov    0x8(%ebp),%eax
  80272a:	8b 00                	mov    (%eax),%eax
  80272c:	83 e8 04             	sub    $0x4,%eax
  80272f:	8b 00                	mov    (%eax),%eax
  802731:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802736:	5d                   	pop    %ebp
  802737:	c3                   	ret    

00802738 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802738:	55                   	push   %ebp
  802739:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80273b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80273f:	7e 1c                	jle    80275d <getint+0x25>
		return va_arg(*ap, long long);
  802741:	8b 45 08             	mov    0x8(%ebp),%eax
  802744:	8b 00                	mov    (%eax),%eax
  802746:	8d 50 08             	lea    0x8(%eax),%edx
  802749:	8b 45 08             	mov    0x8(%ebp),%eax
  80274c:	89 10                	mov    %edx,(%eax)
  80274e:	8b 45 08             	mov    0x8(%ebp),%eax
  802751:	8b 00                	mov    (%eax),%eax
  802753:	83 e8 08             	sub    $0x8,%eax
  802756:	8b 50 04             	mov    0x4(%eax),%edx
  802759:	8b 00                	mov    (%eax),%eax
  80275b:	eb 38                	jmp    802795 <getint+0x5d>
	else if (lflag)
  80275d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802761:	74 1a                	je     80277d <getint+0x45>
		return va_arg(*ap, long);
  802763:	8b 45 08             	mov    0x8(%ebp),%eax
  802766:	8b 00                	mov    (%eax),%eax
  802768:	8d 50 04             	lea    0x4(%eax),%edx
  80276b:	8b 45 08             	mov    0x8(%ebp),%eax
  80276e:	89 10                	mov    %edx,(%eax)
  802770:	8b 45 08             	mov    0x8(%ebp),%eax
  802773:	8b 00                	mov    (%eax),%eax
  802775:	83 e8 04             	sub    $0x4,%eax
  802778:	8b 00                	mov    (%eax),%eax
  80277a:	99                   	cltd   
  80277b:	eb 18                	jmp    802795 <getint+0x5d>
	else
		return va_arg(*ap, int);
  80277d:	8b 45 08             	mov    0x8(%ebp),%eax
  802780:	8b 00                	mov    (%eax),%eax
  802782:	8d 50 04             	lea    0x4(%eax),%edx
  802785:	8b 45 08             	mov    0x8(%ebp),%eax
  802788:	89 10                	mov    %edx,(%eax)
  80278a:	8b 45 08             	mov    0x8(%ebp),%eax
  80278d:	8b 00                	mov    (%eax),%eax
  80278f:	83 e8 04             	sub    $0x4,%eax
  802792:	8b 00                	mov    (%eax),%eax
  802794:	99                   	cltd   
}
  802795:	5d                   	pop    %ebp
  802796:	c3                   	ret    

00802797 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802797:	55                   	push   %ebp
  802798:	89 e5                	mov    %esp,%ebp
  80279a:	56                   	push   %esi
  80279b:	53                   	push   %ebx
  80279c:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80279f:	eb 17                	jmp    8027b8 <vprintfmt+0x21>
			if (ch == '\0')
  8027a1:	85 db                	test   %ebx,%ebx
  8027a3:	0f 84 c1 03 00 00    	je     802b6a <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8027a9:	83 ec 08             	sub    $0x8,%esp
  8027ac:	ff 75 0c             	pushl  0xc(%ebp)
  8027af:	53                   	push   %ebx
  8027b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b3:	ff d0                	call   *%eax
  8027b5:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8027b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027bb:	8d 50 01             	lea    0x1(%eax),%edx
  8027be:	89 55 10             	mov    %edx,0x10(%ebp)
  8027c1:	8a 00                	mov    (%eax),%al
  8027c3:	0f b6 d8             	movzbl %al,%ebx
  8027c6:	83 fb 25             	cmp    $0x25,%ebx
  8027c9:	75 d6                	jne    8027a1 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8027cb:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8027cf:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8027d6:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8027dd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8027e4:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8027eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ee:	8d 50 01             	lea    0x1(%eax),%edx
  8027f1:	89 55 10             	mov    %edx,0x10(%ebp)
  8027f4:	8a 00                	mov    (%eax),%al
  8027f6:	0f b6 d8             	movzbl %al,%ebx
  8027f9:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8027fc:	83 f8 5b             	cmp    $0x5b,%eax
  8027ff:	0f 87 3d 03 00 00    	ja     802b42 <vprintfmt+0x3ab>
  802805:	8b 04 85 78 5d 80 00 	mov    0x805d78(,%eax,4),%eax
  80280c:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80280e:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802812:	eb d7                	jmp    8027eb <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802814:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802818:	eb d1                	jmp    8027eb <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80281a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802821:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802824:	89 d0                	mov    %edx,%eax
  802826:	c1 e0 02             	shl    $0x2,%eax
  802829:	01 d0                	add    %edx,%eax
  80282b:	01 c0                	add    %eax,%eax
  80282d:	01 d8                	add    %ebx,%eax
  80282f:	83 e8 30             	sub    $0x30,%eax
  802832:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802835:	8b 45 10             	mov    0x10(%ebp),%eax
  802838:	8a 00                	mov    (%eax),%al
  80283a:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  80283d:	83 fb 2f             	cmp    $0x2f,%ebx
  802840:	7e 3e                	jle    802880 <vprintfmt+0xe9>
  802842:	83 fb 39             	cmp    $0x39,%ebx
  802845:	7f 39                	jg     802880 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802847:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80284a:	eb d5                	jmp    802821 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  80284c:	8b 45 14             	mov    0x14(%ebp),%eax
  80284f:	83 c0 04             	add    $0x4,%eax
  802852:	89 45 14             	mov    %eax,0x14(%ebp)
  802855:	8b 45 14             	mov    0x14(%ebp),%eax
  802858:	83 e8 04             	sub    $0x4,%eax
  80285b:	8b 00                	mov    (%eax),%eax
  80285d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802860:	eb 1f                	jmp    802881 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802862:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802866:	79 83                	jns    8027eb <vprintfmt+0x54>
				width = 0;
  802868:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80286f:	e9 77 ff ff ff       	jmp    8027eb <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802874:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80287b:	e9 6b ff ff ff       	jmp    8027eb <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  802880:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  802881:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802885:	0f 89 60 ff ff ff    	jns    8027eb <vprintfmt+0x54>
				width = precision, precision = -1;
  80288b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80288e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802891:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802898:	e9 4e ff ff ff       	jmp    8027eb <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80289d:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8028a0:	e9 46 ff ff ff       	jmp    8027eb <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8028a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8028a8:	83 c0 04             	add    $0x4,%eax
  8028ab:	89 45 14             	mov    %eax,0x14(%ebp)
  8028ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8028b1:	83 e8 04             	sub    $0x4,%eax
  8028b4:	8b 00                	mov    (%eax),%eax
  8028b6:	83 ec 08             	sub    $0x8,%esp
  8028b9:	ff 75 0c             	pushl  0xc(%ebp)
  8028bc:	50                   	push   %eax
  8028bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c0:	ff d0                	call   *%eax
  8028c2:	83 c4 10             	add    $0x10,%esp
			break;
  8028c5:	e9 9b 02 00 00       	jmp    802b65 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8028ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8028cd:	83 c0 04             	add    $0x4,%eax
  8028d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8028d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8028d6:	83 e8 04             	sub    $0x4,%eax
  8028d9:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8028db:	85 db                	test   %ebx,%ebx
  8028dd:	79 02                	jns    8028e1 <vprintfmt+0x14a>
				err = -err;
  8028df:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8028e1:	83 fb 64             	cmp    $0x64,%ebx
  8028e4:	7f 0b                	jg     8028f1 <vprintfmt+0x15a>
  8028e6:	8b 34 9d c0 5b 80 00 	mov    0x805bc0(,%ebx,4),%esi
  8028ed:	85 f6                	test   %esi,%esi
  8028ef:	75 19                	jne    80290a <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8028f1:	53                   	push   %ebx
  8028f2:	68 65 5d 80 00       	push   $0x805d65
  8028f7:	ff 75 0c             	pushl  0xc(%ebp)
  8028fa:	ff 75 08             	pushl  0x8(%ebp)
  8028fd:	e8 70 02 00 00       	call   802b72 <printfmt>
  802902:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802905:	e9 5b 02 00 00       	jmp    802b65 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80290a:	56                   	push   %esi
  80290b:	68 6e 5d 80 00       	push   $0x805d6e
  802910:	ff 75 0c             	pushl  0xc(%ebp)
  802913:	ff 75 08             	pushl  0x8(%ebp)
  802916:	e8 57 02 00 00       	call   802b72 <printfmt>
  80291b:	83 c4 10             	add    $0x10,%esp
			break;
  80291e:	e9 42 02 00 00       	jmp    802b65 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802923:	8b 45 14             	mov    0x14(%ebp),%eax
  802926:	83 c0 04             	add    $0x4,%eax
  802929:	89 45 14             	mov    %eax,0x14(%ebp)
  80292c:	8b 45 14             	mov    0x14(%ebp),%eax
  80292f:	83 e8 04             	sub    $0x4,%eax
  802932:	8b 30                	mov    (%eax),%esi
  802934:	85 f6                	test   %esi,%esi
  802936:	75 05                	jne    80293d <vprintfmt+0x1a6>
				p = "(null)";
  802938:	be 71 5d 80 00       	mov    $0x805d71,%esi
			if (width > 0 && padc != '-')
  80293d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802941:	7e 6d                	jle    8029b0 <vprintfmt+0x219>
  802943:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802947:	74 67                	je     8029b0 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802949:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80294c:	83 ec 08             	sub    $0x8,%esp
  80294f:	50                   	push   %eax
  802950:	56                   	push   %esi
  802951:	e8 1e 03 00 00       	call   802c74 <strnlen>
  802956:	83 c4 10             	add    $0x10,%esp
  802959:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80295c:	eb 16                	jmp    802974 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80295e:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802962:	83 ec 08             	sub    $0x8,%esp
  802965:	ff 75 0c             	pushl  0xc(%ebp)
  802968:	50                   	push   %eax
  802969:	8b 45 08             	mov    0x8(%ebp),%eax
  80296c:	ff d0                	call   *%eax
  80296e:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802971:	ff 4d e4             	decl   -0x1c(%ebp)
  802974:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802978:	7f e4                	jg     80295e <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80297a:	eb 34                	jmp    8029b0 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80297c:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802980:	74 1c                	je     80299e <vprintfmt+0x207>
  802982:	83 fb 1f             	cmp    $0x1f,%ebx
  802985:	7e 05                	jle    80298c <vprintfmt+0x1f5>
  802987:	83 fb 7e             	cmp    $0x7e,%ebx
  80298a:	7e 12                	jle    80299e <vprintfmt+0x207>
					putch('?', putdat);
  80298c:	83 ec 08             	sub    $0x8,%esp
  80298f:	ff 75 0c             	pushl  0xc(%ebp)
  802992:	6a 3f                	push   $0x3f
  802994:	8b 45 08             	mov    0x8(%ebp),%eax
  802997:	ff d0                	call   *%eax
  802999:	83 c4 10             	add    $0x10,%esp
  80299c:	eb 0f                	jmp    8029ad <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80299e:	83 ec 08             	sub    $0x8,%esp
  8029a1:	ff 75 0c             	pushl  0xc(%ebp)
  8029a4:	53                   	push   %ebx
  8029a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a8:	ff d0                	call   *%eax
  8029aa:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8029ad:	ff 4d e4             	decl   -0x1c(%ebp)
  8029b0:	89 f0                	mov    %esi,%eax
  8029b2:	8d 70 01             	lea    0x1(%eax),%esi
  8029b5:	8a 00                	mov    (%eax),%al
  8029b7:	0f be d8             	movsbl %al,%ebx
  8029ba:	85 db                	test   %ebx,%ebx
  8029bc:	74 24                	je     8029e2 <vprintfmt+0x24b>
  8029be:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029c2:	78 b8                	js     80297c <vprintfmt+0x1e5>
  8029c4:	ff 4d e0             	decl   -0x20(%ebp)
  8029c7:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8029cb:	79 af                	jns    80297c <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029cd:	eb 13                	jmp    8029e2 <vprintfmt+0x24b>
				putch(' ', putdat);
  8029cf:	83 ec 08             	sub    $0x8,%esp
  8029d2:	ff 75 0c             	pushl  0xc(%ebp)
  8029d5:	6a 20                	push   $0x20
  8029d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029da:	ff d0                	call   *%eax
  8029dc:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8029df:	ff 4d e4             	decl   -0x1c(%ebp)
  8029e2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8029e6:	7f e7                	jg     8029cf <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8029e8:	e9 78 01 00 00       	jmp    802b65 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8029ed:	83 ec 08             	sub    $0x8,%esp
  8029f0:	ff 75 e8             	pushl  -0x18(%ebp)
  8029f3:	8d 45 14             	lea    0x14(%ebp),%eax
  8029f6:	50                   	push   %eax
  8029f7:	e8 3c fd ff ff       	call   802738 <getint>
  8029fc:	83 c4 10             	add    $0x10,%esp
  8029ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a02:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802a05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a08:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a0b:	85 d2                	test   %edx,%edx
  802a0d:	79 23                	jns    802a32 <vprintfmt+0x29b>
				putch('-', putdat);
  802a0f:	83 ec 08             	sub    $0x8,%esp
  802a12:	ff 75 0c             	pushl  0xc(%ebp)
  802a15:	6a 2d                	push   $0x2d
  802a17:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1a:	ff d0                	call   *%eax
  802a1c:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802a1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a25:	f7 d8                	neg    %eax
  802a27:	83 d2 00             	adc    $0x0,%edx
  802a2a:	f7 da                	neg    %edx
  802a2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a2f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802a32:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a39:	e9 bc 00 00 00       	jmp    802afa <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802a3e:	83 ec 08             	sub    $0x8,%esp
  802a41:	ff 75 e8             	pushl  -0x18(%ebp)
  802a44:	8d 45 14             	lea    0x14(%ebp),%eax
  802a47:	50                   	push   %eax
  802a48:	e8 84 fc ff ff       	call   8026d1 <getuint>
  802a4d:	83 c4 10             	add    $0x10,%esp
  802a50:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802a53:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802a56:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802a5d:	e9 98 00 00 00       	jmp    802afa <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802a62:	83 ec 08             	sub    $0x8,%esp
  802a65:	ff 75 0c             	pushl  0xc(%ebp)
  802a68:	6a 58                	push   $0x58
  802a6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6d:	ff d0                	call   *%eax
  802a6f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a72:	83 ec 08             	sub    $0x8,%esp
  802a75:	ff 75 0c             	pushl  0xc(%ebp)
  802a78:	6a 58                	push   $0x58
  802a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7d:	ff d0                	call   *%eax
  802a7f:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802a82:	83 ec 08             	sub    $0x8,%esp
  802a85:	ff 75 0c             	pushl  0xc(%ebp)
  802a88:	6a 58                	push   $0x58
  802a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8d:	ff d0                	call   *%eax
  802a8f:	83 c4 10             	add    $0x10,%esp
			break;
  802a92:	e9 ce 00 00 00       	jmp    802b65 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802a97:	83 ec 08             	sub    $0x8,%esp
  802a9a:	ff 75 0c             	pushl  0xc(%ebp)
  802a9d:	6a 30                	push   $0x30
  802a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa2:	ff d0                	call   *%eax
  802aa4:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802aa7:	83 ec 08             	sub    $0x8,%esp
  802aaa:	ff 75 0c             	pushl  0xc(%ebp)
  802aad:	6a 78                	push   $0x78
  802aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  802ab2:	ff d0                	call   *%eax
  802ab4:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802ab7:	8b 45 14             	mov    0x14(%ebp),%eax
  802aba:	83 c0 04             	add    $0x4,%eax
  802abd:	89 45 14             	mov    %eax,0x14(%ebp)
  802ac0:	8b 45 14             	mov    0x14(%ebp),%eax
  802ac3:	83 e8 04             	sub    $0x4,%eax
  802ac6:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802ac8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802acb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802ad2:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802ad9:	eb 1f                	jmp    802afa <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802adb:	83 ec 08             	sub    $0x8,%esp
  802ade:	ff 75 e8             	pushl  -0x18(%ebp)
  802ae1:	8d 45 14             	lea    0x14(%ebp),%eax
  802ae4:	50                   	push   %eax
  802ae5:	e8 e7 fb ff ff       	call   8026d1 <getuint>
  802aea:	83 c4 10             	add    $0x10,%esp
  802aed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802af0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802af3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802afa:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802afe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b01:	83 ec 04             	sub    $0x4,%esp
  802b04:	52                   	push   %edx
  802b05:	ff 75 e4             	pushl  -0x1c(%ebp)
  802b08:	50                   	push   %eax
  802b09:	ff 75 f4             	pushl  -0xc(%ebp)
  802b0c:	ff 75 f0             	pushl  -0x10(%ebp)
  802b0f:	ff 75 0c             	pushl  0xc(%ebp)
  802b12:	ff 75 08             	pushl  0x8(%ebp)
  802b15:	e8 00 fb ff ff       	call   80261a <printnum>
  802b1a:	83 c4 20             	add    $0x20,%esp
			break;
  802b1d:	eb 46                	jmp    802b65 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802b1f:	83 ec 08             	sub    $0x8,%esp
  802b22:	ff 75 0c             	pushl  0xc(%ebp)
  802b25:	53                   	push   %ebx
  802b26:	8b 45 08             	mov    0x8(%ebp),%eax
  802b29:	ff d0                	call   *%eax
  802b2b:	83 c4 10             	add    $0x10,%esp
			break;
  802b2e:	eb 35                	jmp    802b65 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802b30:	c6 05 40 72 94 00 00 	movb   $0x0,0x947240
			break;
  802b37:	eb 2c                	jmp    802b65 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802b39:	c6 05 40 72 94 00 01 	movb   $0x1,0x947240
			break;
  802b40:	eb 23                	jmp    802b65 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802b42:	83 ec 08             	sub    $0x8,%esp
  802b45:	ff 75 0c             	pushl  0xc(%ebp)
  802b48:	6a 25                	push   $0x25
  802b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4d:	ff d0                	call   *%eax
  802b4f:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802b52:	ff 4d 10             	decl   0x10(%ebp)
  802b55:	eb 03                	jmp    802b5a <vprintfmt+0x3c3>
  802b57:	ff 4d 10             	decl   0x10(%ebp)
  802b5a:	8b 45 10             	mov    0x10(%ebp),%eax
  802b5d:	48                   	dec    %eax
  802b5e:	8a 00                	mov    (%eax),%al
  802b60:	3c 25                	cmp    $0x25,%al
  802b62:	75 f3                	jne    802b57 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802b64:	90                   	nop
		}
	}
  802b65:	e9 35 fc ff ff       	jmp    80279f <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802b6a:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802b6b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802b6e:	5b                   	pop    %ebx
  802b6f:	5e                   	pop    %esi
  802b70:	5d                   	pop    %ebp
  802b71:	c3                   	ret    

00802b72 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802b72:	55                   	push   %ebp
  802b73:	89 e5                	mov    %esp,%ebp
  802b75:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802b78:	8d 45 10             	lea    0x10(%ebp),%eax
  802b7b:	83 c0 04             	add    $0x4,%eax
  802b7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  802b81:	8b 45 10             	mov    0x10(%ebp),%eax
  802b84:	ff 75 f4             	pushl  -0xc(%ebp)
  802b87:	50                   	push   %eax
  802b88:	ff 75 0c             	pushl  0xc(%ebp)
  802b8b:	ff 75 08             	pushl  0x8(%ebp)
  802b8e:	e8 04 fc ff ff       	call   802797 <vprintfmt>
  802b93:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802b96:	90                   	nop
  802b97:	c9                   	leave  
  802b98:	c3                   	ret    

00802b99 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802b99:	55                   	push   %ebp
  802b9a:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802b9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b9f:	8b 40 08             	mov    0x8(%eax),%eax
  802ba2:	8d 50 01             	lea    0x1(%eax),%edx
  802ba5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba8:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802bab:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bae:	8b 10                	mov    (%eax),%edx
  802bb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bb3:	8b 40 04             	mov    0x4(%eax),%eax
  802bb6:	39 c2                	cmp    %eax,%edx
  802bb8:	73 12                	jae    802bcc <sprintputch+0x33>
		*b->buf++ = ch;
  802bba:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bbd:	8b 00                	mov    (%eax),%eax
  802bbf:	8d 48 01             	lea    0x1(%eax),%ecx
  802bc2:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bc5:	89 0a                	mov    %ecx,(%edx)
  802bc7:	8b 55 08             	mov    0x8(%ebp),%edx
  802bca:	88 10                	mov    %dl,(%eax)
}
  802bcc:	90                   	nop
  802bcd:	5d                   	pop    %ebp
  802bce:	c3                   	ret    

00802bcf <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802bcf:	55                   	push   %ebp
  802bd0:	89 e5                	mov    %esp,%ebp
  802bd2:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802bd5:	8b 45 08             	mov    0x8(%ebp),%eax
  802bd8:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802bdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bde:	8d 50 ff             	lea    -0x1(%eax),%edx
  802be1:	8b 45 08             	mov    0x8(%ebp),%eax
  802be4:	01 d0                	add    %edx,%eax
  802be6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802be9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802bf0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf4:	74 06                	je     802bfc <vsnprintf+0x2d>
  802bf6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802bfa:	7f 07                	jg     802c03 <vsnprintf+0x34>
		return -E_INVAL;
  802bfc:	b8 03 00 00 00       	mov    $0x3,%eax
  802c01:	eb 20                	jmp    802c23 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802c03:	ff 75 14             	pushl  0x14(%ebp)
  802c06:	ff 75 10             	pushl  0x10(%ebp)
  802c09:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802c0c:	50                   	push   %eax
  802c0d:	68 99 2b 80 00       	push   $0x802b99
  802c12:	e8 80 fb ff ff       	call   802797 <vprintfmt>
  802c17:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802c1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1d:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802c20:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802c23:	c9                   	leave  
  802c24:	c3                   	ret    

00802c25 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802c25:	55                   	push   %ebp
  802c26:	89 e5                	mov    %esp,%ebp
  802c28:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802c2b:	8d 45 10             	lea    0x10(%ebp),%eax
  802c2e:	83 c0 04             	add    $0x4,%eax
  802c31:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802c34:	8b 45 10             	mov    0x10(%ebp),%eax
  802c37:	ff 75 f4             	pushl  -0xc(%ebp)
  802c3a:	50                   	push   %eax
  802c3b:	ff 75 0c             	pushl  0xc(%ebp)
  802c3e:	ff 75 08             	pushl  0x8(%ebp)
  802c41:	e8 89 ff ff ff       	call   802bcf <vsnprintf>
  802c46:	83 c4 10             	add    $0x10,%esp
  802c49:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802c4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802c4f:	c9                   	leave  
  802c50:	c3                   	ret    

00802c51 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802c51:	55                   	push   %ebp
  802c52:	89 e5                	mov    %esp,%ebp
  802c54:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802c57:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c5e:	eb 06                	jmp    802c66 <strlen+0x15>
		n++;
  802c60:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802c63:	ff 45 08             	incl   0x8(%ebp)
  802c66:	8b 45 08             	mov    0x8(%ebp),%eax
  802c69:	8a 00                	mov    (%eax),%al
  802c6b:	84 c0                	test   %al,%al
  802c6d:	75 f1                	jne    802c60 <strlen+0xf>
		n++;
	return n;
  802c6f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c72:	c9                   	leave  
  802c73:	c3                   	ret    

00802c74 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802c74:	55                   	push   %ebp
  802c75:	89 e5                	mov    %esp,%ebp
  802c77:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c7a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c81:	eb 09                	jmp    802c8c <strnlen+0x18>
		n++;
  802c83:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802c86:	ff 45 08             	incl   0x8(%ebp)
  802c89:	ff 4d 0c             	decl   0xc(%ebp)
  802c8c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802c90:	74 09                	je     802c9b <strnlen+0x27>
  802c92:	8b 45 08             	mov    0x8(%ebp),%eax
  802c95:	8a 00                	mov    (%eax),%al
  802c97:	84 c0                	test   %al,%al
  802c99:	75 e8                	jne    802c83 <strnlen+0xf>
		n++;
	return n;
  802c9b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802c9e:	c9                   	leave  
  802c9f:	c3                   	ret    

00802ca0 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802ca0:	55                   	push   %ebp
  802ca1:	89 e5                	mov    %esp,%ebp
  802ca3:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802ca6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802cac:	90                   	nop
  802cad:	8b 45 08             	mov    0x8(%ebp),%eax
  802cb0:	8d 50 01             	lea    0x1(%eax),%edx
  802cb3:	89 55 08             	mov    %edx,0x8(%ebp)
  802cb6:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cb9:	8d 4a 01             	lea    0x1(%edx),%ecx
  802cbc:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802cbf:	8a 12                	mov    (%edx),%dl
  802cc1:	88 10                	mov    %dl,(%eax)
  802cc3:	8a 00                	mov    (%eax),%al
  802cc5:	84 c0                	test   %al,%al
  802cc7:	75 e4                	jne    802cad <strcpy+0xd>
		/* do nothing */;
	return ret;
  802cc9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802ccc:	c9                   	leave  
  802ccd:	c3                   	ret    

00802cce <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802cce:	55                   	push   %ebp
  802ccf:	89 e5                	mov    %esp,%ebp
  802cd1:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802cda:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802ce1:	eb 1f                	jmp    802d02 <strncpy+0x34>
		*dst++ = *src;
  802ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ce6:	8d 50 01             	lea    0x1(%eax),%edx
  802ce9:	89 55 08             	mov    %edx,0x8(%ebp)
  802cec:	8b 55 0c             	mov    0xc(%ebp),%edx
  802cef:	8a 12                	mov    (%edx),%dl
  802cf1:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cf6:	8a 00                	mov    (%eax),%al
  802cf8:	84 c0                	test   %al,%al
  802cfa:	74 03                	je     802cff <strncpy+0x31>
			src++;
  802cfc:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802cff:	ff 45 fc             	incl   -0x4(%ebp)
  802d02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d05:	3b 45 10             	cmp    0x10(%ebp),%eax
  802d08:	72 d9                	jb     802ce3 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802d0a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d0d:	c9                   	leave  
  802d0e:	c3                   	ret    

00802d0f <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802d0f:	55                   	push   %ebp
  802d10:	89 e5                	mov    %esp,%ebp
  802d12:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802d15:	8b 45 08             	mov    0x8(%ebp),%eax
  802d18:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802d1b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d1f:	74 30                	je     802d51 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802d21:	eb 16                	jmp    802d39 <strlcpy+0x2a>
			*dst++ = *src++;
  802d23:	8b 45 08             	mov    0x8(%ebp),%eax
  802d26:	8d 50 01             	lea    0x1(%eax),%edx
  802d29:	89 55 08             	mov    %edx,0x8(%ebp)
  802d2c:	8b 55 0c             	mov    0xc(%ebp),%edx
  802d2f:	8d 4a 01             	lea    0x1(%edx),%ecx
  802d32:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802d35:	8a 12                	mov    (%edx),%dl
  802d37:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802d39:	ff 4d 10             	decl   0x10(%ebp)
  802d3c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d40:	74 09                	je     802d4b <strlcpy+0x3c>
  802d42:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d45:	8a 00                	mov    (%eax),%al
  802d47:	84 c0                	test   %al,%al
  802d49:	75 d8                	jne    802d23 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4e:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802d51:	8b 55 08             	mov    0x8(%ebp),%edx
  802d54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d57:	29 c2                	sub    %eax,%edx
  802d59:	89 d0                	mov    %edx,%eax
}
  802d5b:	c9                   	leave  
  802d5c:	c3                   	ret    

00802d5d <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802d5d:	55                   	push   %ebp
  802d5e:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802d60:	eb 06                	jmp    802d68 <strcmp+0xb>
		p++, q++;
  802d62:	ff 45 08             	incl   0x8(%ebp)
  802d65:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802d68:	8b 45 08             	mov    0x8(%ebp),%eax
  802d6b:	8a 00                	mov    (%eax),%al
  802d6d:	84 c0                	test   %al,%al
  802d6f:	74 0e                	je     802d7f <strcmp+0x22>
  802d71:	8b 45 08             	mov    0x8(%ebp),%eax
  802d74:	8a 10                	mov    (%eax),%dl
  802d76:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d79:	8a 00                	mov    (%eax),%al
  802d7b:	38 c2                	cmp    %al,%dl
  802d7d:	74 e3                	je     802d62 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802d7f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d82:	8a 00                	mov    (%eax),%al
  802d84:	0f b6 d0             	movzbl %al,%edx
  802d87:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d8a:	8a 00                	mov    (%eax),%al
  802d8c:	0f b6 c0             	movzbl %al,%eax
  802d8f:	29 c2                	sub    %eax,%edx
  802d91:	89 d0                	mov    %edx,%eax
}
  802d93:	5d                   	pop    %ebp
  802d94:	c3                   	ret    

00802d95 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802d95:	55                   	push   %ebp
  802d96:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802d98:	eb 09                	jmp    802da3 <strncmp+0xe>
		n--, p++, q++;
  802d9a:	ff 4d 10             	decl   0x10(%ebp)
  802d9d:	ff 45 08             	incl   0x8(%ebp)
  802da0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802da3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802da7:	74 17                	je     802dc0 <strncmp+0x2b>
  802da9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dac:	8a 00                	mov    (%eax),%al
  802dae:	84 c0                	test   %al,%al
  802db0:	74 0e                	je     802dc0 <strncmp+0x2b>
  802db2:	8b 45 08             	mov    0x8(%ebp),%eax
  802db5:	8a 10                	mov    (%eax),%dl
  802db7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dba:	8a 00                	mov    (%eax),%al
  802dbc:	38 c2                	cmp    %al,%dl
  802dbe:	74 da                	je     802d9a <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802dc0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dc4:	75 07                	jne    802dcd <strncmp+0x38>
		return 0;
  802dc6:	b8 00 00 00 00       	mov    $0x0,%eax
  802dcb:	eb 14                	jmp    802de1 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802dcd:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd0:	8a 00                	mov    (%eax),%al
  802dd2:	0f b6 d0             	movzbl %al,%edx
  802dd5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd8:	8a 00                	mov    (%eax),%al
  802dda:	0f b6 c0             	movzbl %al,%eax
  802ddd:	29 c2                	sub    %eax,%edx
  802ddf:	89 d0                	mov    %edx,%eax
}
  802de1:	5d                   	pop    %ebp
  802de2:	c3                   	ret    

00802de3 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802de3:	55                   	push   %ebp
  802de4:	89 e5                	mov    %esp,%ebp
  802de6:	83 ec 04             	sub    $0x4,%esp
  802de9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dec:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802def:	eb 12                	jmp    802e03 <strchr+0x20>
		if (*s == c)
  802df1:	8b 45 08             	mov    0x8(%ebp),%eax
  802df4:	8a 00                	mov    (%eax),%al
  802df6:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802df9:	75 05                	jne    802e00 <strchr+0x1d>
			return (char *) s;
  802dfb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dfe:	eb 11                	jmp    802e11 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802e00:	ff 45 08             	incl   0x8(%ebp)
  802e03:	8b 45 08             	mov    0x8(%ebp),%eax
  802e06:	8a 00                	mov    (%eax),%al
  802e08:	84 c0                	test   %al,%al
  802e0a:	75 e5                	jne    802df1 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802e0c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802e11:	c9                   	leave  
  802e12:	c3                   	ret    

00802e13 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802e13:	55                   	push   %ebp
  802e14:	89 e5                	mov    %esp,%ebp
  802e16:	83 ec 04             	sub    $0x4,%esp
  802e19:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e1c:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802e1f:	eb 0d                	jmp    802e2e <strfind+0x1b>
		if (*s == c)
  802e21:	8b 45 08             	mov    0x8(%ebp),%eax
  802e24:	8a 00                	mov    (%eax),%al
  802e26:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802e29:	74 0e                	je     802e39 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802e2b:	ff 45 08             	incl   0x8(%ebp)
  802e2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802e31:	8a 00                	mov    (%eax),%al
  802e33:	84 c0                	test   %al,%al
  802e35:	75 ea                	jne    802e21 <strfind+0xe>
  802e37:	eb 01                	jmp    802e3a <strfind+0x27>
		if (*s == c)
			break;
  802e39:	90                   	nop
	return (char *) s;
  802e3a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802e3d:	c9                   	leave  
  802e3e:	c3                   	ret    

00802e3f <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802e3f:	55                   	push   %ebp
  802e40:	89 e5                	mov    %esp,%ebp
  802e42:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802e45:	8b 45 08             	mov    0x8(%ebp),%eax
  802e48:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802e4b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802e4f:	76 63                	jbe    802eb4 <memset+0x75>
		uint64 data_block = c;
  802e51:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e54:	99                   	cltd   
  802e55:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802e58:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802e5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e61:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802e65:	c1 e0 08             	shl    $0x8,%eax
  802e68:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e6b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802e6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e71:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e74:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802e78:	c1 e0 10             	shl    $0x10,%eax
  802e7b:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e7e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802e81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e87:	89 c2                	mov    %eax,%edx
  802e89:	b8 00 00 00 00       	mov    $0x0,%eax
  802e8e:	09 45 f0             	or     %eax,-0x10(%ebp)
  802e91:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802e94:	eb 18                	jmp    802eae <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802e96:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e99:	8d 41 08             	lea    0x8(%ecx),%eax
  802e9c:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802e9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea5:	89 01                	mov    %eax,(%ecx)
  802ea7:	89 51 04             	mov    %edx,0x4(%ecx)
  802eaa:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802eae:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802eb2:	77 e2                	ja     802e96 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802eb4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802eb8:	74 23                	je     802edd <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802eba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ebd:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802ec0:	eb 0e                	jmp    802ed0 <memset+0x91>
			*p8++ = (uint8)c;
  802ec2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ec5:	8d 50 01             	lea    0x1(%eax),%edx
  802ec8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802ecb:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ece:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802ed0:	8b 45 10             	mov    0x10(%ebp),%eax
  802ed3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed6:	89 55 10             	mov    %edx,0x10(%ebp)
  802ed9:	85 c0                	test   %eax,%eax
  802edb:	75 e5                	jne    802ec2 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802edd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802ee0:	c9                   	leave  
  802ee1:	c3                   	ret    

00802ee2 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802ee2:	55                   	push   %ebp
  802ee3:	89 e5                	mov    %esp,%ebp
  802ee5:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802ee8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eeb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802eee:	8b 45 08             	mov    0x8(%ebp),%eax
  802ef1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802ef4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802ef8:	76 24                	jbe    802f1e <memcpy+0x3c>
		while(n >= 8){
  802efa:	eb 1c                	jmp    802f18 <memcpy+0x36>
			*d64 = *s64;
  802efc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802eff:	8b 50 04             	mov    0x4(%eax),%edx
  802f02:	8b 00                	mov    (%eax),%eax
  802f04:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802f07:	89 01                	mov    %eax,(%ecx)
  802f09:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802f0c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802f10:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802f14:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802f18:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802f1c:	77 de                	ja     802efc <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802f1e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802f22:	74 31                	je     802f55 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802f24:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f27:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802f2a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802f30:	eb 16                	jmp    802f48 <memcpy+0x66>
			*d8++ = *s8++;
  802f32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f35:	8d 50 01             	lea    0x1(%eax),%edx
  802f38:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802f3b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f3e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802f41:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802f44:	8a 12                	mov    (%edx),%dl
  802f46:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802f48:	8b 45 10             	mov    0x10(%ebp),%eax
  802f4b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f4e:	89 55 10             	mov    %edx,0x10(%ebp)
  802f51:	85 c0                	test   %eax,%eax
  802f53:	75 dd                	jne    802f32 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802f55:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802f58:	c9                   	leave  
  802f59:	c3                   	ret    

00802f5a <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802f5a:	55                   	push   %ebp
  802f5b:	89 e5                	mov    %esp,%ebp
  802f5d:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802f60:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f63:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802f66:	8b 45 08             	mov    0x8(%ebp),%eax
  802f69:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802f6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f6f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f72:	73 50                	jae    802fc4 <memmove+0x6a>
  802f74:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f77:	8b 45 10             	mov    0x10(%ebp),%eax
  802f7a:	01 d0                	add    %edx,%eax
  802f7c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802f7f:	76 43                	jbe    802fc4 <memmove+0x6a>
		s += n;
  802f81:	8b 45 10             	mov    0x10(%ebp),%eax
  802f84:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802f87:	8b 45 10             	mov    0x10(%ebp),%eax
  802f8a:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802f8d:	eb 10                	jmp    802f9f <memmove+0x45>
			*--d = *--s;
  802f8f:	ff 4d f8             	decl   -0x8(%ebp)
  802f92:	ff 4d fc             	decl   -0x4(%ebp)
  802f95:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f98:	8a 10                	mov    (%eax),%dl
  802f9a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f9d:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802f9f:	8b 45 10             	mov    0x10(%ebp),%eax
  802fa2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fa5:	89 55 10             	mov    %edx,0x10(%ebp)
  802fa8:	85 c0                	test   %eax,%eax
  802faa:	75 e3                	jne    802f8f <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802fac:	eb 23                	jmp    802fd1 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802fae:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802fb1:	8d 50 01             	lea    0x1(%eax),%edx
  802fb4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802fb7:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fba:	8d 4a 01             	lea    0x1(%edx),%ecx
  802fbd:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802fc0:	8a 12                	mov    (%edx),%dl
  802fc2:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802fc4:	8b 45 10             	mov    0x10(%ebp),%eax
  802fc7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fca:	89 55 10             	mov    %edx,0x10(%ebp)
  802fcd:	85 c0                	test   %eax,%eax
  802fcf:	75 dd                	jne    802fae <memmove+0x54>
			*d++ = *s++;

	return dst;
  802fd1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802fd4:	c9                   	leave  
  802fd5:	c3                   	ret    

00802fd6 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802fd6:	55                   	push   %ebp
  802fd7:	89 e5                	mov    %esp,%ebp
  802fd9:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802fdc:	8b 45 08             	mov    0x8(%ebp),%eax
  802fdf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802fe2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802fe5:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802fe8:	eb 2a                	jmp    803014 <memcmp+0x3e>
		if (*s1 != *s2)
  802fea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802fed:	8a 10                	mov    (%eax),%dl
  802fef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ff2:	8a 00                	mov    (%eax),%al
  802ff4:	38 c2                	cmp    %al,%dl
  802ff6:	74 16                	je     80300e <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802ff8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ffb:	8a 00                	mov    (%eax),%al
  802ffd:	0f b6 d0             	movzbl %al,%edx
  803000:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803003:	8a 00                	mov    (%eax),%al
  803005:	0f b6 c0             	movzbl %al,%eax
  803008:	29 c2                	sub    %eax,%edx
  80300a:	89 d0                	mov    %edx,%eax
  80300c:	eb 18                	jmp    803026 <memcmp+0x50>
		s1++, s2++;
  80300e:	ff 45 fc             	incl   -0x4(%ebp)
  803011:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  803014:	8b 45 10             	mov    0x10(%ebp),%eax
  803017:	8d 50 ff             	lea    -0x1(%eax),%edx
  80301a:	89 55 10             	mov    %edx,0x10(%ebp)
  80301d:	85 c0                	test   %eax,%eax
  80301f:	75 c9                	jne    802fea <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  803021:	b8 00 00 00 00       	mov    $0x0,%eax
}
  803026:	c9                   	leave  
  803027:	c3                   	ret    

00803028 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  803028:	55                   	push   %ebp
  803029:	89 e5                	mov    %esp,%ebp
  80302b:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80302e:	8b 55 08             	mov    0x8(%ebp),%edx
  803031:	8b 45 10             	mov    0x10(%ebp),%eax
  803034:	01 d0                	add    %edx,%eax
  803036:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  803039:	eb 15                	jmp    803050 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80303b:	8b 45 08             	mov    0x8(%ebp),%eax
  80303e:	8a 00                	mov    (%eax),%al
  803040:	0f b6 d0             	movzbl %al,%edx
  803043:	8b 45 0c             	mov    0xc(%ebp),%eax
  803046:	0f b6 c0             	movzbl %al,%eax
  803049:	39 c2                	cmp    %eax,%edx
  80304b:	74 0d                	je     80305a <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80304d:	ff 45 08             	incl   0x8(%ebp)
  803050:	8b 45 08             	mov    0x8(%ebp),%eax
  803053:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803056:	72 e3                	jb     80303b <memfind+0x13>
  803058:	eb 01                	jmp    80305b <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80305a:	90                   	nop
	return (void *) s;
  80305b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80305e:	c9                   	leave  
  80305f:	c3                   	ret    

00803060 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  803060:	55                   	push   %ebp
  803061:	89 e5                	mov    %esp,%ebp
  803063:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  803066:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80306d:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  803074:	eb 03                	jmp    803079 <strtol+0x19>
		s++;
  803076:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  803079:	8b 45 08             	mov    0x8(%ebp),%eax
  80307c:	8a 00                	mov    (%eax),%al
  80307e:	3c 20                	cmp    $0x20,%al
  803080:	74 f4                	je     803076 <strtol+0x16>
  803082:	8b 45 08             	mov    0x8(%ebp),%eax
  803085:	8a 00                	mov    (%eax),%al
  803087:	3c 09                	cmp    $0x9,%al
  803089:	74 eb                	je     803076 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80308b:	8b 45 08             	mov    0x8(%ebp),%eax
  80308e:	8a 00                	mov    (%eax),%al
  803090:	3c 2b                	cmp    $0x2b,%al
  803092:	75 05                	jne    803099 <strtol+0x39>
		s++;
  803094:	ff 45 08             	incl   0x8(%ebp)
  803097:	eb 13                	jmp    8030ac <strtol+0x4c>
	else if (*s == '-')
  803099:	8b 45 08             	mov    0x8(%ebp),%eax
  80309c:	8a 00                	mov    (%eax),%al
  80309e:	3c 2d                	cmp    $0x2d,%al
  8030a0:	75 0a                	jne    8030ac <strtol+0x4c>
		s++, neg = 1;
  8030a2:	ff 45 08             	incl   0x8(%ebp)
  8030a5:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8030ac:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030b0:	74 06                	je     8030b8 <strtol+0x58>
  8030b2:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8030b6:	75 20                	jne    8030d8 <strtol+0x78>
  8030b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030bb:	8a 00                	mov    (%eax),%al
  8030bd:	3c 30                	cmp    $0x30,%al
  8030bf:	75 17                	jne    8030d8 <strtol+0x78>
  8030c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c4:	40                   	inc    %eax
  8030c5:	8a 00                	mov    (%eax),%al
  8030c7:	3c 78                	cmp    $0x78,%al
  8030c9:	75 0d                	jne    8030d8 <strtol+0x78>
		s += 2, base = 16;
  8030cb:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8030cf:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8030d6:	eb 28                	jmp    803100 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8030d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030dc:	75 15                	jne    8030f3 <strtol+0x93>
  8030de:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e1:	8a 00                	mov    (%eax),%al
  8030e3:	3c 30                	cmp    $0x30,%al
  8030e5:	75 0c                	jne    8030f3 <strtol+0x93>
		s++, base = 8;
  8030e7:	ff 45 08             	incl   0x8(%ebp)
  8030ea:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8030f1:	eb 0d                	jmp    803100 <strtol+0xa0>
	else if (base == 0)
  8030f3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8030f7:	75 07                	jne    803100 <strtol+0xa0>
		base = 10;
  8030f9:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  803100:	8b 45 08             	mov    0x8(%ebp),%eax
  803103:	8a 00                	mov    (%eax),%al
  803105:	3c 2f                	cmp    $0x2f,%al
  803107:	7e 19                	jle    803122 <strtol+0xc2>
  803109:	8b 45 08             	mov    0x8(%ebp),%eax
  80310c:	8a 00                	mov    (%eax),%al
  80310e:	3c 39                	cmp    $0x39,%al
  803110:	7f 10                	jg     803122 <strtol+0xc2>
			dig = *s - '0';
  803112:	8b 45 08             	mov    0x8(%ebp),%eax
  803115:	8a 00                	mov    (%eax),%al
  803117:	0f be c0             	movsbl %al,%eax
  80311a:	83 e8 30             	sub    $0x30,%eax
  80311d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803120:	eb 42                	jmp    803164 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  803122:	8b 45 08             	mov    0x8(%ebp),%eax
  803125:	8a 00                	mov    (%eax),%al
  803127:	3c 60                	cmp    $0x60,%al
  803129:	7e 19                	jle    803144 <strtol+0xe4>
  80312b:	8b 45 08             	mov    0x8(%ebp),%eax
  80312e:	8a 00                	mov    (%eax),%al
  803130:	3c 7a                	cmp    $0x7a,%al
  803132:	7f 10                	jg     803144 <strtol+0xe4>
			dig = *s - 'a' + 10;
  803134:	8b 45 08             	mov    0x8(%ebp),%eax
  803137:	8a 00                	mov    (%eax),%al
  803139:	0f be c0             	movsbl %al,%eax
  80313c:	83 e8 57             	sub    $0x57,%eax
  80313f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803142:	eb 20                	jmp    803164 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  803144:	8b 45 08             	mov    0x8(%ebp),%eax
  803147:	8a 00                	mov    (%eax),%al
  803149:	3c 40                	cmp    $0x40,%al
  80314b:	7e 39                	jle    803186 <strtol+0x126>
  80314d:	8b 45 08             	mov    0x8(%ebp),%eax
  803150:	8a 00                	mov    (%eax),%al
  803152:	3c 5a                	cmp    $0x5a,%al
  803154:	7f 30                	jg     803186 <strtol+0x126>
			dig = *s - 'A' + 10;
  803156:	8b 45 08             	mov    0x8(%ebp),%eax
  803159:	8a 00                	mov    (%eax),%al
  80315b:	0f be c0             	movsbl %al,%eax
  80315e:	83 e8 37             	sub    $0x37,%eax
  803161:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  803164:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803167:	3b 45 10             	cmp    0x10(%ebp),%eax
  80316a:	7d 19                	jge    803185 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80316c:	ff 45 08             	incl   0x8(%ebp)
  80316f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803172:	0f af 45 10          	imul   0x10(%ebp),%eax
  803176:	89 c2                	mov    %eax,%edx
  803178:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80317b:	01 d0                	add    %edx,%eax
  80317d:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  803180:	e9 7b ff ff ff       	jmp    803100 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  803185:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  803186:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80318a:	74 08                	je     803194 <strtol+0x134>
		*endptr = (char *) s;
  80318c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80318f:	8b 55 08             	mov    0x8(%ebp),%edx
  803192:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  803194:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  803198:	74 07                	je     8031a1 <strtol+0x141>
  80319a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80319d:	f7 d8                	neg    %eax
  80319f:	eb 03                	jmp    8031a4 <strtol+0x144>
  8031a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8031a4:	c9                   	leave  
  8031a5:	c3                   	ret    

008031a6 <ltostr>:

void
ltostr(long value, char *str)
{
  8031a6:	55                   	push   %ebp
  8031a7:	89 e5                	mov    %esp,%ebp
  8031a9:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8031ac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8031b3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8031ba:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031be:	79 13                	jns    8031d3 <ltostr+0x2d>
	{
		neg = 1;
  8031c0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8031c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031ca:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8031cd:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8031d0:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8031d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8031d6:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8031db:	99                   	cltd   
  8031dc:	f7 f9                	idiv   %ecx
  8031de:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8031e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8031e4:	8d 50 01             	lea    0x1(%eax),%edx
  8031e7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8031ea:	89 c2                	mov    %eax,%edx
  8031ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8031ef:	01 d0                	add    %edx,%eax
  8031f1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8031f4:	83 c2 30             	add    $0x30,%edx
  8031f7:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8031f9:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8031fc:	b8 67 66 66 66       	mov    $0x66666667,%eax
  803201:	f7 e9                	imul   %ecx
  803203:	c1 fa 02             	sar    $0x2,%edx
  803206:	89 c8                	mov    %ecx,%eax
  803208:	c1 f8 1f             	sar    $0x1f,%eax
  80320b:	29 c2                	sub    %eax,%edx
  80320d:	89 d0                	mov    %edx,%eax
  80320f:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  803212:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803216:	75 bb                	jne    8031d3 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  803218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80321f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803222:	48                   	dec    %eax
  803223:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  803226:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80322a:	74 3d                	je     803269 <ltostr+0xc3>
		start = 1 ;
  80322c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  803233:	eb 34                	jmp    803269 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  803235:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803238:	8b 45 0c             	mov    0xc(%ebp),%eax
  80323b:	01 d0                	add    %edx,%eax
  80323d:	8a 00                	mov    (%eax),%al
  80323f:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  803242:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803245:	8b 45 0c             	mov    0xc(%ebp),%eax
  803248:	01 c2                	add    %eax,%edx
  80324a:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80324d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803250:	01 c8                	add    %ecx,%eax
  803252:	8a 00                	mov    (%eax),%al
  803254:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  803256:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803259:	8b 45 0c             	mov    0xc(%ebp),%eax
  80325c:	01 c2                	add    %eax,%edx
  80325e:	8a 45 eb             	mov    -0x15(%ebp),%al
  803261:	88 02                	mov    %al,(%edx)
		start++ ;
  803263:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  803266:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  803269:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80326c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80326f:	7c c4                	jl     803235 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  803271:	8b 55 f8             	mov    -0x8(%ebp),%edx
  803274:	8b 45 0c             	mov    0xc(%ebp),%eax
  803277:	01 d0                	add    %edx,%eax
  803279:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80327c:	90                   	nop
  80327d:	c9                   	leave  
  80327e:	c3                   	ret    

0080327f <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80327f:	55                   	push   %ebp
  803280:	89 e5                	mov    %esp,%ebp
  803282:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  803285:	ff 75 08             	pushl  0x8(%ebp)
  803288:	e8 c4 f9 ff ff       	call   802c51 <strlen>
  80328d:	83 c4 04             	add    $0x4,%esp
  803290:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  803293:	ff 75 0c             	pushl  0xc(%ebp)
  803296:	e8 b6 f9 ff ff       	call   802c51 <strlen>
  80329b:	83 c4 04             	add    $0x4,%esp
  80329e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8032a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8032a8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8032af:	eb 17                	jmp    8032c8 <strcconcat+0x49>
		final[s] = str1[s] ;
  8032b1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8032b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8032b7:	01 c2                	add    %eax,%edx
  8032b9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8032bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8032bf:	01 c8                	add    %ecx,%eax
  8032c1:	8a 00                	mov    (%eax),%al
  8032c3:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8032c5:	ff 45 fc             	incl   -0x4(%ebp)
  8032c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032cb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032ce:	7c e1                	jl     8032b1 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8032d0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8032d7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8032de:	eb 1f                	jmp    8032ff <strcconcat+0x80>
		final[s++] = str2[i] ;
  8032e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8032e3:	8d 50 01             	lea    0x1(%eax),%edx
  8032e6:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8032e9:	89 c2                	mov    %eax,%edx
  8032eb:	8b 45 10             	mov    0x10(%ebp),%eax
  8032ee:	01 c2                	add    %eax,%edx
  8032f0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8032f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8032f6:	01 c8                	add    %ecx,%eax
  8032f8:	8a 00                	mov    (%eax),%al
  8032fa:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8032fc:	ff 45 f8             	incl   -0x8(%ebp)
  8032ff:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803302:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803305:	7c d9                	jl     8032e0 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  803307:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80330a:	8b 45 10             	mov    0x10(%ebp),%eax
  80330d:	01 d0                	add    %edx,%eax
  80330f:	c6 00 00             	movb   $0x0,(%eax)
}
  803312:	90                   	nop
  803313:	c9                   	leave  
  803314:	c3                   	ret    

00803315 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  803315:	55                   	push   %ebp
  803316:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  803318:	8b 45 14             	mov    0x14(%ebp),%eax
  80331b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803321:	8b 45 14             	mov    0x14(%ebp),%eax
  803324:	8b 00                	mov    (%eax),%eax
  803326:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80332d:	8b 45 10             	mov    0x10(%ebp),%eax
  803330:	01 d0                	add    %edx,%eax
  803332:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803338:	eb 0c                	jmp    803346 <strsplit+0x31>
			*string++ = 0;
  80333a:	8b 45 08             	mov    0x8(%ebp),%eax
  80333d:	8d 50 01             	lea    0x1(%eax),%edx
  803340:	89 55 08             	mov    %edx,0x8(%ebp)
  803343:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  803346:	8b 45 08             	mov    0x8(%ebp),%eax
  803349:	8a 00                	mov    (%eax),%al
  80334b:	84 c0                	test   %al,%al
  80334d:	74 18                	je     803367 <strsplit+0x52>
  80334f:	8b 45 08             	mov    0x8(%ebp),%eax
  803352:	8a 00                	mov    (%eax),%al
  803354:	0f be c0             	movsbl %al,%eax
  803357:	50                   	push   %eax
  803358:	ff 75 0c             	pushl  0xc(%ebp)
  80335b:	e8 83 fa ff ff       	call   802de3 <strchr>
  803360:	83 c4 08             	add    $0x8,%esp
  803363:	85 c0                	test   %eax,%eax
  803365:	75 d3                	jne    80333a <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  803367:	8b 45 08             	mov    0x8(%ebp),%eax
  80336a:	8a 00                	mov    (%eax),%al
  80336c:	84 c0                	test   %al,%al
  80336e:	74 5a                	je     8033ca <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803370:	8b 45 14             	mov    0x14(%ebp),%eax
  803373:	8b 00                	mov    (%eax),%eax
  803375:	83 f8 0f             	cmp    $0xf,%eax
  803378:	75 07                	jne    803381 <strsplit+0x6c>
		{
			return 0;
  80337a:	b8 00 00 00 00       	mov    $0x0,%eax
  80337f:	eb 66                	jmp    8033e7 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  803381:	8b 45 14             	mov    0x14(%ebp),%eax
  803384:	8b 00                	mov    (%eax),%eax
  803386:	8d 48 01             	lea    0x1(%eax),%ecx
  803389:	8b 55 14             	mov    0x14(%ebp),%edx
  80338c:	89 0a                	mov    %ecx,(%edx)
  80338e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803395:	8b 45 10             	mov    0x10(%ebp),%eax
  803398:	01 c2                	add    %eax,%edx
  80339a:	8b 45 08             	mov    0x8(%ebp),%eax
  80339d:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80339f:	eb 03                	jmp    8033a4 <strsplit+0x8f>
			string++;
  8033a1:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8033a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8033a7:	8a 00                	mov    (%eax),%al
  8033a9:	84 c0                	test   %al,%al
  8033ab:	74 8b                	je     803338 <strsplit+0x23>
  8033ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8033b0:	8a 00                	mov    (%eax),%al
  8033b2:	0f be c0             	movsbl %al,%eax
  8033b5:	50                   	push   %eax
  8033b6:	ff 75 0c             	pushl  0xc(%ebp)
  8033b9:	e8 25 fa ff ff       	call   802de3 <strchr>
  8033be:	83 c4 08             	add    $0x8,%esp
  8033c1:	85 c0                	test   %eax,%eax
  8033c3:	74 dc                	je     8033a1 <strsplit+0x8c>
			string++;
	}
  8033c5:	e9 6e ff ff ff       	jmp    803338 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8033ca:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8033cb:	8b 45 14             	mov    0x14(%ebp),%eax
  8033ce:	8b 00                	mov    (%eax),%eax
  8033d0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8033d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8033da:	01 d0                	add    %edx,%eax
  8033dc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  8033e2:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8033e7:	c9                   	leave  
  8033e8:	c3                   	ret    

008033e9 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  8033e9:	55                   	push   %ebp
  8033ea:	89 e5                	mov    %esp,%ebp
  8033ec:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  8033ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8033f2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  8033f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8033fc:	eb 4a                	jmp    803448 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  8033fe:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803401:	8b 45 08             	mov    0x8(%ebp),%eax
  803404:	01 c2                	add    %eax,%edx
  803406:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803409:	8b 45 0c             	mov    0xc(%ebp),%eax
  80340c:	01 c8                	add    %ecx,%eax
  80340e:	8a 00                	mov    (%eax),%al
  803410:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803412:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803415:	8b 45 0c             	mov    0xc(%ebp),%eax
  803418:	01 d0                	add    %edx,%eax
  80341a:	8a 00                	mov    (%eax),%al
  80341c:	3c 40                	cmp    $0x40,%al
  80341e:	7e 25                	jle    803445 <str2lower+0x5c>
  803420:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803423:	8b 45 0c             	mov    0xc(%ebp),%eax
  803426:	01 d0                	add    %edx,%eax
  803428:	8a 00                	mov    (%eax),%al
  80342a:	3c 5a                	cmp    $0x5a,%al
  80342c:	7f 17                	jg     803445 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  80342e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803431:	8b 45 08             	mov    0x8(%ebp),%eax
  803434:	01 d0                	add    %edx,%eax
  803436:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803439:	8b 55 08             	mov    0x8(%ebp),%edx
  80343c:	01 ca                	add    %ecx,%edx
  80343e:	8a 12                	mov    (%edx),%dl
  803440:	83 c2 20             	add    $0x20,%edx
  803443:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  803445:	ff 45 fc             	incl   -0x4(%ebp)
  803448:	ff 75 0c             	pushl  0xc(%ebp)
  80344b:	e8 01 f8 ff ff       	call   802c51 <strlen>
  803450:	83 c4 04             	add    $0x4,%esp
  803453:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  803456:	7f a6                	jg     8033fe <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  803458:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80345b:	c9                   	leave  
  80345c:	c3                   	ret    

0080345d <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  80345d:	55                   	push   %ebp
  80345e:	89 e5                	mov    %esp,%ebp
  803460:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  803463:	a1 08 70 80 00       	mov    0x807008,%eax
  803468:	85 c0                	test   %eax,%eax
  80346a:	74 2d                	je     803499 <uheap_init+0x3c>
	{
		buddy_init();
  80346c:	e8 e8 0c 00 00       	call   804159 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803471:	e8 92 0b 00 00       	call   804008 <sys_get_uheap_strategy>
  803476:	a3 4c 72 94 00       	mov    %eax,0x94724c
		uheapPageAllocStart = USER_HEAP_START;
  80347b:	c7 05 20 73 94 00 00 	movl   $0x80000000,0x947320
  803482:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803485:	c7 05 54 72 94 00 00 	movl   $0x80000000,0x947254
  80348c:	00 00 80 
		__firstTimeFlag = 0;
  80348f:	c7 05 08 70 80 00 00 	movl   $0x0,0x807008
  803496:	00 00 00 
	}
}
  803499:	90                   	nop
  80349a:	c9                   	leave  
  80349b:	c3                   	ret    

0080349c <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80349c:	55                   	push   %ebp
  80349d:	89 e5                	mov    %esp,%ebp
  80349f:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  8034a2:	83 ec 0c             	sub    $0xc,%esp
  8034a5:	68 00 10 00 00       	push   $0x1000
  8034aa:	e8 52 01 00 00       	call   803601 <malloc>
  8034af:	83 c4 10             	add    $0x10,%esp
  8034b2:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8034b5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8034b9:	75 0a                	jne    8034c5 <create_buddy_space+0x29>
			return NULL;
  8034bb:	b8 00 00 00 00       	mov    $0x0,%eax
  8034c0:	e9 9f 00 00 00       	jmp    803564 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  8034c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8034c8:	a1 20 73 94 00       	mov    0x947320,%eax
  8034cd:	29 c2                	sub    %eax,%edx
  8034cf:	89 d0                	mov    %edx,%eax
  8034d1:	c1 e8 0c             	shr    $0xc,%eax
  8034d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  8034d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8034da:	01 c0                	add    %eax,%eax
  8034dc:	c7 04 85 40 73 94 00 	movl   $0x20000001,0x947340(,%eax,4)
  8034e3:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  8034e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034ea:	05 00 08 00 00       	add    $0x800,%eax
  8034ef:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  8034f2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034f5:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  8034f8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034fb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  8034ff:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803503:	75 14                	jne    803519 <create_buddy_space+0x7d>
  803505:	83 ec 04             	sub    $0x4,%esp
  803508:	68 e8 5e 80 00       	push   $0x805ee8
  80350d:	6a 2f                	push   $0x2f
  80350f:	68 0b 5f 80 00       	push   $0x805f0b
  803514:	e8 91 ed ff ff       	call   8022aa <_panic>
  803519:	8b 15 10 73 94 00    	mov    0x947310,%edx
  80351f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803522:	89 50 02             	mov    %edx,0x2(%eax)
  803525:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803528:	8b 40 02             	mov    0x2(%eax),%eax
  80352b:	85 c0                	test   %eax,%eax
  80352d:	74 0d                	je     80353c <create_buddy_space+0xa0>
  80352f:	a1 10 73 94 00       	mov    0x947310,%eax
  803534:	8b 55 ec             	mov    -0x14(%ebp),%edx
  803537:	89 50 06             	mov    %edx,0x6(%eax)
  80353a:	eb 08                	jmp    803544 <create_buddy_space+0xa8>
  80353c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80353f:	a3 14 73 94 00       	mov    %eax,0x947314
  803544:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803547:	a3 10 73 94 00       	mov    %eax,0x947310
  80354c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80354f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803556:	a1 1c 73 94 00       	mov    0x94731c,%eax
  80355b:	40                   	inc    %eax
  80355c:	a3 1c 73 94 00       	mov    %eax,0x94731c
		return p;
  803561:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  803564:	c9                   	leave  
  803565:	c3                   	ret    

00803566 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803566:	55                   	push   %ebp
  803567:	89 e5                	mov    %esp,%ebp
  803569:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  80356c:	8b 45 08             	mov    0x8(%ebp),%eax
  80356f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  803572:	a1 20 73 94 00       	mov    0x947320,%eax
  803577:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80357a:	72 16                	jb     803592 <delete_buddy_space+0x2c>
  80357c:	a1 54 72 94 00       	mov    0x947254,%eax
  803581:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  803584:	73 0c                	jae    803592 <delete_buddy_space+0x2c>
  803586:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803589:	25 ff 0f 00 00       	and    $0xfff,%eax
  80358e:	85 c0                	test   %eax,%eax
  803590:	74 14                	je     8035a6 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  803592:	ff 75 f4             	pushl  -0xc(%ebp)
  803595:	68 18 5f 80 00       	push   $0x805f18
  80359a:	6a 3e                	push   $0x3e
  80359c:	68 0b 5f 80 00       	push   $0x805f0b
  8035a1:	e8 04 ed ff ff       	call   8022aa <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  8035a6:	a1 20 73 94 00       	mov    0x947320,%eax
  8035ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8035ae:	29 c2                	sub    %eax,%edx
  8035b0:	89 d0                	mov    %edx,%eax
  8035b2:	c1 e8 0c             	shr    $0xc,%eax
  8035b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8035b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035bb:	01 c0                	add    %eax,%eax
  8035bd:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8035c4:	c1 e8 1c             	shr    $0x1c,%eax
  8035c7:	83 f8 02             	cmp    $0x2,%eax
  8035ca:	74 14                	je     8035e0 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  8035cc:	ff 75 f4             	pushl  -0xc(%ebp)
  8035cf:	68 44 5f 80 00       	push   $0x805f44
  8035d4:	6a 41                	push   $0x41
  8035d6:	68 0b 5f 80 00       	push   $0x805f0b
  8035db:	e8 ca ec ff ff       	call   8022aa <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  8035e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035e3:	01 c0                	add    %eax,%eax
  8035e5:	c7 04 85 40 73 94 00 	movl   $0x10000001,0x947340(,%eax,4)
  8035ec:	01 00 00 10 
		free(va);
  8035f0:	83 ec 0c             	sub    $0xc,%esp
  8035f3:	ff 75 08             	pushl  0x8(%ebp)
  8035f6:	e8 8e 02 00 00       	call   803889 <free>
  8035fb:	83 c4 10             	add    $0x10,%esp
}
  8035fe:	90                   	nop
  8035ff:	c9                   	leave  
  803600:	c3                   	ret    

00803601 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803601:	55                   	push   %ebp
  803602:	89 e5                	mov    %esp,%ebp
  803604:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803607:	e8 51 fe ff ff       	call   80345d <uheap_init>
	if (size == 0) return NULL ;
  80360c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803610:	75 0a                	jne    80361c <malloc+0x1b>
  803612:	b8 00 00 00 00       	mov    $0x0,%eax
  803617:	e9 6b 02 00 00       	jmp    803887 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  80361c:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  803623:	77 13                	ja     803638 <malloc+0x37>
			return alloc_block(size);
  803625:	83 ec 0c             	sub    $0xc,%esp
  803628:	ff 75 08             	pushl  0x8(%ebp)
  80362b:	e8 e4 0b 00 00       	call   804214 <alloc_block>
  803630:	83 c4 10             	add    $0x10,%esp
  803633:	e9 4f 02 00 00       	jmp    803887 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  803638:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80363f:	76 0a                	jbe    80364b <malloc+0x4a>
			return NULL;
  803641:	b8 00 00 00 00       	mov    $0x0,%eax
  803646:	e9 3c 02 00 00       	jmp    803887 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  80364b:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  803652:	8b 55 08             	mov    0x8(%ebp),%edx
  803655:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803658:	01 d0                	add    %edx,%eax
  80365a:	48                   	dec    %eax
  80365b:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80365e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803661:	ba 00 00 00 00       	mov    $0x0,%edx
  803666:	f7 75 d4             	divl   -0x2c(%ebp)
  803669:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80366c:	29 d0                	sub    %edx,%eax
  80366e:	c1 e8 0c             	shr    $0xc,%eax
  803671:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  803674:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  80367b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80367e:	01 c0                	add    %eax,%eax
  803680:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  803683:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803686:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80368d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803690:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  803697:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80369e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8036a5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8036ac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8036b3:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8036ba:	eb 64                	jmp    803720 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8036bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036bf:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8036c4:	01 c0                	add    %eax,%eax
  8036c6:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8036cd:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8036d2:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8036d5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8036d8:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8036db:	75 0e                	jne    8036eb <malloc+0xea>
			{
				exLink = cur;
  8036dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036e0:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8036e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036e6:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  8036e9:	eb 3b                	jmp    803726 <malloc+0x125>
			}
			if (len > wLen)
  8036eb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8036ee:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8036f1:	76 12                	jbe    803705 <malloc+0x104>
			{
				wLen = len;
  8036f3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8036f6:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  8036f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036fc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  8036ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803702:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  803705:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803708:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80370b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80370e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803713:	01 c0                	add    %eax,%eax
  803715:	40                   	inc    %eax
  803716:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80371d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  803720:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803724:	75 96                	jne    8036bc <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  803726:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80372a:	74 4f                	je     80377b <malloc+0x17a>
		{
			idx = exLink - 1;
  80372c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80372f:	48                   	dec    %eax
  803730:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  803733:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803737:	75 1c                	jne    803755 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  803739:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80373c:	01 c0                	add    %eax,%eax
  80373e:	40                   	inc    %eax
  80373f:	8b 14 85 40 73 94 00 	mov    0x947340(,%eax,4),%edx
  803746:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803749:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
  803750:	e9 e2 00 00 00       	jmp    803837 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  803755:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803758:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80375d:	01 c0                	add    %eax,%eax
  80375f:	8d 50 01             	lea    0x1(%eax),%edx
  803762:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803765:	01 c0                	add    %eax,%eax
  803767:	40                   	inc    %eax
  803768:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  80376f:	89 04 95 40 73 94 00 	mov    %eax,0x947340(,%edx,4)
  803776:	e9 bc 00 00 00       	jmp    803837 <malloc+0x236>
		}
		else if (wLen > need)
  80377b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80377e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803781:	76 77                	jbe    8037fa <malloc+0x1f9>
		{
			idx = wLink - 1;
  803783:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803786:	48                   	dec    %eax
  803787:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  80378a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80378d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803790:	01 d0                	add    %edx,%eax
  803792:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  803795:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803798:	01 c0                	add    %eax,%eax
  80379a:	89 c2                	mov    %eax,%edx
  80379c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80379f:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8037a2:	0d 00 00 00 30       	or     $0x30000000,%eax
  8037a7:	89 04 95 40 73 94 00 	mov    %eax,0x947340(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8037ae:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8037b1:	01 c0                	add    %eax,%eax
  8037b3:	8d 50 01             	lea    0x1(%eax),%edx
  8037b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8037b9:	01 c0                	add    %eax,%eax
  8037bb:	40                   	inc    %eax
  8037bc:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8037c3:	89 04 95 40 73 94 00 	mov    %eax,0x947340(,%edx,4)
			if (wPrv == 0)
  8037ca:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8037ce:	75 12                	jne    8037e2 <malloc+0x1e1>
				__uhm[head] = r + 1;
  8037d0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8037d3:	8d 50 01             	lea    0x1(%eax),%edx
  8037d6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8037d9:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
  8037e0:	eb 55                	jmp    803837 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8037e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8037e5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8037ea:	01 c0                	add    %eax,%eax
  8037ec:	40                   	inc    %eax
  8037ed:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8037f0:	42                   	inc    %edx
  8037f1:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
  8037f8:	eb 3d                	jmp    803837 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8037fa:	8b 15 54 72 94 00    	mov    0x947254,%edx
  803800:	a1 20 73 94 00       	mov    0x947320,%eax
  803805:	29 c2                	sub    %eax,%edx
  803807:	89 d0                	mov    %edx,%eax
  803809:	c1 e8 0c             	shr    $0xc,%eax
  80380c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  80380f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803812:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803815:	01 d0                	add    %edx,%eax
  803817:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80381a:	76 07                	jbe    803823 <malloc+0x222>
				return NULL;
  80381c:	b8 00 00 00 00       	mov    $0x0,%eax
  803821:	eb 64                	jmp    803887 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  803823:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803826:	c1 e0 0c             	shl    $0xc,%eax
  803829:	89 c2                	mov    %eax,%edx
  80382b:	a1 54 72 94 00       	mov    0x947254,%eax
  803830:	01 d0                	add    %edx,%eax
  803832:	a3 54 72 94 00       	mov    %eax,0x947254
		}

		__uhm[2 * idx] = need | (1u << 28);
  803837:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80383a:	01 c0                	add    %eax,%eax
  80383c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80383f:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  803845:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  80384c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80384f:	01 c0                	add    %eax,%eax
  803851:	40                   	inc    %eax
  803852:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803859:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  80385d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803860:	c1 e0 0c             	shl    $0xc,%eax
  803863:	89 c2                	mov    %eax,%edx
  803865:	a1 20 73 94 00       	mov    0x947320,%eax
  80386a:	01 d0                	add    %edx,%eax
  80386c:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  80386f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803872:	c1 e0 0c             	shl    $0xc,%eax
  803875:	83 ec 08             	sub    $0x8,%esp
  803878:	50                   	push   %eax
  803879:	ff 75 b8             	pushl  -0x48(%ebp)
  80387c:	e8 bc 08 00 00       	call   80413d <sys_allocate_user_mem>
  803881:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  803884:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803887:	c9                   	leave  
  803888:	c3                   	ret    

00803889 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803889:	55                   	push   %ebp
  80388a:	89 e5                	mov    %esp,%ebp
  80388c:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  80388f:	8b 45 08             	mov    0x8(%ebp),%eax
  803892:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  803895:	a1 20 73 94 00       	mov    0x947320,%eax
  80389a:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  80389d:	72 0a                	jb     8038a9 <free+0x20>
  80389f:	a1 54 72 94 00       	mov    0x947254,%eax
  8038a4:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8038a7:	72 17                	jb     8038c0 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8038a9:	ff 75 d4             	pushl  -0x2c(%ebp)
  8038ac:	68 78 5f 80 00       	push   $0x805f78
  8038b1:	68 a8 00 00 00       	push   $0xa8
  8038b6:	68 0b 5f 80 00       	push   $0x805f0b
  8038bb:	e8 ea e9 ff ff       	call   8022aa <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8038c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038c3:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8038c6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8038c9:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8038ce:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8038d1:	a1 20 73 94 00       	mov    0x947320,%eax
  8038d6:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8038d9:	29 c2                	sub    %eax,%edx
  8038db:	89 d0                	mov    %edx,%eax
  8038dd:	c1 e8 0c             	shr    $0xc,%eax
  8038e0:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8038e3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8038e6:	01 c0                	add    %eax,%eax
  8038e8:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8038ef:	c1 e8 1c             	shr    $0x1c,%eax
  8038f2:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  8038f5:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  8038f9:	75 1b                	jne    803916 <free+0x8d>
  8038fb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038fe:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803901:	74 13                	je     803916 <free+0x8d>
		{
			free_block(virtual_address);
  803903:	83 ec 0c             	sub    $0xc,%esp
  803906:	ff 75 08             	pushl  0x8(%ebp)
  803909:	e8 d5 0b 00 00       	call   8044e3 <free_block>
  80390e:	83 c4 10             	add    $0x10,%esp
			return;
  803911:	e9 58 02 00 00       	jmp    803b6e <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  803916:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  80391a:	75 08                	jne    803924 <free+0x9b>
  80391c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80391f:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803922:	74 17                	je     80393b <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  803924:	ff 75 d4             	pushl  -0x2c(%ebp)
  803927:	68 78 5f 80 00       	push   $0x805f78
  80392c:	68 b4 00 00 00       	push   $0xb4
  803931:	68 0b 5f 80 00       	push   $0x805f0b
  803936:	e8 6f e9 ff ff       	call   8022aa <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  80393b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80393e:	01 c0                	add    %eax,%eax
  803940:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803947:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80394c:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80394f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803952:	c1 e0 0c             	shl    $0xc,%eax
  803955:	83 ec 08             	sub    $0x8,%esp
  803958:	50                   	push   %eax
  803959:	ff 75 d4             	pushl  -0x2c(%ebp)
  80395c:	e8 c0 07 00 00       	call   804121 <sys_free_user_mem>
  803961:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  803964:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  80396b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80396e:	01 c0                	add    %eax,%eax
  803970:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  803973:	8b 15 54 72 94 00    	mov    0x947254,%edx
  803979:	a1 20 73 94 00       	mov    0x947320,%eax
  80397e:	29 c2                	sub    %eax,%edx
  803980:	89 d0                	mov    %edx,%eax
  803982:	c1 e8 0c             	shr    $0xc,%eax
  803985:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  803988:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80398f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803996:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803999:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039a0:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8039a3:	eb 21                	jmp    8039c6 <free+0x13d>
		{
			pp = prv;
  8039a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8039ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8039ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8039b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8039b4:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8039b9:	01 c0                	add    %eax,%eax
  8039bb:	40                   	inc    %eax
  8039bc:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  8039c3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8039c6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8039ca:	74 09                	je     8039d5 <free+0x14c>
  8039cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8039cf:	48                   	dec    %eax
  8039d0:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8039d3:	72 d0                	jb     8039a5 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8039d5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8039d8:	01 c0                	add    %eax,%eax
  8039da:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  8039e1:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8039e5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8039e8:	01 c0                	add    %eax,%eax
  8039ea:	40                   	inc    %eax
  8039eb:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  8039f2:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  8039f6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8039f9:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8039fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8039ff:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803a02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a05:	89 45 e0             	mov    %eax,-0x20(%ebp)
  803a08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a0b:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  803a0e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803a12:	74 6b                	je     803a7f <free+0x1f6>
  803a14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a17:	8d 48 ff             	lea    -0x1(%eax),%ecx
  803a1a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803a1d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803a20:	01 d0                	add    %edx,%eax
  803a22:	39 c1                	cmp    %eax,%ecx
  803a24:	75 59                	jne    803a7f <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  803a26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a29:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803a2e:	01 c0                	add    %eax,%eax
  803a30:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803a37:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803a3c:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  803a3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a42:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803a47:	01 c0                	add    %eax,%eax
  803a49:	40                   	inc    %eax
  803a4a:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803a51:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  803a54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a57:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803a5c:	01 c0                	add    %eax,%eax
  803a5e:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803a65:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  803a69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803a6c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803a71:	01 c0                	add    %eax,%eax
  803a73:	40                   	inc    %eax
  803a74:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803a7b:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  803a7f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803a83:	74 44                	je     803ac9 <free+0x240>
  803a85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a88:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803a8d:	01 c0                	add    %eax,%eax
  803a8f:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803a96:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803a9b:	89 c2                	mov    %eax,%edx
  803a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803aa0:	01 d0                	add    %edx,%eax
  803aa2:	48                   	dec    %eax
  803aa3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803aa6:	75 21                	jne    803ac9 <free+0x240>
		{
			start = prv - 1;
  803aa8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803aab:	48                   	dec    %eax
  803aac:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  803aaf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ab2:	01 c0                	add    %eax,%eax
  803ab4:	8b 04 85 40 73 94 00 	mov    0x947340(,%eax,4),%eax
  803abb:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803ac0:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  803ac3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ac6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  803ac9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803acc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803acf:	01 d0                	add    %edx,%eax
  803ad1:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  803ad4:	75 3e                	jne    803b14 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  803ad6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ad9:	01 c0                	add    %eax,%eax
  803adb:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803ae2:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  803ae6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803ae9:	01 c0                	add    %eax,%eax
  803aeb:	40                   	inc    %eax
  803aec:	c7 04 85 40 73 94 00 	movl   $0x0,0x947340(,%eax,4)
  803af3:	00 00 00 00 
			link = 0;
  803af7:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  803afe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b01:	c1 e0 0c             	shl    $0xc,%eax
  803b04:	89 c2                	mov    %eax,%edx
  803b06:	a1 20 73 94 00       	mov    0x947320,%eax
  803b0b:	01 d0                	add    %edx,%eax
  803b0d:	a3 54 72 94 00       	mov    %eax,0x947254
  803b12:	eb 2e                	jmp    803b42 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  803b14:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b17:	01 c0                	add    %eax,%eax
  803b19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803b1c:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  803b22:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  803b29:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b2c:	01 c0                	add    %eax,%eax
  803b2e:	8d 50 01             	lea    0x1(%eax),%edx
  803b31:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803b34:	89 04 95 40 73 94 00 	mov    %eax,0x947340(,%edx,4)
			link = start + 1;
  803b3b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b3e:	40                   	inc    %eax
  803b3f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  803b42:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803b46:	75 0f                	jne    803b57 <free+0x2ce>
			__uhm[head] = link;
  803b48:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803b4b:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803b4e:	89 14 85 40 73 94 00 	mov    %edx,0x947340(,%eax,4)
  803b55:	eb 17                	jmp    803b6e <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  803b57:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b5a:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803b5f:	01 c0                	add    %eax,%eax
  803b61:	8d 50 01             	lea    0x1(%eax),%edx
  803b64:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803b67:	89 04 95 40 73 94 00 	mov    %eax,0x947340(,%edx,4)
}
  803b6e:	c9                   	leave  
  803b6f:	c3                   	ret    

00803b70 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803b70:	55                   	push   %ebp
  803b71:	89 e5                	mov    %esp,%ebp
  803b73:	83 ec 18             	sub    $0x18,%esp
  803b76:	8b 45 10             	mov    0x10(%ebp),%eax
  803b79:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803b7c:	e8 dc f8 ff ff       	call   80345d <uheap_init>
	if (size == 0) return NULL ;
  803b81:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803b85:	75 07                	jne    803b8e <smalloc+0x1e>
  803b87:	b8 00 00 00 00       	mov    $0x0,%eax
  803b8c:	eb 17                	jmp    803ba5 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  803b8e:	83 ec 04             	sub    $0x4,%esp
  803b91:	68 9c 5f 80 00       	push   $0x805f9c
  803b96:	68 fa 00 00 00       	push   $0xfa
  803b9b:	68 0b 5f 80 00       	push   $0x805f0b
  803ba0:	e8 05 e7 ff ff       	call   8022aa <_panic>
}
  803ba5:	c9                   	leave  
  803ba6:	c3                   	ret    

00803ba7 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803ba7:	55                   	push   %ebp
  803ba8:	89 e5                	mov    %esp,%ebp
  803baa:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803bad:	e8 ab f8 ff ff       	call   80345d <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  803bb2:	83 ec 04             	sub    $0x4,%esp
  803bb5:	68 c4 5f 80 00       	push   $0x805fc4
  803bba:	68 0a 01 00 00       	push   $0x10a
  803bbf:	68 0b 5f 80 00       	push   $0x805f0b
  803bc4:	e8 e1 e6 ff ff       	call   8022aa <_panic>

00803bc9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803bc9:	55                   	push   %ebp
  803bca:	89 e5                	mov    %esp,%ebp
  803bcc:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803bcf:	83 ec 04             	sub    $0x4,%esp
  803bd2:	68 e8 5f 80 00       	push   $0x805fe8
  803bd7:	68 19 01 00 00       	push   $0x119
  803bdc:	68 0b 5f 80 00       	push   $0x805f0b
  803be1:	e8 c4 e6 ff ff       	call   8022aa <_panic>

00803be6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803be6:	55                   	push   %ebp
  803be7:	89 e5                	mov    %esp,%ebp
  803be9:	57                   	push   %edi
  803bea:	56                   	push   %esi
  803beb:	53                   	push   %ebx
  803bec:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803bef:	8b 45 08             	mov    0x8(%ebp),%eax
  803bf2:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bf5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803bf8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803bfb:	8b 7d 18             	mov    0x18(%ebp),%edi
  803bfe:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803c01:	cd 30                	int    $0x30
  803c03:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803c06:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803c09:	83 c4 10             	add    $0x10,%esp
  803c0c:	5b                   	pop    %ebx
  803c0d:	5e                   	pop    %esi
  803c0e:	5f                   	pop    %edi
  803c0f:	5d                   	pop    %ebp
  803c10:	c3                   	ret    

00803c11 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803c11:	55                   	push   %ebp
  803c12:	89 e5                	mov    %esp,%ebp
  803c14:	83 ec 04             	sub    $0x4,%esp
  803c17:	8b 45 10             	mov    0x10(%ebp),%eax
  803c1a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803c1d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c20:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803c24:	8b 45 08             	mov    0x8(%ebp),%eax
  803c27:	6a 00                	push   $0x0
  803c29:	51                   	push   %ecx
  803c2a:	52                   	push   %edx
  803c2b:	ff 75 0c             	pushl  0xc(%ebp)
  803c2e:	50                   	push   %eax
  803c2f:	6a 00                	push   $0x0
  803c31:	e8 b0 ff ff ff       	call   803be6 <syscall>
  803c36:	83 c4 18             	add    $0x18,%esp
}
  803c39:	90                   	nop
  803c3a:	c9                   	leave  
  803c3b:	c3                   	ret    

00803c3c <sys_cgetc>:

int
sys_cgetc(void)
{
  803c3c:	55                   	push   %ebp
  803c3d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803c3f:	6a 00                	push   $0x0
  803c41:	6a 00                	push   $0x0
  803c43:	6a 00                	push   $0x0
  803c45:	6a 00                	push   $0x0
  803c47:	6a 00                	push   $0x0
  803c49:	6a 02                	push   $0x2
  803c4b:	e8 96 ff ff ff       	call   803be6 <syscall>
  803c50:	83 c4 18             	add    $0x18,%esp
}
  803c53:	c9                   	leave  
  803c54:	c3                   	ret    

00803c55 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803c55:	55                   	push   %ebp
  803c56:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803c58:	6a 00                	push   $0x0
  803c5a:	6a 00                	push   $0x0
  803c5c:	6a 00                	push   $0x0
  803c5e:	6a 00                	push   $0x0
  803c60:	6a 00                	push   $0x0
  803c62:	6a 03                	push   $0x3
  803c64:	e8 7d ff ff ff       	call   803be6 <syscall>
  803c69:	83 c4 18             	add    $0x18,%esp
}
  803c6c:	90                   	nop
  803c6d:	c9                   	leave  
  803c6e:	c3                   	ret    

00803c6f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803c6f:	55                   	push   %ebp
  803c70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803c72:	6a 00                	push   $0x0
  803c74:	6a 00                	push   $0x0
  803c76:	6a 00                	push   $0x0
  803c78:	6a 00                	push   $0x0
  803c7a:	6a 00                	push   $0x0
  803c7c:	6a 04                	push   $0x4
  803c7e:	e8 63 ff ff ff       	call   803be6 <syscall>
  803c83:	83 c4 18             	add    $0x18,%esp
}
  803c86:	90                   	nop
  803c87:	c9                   	leave  
  803c88:	c3                   	ret    

00803c89 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803c89:	55                   	push   %ebp
  803c8a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803c8c:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  803c92:	6a 00                	push   $0x0
  803c94:	6a 00                	push   $0x0
  803c96:	6a 00                	push   $0x0
  803c98:	52                   	push   %edx
  803c99:	50                   	push   %eax
  803c9a:	6a 08                	push   $0x8
  803c9c:	e8 45 ff ff ff       	call   803be6 <syscall>
  803ca1:	83 c4 18             	add    $0x18,%esp
}
  803ca4:	c9                   	leave  
  803ca5:	c3                   	ret    

00803ca6 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803ca6:	55                   	push   %ebp
  803ca7:	89 e5                	mov    %esp,%ebp
  803ca9:	56                   	push   %esi
  803caa:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803cab:	8b 75 18             	mov    0x18(%ebp),%esi
  803cae:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803cb1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803cb4:	8b 55 0c             	mov    0xc(%ebp),%edx
  803cb7:	8b 45 08             	mov    0x8(%ebp),%eax
  803cba:	56                   	push   %esi
  803cbb:	53                   	push   %ebx
  803cbc:	51                   	push   %ecx
  803cbd:	52                   	push   %edx
  803cbe:	50                   	push   %eax
  803cbf:	6a 09                	push   $0x9
  803cc1:	e8 20 ff ff ff       	call   803be6 <syscall>
  803cc6:	83 c4 18             	add    $0x18,%esp
}
  803cc9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803ccc:	5b                   	pop    %ebx
  803ccd:	5e                   	pop    %esi
  803cce:	5d                   	pop    %ebp
  803ccf:	c3                   	ret    

00803cd0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803cd0:	55                   	push   %ebp
  803cd1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803cd3:	6a 00                	push   $0x0
  803cd5:	6a 00                	push   $0x0
  803cd7:	6a 00                	push   $0x0
  803cd9:	6a 00                	push   $0x0
  803cdb:	ff 75 08             	pushl  0x8(%ebp)
  803cde:	6a 0a                	push   $0xa
  803ce0:	e8 01 ff ff ff       	call   803be6 <syscall>
  803ce5:	83 c4 18             	add    $0x18,%esp
}
  803ce8:	c9                   	leave  
  803ce9:	c3                   	ret    

00803cea <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803cea:	55                   	push   %ebp
  803ceb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803ced:	6a 00                	push   $0x0
  803cef:	6a 00                	push   $0x0
  803cf1:	6a 00                	push   $0x0
  803cf3:	ff 75 0c             	pushl  0xc(%ebp)
  803cf6:	ff 75 08             	pushl  0x8(%ebp)
  803cf9:	6a 0b                	push   $0xb
  803cfb:	e8 e6 fe ff ff       	call   803be6 <syscall>
  803d00:	83 c4 18             	add    $0x18,%esp
}
  803d03:	c9                   	leave  
  803d04:	c3                   	ret    

00803d05 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803d05:	55                   	push   %ebp
  803d06:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803d08:	6a 00                	push   $0x0
  803d0a:	6a 00                	push   $0x0
  803d0c:	6a 00                	push   $0x0
  803d0e:	6a 00                	push   $0x0
  803d10:	6a 00                	push   $0x0
  803d12:	6a 0c                	push   $0xc
  803d14:	e8 cd fe ff ff       	call   803be6 <syscall>
  803d19:	83 c4 18             	add    $0x18,%esp
}
  803d1c:	c9                   	leave  
  803d1d:	c3                   	ret    

00803d1e <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803d1e:	55                   	push   %ebp
  803d1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803d21:	6a 00                	push   $0x0
  803d23:	6a 00                	push   $0x0
  803d25:	6a 00                	push   $0x0
  803d27:	6a 00                	push   $0x0
  803d29:	6a 00                	push   $0x0
  803d2b:	6a 0d                	push   $0xd
  803d2d:	e8 b4 fe ff ff       	call   803be6 <syscall>
  803d32:	83 c4 18             	add    $0x18,%esp
}
  803d35:	c9                   	leave  
  803d36:	c3                   	ret    

00803d37 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803d37:	55                   	push   %ebp
  803d38:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803d3a:	6a 00                	push   $0x0
  803d3c:	6a 00                	push   $0x0
  803d3e:	6a 00                	push   $0x0
  803d40:	6a 00                	push   $0x0
  803d42:	6a 00                	push   $0x0
  803d44:	6a 0e                	push   $0xe
  803d46:	e8 9b fe ff ff       	call   803be6 <syscall>
  803d4b:	83 c4 18             	add    $0x18,%esp
}
  803d4e:	c9                   	leave  
  803d4f:	c3                   	ret    

00803d50 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803d50:	55                   	push   %ebp
  803d51:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803d53:	6a 00                	push   $0x0
  803d55:	6a 00                	push   $0x0
  803d57:	6a 00                	push   $0x0
  803d59:	6a 00                	push   $0x0
  803d5b:	6a 00                	push   $0x0
  803d5d:	6a 0f                	push   $0xf
  803d5f:	e8 82 fe ff ff       	call   803be6 <syscall>
  803d64:	83 c4 18             	add    $0x18,%esp
}
  803d67:	c9                   	leave  
  803d68:	c3                   	ret    

00803d69 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803d69:	55                   	push   %ebp
  803d6a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803d6c:	6a 00                	push   $0x0
  803d6e:	6a 00                	push   $0x0
  803d70:	6a 00                	push   $0x0
  803d72:	6a 00                	push   $0x0
  803d74:	ff 75 08             	pushl  0x8(%ebp)
  803d77:	6a 10                	push   $0x10
  803d79:	e8 68 fe ff ff       	call   803be6 <syscall>
  803d7e:	83 c4 18             	add    $0x18,%esp
}
  803d81:	c9                   	leave  
  803d82:	c3                   	ret    

00803d83 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803d83:	55                   	push   %ebp
  803d84:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803d86:	6a 00                	push   $0x0
  803d88:	6a 00                	push   $0x0
  803d8a:	6a 00                	push   $0x0
  803d8c:	6a 00                	push   $0x0
  803d8e:	6a 00                	push   $0x0
  803d90:	6a 11                	push   $0x11
  803d92:	e8 4f fe ff ff       	call   803be6 <syscall>
  803d97:	83 c4 18             	add    $0x18,%esp
}
  803d9a:	90                   	nop
  803d9b:	c9                   	leave  
  803d9c:	c3                   	ret    

00803d9d <sys_cputc>:

void
sys_cputc(const char c)
{
  803d9d:	55                   	push   %ebp
  803d9e:	89 e5                	mov    %esp,%ebp
  803da0:	83 ec 04             	sub    $0x4,%esp
  803da3:	8b 45 08             	mov    0x8(%ebp),%eax
  803da6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803da9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803dad:	6a 00                	push   $0x0
  803daf:	6a 00                	push   $0x0
  803db1:	6a 00                	push   $0x0
  803db3:	6a 00                	push   $0x0
  803db5:	50                   	push   %eax
  803db6:	6a 01                	push   $0x1
  803db8:	e8 29 fe ff ff       	call   803be6 <syscall>
  803dbd:	83 c4 18             	add    $0x18,%esp
}
  803dc0:	90                   	nop
  803dc1:	c9                   	leave  
  803dc2:	c3                   	ret    

00803dc3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803dc3:	55                   	push   %ebp
  803dc4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803dc6:	6a 00                	push   $0x0
  803dc8:	6a 00                	push   $0x0
  803dca:	6a 00                	push   $0x0
  803dcc:	6a 00                	push   $0x0
  803dce:	6a 00                	push   $0x0
  803dd0:	6a 14                	push   $0x14
  803dd2:	e8 0f fe ff ff       	call   803be6 <syscall>
  803dd7:	83 c4 18             	add    $0x18,%esp
}
  803dda:	90                   	nop
  803ddb:	c9                   	leave  
  803ddc:	c3                   	ret    

00803ddd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803ddd:	55                   	push   %ebp
  803dde:	89 e5                	mov    %esp,%ebp
  803de0:	83 ec 04             	sub    $0x4,%esp
  803de3:	8b 45 10             	mov    0x10(%ebp),%eax
  803de6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803de9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803dec:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803df0:	8b 45 08             	mov    0x8(%ebp),%eax
  803df3:	6a 00                	push   $0x0
  803df5:	51                   	push   %ecx
  803df6:	52                   	push   %edx
  803df7:	ff 75 0c             	pushl  0xc(%ebp)
  803dfa:	50                   	push   %eax
  803dfb:	6a 15                	push   $0x15
  803dfd:	e8 e4 fd ff ff       	call   803be6 <syscall>
  803e02:	83 c4 18             	add    $0x18,%esp
}
  803e05:	c9                   	leave  
  803e06:	c3                   	ret    

00803e07 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803e07:	55                   	push   %ebp
  803e08:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803e0a:	8b 55 10             	mov    0x10(%ebp),%edx
  803e0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  803e10:	6a 00                	push   $0x0
  803e12:	6a 00                	push   $0x0
  803e14:	52                   	push   %edx
  803e15:	50                   	push   %eax
  803e16:	ff 75 08             	pushl  0x8(%ebp)
  803e19:	6a 16                	push   $0x16
  803e1b:	e8 c6 fd ff ff       	call   803be6 <syscall>
  803e20:	83 c4 18             	add    $0x18,%esp
}
  803e23:	c9                   	leave  
  803e24:	c3                   	ret    

00803e25 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803e25:	55                   	push   %ebp
  803e26:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e28:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  803e2e:	6a 00                	push   $0x0
  803e30:	6a 00                	push   $0x0
  803e32:	6a 00                	push   $0x0
  803e34:	52                   	push   %edx
  803e35:	50                   	push   %eax
  803e36:	6a 17                	push   $0x17
  803e38:	e8 a9 fd ff ff       	call   803be6 <syscall>
  803e3d:	83 c4 18             	add    $0x18,%esp
}
  803e40:	c9                   	leave  
  803e41:	c3                   	ret    

00803e42 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803e42:	55                   	push   %ebp
  803e43:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803e45:	8b 55 0c             	mov    0xc(%ebp),%edx
  803e48:	8b 45 08             	mov    0x8(%ebp),%eax
  803e4b:	6a 00                	push   $0x0
  803e4d:	6a 00                	push   $0x0
  803e4f:	6a 00                	push   $0x0
  803e51:	52                   	push   %edx
  803e52:	50                   	push   %eax
  803e53:	6a 18                	push   $0x18
  803e55:	e8 8c fd ff ff       	call   803be6 <syscall>
  803e5a:	83 c4 18             	add    $0x18,%esp
}
  803e5d:	c9                   	leave  
  803e5e:	c3                   	ret    

00803e5f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803e5f:	55                   	push   %ebp
  803e60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803e62:	8b 45 08             	mov    0x8(%ebp),%eax
  803e65:	6a 00                	push   $0x0
  803e67:	ff 75 14             	pushl  0x14(%ebp)
  803e6a:	ff 75 10             	pushl  0x10(%ebp)
  803e6d:	ff 75 0c             	pushl  0xc(%ebp)
  803e70:	50                   	push   %eax
  803e71:	6a 19                	push   $0x19
  803e73:	e8 6e fd ff ff       	call   803be6 <syscall>
  803e78:	83 c4 18             	add    $0x18,%esp
}
  803e7b:	c9                   	leave  
  803e7c:	c3                   	ret    

00803e7d <sys_run_env>:

void sys_run_env(int32 envId)
{
  803e7d:	55                   	push   %ebp
  803e7e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803e80:	8b 45 08             	mov    0x8(%ebp),%eax
  803e83:	6a 00                	push   $0x0
  803e85:	6a 00                	push   $0x0
  803e87:	6a 00                	push   $0x0
  803e89:	6a 00                	push   $0x0
  803e8b:	50                   	push   %eax
  803e8c:	6a 1a                	push   $0x1a
  803e8e:	e8 53 fd ff ff       	call   803be6 <syscall>
  803e93:	83 c4 18             	add    $0x18,%esp
}
  803e96:	90                   	nop
  803e97:	c9                   	leave  
  803e98:	c3                   	ret    

00803e99 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803e99:	55                   	push   %ebp
  803e9a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  803e9f:	6a 00                	push   $0x0
  803ea1:	6a 00                	push   $0x0
  803ea3:	6a 00                	push   $0x0
  803ea5:	6a 00                	push   $0x0
  803ea7:	50                   	push   %eax
  803ea8:	6a 1b                	push   $0x1b
  803eaa:	e8 37 fd ff ff       	call   803be6 <syscall>
  803eaf:	83 c4 18             	add    $0x18,%esp
}
  803eb2:	c9                   	leave  
  803eb3:	c3                   	ret    

00803eb4 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803eb4:	55                   	push   %ebp
  803eb5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803eb7:	6a 00                	push   $0x0
  803eb9:	6a 00                	push   $0x0
  803ebb:	6a 00                	push   $0x0
  803ebd:	6a 00                	push   $0x0
  803ebf:	6a 00                	push   $0x0
  803ec1:	6a 05                	push   $0x5
  803ec3:	e8 1e fd ff ff       	call   803be6 <syscall>
  803ec8:	83 c4 18             	add    $0x18,%esp
}
  803ecb:	c9                   	leave  
  803ecc:	c3                   	ret    

00803ecd <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803ecd:	55                   	push   %ebp
  803ece:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803ed0:	6a 00                	push   $0x0
  803ed2:	6a 00                	push   $0x0
  803ed4:	6a 00                	push   $0x0
  803ed6:	6a 00                	push   $0x0
  803ed8:	6a 00                	push   $0x0
  803eda:	6a 06                	push   $0x6
  803edc:	e8 05 fd ff ff       	call   803be6 <syscall>
  803ee1:	83 c4 18             	add    $0x18,%esp
}
  803ee4:	c9                   	leave  
  803ee5:	c3                   	ret    

00803ee6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803ee6:	55                   	push   %ebp
  803ee7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803ee9:	6a 00                	push   $0x0
  803eeb:	6a 00                	push   $0x0
  803eed:	6a 00                	push   $0x0
  803eef:	6a 00                	push   $0x0
  803ef1:	6a 00                	push   $0x0
  803ef3:	6a 07                	push   $0x7
  803ef5:	e8 ec fc ff ff       	call   803be6 <syscall>
  803efa:	83 c4 18             	add    $0x18,%esp
}
  803efd:	c9                   	leave  
  803efe:	c3                   	ret    

00803eff <sys_exit_env>:


void sys_exit_env(void)
{
  803eff:	55                   	push   %ebp
  803f00:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803f02:	6a 00                	push   $0x0
  803f04:	6a 00                	push   $0x0
  803f06:	6a 00                	push   $0x0
  803f08:	6a 00                	push   $0x0
  803f0a:	6a 00                	push   $0x0
  803f0c:	6a 1c                	push   $0x1c
  803f0e:	e8 d3 fc ff ff       	call   803be6 <syscall>
  803f13:	83 c4 18             	add    $0x18,%esp
}
  803f16:	90                   	nop
  803f17:	c9                   	leave  
  803f18:	c3                   	ret    

00803f19 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803f19:	55                   	push   %ebp
  803f1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803f1c:	6a 00                	push   $0x0
  803f1e:	6a 00                	push   $0x0
  803f20:	ff 75 10             	pushl  0x10(%ebp)
  803f23:	ff 75 0c             	pushl  0xc(%ebp)
  803f26:	ff 75 08             	pushl  0x8(%ebp)
  803f29:	6a 13                	push   $0x13
  803f2b:	e8 b6 fc ff ff       	call   803be6 <syscall>
  803f30:	83 c4 18             	add    $0x18,%esp
	return ;
  803f33:	90                   	nop
}
  803f34:	c9                   	leave  
  803f35:	c3                   	ret    

00803f36 <sys_rcr2>:
uint32 sys_rcr2()
{
  803f36:	55                   	push   %ebp
  803f37:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803f39:	6a 00                	push   $0x0
  803f3b:	6a 00                	push   $0x0
  803f3d:	6a 00                	push   $0x0
  803f3f:	6a 00                	push   $0x0
  803f41:	6a 00                	push   $0x0
  803f43:	6a 1e                	push   $0x1e
  803f45:	e8 9c fc ff ff       	call   803be6 <syscall>
  803f4a:	83 c4 18             	add    $0x18,%esp
}
  803f4d:	c9                   	leave  
  803f4e:	c3                   	ret    

00803f4f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803f4f:	55                   	push   %ebp
  803f50:	89 e5                	mov    %esp,%ebp
  803f52:	83 ec 04             	sub    $0x4,%esp
  803f55:	8b 45 08             	mov    0x8(%ebp),%eax
  803f58:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803f5b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803f5f:	6a 00                	push   $0x0
  803f61:	6a 00                	push   $0x0
  803f63:	6a 00                	push   $0x0
  803f65:	6a 00                	push   $0x0
  803f67:	50                   	push   %eax
  803f68:	6a 1f                	push   $0x1f
  803f6a:	e8 77 fc ff ff       	call   803be6 <syscall>
  803f6f:	83 c4 18             	add    $0x18,%esp
	return ;
  803f72:	90                   	nop
}
  803f73:	c9                   	leave  
  803f74:	c3                   	ret    

00803f75 <rsttst>:
void rsttst()
{
  803f75:	55                   	push   %ebp
  803f76:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803f78:	6a 00                	push   $0x0
  803f7a:	6a 00                	push   $0x0
  803f7c:	6a 00                	push   $0x0
  803f7e:	6a 00                	push   $0x0
  803f80:	6a 00                	push   $0x0
  803f82:	6a 21                	push   $0x21
  803f84:	e8 5d fc ff ff       	call   803be6 <syscall>
  803f89:	83 c4 18             	add    $0x18,%esp
	return ;
  803f8c:	90                   	nop
}
  803f8d:	c9                   	leave  
  803f8e:	c3                   	ret    

00803f8f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803f8f:	55                   	push   %ebp
  803f90:	89 e5                	mov    %esp,%ebp
  803f92:	83 ec 04             	sub    $0x4,%esp
  803f95:	8b 45 14             	mov    0x14(%ebp),%eax
  803f98:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803f9b:	8b 55 18             	mov    0x18(%ebp),%edx
  803f9e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803fa2:	52                   	push   %edx
  803fa3:	50                   	push   %eax
  803fa4:	ff 75 10             	pushl  0x10(%ebp)
  803fa7:	ff 75 0c             	pushl  0xc(%ebp)
  803faa:	ff 75 08             	pushl  0x8(%ebp)
  803fad:	6a 20                	push   $0x20
  803faf:	e8 32 fc ff ff       	call   803be6 <syscall>
  803fb4:	83 c4 18             	add    $0x18,%esp
	return ;
  803fb7:	90                   	nop
}
  803fb8:	c9                   	leave  
  803fb9:	c3                   	ret    

00803fba <chktst>:
void chktst(uint32 n)
{
  803fba:	55                   	push   %ebp
  803fbb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803fbd:	6a 00                	push   $0x0
  803fbf:	6a 00                	push   $0x0
  803fc1:	6a 00                	push   $0x0
  803fc3:	6a 00                	push   $0x0
  803fc5:	ff 75 08             	pushl  0x8(%ebp)
  803fc8:	6a 22                	push   $0x22
  803fca:	e8 17 fc ff ff       	call   803be6 <syscall>
  803fcf:	83 c4 18             	add    $0x18,%esp
	return ;
  803fd2:	90                   	nop
}
  803fd3:	c9                   	leave  
  803fd4:	c3                   	ret    

00803fd5 <inctst>:

void inctst()
{
  803fd5:	55                   	push   %ebp
  803fd6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803fd8:	6a 00                	push   $0x0
  803fda:	6a 00                	push   $0x0
  803fdc:	6a 00                	push   $0x0
  803fde:	6a 00                	push   $0x0
  803fe0:	6a 00                	push   $0x0
  803fe2:	6a 23                	push   $0x23
  803fe4:	e8 fd fb ff ff       	call   803be6 <syscall>
  803fe9:	83 c4 18             	add    $0x18,%esp
	return ;
  803fec:	90                   	nop
}
  803fed:	c9                   	leave  
  803fee:	c3                   	ret    

00803fef <gettst>:
uint32 gettst()
{
  803fef:	55                   	push   %ebp
  803ff0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803ff2:	6a 00                	push   $0x0
  803ff4:	6a 00                	push   $0x0
  803ff6:	6a 00                	push   $0x0
  803ff8:	6a 00                	push   $0x0
  803ffa:	6a 00                	push   $0x0
  803ffc:	6a 24                	push   $0x24
  803ffe:	e8 e3 fb ff ff       	call   803be6 <syscall>
  804003:	83 c4 18             	add    $0x18,%esp
}
  804006:	c9                   	leave  
  804007:	c3                   	ret    

00804008 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  804008:	55                   	push   %ebp
  804009:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80400b:	6a 00                	push   $0x0
  80400d:	6a 00                	push   $0x0
  80400f:	6a 00                	push   $0x0
  804011:	6a 00                	push   $0x0
  804013:	6a 00                	push   $0x0
  804015:	6a 25                	push   $0x25
  804017:	e8 ca fb ff ff       	call   803be6 <syscall>
  80401c:	83 c4 18             	add    $0x18,%esp
  80401f:	a3 4c 72 94 00       	mov    %eax,0x94724c
	return uheapPlaceStrategy ;
  804024:	a1 4c 72 94 00       	mov    0x94724c,%eax
}
  804029:	c9                   	leave  
  80402a:	c3                   	ret    

0080402b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80402b:	55                   	push   %ebp
  80402c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80402e:	8b 45 08             	mov    0x8(%ebp),%eax
  804031:	a3 4c 72 94 00       	mov    %eax,0x94724c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  804036:	6a 00                	push   $0x0
  804038:	6a 00                	push   $0x0
  80403a:	6a 00                	push   $0x0
  80403c:	6a 00                	push   $0x0
  80403e:	ff 75 08             	pushl  0x8(%ebp)
  804041:	6a 26                	push   $0x26
  804043:	e8 9e fb ff ff       	call   803be6 <syscall>
  804048:	83 c4 18             	add    $0x18,%esp
	return ;
  80404b:	90                   	nop
}
  80404c:	c9                   	leave  
  80404d:	c3                   	ret    

0080404e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80404e:	55                   	push   %ebp
  80404f:	89 e5                	mov    %esp,%ebp
  804051:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  804052:	8b 5d 14             	mov    0x14(%ebp),%ebx
  804055:	8b 4d 10             	mov    0x10(%ebp),%ecx
  804058:	8b 55 0c             	mov    0xc(%ebp),%edx
  80405b:	8b 45 08             	mov    0x8(%ebp),%eax
  80405e:	6a 00                	push   $0x0
  804060:	53                   	push   %ebx
  804061:	51                   	push   %ecx
  804062:	52                   	push   %edx
  804063:	50                   	push   %eax
  804064:	6a 27                	push   $0x27
  804066:	e8 7b fb ff ff       	call   803be6 <syscall>
  80406b:	83 c4 18             	add    $0x18,%esp
}
  80406e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  804071:	c9                   	leave  
  804072:	c3                   	ret    

00804073 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  804073:	55                   	push   %ebp
  804074:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  804076:	8b 55 0c             	mov    0xc(%ebp),%edx
  804079:	8b 45 08             	mov    0x8(%ebp),%eax
  80407c:	6a 00                	push   $0x0
  80407e:	6a 00                	push   $0x0
  804080:	6a 00                	push   $0x0
  804082:	52                   	push   %edx
  804083:	50                   	push   %eax
  804084:	6a 28                	push   $0x28
  804086:	e8 5b fb ff ff       	call   803be6 <syscall>
  80408b:	83 c4 18             	add    $0x18,%esp
}
  80408e:	c9                   	leave  
  80408f:	c3                   	ret    

00804090 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  804090:	55                   	push   %ebp
  804091:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  804093:	8b 4d 14             	mov    0x14(%ebp),%ecx
  804096:	8b 55 0c             	mov    0xc(%ebp),%edx
  804099:	8b 45 08             	mov    0x8(%ebp),%eax
  80409c:	6a 00                	push   $0x0
  80409e:	51                   	push   %ecx
  80409f:	ff 75 10             	pushl  0x10(%ebp)
  8040a2:	52                   	push   %edx
  8040a3:	50                   	push   %eax
  8040a4:	6a 29                	push   $0x29
  8040a6:	e8 3b fb ff ff       	call   803be6 <syscall>
  8040ab:	83 c4 18             	add    $0x18,%esp
}
  8040ae:	c9                   	leave  
  8040af:	c3                   	ret    

008040b0 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8040b0:	55                   	push   %ebp
  8040b1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8040b3:	6a 00                	push   $0x0
  8040b5:	6a 00                	push   $0x0
  8040b7:	ff 75 10             	pushl  0x10(%ebp)
  8040ba:	ff 75 0c             	pushl  0xc(%ebp)
  8040bd:	ff 75 08             	pushl  0x8(%ebp)
  8040c0:	6a 12                	push   $0x12
  8040c2:	e8 1f fb ff ff       	call   803be6 <syscall>
  8040c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8040ca:	90                   	nop
}
  8040cb:	c9                   	leave  
  8040cc:	c3                   	ret    

008040cd <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8040cd:	55                   	push   %ebp
  8040ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8040d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8040d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8040d6:	6a 00                	push   $0x0
  8040d8:	6a 00                	push   $0x0
  8040da:	6a 00                	push   $0x0
  8040dc:	52                   	push   %edx
  8040dd:	50                   	push   %eax
  8040de:	6a 2a                	push   $0x2a
  8040e0:	e8 01 fb ff ff       	call   803be6 <syscall>
  8040e5:	83 c4 18             	add    $0x18,%esp
	return;
  8040e8:	90                   	nop
}
  8040e9:	c9                   	leave  
  8040ea:	c3                   	ret    

008040eb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8040eb:	55                   	push   %ebp
  8040ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8040ee:	6a 00                	push   $0x0
  8040f0:	6a 00                	push   $0x0
  8040f2:	6a 00                	push   $0x0
  8040f4:	6a 00                	push   $0x0
  8040f6:	6a 00                	push   $0x0
  8040f8:	6a 2b                	push   $0x2b
  8040fa:	e8 e7 fa ff ff       	call   803be6 <syscall>
  8040ff:	83 c4 18             	add    $0x18,%esp
}
  804102:	c9                   	leave  
  804103:	c3                   	ret    

00804104 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  804104:	55                   	push   %ebp
  804105:	89 e5                	mov    %esp,%ebp
  804107:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80410a:	83 ec 04             	sub    $0x4,%esp
  80410d:	68 0c 60 80 00       	push   $0x80600c
  804112:	68 0a 01 00 00       	push   $0x10a
  804117:	68 1c 60 80 00       	push   $0x80601c
  80411c:	e8 89 e1 ff ff       	call   8022aa <_panic>

00804121 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  804121:	55                   	push   %ebp
  804122:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  804124:	6a 00                	push   $0x0
  804126:	6a 00                	push   $0x0
  804128:	6a 00                	push   $0x0
  80412a:	ff 75 0c             	pushl  0xc(%ebp)
  80412d:	ff 75 08             	pushl  0x8(%ebp)
  804130:	6a 33                	push   $0x33
  804132:	e8 af fa ff ff       	call   803be6 <syscall>
  804137:	83 c4 18             	add    $0x18,%esp
	return;
  80413a:	90                   	nop
}
  80413b:	c9                   	leave  
  80413c:	c3                   	ret    

0080413d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80413d:	55                   	push   %ebp
  80413e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  804140:	6a 00                	push   $0x0
  804142:	6a 00                	push   $0x0
  804144:	6a 00                	push   $0x0
  804146:	ff 75 0c             	pushl  0xc(%ebp)
  804149:	ff 75 08             	pushl  0x8(%ebp)
  80414c:	6a 34                	push   $0x34
  80414e:	e8 93 fa ff ff       	call   803be6 <syscall>
  804153:	83 c4 18             	add    $0x18,%esp
	return ;
  804156:	90                   	nop
}
  804157:	c9                   	leave  
  804158:	c3                   	ret    

00804159 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  804159:	55                   	push   %ebp
  80415a:	89 e5                	mov    %esp,%ebp
  80415c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80415f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  804166:	eb 36                	jmp    80419e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  804168:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80416b:	c1 e0 04             	shl    $0x4,%eax
  80416e:	05 60 72 94 00       	add    $0x947260,%eax
  804173:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  804179:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80417c:	c1 e0 04             	shl    $0x4,%eax
  80417f:	05 64 72 94 00       	add    $0x947264,%eax
  804184:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80418a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80418d:	c1 e0 04             	shl    $0x4,%eax
  804190:	05 6c 72 94 00       	add    $0x94726c,%eax
  804195:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80419b:	ff 45 fc             	incl   -0x4(%ebp)
  80419e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8041a2:	7e c4                	jle    804168 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8041a4:	90                   	nop
  8041a5:	c9                   	leave  
  8041a6:	c3                   	ret    

008041a7 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8041a7:	55                   	push   %ebp
  8041a8:	89 e5                	mov    %esp,%ebp
  8041aa:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8041ad:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8041b4:	eb 24                	jmp    8041da <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8041b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041b9:	c1 e0 04             	shl    $0x4,%eax
  8041bc:	05 6c 72 94 00       	add    $0x94726c,%eax
  8041c1:	8b 00                	mov    (%eax),%eax
  8041c3:	83 ec 04             	sub    $0x4,%esp
  8041c6:	50                   	push   %eax
  8041c7:	ff 75 f4             	pushl  -0xc(%ebp)
  8041ca:	68 2c 60 80 00       	push   $0x80602c
  8041cf:	e8 a4 e3 ff ff       	call   802578 <cprintf>
  8041d4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8041d7:	ff 45 f4             	incl   -0xc(%ebp)
  8041da:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8041de:	7e d6                	jle    8041b6 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8041e0:	90                   	nop
  8041e1:	c9                   	leave  
  8041e2:	c3                   	ret    

008041e3 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8041e3:	55                   	push   %ebp
  8041e4:	89 e5                	mov    %esp,%ebp
  8041e6:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8041e9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8041ed:	75 07                	jne    8041f6 <get_block_size+0x13>
			return 0;
  8041ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8041f4:	eb 1c                	jmp    804212 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8041f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8041f9:	83 e8 0a             	sub    $0xa,%eax
  8041fc:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8041ff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  804202:	8a 00                	mov    (%eax),%al
  804204:	0f b6 c0             	movzbl %al,%eax
  804207:	ba 01 00 00 00       	mov    $0x1,%edx
  80420c:	88 c1                	mov    %al,%cl
  80420e:	d3 e2                	shl    %cl,%edx
  804210:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  804212:	c9                   	leave  
  804213:	c3                   	ret    

00804214 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  804214:	55                   	push   %ebp
  804215:	89 e5                	mov    %esp,%ebp
  804217:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  80421a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80421e:	75 0a                	jne    80422a <alloc_block+0x16>
			return NULL;
  804220:	b8 00 00 00 00       	mov    $0x0,%eax
  804225:	e9 b7 02 00 00       	jmp    8044e1 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  80422a:	8b 45 08             	mov    0x8(%ebp),%eax
  80422d:	83 c0 0a             	add    $0xa,%eax
  804230:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  804233:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  80423a:	eb 03                	jmp    80423f <alloc_block+0x2b>
		{
			target_level++;
  80423c:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80423f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804242:	ba 01 00 00 00       	mov    $0x1,%edx
  804247:	88 c1                	mov    %al,%cl
  804249:	d3 e2                	shl    %cl,%edx
  80424b:	89 d0                	mov    %edx,%eax
  80424d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  804250:	72 ea                	jb     80423c <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  804252:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  804256:	7e 0a                	jle    804262 <alloc_block+0x4e>
			return NULL;
  804258:	b8 00 00 00 00       	mov    $0x0,%eax
  80425d:	e9 7f 02 00 00       	jmp    8044e1 <alloc_block+0x2cd>

		int current_level = target_level;
  804262:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804265:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  804268:	eb 03                	jmp    80426d <alloc_block+0x59>
		{
			current_level++;
  80426a:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80426d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804271:	7f 11                	jg     804284 <alloc_block+0x70>
  804273:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804276:	c1 e0 04             	shl    $0x4,%eax
  804279:	05 60 72 94 00       	add    $0x947260,%eax
  80427e:	8b 00                	mov    (%eax),%eax
  804280:	85 c0                	test   %eax,%eax
  804282:	74 e6                	je     80426a <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  804284:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804288:	0f 8e 94 00 00 00    	jle    804322 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  80428e:	e8 09 f2 ff ff       	call   80349c <create_buddy_space>
  804293:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  804296:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80429a:	75 0a                	jne    8042a6 <alloc_block+0x92>
				return NULL;
  80429c:	b8 00 00 00 00       	mov    $0x0,%eax
  8042a1:	e9 3b 02 00 00       	jmp    8044e1 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8042a6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8042a9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8042ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042af:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8042b2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042b5:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8042b9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8042bd:	75 14                	jne    8042d3 <alloc_block+0xbf>
  8042bf:	83 ec 04             	sub    $0x4,%esp
  8042c2:	68 3c 60 80 00       	push   $0x80603c
  8042c7:	6a 5b                	push   $0x5b
  8042c9:	68 5f 60 80 00       	push   $0x80605f
  8042ce:	e8 d7 df ff ff       	call   8022aa <_panic>
  8042d3:	8b 15 10 73 94 00    	mov    0x947310,%edx
  8042d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042dc:	89 50 02             	mov    %edx,0x2(%eax)
  8042df:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042e2:	8b 40 02             	mov    0x2(%eax),%eax
  8042e5:	85 c0                	test   %eax,%eax
  8042e7:	74 0d                	je     8042f6 <alloc_block+0xe2>
  8042e9:	a1 10 73 94 00       	mov    0x947310,%eax
  8042ee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8042f1:	89 50 06             	mov    %edx,0x6(%eax)
  8042f4:	eb 08                	jmp    8042fe <alloc_block+0xea>
  8042f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042f9:	a3 14 73 94 00       	mov    %eax,0x947314
  8042fe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804301:	a3 10 73 94 00       	mov    %eax,0x947310
  804306:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804309:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804310:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804315:	40                   	inc    %eax
  804316:	a3 1c 73 94 00       	mov    %eax,0x94731c
			current_level = BUDDY_UPPER_LEVEL;
  80431b:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  804322:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804325:	c1 e0 04             	shl    $0x4,%eax
  804328:	05 60 72 94 00       	add    $0x947260,%eax
  80432d:	8b 00                	mov    (%eax),%eax
  80432f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  804332:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  804336:	75 14                	jne    80434c <alloc_block+0x138>
  804338:	83 ec 04             	sub    $0x4,%esp
  80433b:	68 77 60 80 00       	push   $0x806077
  804340:	6a 60                	push   $0x60
  804342:	68 5f 60 80 00       	push   $0x80605f
  804347:	e8 5e df ff ff       	call   8022aa <_panic>
  80434c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80434f:	8b 40 02             	mov    0x2(%eax),%eax
  804352:	85 c0                	test   %eax,%eax
  804354:	74 11                	je     804367 <alloc_block+0x153>
  804356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804359:	8b 40 02             	mov    0x2(%eax),%eax
  80435c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80435f:	8b 52 06             	mov    0x6(%edx),%edx
  804362:	89 50 06             	mov    %edx,0x6(%eax)
  804365:	eb 14                	jmp    80437b <alloc_block+0x167>
  804367:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80436a:	8b 40 06             	mov    0x6(%eax),%eax
  80436d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804370:	c1 e2 04             	shl    $0x4,%edx
  804373:	81 c2 64 72 94 00    	add    $0x947264,%edx
  804379:	89 02                	mov    %eax,(%edx)
  80437b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80437e:	8b 40 06             	mov    0x6(%eax),%eax
  804381:	85 c0                	test   %eax,%eax
  804383:	74 11                	je     804396 <alloc_block+0x182>
  804385:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804388:	8b 40 06             	mov    0x6(%eax),%eax
  80438b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80438e:	8b 52 02             	mov    0x2(%edx),%edx
  804391:	89 50 02             	mov    %edx,0x2(%eax)
  804394:	eb 14                	jmp    8043aa <alloc_block+0x196>
  804396:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804399:	8b 40 02             	mov    0x2(%eax),%eax
  80439c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80439f:	c1 e2 04             	shl    $0x4,%edx
  8043a2:	81 c2 60 72 94 00    	add    $0x947260,%edx
  8043a8:	89 02                	mov    %eax,(%edx)
  8043aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043ad:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043b4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043b7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8043be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043c1:	c1 e0 04             	shl    $0x4,%eax
  8043c4:	05 6c 72 94 00       	add    $0x94726c,%eax
  8043c9:	8b 00                	mov    (%eax),%eax
  8043cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8043ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043d1:	c1 e0 04             	shl    $0x4,%eax
  8043d4:	05 6c 72 94 00       	add    $0x94726c,%eax
  8043d9:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8043db:	e9 de 00 00 00       	jmp    8044be <alloc_block+0x2aa>
		{
			current_level--;
  8043e0:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8043e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8043e6:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  8043e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043ec:	ba 01 00 00 00       	mov    $0x1,%edx
  8043f1:	88 c1                	mov    %al,%cl
  8043f3:	d3 e2                	shl    %cl,%edx
  8043f5:	89 d0                	mov    %edx,%eax
  8043f7:	89 c2                	mov    %eax,%edx
  8043f9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8043fc:	01 d0                	add    %edx,%eax
  8043fe:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  804401:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804404:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  804407:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80440a:	88 c2                	mov    %al,%dl
  80440c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80440f:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  804411:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804414:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  804418:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80441b:	88 c2                	mov    %al,%dl
  80441d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804420:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  804422:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804425:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  804429:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80442d:	75 14                	jne    804443 <alloc_block+0x22f>
  80442f:	83 ec 04             	sub    $0x4,%esp
  804432:	68 3c 60 80 00       	push   $0x80603c
  804437:	6a 70                	push   $0x70
  804439:	68 5f 60 80 00       	push   $0x80605f
  80443e:	e8 67 de ff ff       	call   8022aa <_panic>
  804443:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804446:	c1 e0 04             	shl    $0x4,%eax
  804449:	05 60 72 94 00       	add    $0x947260,%eax
  80444e:	8b 10                	mov    (%eax),%edx
  804450:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804453:	89 50 02             	mov    %edx,0x2(%eax)
  804456:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804459:	8b 40 02             	mov    0x2(%eax),%eax
  80445c:	85 c0                	test   %eax,%eax
  80445e:	74 15                	je     804475 <alloc_block+0x261>
  804460:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804463:	c1 e0 04             	shl    $0x4,%eax
  804466:	05 60 72 94 00       	add    $0x947260,%eax
  80446b:	8b 00                	mov    (%eax),%eax
  80446d:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804470:	89 50 06             	mov    %edx,0x6(%eax)
  804473:	eb 11                	jmp    804486 <alloc_block+0x272>
  804475:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804478:	c1 e0 04             	shl    $0x4,%eax
  80447b:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804481:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804484:	89 02                	mov    %eax,(%edx)
  804486:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804489:	c1 e0 04             	shl    $0x4,%eax
  80448c:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804492:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804495:	89 02                	mov    %eax,(%edx)
  804497:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80449a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8044a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044a4:	c1 e0 04             	shl    $0x4,%eax
  8044a7:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044ac:	8b 00                	mov    (%eax),%eax
  8044ae:	8d 50 01             	lea    0x1(%eax),%edx
  8044b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044b4:	c1 e0 04             	shl    $0x4,%eax
  8044b7:	05 6c 72 94 00       	add    $0x94726c,%eax
  8044bc:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8044be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8044c1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8044c4:	0f 8f 16 ff ff ff    	jg     8043e0 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8044ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044cd:	88 c2                	mov    %al,%dl
  8044cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044d2:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8044d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044d7:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  8044db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8044de:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8044e1:	c9                   	leave  
  8044e2:	c3                   	ret    

008044e3 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8044e3:	55                   	push   %ebp
  8044e4:	89 e5                	mov    %esp,%ebp
  8044e6:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8044e9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8044ed:	0f 84 6e 03 00 00    	je     804861 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8044f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8044f6:	83 e8 0a             	sub    $0xa,%eax
  8044f9:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8044fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044ff:	8a 40 01             	mov    0x1(%eax),%al
  804502:	84 c0                	test   %al,%al
  804504:	0f 85 5a 03 00 00    	jne    804864 <free_block+0x381>
			return;

		int current_level = block->level;
  80450a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80450d:	8a 00                	mov    (%eax),%al
  80450f:	0f b6 c0             	movzbl %al,%eax
  804512:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  804515:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804518:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80451c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80451f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  804522:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804525:	89 45 e8             	mov    %eax,-0x18(%ebp)
  804528:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80452b:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  804530:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  804533:	e9 34 01 00 00       	jmp    80466c <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  804538:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80453b:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80453e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  804541:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804544:	ba 01 00 00 00       	mov    $0x1,%edx
  804549:	88 c1                	mov    %al,%cl
  80454b:	d3 e2                	shl    %cl,%edx
  80454d:	89 d0                	mov    %edx,%eax
  80454f:	33 45 e0             	xor    -0x20(%ebp),%eax
  804552:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  804555:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804558:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80455b:	01 d0                	add    %edx,%eax
  80455d:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  804560:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804563:	05 00 10 00 00       	add    $0x1000,%eax
  804568:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80456b:	0f 86 07 01 00 00    	jbe    804678 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  804571:	8b 45 d8             	mov    -0x28(%ebp),%eax
  804574:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  804577:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80457a:	8a 40 01             	mov    0x1(%eax),%al
  80457d:	84 c0                	test   %al,%al
  80457f:	0f 84 f4 00 00 00    	je     804679 <free_block+0x196>
  804585:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804588:	8a 00                	mov    (%eax),%al
  80458a:	0f b6 c0             	movzbl %al,%eax
  80458d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  804590:	0f 85 e3 00 00 00    	jne    804679 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  804596:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80459a:	75 17                	jne    8045b3 <free_block+0xd0>
  80459c:	83 ec 04             	sub    $0x4,%esp
  80459f:	68 77 60 80 00       	push   $0x806077
  8045a4:	68 9f 00 00 00       	push   $0x9f
  8045a9:	68 5f 60 80 00       	push   $0x80605f
  8045ae:	e8 f7 dc ff ff       	call   8022aa <_panic>
  8045b3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045b6:	8b 40 02             	mov    0x2(%eax),%eax
  8045b9:	85 c0                	test   %eax,%eax
  8045bb:	74 11                	je     8045ce <free_block+0xeb>
  8045bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045c0:	8b 40 02             	mov    0x2(%eax),%eax
  8045c3:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8045c6:	8b 52 06             	mov    0x6(%edx),%edx
  8045c9:	89 50 06             	mov    %edx,0x6(%eax)
  8045cc:	eb 14                	jmp    8045e2 <free_block+0xff>
  8045ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045d1:	8b 40 06             	mov    0x6(%eax),%eax
  8045d4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8045d7:	c1 e2 04             	shl    $0x4,%edx
  8045da:	81 c2 64 72 94 00    	add    $0x947264,%edx
  8045e0:	89 02                	mov    %eax,(%edx)
  8045e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045e5:	8b 40 06             	mov    0x6(%eax),%eax
  8045e8:	85 c0                	test   %eax,%eax
  8045ea:	74 11                	je     8045fd <free_block+0x11a>
  8045ec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8045ef:	8b 40 06             	mov    0x6(%eax),%eax
  8045f2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8045f5:	8b 52 02             	mov    0x2(%edx),%edx
  8045f8:	89 50 02             	mov    %edx,0x2(%eax)
  8045fb:	eb 14                	jmp    804611 <free_block+0x12e>
  8045fd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804600:	8b 40 02             	mov    0x2(%eax),%eax
  804603:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804606:	c1 e2 04             	shl    $0x4,%edx
  804609:	81 c2 60 72 94 00    	add    $0x947260,%edx
  80460f:	89 02                	mov    %eax,(%edx)
  804611:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804614:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80461b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80461e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804625:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804628:	c1 e0 04             	shl    $0x4,%eax
  80462b:	05 6c 72 94 00       	add    $0x94726c,%eax
  804630:	8b 00                	mov    (%eax),%eax
  804632:	8d 50 ff             	lea    -0x1(%eax),%edx
  804635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804638:	c1 e0 04             	shl    $0x4,%eax
  80463b:	05 6c 72 94 00       	add    $0x94726c,%eax
  804640:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  804642:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804645:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804648:	39 c2                	cmp    %eax,%edx
  80464a:	73 06                	jae    804652 <free_block+0x16f>
				{
					block = buddy;
  80464c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80464f:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  804652:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  804655:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804658:	88 c2                	mov    %al,%dl
  80465a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80465d:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80465f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804662:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  804666:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804669:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80466c:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  804670:	0f 8e c2 fe ff ff    	jle    804538 <free_block+0x55>
  804676:	eb 01                	jmp    804679 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  804678:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  804679:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80467d:	0f 85 44 01 00 00    	jne    8047c7 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  804683:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804686:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  804689:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80468c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80468f:	80 f4 08             	xor    $0x8,%ah
  804692:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  804695:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804698:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80469b:	01 d0                	add    %edx,%eax
  80469d:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8046a0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8046a3:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8046a6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046a9:	8a 40 01             	mov    0x1(%eax),%al
  8046ac:	84 c0                	test   %al,%al
  8046ae:	0f 84 a9 00 00 00    	je     80475d <free_block+0x27a>
  8046b4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046b7:	8a 00                	mov    (%eax),%al
  8046b9:	3c 0b                	cmp    $0xb,%al
  8046bb:	0f 85 9c 00 00 00    	jne    80475d <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8046c1:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8046c5:	75 17                	jne    8046de <free_block+0x1fb>
  8046c7:	83 ec 04             	sub    $0x4,%esp
  8046ca:	68 77 60 80 00       	push   $0x806077
  8046cf:	68 bb 00 00 00       	push   $0xbb
  8046d4:	68 5f 60 80 00       	push   $0x80605f
  8046d9:	e8 cc db ff ff       	call   8022aa <_panic>
  8046de:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046e1:	8b 40 02             	mov    0x2(%eax),%eax
  8046e4:	85 c0                	test   %eax,%eax
  8046e6:	74 11                	je     8046f9 <free_block+0x216>
  8046e8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046eb:	8b 40 02             	mov    0x2(%eax),%eax
  8046ee:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8046f1:	8b 52 06             	mov    0x6(%edx),%edx
  8046f4:	89 50 06             	mov    %edx,0x6(%eax)
  8046f7:	eb 0b                	jmp    804704 <free_block+0x221>
  8046f9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8046fc:	8b 40 06             	mov    0x6(%eax),%eax
  8046ff:	a3 14 73 94 00       	mov    %eax,0x947314
  804704:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804707:	8b 40 06             	mov    0x6(%eax),%eax
  80470a:	85 c0                	test   %eax,%eax
  80470c:	74 11                	je     80471f <free_block+0x23c>
  80470e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804711:	8b 40 06             	mov    0x6(%eax),%eax
  804714:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804717:	8b 52 02             	mov    0x2(%edx),%edx
  80471a:	89 50 02             	mov    %edx,0x2(%eax)
  80471d:	eb 0b                	jmp    80472a <free_block+0x247>
  80471f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804722:	8b 40 02             	mov    0x2(%eax),%eax
  804725:	a3 10 73 94 00       	mov    %eax,0x947310
  80472a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80472d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804734:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804737:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80473e:	a1 1c 73 94 00       	mov    0x94731c,%eax
  804743:	48                   	dec    %eax
  804744:	a3 1c 73 94 00       	mov    %eax,0x94731c
				delete_buddy_space((void *)page_start_va);
  804749:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80474c:	83 ec 0c             	sub    $0xc,%esp
  80474f:	50                   	push   %eax
  804750:	e8 11 ee ff ff       	call   803566 <delete_buddy_space>
  804755:	83 c4 10             	add    $0x10,%esp
  804758:	e9 08 01 00 00       	jmp    804865 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  80475d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804761:	75 17                	jne    80477a <free_block+0x297>
  804763:	83 ec 04             	sub    $0x4,%esp
  804766:	68 98 60 80 00       	push   $0x806098
  80476b:	68 c0 00 00 00       	push   $0xc0
  804770:	68 5f 60 80 00       	push   $0x80605f
  804775:	e8 30 db ff ff       	call   8022aa <_panic>
  80477a:	8b 15 14 73 94 00    	mov    0x947314,%edx
  804780:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804783:	89 50 06             	mov    %edx,0x6(%eax)
  804786:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804789:	8b 40 06             	mov    0x6(%eax),%eax
  80478c:	85 c0                	test   %eax,%eax
  80478e:	74 0d                	je     80479d <free_block+0x2ba>
  804790:	a1 14 73 94 00       	mov    0x947314,%eax
  804795:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804798:	89 50 02             	mov    %edx,0x2(%eax)
  80479b:	eb 08                	jmp    8047a5 <free_block+0x2c2>
  80479d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047a0:	a3 10 73 94 00       	mov    %eax,0x947310
  8047a5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047a8:	a3 14 73 94 00       	mov    %eax,0x947314
  8047ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047b0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8047b7:	a1 1c 73 94 00       	mov    0x94731c,%eax
  8047bc:	40                   	inc    %eax
  8047bd:	a3 1c 73 94 00       	mov    %eax,0x94731c
  8047c2:	e9 9e 00 00 00       	jmp    804865 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8047c7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8047cb:	75 17                	jne    8047e4 <free_block+0x301>
  8047cd:	83 ec 04             	sub    $0x4,%esp
  8047d0:	68 98 60 80 00       	push   $0x806098
  8047d5:	68 c5 00 00 00       	push   $0xc5
  8047da:	68 5f 60 80 00       	push   $0x80605f
  8047df:	e8 c6 da ff ff       	call   8022aa <_panic>
  8047e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8047e7:	c1 e0 04             	shl    $0x4,%eax
  8047ea:	05 64 72 94 00       	add    $0x947264,%eax
  8047ef:	8b 10                	mov    (%eax),%edx
  8047f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047f4:	89 50 06             	mov    %edx,0x6(%eax)
  8047f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8047fa:	8b 40 06             	mov    0x6(%eax),%eax
  8047fd:	85 c0                	test   %eax,%eax
  8047ff:	74 15                	je     804816 <free_block+0x333>
  804801:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804804:	c1 e0 04             	shl    $0x4,%eax
  804807:	05 64 72 94 00       	add    $0x947264,%eax
  80480c:	8b 00                	mov    (%eax),%eax
  80480e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804811:	89 50 02             	mov    %edx,0x2(%eax)
  804814:	eb 11                	jmp    804827 <free_block+0x344>
  804816:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804819:	c1 e0 04             	shl    $0x4,%eax
  80481c:	8d 90 60 72 94 00    	lea    0x947260(%eax),%edx
  804822:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804825:	89 02                	mov    %eax,(%edx)
  804827:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80482a:	c1 e0 04             	shl    $0x4,%eax
  80482d:	8d 90 64 72 94 00    	lea    0x947264(%eax),%edx
  804833:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804836:	89 02                	mov    %eax,(%edx)
  804838:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80483b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804842:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804845:	c1 e0 04             	shl    $0x4,%eax
  804848:	05 6c 72 94 00       	add    $0x94726c,%eax
  80484d:	8b 00                	mov    (%eax),%eax
  80484f:	8d 50 01             	lea    0x1(%eax),%edx
  804852:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804855:	c1 e0 04             	shl    $0x4,%eax
  804858:	05 6c 72 94 00       	add    $0x94726c,%eax
  80485d:	89 10                	mov    %edx,(%eax)
  80485f:	eb 04                	jmp    804865 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  804861:	90                   	nop
  804862:	eb 01                	jmp    804865 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  804864:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  804865:	c9                   	leave  
  804866:	c3                   	ret    

00804867 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804867:	55                   	push   %ebp
  804868:	89 e5                	mov    %esp,%ebp
  80486a:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  80486d:	83 ec 04             	sub    $0x4,%esp
  804870:	68 bc 60 80 00       	push   $0x8060bc
  804875:	68 d6 00 00 00       	push   $0xd6
  80487a:	68 5f 60 80 00       	push   $0x80605f
  80487f:	e8 26 da ff ff       	call   8022aa <_panic>

00804884 <__udivdi3>:
  804884:	55                   	push   %ebp
  804885:	57                   	push   %edi
  804886:	56                   	push   %esi
  804887:	53                   	push   %ebx
  804888:	83 ec 1c             	sub    $0x1c,%esp
  80488b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80488f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804893:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804897:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80489b:	89 ca                	mov    %ecx,%edx
  80489d:	89 f8                	mov    %edi,%eax
  80489f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8048a3:	85 f6                	test   %esi,%esi
  8048a5:	75 2d                	jne    8048d4 <__udivdi3+0x50>
  8048a7:	39 cf                	cmp    %ecx,%edi
  8048a9:	77 65                	ja     804910 <__udivdi3+0x8c>
  8048ab:	89 fd                	mov    %edi,%ebp
  8048ad:	85 ff                	test   %edi,%edi
  8048af:	75 0b                	jne    8048bc <__udivdi3+0x38>
  8048b1:	b8 01 00 00 00       	mov    $0x1,%eax
  8048b6:	31 d2                	xor    %edx,%edx
  8048b8:	f7 f7                	div    %edi
  8048ba:	89 c5                	mov    %eax,%ebp
  8048bc:	31 d2                	xor    %edx,%edx
  8048be:	89 c8                	mov    %ecx,%eax
  8048c0:	f7 f5                	div    %ebp
  8048c2:	89 c1                	mov    %eax,%ecx
  8048c4:	89 d8                	mov    %ebx,%eax
  8048c6:	f7 f5                	div    %ebp
  8048c8:	89 cf                	mov    %ecx,%edi
  8048ca:	89 fa                	mov    %edi,%edx
  8048cc:	83 c4 1c             	add    $0x1c,%esp
  8048cf:	5b                   	pop    %ebx
  8048d0:	5e                   	pop    %esi
  8048d1:	5f                   	pop    %edi
  8048d2:	5d                   	pop    %ebp
  8048d3:	c3                   	ret    
  8048d4:	39 ce                	cmp    %ecx,%esi
  8048d6:	77 28                	ja     804900 <__udivdi3+0x7c>
  8048d8:	0f bd fe             	bsr    %esi,%edi
  8048db:	83 f7 1f             	xor    $0x1f,%edi
  8048de:	75 40                	jne    804920 <__udivdi3+0x9c>
  8048e0:	39 ce                	cmp    %ecx,%esi
  8048e2:	72 0a                	jb     8048ee <__udivdi3+0x6a>
  8048e4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8048e8:	0f 87 9e 00 00 00    	ja     80498c <__udivdi3+0x108>
  8048ee:	b8 01 00 00 00       	mov    $0x1,%eax
  8048f3:	89 fa                	mov    %edi,%edx
  8048f5:	83 c4 1c             	add    $0x1c,%esp
  8048f8:	5b                   	pop    %ebx
  8048f9:	5e                   	pop    %esi
  8048fa:	5f                   	pop    %edi
  8048fb:	5d                   	pop    %ebp
  8048fc:	c3                   	ret    
  8048fd:	8d 76 00             	lea    0x0(%esi),%esi
  804900:	31 ff                	xor    %edi,%edi
  804902:	31 c0                	xor    %eax,%eax
  804904:	89 fa                	mov    %edi,%edx
  804906:	83 c4 1c             	add    $0x1c,%esp
  804909:	5b                   	pop    %ebx
  80490a:	5e                   	pop    %esi
  80490b:	5f                   	pop    %edi
  80490c:	5d                   	pop    %ebp
  80490d:	c3                   	ret    
  80490e:	66 90                	xchg   %ax,%ax
  804910:	89 d8                	mov    %ebx,%eax
  804912:	f7 f7                	div    %edi
  804914:	31 ff                	xor    %edi,%edi
  804916:	89 fa                	mov    %edi,%edx
  804918:	83 c4 1c             	add    $0x1c,%esp
  80491b:	5b                   	pop    %ebx
  80491c:	5e                   	pop    %esi
  80491d:	5f                   	pop    %edi
  80491e:	5d                   	pop    %ebp
  80491f:	c3                   	ret    
  804920:	bd 20 00 00 00       	mov    $0x20,%ebp
  804925:	89 eb                	mov    %ebp,%ebx
  804927:	29 fb                	sub    %edi,%ebx
  804929:	89 f9                	mov    %edi,%ecx
  80492b:	d3 e6                	shl    %cl,%esi
  80492d:	89 c5                	mov    %eax,%ebp
  80492f:	88 d9                	mov    %bl,%cl
  804931:	d3 ed                	shr    %cl,%ebp
  804933:	89 e9                	mov    %ebp,%ecx
  804935:	09 f1                	or     %esi,%ecx
  804937:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80493b:	89 f9                	mov    %edi,%ecx
  80493d:	d3 e0                	shl    %cl,%eax
  80493f:	89 c5                	mov    %eax,%ebp
  804941:	89 d6                	mov    %edx,%esi
  804943:	88 d9                	mov    %bl,%cl
  804945:	d3 ee                	shr    %cl,%esi
  804947:	89 f9                	mov    %edi,%ecx
  804949:	d3 e2                	shl    %cl,%edx
  80494b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80494f:	88 d9                	mov    %bl,%cl
  804951:	d3 e8                	shr    %cl,%eax
  804953:	09 c2                	or     %eax,%edx
  804955:	89 d0                	mov    %edx,%eax
  804957:	89 f2                	mov    %esi,%edx
  804959:	f7 74 24 0c          	divl   0xc(%esp)
  80495d:	89 d6                	mov    %edx,%esi
  80495f:	89 c3                	mov    %eax,%ebx
  804961:	f7 e5                	mul    %ebp
  804963:	39 d6                	cmp    %edx,%esi
  804965:	72 19                	jb     804980 <__udivdi3+0xfc>
  804967:	74 0b                	je     804974 <__udivdi3+0xf0>
  804969:	89 d8                	mov    %ebx,%eax
  80496b:	31 ff                	xor    %edi,%edi
  80496d:	e9 58 ff ff ff       	jmp    8048ca <__udivdi3+0x46>
  804972:	66 90                	xchg   %ax,%ax
  804974:	8b 54 24 08          	mov    0x8(%esp),%edx
  804978:	89 f9                	mov    %edi,%ecx
  80497a:	d3 e2                	shl    %cl,%edx
  80497c:	39 c2                	cmp    %eax,%edx
  80497e:	73 e9                	jae    804969 <__udivdi3+0xe5>
  804980:	8d 43 ff             	lea    -0x1(%ebx),%eax
  804983:	31 ff                	xor    %edi,%edi
  804985:	e9 40 ff ff ff       	jmp    8048ca <__udivdi3+0x46>
  80498a:	66 90                	xchg   %ax,%ax
  80498c:	31 c0                	xor    %eax,%eax
  80498e:	e9 37 ff ff ff       	jmp    8048ca <__udivdi3+0x46>
  804993:	90                   	nop

00804994 <__umoddi3>:
  804994:	55                   	push   %ebp
  804995:	57                   	push   %edi
  804996:	56                   	push   %esi
  804997:	53                   	push   %ebx
  804998:	83 ec 1c             	sub    $0x1c,%esp
  80499b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80499f:	8b 74 24 34          	mov    0x34(%esp),%esi
  8049a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8049a7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8049ab:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8049af:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8049b3:	89 f3                	mov    %esi,%ebx
  8049b5:	89 fa                	mov    %edi,%edx
  8049b7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8049bb:	89 34 24             	mov    %esi,(%esp)
  8049be:	85 c0                	test   %eax,%eax
  8049c0:	75 1a                	jne    8049dc <__umoddi3+0x48>
  8049c2:	39 f7                	cmp    %esi,%edi
  8049c4:	0f 86 a2 00 00 00    	jbe    804a6c <__umoddi3+0xd8>
  8049ca:	89 c8                	mov    %ecx,%eax
  8049cc:	89 f2                	mov    %esi,%edx
  8049ce:	f7 f7                	div    %edi
  8049d0:	89 d0                	mov    %edx,%eax
  8049d2:	31 d2                	xor    %edx,%edx
  8049d4:	83 c4 1c             	add    $0x1c,%esp
  8049d7:	5b                   	pop    %ebx
  8049d8:	5e                   	pop    %esi
  8049d9:	5f                   	pop    %edi
  8049da:	5d                   	pop    %ebp
  8049db:	c3                   	ret    
  8049dc:	39 f0                	cmp    %esi,%eax
  8049de:	0f 87 ac 00 00 00    	ja     804a90 <__umoddi3+0xfc>
  8049e4:	0f bd e8             	bsr    %eax,%ebp
  8049e7:	83 f5 1f             	xor    $0x1f,%ebp
  8049ea:	0f 84 ac 00 00 00    	je     804a9c <__umoddi3+0x108>
  8049f0:	bf 20 00 00 00       	mov    $0x20,%edi
  8049f5:	29 ef                	sub    %ebp,%edi
  8049f7:	89 fe                	mov    %edi,%esi
  8049f9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8049fd:	89 e9                	mov    %ebp,%ecx
  8049ff:	d3 e0                	shl    %cl,%eax
  804a01:	89 d7                	mov    %edx,%edi
  804a03:	89 f1                	mov    %esi,%ecx
  804a05:	d3 ef                	shr    %cl,%edi
  804a07:	09 c7                	or     %eax,%edi
  804a09:	89 e9                	mov    %ebp,%ecx
  804a0b:	d3 e2                	shl    %cl,%edx
  804a0d:	89 14 24             	mov    %edx,(%esp)
  804a10:	89 d8                	mov    %ebx,%eax
  804a12:	d3 e0                	shl    %cl,%eax
  804a14:	89 c2                	mov    %eax,%edx
  804a16:	8b 44 24 08          	mov    0x8(%esp),%eax
  804a1a:	d3 e0                	shl    %cl,%eax
  804a1c:	89 44 24 04          	mov    %eax,0x4(%esp)
  804a20:	8b 44 24 08          	mov    0x8(%esp),%eax
  804a24:	89 f1                	mov    %esi,%ecx
  804a26:	d3 e8                	shr    %cl,%eax
  804a28:	09 d0                	or     %edx,%eax
  804a2a:	d3 eb                	shr    %cl,%ebx
  804a2c:	89 da                	mov    %ebx,%edx
  804a2e:	f7 f7                	div    %edi
  804a30:	89 d3                	mov    %edx,%ebx
  804a32:	f7 24 24             	mull   (%esp)
  804a35:	89 c6                	mov    %eax,%esi
  804a37:	89 d1                	mov    %edx,%ecx
  804a39:	39 d3                	cmp    %edx,%ebx
  804a3b:	0f 82 87 00 00 00    	jb     804ac8 <__umoddi3+0x134>
  804a41:	0f 84 91 00 00 00    	je     804ad8 <__umoddi3+0x144>
  804a47:	8b 54 24 04          	mov    0x4(%esp),%edx
  804a4b:	29 f2                	sub    %esi,%edx
  804a4d:	19 cb                	sbb    %ecx,%ebx
  804a4f:	89 d8                	mov    %ebx,%eax
  804a51:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804a55:	d3 e0                	shl    %cl,%eax
  804a57:	89 e9                	mov    %ebp,%ecx
  804a59:	d3 ea                	shr    %cl,%edx
  804a5b:	09 d0                	or     %edx,%eax
  804a5d:	89 e9                	mov    %ebp,%ecx
  804a5f:	d3 eb                	shr    %cl,%ebx
  804a61:	89 da                	mov    %ebx,%edx
  804a63:	83 c4 1c             	add    $0x1c,%esp
  804a66:	5b                   	pop    %ebx
  804a67:	5e                   	pop    %esi
  804a68:	5f                   	pop    %edi
  804a69:	5d                   	pop    %ebp
  804a6a:	c3                   	ret    
  804a6b:	90                   	nop
  804a6c:	89 fd                	mov    %edi,%ebp
  804a6e:	85 ff                	test   %edi,%edi
  804a70:	75 0b                	jne    804a7d <__umoddi3+0xe9>
  804a72:	b8 01 00 00 00       	mov    $0x1,%eax
  804a77:	31 d2                	xor    %edx,%edx
  804a79:	f7 f7                	div    %edi
  804a7b:	89 c5                	mov    %eax,%ebp
  804a7d:	89 f0                	mov    %esi,%eax
  804a7f:	31 d2                	xor    %edx,%edx
  804a81:	f7 f5                	div    %ebp
  804a83:	89 c8                	mov    %ecx,%eax
  804a85:	f7 f5                	div    %ebp
  804a87:	89 d0                	mov    %edx,%eax
  804a89:	e9 44 ff ff ff       	jmp    8049d2 <__umoddi3+0x3e>
  804a8e:	66 90                	xchg   %ax,%ax
  804a90:	89 c8                	mov    %ecx,%eax
  804a92:	89 f2                	mov    %esi,%edx
  804a94:	83 c4 1c             	add    $0x1c,%esp
  804a97:	5b                   	pop    %ebx
  804a98:	5e                   	pop    %esi
  804a99:	5f                   	pop    %edi
  804a9a:	5d                   	pop    %ebp
  804a9b:	c3                   	ret    
  804a9c:	3b 04 24             	cmp    (%esp),%eax
  804a9f:	72 06                	jb     804aa7 <__umoddi3+0x113>
  804aa1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804aa5:	77 0f                	ja     804ab6 <__umoddi3+0x122>
  804aa7:	89 f2                	mov    %esi,%edx
  804aa9:	29 f9                	sub    %edi,%ecx
  804aab:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804aaf:	89 14 24             	mov    %edx,(%esp)
  804ab2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804ab6:	8b 44 24 04          	mov    0x4(%esp),%eax
  804aba:	8b 14 24             	mov    (%esp),%edx
  804abd:	83 c4 1c             	add    $0x1c,%esp
  804ac0:	5b                   	pop    %ebx
  804ac1:	5e                   	pop    %esi
  804ac2:	5f                   	pop    %edi
  804ac3:	5d                   	pop    %ebp
  804ac4:	c3                   	ret    
  804ac5:	8d 76 00             	lea    0x0(%esi),%esi
  804ac8:	2b 04 24             	sub    (%esp),%eax
  804acb:	19 fa                	sbb    %edi,%edx
  804acd:	89 d1                	mov    %edx,%ecx
  804acf:	89 c6                	mov    %eax,%esi
  804ad1:	e9 71 ff ff ff       	jmp    804a47 <__umoddi3+0xb3>
  804ad6:	66 90                	xchg   %ax,%ax
  804ad8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804adc:	72 ea                	jb     804ac8 <__umoddi3+0x134>
  804ade:	89 d9                	mov    %ebx,%ecx
  804ae0:	e9 62 ff ff ff       	jmp    804a47 <__umoddi3+0xb3>
