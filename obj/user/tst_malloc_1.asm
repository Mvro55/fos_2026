
obj/user/tst_malloc_1:     file format elf32-i386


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
  800031:	e8 1c 19 00 00       	call   801952 <libmain>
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
  800067:	e8 bd 35 00 00       	call   803629 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 00 36 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 61 80 00 	mov    %edx,0x806160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 61 80 00 	mov    0x806160(,%eax,4),%edx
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
  8000b7:	8b 04 85 60 61 80 00 	mov    0x806160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 5e 2e 00 00       	call   802f25 <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 60 80 00 	mov    %edx,0x806020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 45 35 00 00       	call   803629 <sys_calculate_free_frames>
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
  800125:	68 20 44 80 00       	push   $0x804420
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 98 1d 00 00       	call   801ec9 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 3b 35 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 44 80 00       	push   $0x80449c
  800150:	6a 0c                	push   $0xc
  800152:	e8 72 1d 00 00       	call   801ec9 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 60 80 00 	mov    %edx,0x8060c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 b0 34 00 00       	call   803629 <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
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
  8001b9:	e8 6b 34 00 00       	call   803629 <sys_calculate_free_frames>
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
  8001f8:	68 14 45 80 00       	push   $0x804514
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c5 1c 00 00       	call   801ec9 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 68 34 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 45 80 00       	push   $0x8045a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 98 1c 00 00       	call   801ec9 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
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
  800270:	e8 3f 37 00 00       	call   8039b4 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 46 80 00       	push   $0x804618
  80028f:	6a 0c                	push   $0xc
  800291:	e8 33 1c 00 00       	call   801ec9 <cprintf_colored>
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
  8002ae:	e8 76 33 00 00       	call   803629 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 b9 33 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 dc 2e 00 00       	call   8031ad <free>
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
  8002eb:	8b 04 85 60 61 80 00 	mov    0x806160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 73 33 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 46 80 00       	push   $0x804650
  800318:	6a 0c                	push   $0xc
  80031a:	e8 aa 1b 00 00       	call   801ec9 <cprintf_colored>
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
  80032f:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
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
  8003b4:	68 9c 46 80 00       	push   $0x80469c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 09 1b 00 00       	call   801ec9 <cprintf_colored>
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
  8003d8:	e8 d7 35 00 00       	call   8039b4 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 46 80 00       	push   $0x8046d8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 cb 1a 00 00       	call   801ec9 <cprintf_colored>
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
  800414:	68 10 47 80 00       	push   $0x804710
  800419:	6a 03                	push   $0x3
  80041b:	e8 a9 1a 00 00       	call   801ec9 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 f8 2a 00 00       	call   802f25 <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 62 94 00 00 	movl   $0x1000,0x946248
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
  800479:	68 5c 47 80 00       	push   $0x80475c
  80047e:	6a 03                	push   $0x3
  800480:	e8 44 1a 00 00       	call   801ec9 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 62 94 00 00 	movl   $0x0,0x946250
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
  8004e4:	a1 48 62 94 00       	mov    0x946248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 62 94 00       	mov    0x946250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 62 94 00       	mov    0x946250,%eax
  800516:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 62 94 00       	mov    0x946250,%eax
  80052e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800535:	a1 50 62 94 00       	mov    0x946250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 8c 47 80 00       	push   $0x80478c
  800547:	6a 0c                	push   $0xc
  800549:	e8 7b 19 00 00       	call   801ec9 <cprintf_colored>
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
  800562:	c7 05 50 62 94 00 01 	movl   $0x1,0x946250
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
  8005be:	a1 48 62 94 00       	mov    0x946248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 62 94 00       	mov    0x946250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 62 94 00       	mov    0x946250,%eax
  8005f0:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 62 94 00       	mov    0x946250,%eax
  800608:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80060f:	a1 50 62 94 00       	mov    0x946250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 8c 47 80 00       	push   $0x80478c
  800621:	6a 0c                	push   $0xc
  800623:	e8 a1 18 00 00       	call   801ec9 <cprintf_colored>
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
  80063c:	c7 05 50 62 94 00 02 	movl   $0x2,0x946250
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
  800698:	a1 48 62 94 00       	mov    0x946248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 62 94 00       	mov    0x946250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 62 94 00       	mov    0x946250,%eax
  8006ca:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 62 94 00       	mov    0x946250,%eax
  8006e2:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8006e9:	a1 50 62 94 00       	mov    0x946250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 8c 47 80 00       	push   $0x80478c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 c7 17 00 00       	call   801ec9 <cprintf_colored>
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
  800716:	c7 05 50 62 94 00 03 	movl   $0x3,0x946250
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
  800772:	a1 48 62 94 00       	mov    0x946248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 62 94 00       	mov    0x946250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 62 94 00       	mov    0x946250,%eax
  8007a4:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 62 94 00       	mov    0x946250,%eax
  8007bc:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  8007c3:	a1 50 62 94 00       	mov    0x946250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 8c 47 80 00       	push   $0x80478c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 ed 16 00 00       	call   801ec9 <cprintf_colored>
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
  8007f0:	c7 05 50 62 94 00 04 	movl   $0x4,0x946250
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
  80084c:	a1 48 62 94 00       	mov    0x946248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 62 94 00       	mov    0x946250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 62 94 00       	mov    0x946250,%eax
  80087e:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 62 94 00       	mov    0x946250,%eax
  800896:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80089d:	a1 50 62 94 00       	mov    0x946250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 8c 47 80 00       	push   $0x80478c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 13 16 00 00       	call   801ec9 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 62 94 00 05 	movl   $0x5,0x946250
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
  800926:	a1 48 62 94 00       	mov    0x946248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 62 94 00       	mov    0x946250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 62 94 00       	mov    0x946250,%eax
  800958:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 62 94 00       	mov    0x946250,%eax
  800970:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800977:	a1 50 62 94 00       	mov    0x946250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 8c 47 80 00       	push   $0x80478c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 39 15 00 00       	call   801ec9 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 62 94 00 06 	movl   $0x6,0x946250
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
  800a24:	a1 48 62 94 00       	mov    0x946248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 62 94 00       	mov    0x946250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 62 94 00       	mov    0x946250,%eax
  800a56:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 62 94 00       	mov    0x946250,%eax
  800a6e:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800a75:	a1 50 62 94 00       	mov    0x946250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 8c 47 80 00       	push   $0x80478c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 3b 14 00 00       	call   801ec9 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 62 94 00 07 	movl   $0x7,0x946250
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
  800b22:	a1 48 62 94 00       	mov    0x946248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 62 94 00       	mov    0x946250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 62 94 00       	mov    0x946250,%eax
  800b54:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 62 94 00       	mov    0x946250,%eax
  800b6c:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800b73:	a1 50 62 94 00       	mov    0x946250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 8c 47 80 00       	push   $0x80478c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 3d 13 00 00       	call   801ec9 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 62 94 00 08 	movl   $0x8,0x946250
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
  800c20:	a1 48 62 94 00       	mov    0x946248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 62 94 00       	mov    %eax,0x946248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 62 94 00       	mov    0x946250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 62 94 00       	mov    0x946250,%eax
  800c52:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 62 94 00       	mov    0x946250,%eax
  800c6a:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800c71:	a1 50 62 94 00       	mov    0x946250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 8c 47 80 00       	push   $0x80478c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 3f 12 00 00       	call   801ec9 <cprintf_colored>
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
  800c9e:	c7 05 50 62 94 00 09 	movl   $0x9,0x946250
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
  800d1e:	a1 48 62 94 00       	mov    0x946248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 62 94 00       	mov    0x946250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 62 94 00       	mov    0x946250,%eax
  800d50:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 62 94 00       	mov    0x946250,%eax
  800d68:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800d6f:	a1 50 62 94 00       	mov    0x946250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 8c 47 80 00       	push   $0x80478c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 41 11 00 00       	call   801ec9 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 62 94 00 0a 	movl   $0xa,0x946250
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
  800e0b:	a1 48 62 94 00       	mov    0x946248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 62 94 00       	mov    0x946250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 62 94 00       	mov    0x946250,%eax
  800e3d:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 62 94 00       	mov    0x946250,%eax
  800e55:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800e5c:	a1 50 62 94 00       	mov    0x946250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 8c 47 80 00       	push   $0x80478c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 54 10 00 00       	call   801ec9 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 62 94 00 0b 	movl   $0xb,0x946250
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
  800ef8:	a1 48 62 94 00       	mov    0x946248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 62 94 00       	mov    0x946250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 62 94 00       	mov    0x946250,%eax
  800f2a:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 62 94 00       	mov    0x946250,%eax
  800f42:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  800f49:	a1 50 62 94 00       	mov    0x946250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 8c 47 80 00       	push   $0x80478c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 67 0f 00 00       	call   801ec9 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 62 94 00 0c 	movl   $0xc,0x946250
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
  800fe5:	a1 48 62 94 00       	mov    0x946248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 62 94 00       	mov    0x946250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 62 94 00       	mov    0x946250,%eax
  801017:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 62 94 00       	mov    0x946250,%eax
  80102f:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  801036:	a1 50 62 94 00       	mov    0x946250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 8c 47 80 00       	push   $0x80478c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 7a 0e 00 00       	call   801ec9 <cprintf_colored>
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
  801066:	68 de 47 80 00       	push   $0x8047de
  80106b:	6a 03                	push   $0x3
  80106d:	e8 57 0e 00 00       	call   801ec9 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 9e 25 00 00       	call   803629 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 de 25 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 62 94 00       	mov    0x946248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 62 94 00    	mov    0x946250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 5f 1e 00 00       	call   802f25 <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 60 80 00 	mov    %eax,0x806020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 62 94 00       	mov    0x946250,%eax
  8010d5:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 62 94 00       	mov    0x946250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 fc 47 80 00       	push   $0x8047fc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 cd 0d 00 00       	call   801ec9 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 70 25 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 48 80 00       	push   $0x804838
  801121:	6a 0c                	push   $0xc
  801123:	e8 a1 0d 00 00       	call   801ec9 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 f9 24 00 00       	call   803629 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 48 80 00       	push   $0x8048a8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 75 0d 00 00       	call   801ec9 <cprintf_colored>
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
  80117e:	e8 a2 1d 00 00       	call   802f25 <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 62 80 00 	mov    %edx,0x806200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 62 90 00       	add    $0x906200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 62 80 00 	mov    0x806200(,%eax,4),%edx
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
  8011d9:	8b 04 85 00 62 94 00 	mov    0x946200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 62 94 00 	mov    %edx,0x946200(,%eax,4)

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
  801225:	68 f0 48 80 00       	push   $0x8048f0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 98 0c 00 00       	call   801ec9 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 62 80 00 	mov    0x806200(,%eax,4),%eax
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
  801256:	e8 59 27 00 00       	call   8039b4 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 49 80 00       	push   $0x804950
  801275:	6a 0c                	push   $0xc
  801277:	e8 4d 0c 00 00       	call   801ec9 <cprintf_colored>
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
  801292:	68 00 62 94 00       	push   $0x946200
  801297:	e8 c7 14 00 00       	call   802763 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 6d 23 00 00       	call   803629 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 b0 23 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 49 80 00       	push   $0x804994
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 d7 0b 00 00       	call   801ec9 <cprintf_colored>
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
  801339:	68 cc 49 80 00       	push   $0x8049cc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 49 80 00       	push   $0x8049eb
  801348:	e8 81 08 00 00       	call   801bce <_panic>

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
  801391:	68 08 4a 80 00       	push   $0x804a08
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 49 80 00       	push   $0x8049eb
  8013a0:	e8 29 08 00 00       	call   801bce <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 4a 80 00       	push   $0x804a28
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 15 0b 00 00       	call   801ec9 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 62 94 00       	mov    0x9462bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 62 94 00       	mov    0x9462ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 80 4a 80 00       	push   $0x804a80
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 da 0a 00 00       	call   801ec9 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 62 94 00       	mov    0x946210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 62 94 00       	mov    %eax,0x946210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 62 94 00       	mov    0x946214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 62 94 00       	mov    %eax,0x946214
	numOfAllocPages++;
  801408:	a1 30 62 94 00       	mov    0x946230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 62 94 00       	mov    %eax,0x946230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 cc 4a 80 00       	push   $0x804acc
  801425:	6a 03                	push   $0x3
  801427:	e8 9d 0a 00 00       	call   801ec9 <cprintf_colored>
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
  80149f:	68 0c 4b 80 00       	push   $0x804b0c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 1e 0a 00 00       	call   801ec9 <cprintf_colored>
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
  8014e4:	a1 30 62 94 00       	mov    0x946230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 62 94 00       	mov    %eax,0x946230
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
  801552:	a3 34 62 94 00       	mov    %eax,0x946234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 64 4b 80 00       	push   $0x804b64
  80155f:	6a 03                	push   $0x3
  801561:	e8 63 09 00 00       	call   801ec9 <cprintf_colored>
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
  801586:	05 00 62 90 00       	add    $0x906200,%eax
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
  8015ad:	8b 14 85 00 62 80 00 	mov    0x806200(,%eax,4),%edx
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
  8015fe:	68 8b 4b 80 00       	push   $0x804b8b
  801603:	6a 0c                	push   $0xc
  801605:	e8 bf 08 00 00       	call   801ec9 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 62 94 00       	mov    0x946234,%eax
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
  80162b:	68 a0 4b 80 00       	push   $0x804ba0
  801630:	6a 03                	push   $0x3
  801632:	e8 92 08 00 00       	call   801ec9 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 27 20 00 00       	call   803674 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 4b 80 00       	push   $0x804bcc
  801667:	6a 0c                	push   $0xc
  801669:	e8 5b 08 00 00       	call   801ec9 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 b0 1f 00 00       	call   803629 <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 62 94 00       	mov    0x946230,%eax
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
  8016cd:	68 38 4c 80 00       	push   $0x804c38
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 f0 07 00 00       	call   801ec9 <cprintf_colored>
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
  8016f2:	81 ec d4 00 00 00    	sub    $0xd4,%esp
	printStats = 0;
  8016f8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016ff:	00 00 00 

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801702:	a1 38 62 94 00       	mov    0x946238,%eax
  801707:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80170d:	a1 38 62 94 00       	mov    0x946238,%eax
  801712:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801718:	39 c2                	cmp    %eax,%edx
  80171a:	72 14                	jb     801730 <_main+0x42>
			panic("InitialWSError1: Please increase the WS size");
  80171c:	83 ec 04             	sub    $0x4,%esp
  80171f:	68 90 4c 80 00       	push   $0x804c90
  801724:	6a 1a                	push   $0x1a
  801726:	68 bd 4c 80 00       	push   $0x804cbd
  80172b:	e8 9e 04 00 00       	call   801bce <_panic>
	}
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/
	int eval = 0;
  801730:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool correct ;

	correct = 1;
  801737:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	//Create some areas in PAGE allocators
	cprintf_colored(TEXT_cyan,"%~\n1 Create some allocations\n");
  80173e:	83 ec 08             	sub    $0x8,%esp
  801741:	68 d1 4c 80 00       	push   $0x804cd1
  801746:	6a 03                	push   $0x3
  801748:	e8 7c 07 00 00       	call   801ec9 <cprintf_colored>
  80174d:	83 c4 10             	add    $0x10,%esp
	{
		eval = initial_page_allocations();
  801750:	e8 b1 ec ff ff       	call   800406 <initial_page_allocations>
  801755:	89 45 f4             	mov    %eax,-0xc(%ebp)
		eval = ROUNDUP(eval * 70 / 100, 5); //rescale
  801758:	c7 45 e0 05 00 00 00 	movl   $0x5,-0x20(%ebp)
  80175f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801762:	89 d0                	mov    %edx,%eax
  801764:	c1 e0 02             	shl    $0x2,%eax
  801767:	01 d0                	add    %edx,%eax
  801769:	01 c0                	add    %eax,%eax
  80176b:	8d 14 c5 00 00 00 00 	lea    0x0(,%eax,8),%edx
  801772:	89 d1                	mov    %edx,%ecx
  801774:	29 c1                	sub    %eax,%ecx
  801776:	b8 1f 85 eb 51       	mov    $0x51eb851f,%eax
  80177b:	f7 e9                	imul   %ecx
  80177d:	c1 fa 05             	sar    $0x5,%edx
  801780:	89 c8                	mov    %ecx,%eax
  801782:	c1 f8 1f             	sar    $0x1f,%eax
  801785:	29 c2                	sub    %eax,%edx
  801787:	89 d0                	mov    %edx,%eax
  801789:	89 c2                	mov    %eax,%edx
  80178b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80178e:	01 d0                	add    %edx,%eax
  801790:	48                   	dec    %eax
  801791:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801794:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801797:	ba 00 00 00 00       	mov    $0x0,%edx
  80179c:	f7 75 e0             	divl   -0x20(%ebp)
  80179f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a2:	29 d0                	sub    %edx,%eax
  8017a4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	}

	//2. Check BREAK
	correct = 1;
  8017a7:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan,"%~\n2. Check Page Allocator BREAK [10%]\n");
  8017ae:	83 ec 08             	sub    $0x8,%esp
  8017b1:	68 f0 4c 80 00       	push   $0x804cf0
  8017b6:	6a 03                	push   $0x3
  8017b8:	e8 0c 07 00 00       	call   801ec9 <cprintf_colored>
  8017bd:	83 c4 10             	add    $0x10,%esp
	{
		uint32 allocSizes = PAGE_SIZE; /*since 1 page is preallocated for initial Buddy*/
  8017c0:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
		for (int i = 0; i < allocIndex; ++i)
  8017c7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017ce:	eb 30                	jmp    801800 <_main+0x112>
		{
			allocSizes += ROUNDUP(requestedSizes[i], PAGE_SIZE);
  8017d0:	c7 45 d8 00 10 00 00 	movl   $0x1000,-0x28(%ebp)
  8017d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017da:	8b 14 85 60 61 80 00 	mov    0x806160(,%eax,4),%edx
  8017e1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017e4:	01 d0                	add    %edx,%eax
  8017e6:	48                   	dec    %eax
  8017e7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  8017ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017ed:	ba 00 00 00 00       	mov    $0x0,%edx
  8017f2:	f7 75 d8             	divl   -0x28(%ebp)
  8017f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8017f8:	29 d0                	sub    %edx,%eax
  8017fa:	01 45 ec             	add    %eax,-0x14(%ebp)
	//2. Check BREAK
	correct = 1;
	cprintf_colored(TEXT_cyan,"%~\n2. Check Page Allocator BREAK [10%]\n");
	{
		uint32 allocSizes = PAGE_SIZE; /*since 1 page is preallocated for initial Buddy*/
		for (int i = 0; i < allocIndex; ++i)
  8017fd:	ff 45 e8             	incl   -0x18(%ebp)
  801800:	a1 50 62 94 00       	mov    0x946250,%eax
  801805:	39 45 e8             	cmp    %eax,-0x18(%ebp)
  801808:	7c c6                	jl     8017d0 <_main+0xe2>
		{
			allocSizes += ROUNDUP(requestedSizes[i], PAGE_SIZE);
		}
		uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + allocSizes;
  80180a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80180d:	05 00 00 00 80       	add    $0x80000000,%eax
  801812:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if(uheapPageAllocBreak != expectedVA) {correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"BREAK value is not correct! Expected = %x, Actual = %x\n", expectedVA, uheapPageAllocBreak);}
  801815:	a1 54 62 94 00       	mov    0x946254,%eax
  80181a:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  80181d:	74 1f                	je     80183e <_main+0x150>
  80181f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801826:	a1 54 62 94 00       	mov    0x946254,%eax
  80182b:	50                   	push   %eax
  80182c:	ff 75 d0             	pushl  -0x30(%ebp)
  80182f:	68 18 4d 80 00       	push   $0x804d18
  801834:	6a 0c                	push   $0xc
  801836:	e8 8e 06 00 00       	call   801ec9 <cprintf_colored>
  80183b:	83 c4 10             	add    $0x10,%esp
	}
	if (correct) eval += 10;
  80183e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801842:	74 04                	je     801848 <_main+0x15a>
  801844:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	correct = 1;
  801848:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
  80184f:	8d 95 2c ff ff ff    	lea    -0xd4(%ebp),%edx
  801855:	b9 28 00 00 00       	mov    $0x28,%ecx
  80185a:	b8 00 00 00 00       	mov    $0x0,%eax
  80185f:	89 d7                	mov    %edx,%edi
  801861:	f3 ab                	rep stos %eax,%es:(%edi)
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	68 50 4d 80 00       	push   $0x804d50
  80186b:	6a 03                	push   $0x3
  80186d:	e8 57 06 00 00       	call   801ec9 <cprintf_colored>
  801872:	83 c4 10             	add    $0x10,%esp
	{
		for (int i = 0; i < allocIndex; ++i)
  801875:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  80187c:	e9 97 00 00 00       	jmp    801918 <_main+0x22a>
		{
			char* ptr = (char*)ptr_allocations[i];
  801881:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801884:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80188b:	89 45 cc             	mov    %eax,-0x34(%ebp)
			sums[i] += ptr[0] ;
  80188e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801891:	8b 94 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%edx
  801898:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80189b:	8a 00                	mov    (%eax),%al
  80189d:	0f be c0             	movsbl %al,%eax
  8018a0:	01 c2                	add    %eax,%edx
  8018a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018a5:	89 94 85 2c ff ff ff 	mov    %edx,-0xd4(%ebp,%eax,4)
			sums[i] += ptr[lastIndices[i]] ;
  8018ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018af:	8b 94 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%edx
  8018b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018b9:	8b 04 85 c0 60 80 00 	mov    0x8060c0(,%eax,4),%eax
  8018c0:	89 c1                	mov    %eax,%ecx
  8018c2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8018c5:	01 c8                	add    %ecx,%eax
  8018c7:	8a 00                	mov    (%eax),%al
  8018c9:	0f be c0             	movsbl %al,%eax
  8018cc:	01 c2                	add    %eax,%edx
  8018ce:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018d1:	89 94 85 2c ff ff ff 	mov    %edx,-0xd4(%ebp,%eax,4)
			if (sums[i] != (maxByte + maxByte))
  8018d8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018db:	8b 84 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%eax
  8018e2:	3d fe 00 00 00       	cmp    $0xfe,%eax
  8018e7:	74 2c                	je     801915 <_main+0x227>
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in allocation#%d. Expected = %d, Actual = %d\n", i, maxByte + maxByte, sums[i]); }
  8018e9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8018f3:	8b 84 85 2c ff ff ff 	mov    -0xd4(%ebp,%eax,4),%eax
  8018fa:	83 ec 0c             	sub    $0xc,%esp
  8018fd:	50                   	push   %eax
  8018fe:	68 fe 00 00 00       	push   $0xfe
  801903:	ff 75 e4             	pushl  -0x1c(%ebp)
  801906:	68 6c 4d 80 00       	push   $0x804d6c
  80190b:	6a 0c                	push   $0xc
  80190d:	e8 b7 05 00 00       	call   801ec9 <cprintf_colored>
  801912:	83 c4 20             	add    $0x20,%esp

	//3. Check Content
	uint32 sums[MAX_NUM_OF_ALLOCS] = {0};
	cprintf_colored(TEXT_cyan,"%~\n3. Check Content [20%]\n");
	{
		for (int i = 0; i < allocIndex; ++i)
  801915:	ff 45 e4             	incl   -0x1c(%ebp)
  801918:	a1 50 62 94 00       	mov    0x946250,%eax
  80191d:	39 45 e4             	cmp    %eax,-0x1c(%ebp)
  801920:	0f 8c 5b ff ff ff    	jl     801881 <_main+0x193>
			sums[i] += ptr[lastIndices[i]] ;
			if (sums[i] != (maxByte + maxByte))
			{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"invalid content in allocation#%d. Expected = %d, Actual = %d\n", i, maxByte + maxByte, sums[i]); }
		}
	}
	if (correct) eval += 20;
  801926:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80192a:	74 04                	je     801930 <_main+0x242>
  80192c:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	correct = 1;
  801930:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest malloc (1) [PAGE ALLOCATOR] completed. Eval = %d\n", eval);
  801937:	83 ec 04             	sub    $0x4,%esp
  80193a:	ff 75 f4             	pushl  -0xc(%ebp)
  80193d:	68 ac 4d 80 00       	push   $0x804dac
  801942:	6a 0a                	push   $0xa
  801944:	e8 80 05 00 00       	call   801ec9 <cprintf_colored>
  801949:	83 c4 10             	add    $0x10,%esp

	return;
  80194c:	90                   	nop
}
  80194d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801950:	c9                   	leave  
  801951:	c3                   	ret    

00801952 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801952:	55                   	push   %ebp
  801953:	89 e5                	mov    %esp,%ebp
  801955:	57                   	push   %edi
  801956:	56                   	push   %esi
  801957:	53                   	push   %ebx
  801958:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80195e:	e8 8e 1e 00 00       	call   8037f1 <sys_getenvindex>
  801963:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801966:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801969:	89 d0                	mov    %edx,%eax
  80196b:	c1 e0 03             	shl    $0x3,%eax
  80196e:	01 d0                	add    %edx,%eax
  801970:	c1 e0 06             	shl    $0x6,%eax
  801973:	01 d0                	add    %edx,%eax
  801975:	c1 e0 03             	shl    $0x3,%eax
  801978:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80197d:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801982:	a1 38 62 94 00       	mov    0x946238,%eax
  801987:	8a 40 10             	mov    0x10(%eax),%al
  80198a:	84 c0                	test   %al,%al
  80198c:	74 0d                	je     80199b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80198e:	a1 38 62 94 00       	mov    0x946238,%eax
  801993:	83 c0 10             	add    $0x10,%eax
  801996:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80199b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80199f:	7e 0a                	jle    8019ab <libmain+0x59>
		binaryname = argv[0];
  8019a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a4:	8b 00                	mov    (%eax),%eax
  8019a6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8019ab:	83 ec 08             	sub    $0x8,%esp
  8019ae:	ff 75 0c             	pushl  0xc(%ebp)
  8019b1:	ff 75 08             	pushl  0x8(%ebp)
  8019b4:	e8 35 fd ff ff       	call   8016ee <_main>
  8019b9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8019bc:	a1 00 60 80 00       	mov    0x806000,%eax
  8019c1:	85 c0                	test   %eax,%eax
  8019c3:	0f 84 d3 01 00 00    	je     801b9c <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8019c9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8019cf:	bb 63 4f 80 00       	mov    $0x804f63,%ebx
  8019d4:	ba 0e 00 00 00       	mov    $0xe,%edx
  8019d9:	89 c7                	mov    %eax,%edi
  8019db:	89 de                	mov    %ebx,%esi
  8019dd:	89 d1                	mov    %edx,%ecx
  8019df:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8019e1:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8019e7:	b9 56 00 00 00       	mov    $0x56,%ecx
  8019ec:	b0 00                	mov    $0x0,%al
  8019ee:	89 d7                	mov    %edx,%edi
  8019f0:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8019f2:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8019f9:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8019fc:	83 ec 08             	sub    $0x8,%esp
  8019ff:	50                   	push   %eax
  801a00:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801a06:	50                   	push   %eax
  801a07:	e8 e5 1f 00 00       	call   8039f1 <sys_utilities>
  801a0c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801a0f:	e8 65 1b 00 00       	call   803579 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801a14:	83 ec 0c             	sub    $0xc,%esp
  801a17:	68 00 4e 80 00       	push   $0x804e00
  801a1c:	e8 7b 04 00 00       	call   801e9c <cprintf>
  801a21:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801a24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a27:	85 c0                	test   %eax,%eax
  801a29:	74 58                	je     801a83 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801a2b:	e8 df 1f 00 00       	call   803a0f <sys_get_optimal_num_faults>
  801a30:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801a33:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a39:	bb c7 4f 80 00       	mov    $0x804fc7,%ebx
  801a3e:	ba 11 00 00 00       	mov    $0x11,%edx
  801a43:	89 c7                	mov    %eax,%edi
  801a45:	89 de                	mov    %ebx,%esi
  801a47:	89 d1                	mov    %edx,%ecx
  801a49:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801a4b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801a4e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801a53:	b0 00                	mov    $0x0,%al
  801a55:	89 d7                	mov    %edx,%edi
  801a57:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801a59:	83 ec 08             	sub    $0x8,%esp
  801a5c:	ff 75 dc             	pushl  -0x24(%ebp)
  801a5f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a65:	50                   	push   %eax
  801a66:	e8 86 1f 00 00       	call   8039f1 <sys_utilities>
  801a6b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801a6e:	83 ec 08             	sub    $0x8,%esp
  801a71:	ff 75 dc             	pushl  -0x24(%ebp)
  801a74:	68 28 4e 80 00       	push   $0x804e28
  801a79:	e8 1e 04 00 00       	call   801e9c <cprintf>
  801a7e:	83 c4 10             	add    $0x10,%esp
  801a81:	eb 59                	jmp    801adc <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801a83:	a1 38 62 94 00       	mov    0x946238,%eax
  801a88:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801a8e:	a1 38 62 94 00       	mov    0x946238,%eax
  801a93:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801a99:	83 ec 04             	sub    $0x4,%esp
  801a9c:	52                   	push   %edx
  801a9d:	50                   	push   %eax
  801a9e:	68 4c 4e 80 00       	push   $0x804e4c
  801aa3:	e8 f4 03 00 00       	call   801e9c <cprintf>
  801aa8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801aab:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab0:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801ab6:	a1 38 62 94 00       	mov    0x946238,%eax
  801abb:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801ac1:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac6:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801acc:	51                   	push   %ecx
  801acd:	52                   	push   %edx
  801ace:	50                   	push   %eax
  801acf:	68 78 4e 80 00       	push   $0x804e78
  801ad4:	e8 c3 03 00 00       	call   801e9c <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801adc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801ae7:	83 ec 08             	sub    $0x8,%esp
  801aea:	50                   	push   %eax
  801aeb:	68 d5 4e 80 00       	push   $0x804ed5
  801af0:	e8 a7 03 00 00       	call   801e9c <cprintf>
  801af5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801af8:	83 ec 0c             	sub    $0xc,%esp
  801afb:	68 ee 4e 80 00       	push   $0x804eee
  801b00:	e8 97 03 00 00       	call   801e9c <cprintf>
  801b05:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b08:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b0f:	eb 28                	jmp    801b39 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801b11:	a1 38 62 94 00       	mov    0x946238,%eax
  801b16:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b19:	81 c2 74 04 00 00    	add    $0x474,%edx
  801b1f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801b22:	83 ec 04             	sub    $0x4,%esp
  801b25:	50                   	push   %eax
  801b26:	ff 75 e4             	pushl  -0x1c(%ebp)
  801b29:	68 0a 4f 80 00       	push   $0x804f0a
  801b2e:	e8 69 03 00 00       	call   801e9c <cprintf>
  801b33:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801b36:	ff 45 e4             	incl   -0x1c(%ebp)
  801b39:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801b3d:	7e d2                	jle    801b11 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801b3f:	83 ec 0c             	sub    $0xc,%esp
  801b42:	68 19 4f 80 00       	push   $0x804f19
  801b47:	e8 50 03 00 00       	call   801e9c <cprintf>
  801b4c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801b4f:	a1 38 62 94 00       	mov    0x946238,%eax
  801b54:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801b5a:	83 ec 08             	sub    $0x8,%esp
  801b5d:	50                   	push   %eax
  801b5e:	68 20 4f 80 00       	push   $0x804f20
  801b63:	e8 34 03 00 00       	call   801e9c <cprintf>
  801b68:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801b6b:	a1 38 62 94 00       	mov    0x946238,%eax
  801b70:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801b76:	83 ec 08             	sub    $0x8,%esp
  801b79:	50                   	push   %eax
  801b7a:	68 40 4f 80 00       	push   $0x804f40
  801b7f:	e8 18 03 00 00       	call   801e9c <cprintf>
  801b84:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801b87:	83 ec 0c             	sub    $0xc,%esp
  801b8a:	68 00 4e 80 00       	push   $0x804e00
  801b8f:	e8 08 03 00 00       	call   801e9c <cprintf>
  801b94:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801b97:	e8 f7 19 00 00       	call   803593 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801b9c:	e8 1f 00 00 00       	call   801bc0 <exit>
}
  801ba1:	90                   	nop
  801ba2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ba5:	5b                   	pop    %ebx
  801ba6:	5e                   	pop    %esi
  801ba7:	5f                   	pop    %edi
  801ba8:	5d                   	pop    %ebp
  801ba9:	c3                   	ret    

00801baa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801baa:	55                   	push   %ebp
  801bab:	89 e5                	mov    %esp,%ebp
  801bad:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801bb0:	83 ec 0c             	sub    $0xc,%esp
  801bb3:	6a 00                	push   $0x0
  801bb5:	e8 03 1c 00 00       	call   8037bd <sys_destroy_env>
  801bba:	83 c4 10             	add    $0x10,%esp
}
  801bbd:	90                   	nop
  801bbe:	c9                   	leave  
  801bbf:	c3                   	ret    

00801bc0 <exit>:

void
exit(void)
{
  801bc0:	55                   	push   %ebp
  801bc1:	89 e5                	mov    %esp,%ebp
  801bc3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801bc6:	e8 58 1c 00 00       	call   803823 <sys_exit_env>
}
  801bcb:	90                   	nop
  801bcc:	c9                   	leave  
  801bcd:	c3                   	ret    

00801bce <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801bce:	55                   	push   %ebp
  801bcf:	89 e5                	mov    %esp,%ebp
  801bd1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801bd4:	8d 45 10             	lea    0x10(%ebp),%eax
  801bd7:	83 c0 04             	add    $0x4,%eax
  801bda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801bdd:	a1 28 63 94 00       	mov    0x946328,%eax
  801be2:	85 c0                	test   %eax,%eax
  801be4:	74 16                	je     801bfc <_panic+0x2e>
		cprintf("%s: ", argv0);
  801be6:	a1 28 63 94 00       	mov    0x946328,%eax
  801beb:	83 ec 08             	sub    $0x8,%esp
  801bee:	50                   	push   %eax
  801bef:	68 2c 50 80 00       	push   $0x80502c
  801bf4:	e8 a3 02 00 00       	call   801e9c <cprintf>
  801bf9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801bfc:	a1 04 60 80 00       	mov    0x806004,%eax
  801c01:	83 ec 0c             	sub    $0xc,%esp
  801c04:	ff 75 0c             	pushl  0xc(%ebp)
  801c07:	ff 75 08             	pushl  0x8(%ebp)
  801c0a:	50                   	push   %eax
  801c0b:	68 34 50 80 00       	push   $0x805034
  801c10:	6a 74                	push   $0x74
  801c12:	e8 b2 02 00 00       	call   801ec9 <cprintf_colored>
  801c17:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801c1a:	8b 45 10             	mov    0x10(%ebp),%eax
  801c1d:	83 ec 08             	sub    $0x8,%esp
  801c20:	ff 75 f4             	pushl  -0xc(%ebp)
  801c23:	50                   	push   %eax
  801c24:	e8 04 02 00 00       	call   801e2d <vcprintf>
  801c29:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801c2c:	83 ec 08             	sub    $0x8,%esp
  801c2f:	6a 00                	push   $0x0
  801c31:	68 5c 50 80 00       	push   $0x80505c
  801c36:	e8 f2 01 00 00       	call   801e2d <vcprintf>
  801c3b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801c3e:	e8 7d ff ff ff       	call   801bc0 <exit>

	// should not return here
	while (1) ;
  801c43:	eb fe                	jmp    801c43 <_panic+0x75>

00801c45 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801c45:	55                   	push   %ebp
  801c46:	89 e5                	mov    %esp,%ebp
  801c48:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801c4b:	a1 38 62 94 00       	mov    0x946238,%eax
  801c50:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c56:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c59:	39 c2                	cmp    %eax,%edx
  801c5b:	74 14                	je     801c71 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801c5d:	83 ec 04             	sub    $0x4,%esp
  801c60:	68 60 50 80 00       	push   $0x805060
  801c65:	6a 26                	push   $0x26
  801c67:	68 ac 50 80 00       	push   $0x8050ac
  801c6c:	e8 5d ff ff ff       	call   801bce <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801c71:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801c78:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c7f:	e9 c5 00 00 00       	jmp    801d49 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801c84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c87:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c91:	01 d0                	add    %edx,%eax
  801c93:	8b 00                	mov    (%eax),%eax
  801c95:	85 c0                	test   %eax,%eax
  801c97:	75 08                	jne    801ca1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801c99:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801c9c:	e9 a5 00 00 00       	jmp    801d46 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ca1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ca8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801caf:	eb 69                	jmp    801d1a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801cb1:	a1 38 62 94 00       	mov    0x946238,%eax
  801cb6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801cbc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801cbf:	89 d0                	mov    %edx,%eax
  801cc1:	01 c0                	add    %eax,%eax
  801cc3:	01 d0                	add    %edx,%eax
  801cc5:	c1 e0 03             	shl    $0x3,%eax
  801cc8:	01 c8                	add    %ecx,%eax
  801cca:	8a 40 04             	mov    0x4(%eax),%al
  801ccd:	84 c0                	test   %al,%al
  801ccf:	75 46                	jne    801d17 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801cd1:	a1 38 62 94 00       	mov    0x946238,%eax
  801cd6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801cdc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801cdf:	89 d0                	mov    %edx,%eax
  801ce1:	01 c0                	add    %eax,%eax
  801ce3:	01 d0                	add    %edx,%eax
  801ce5:	c1 e0 03             	shl    $0x3,%eax
  801ce8:	01 c8                	add    %ecx,%eax
  801cea:	8b 00                	mov    (%eax),%eax
  801cec:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801cef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801cf2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801cf7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801cf9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801cfc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801d03:	8b 45 08             	mov    0x8(%ebp),%eax
  801d06:	01 c8                	add    %ecx,%eax
  801d08:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801d0a:	39 c2                	cmp    %eax,%edx
  801d0c:	75 09                	jne    801d17 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801d0e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801d15:	eb 15                	jmp    801d2c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d17:	ff 45 e8             	incl   -0x18(%ebp)
  801d1a:	a1 38 62 94 00       	mov    0x946238,%eax
  801d1f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d25:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801d28:	39 c2                	cmp    %eax,%edx
  801d2a:	77 85                	ja     801cb1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801d2c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801d30:	75 14                	jne    801d46 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801d32:	83 ec 04             	sub    $0x4,%esp
  801d35:	68 b8 50 80 00       	push   $0x8050b8
  801d3a:	6a 3a                	push   $0x3a
  801d3c:	68 ac 50 80 00       	push   $0x8050ac
  801d41:	e8 88 fe ff ff       	call   801bce <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801d46:	ff 45 f0             	incl   -0x10(%ebp)
  801d49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d4c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801d4f:	0f 8c 2f ff ff ff    	jl     801c84 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801d55:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d5c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801d63:	eb 26                	jmp    801d8b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801d65:	a1 38 62 94 00       	mov    0x946238,%eax
  801d6a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d70:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d73:	89 d0                	mov    %edx,%eax
  801d75:	01 c0                	add    %eax,%eax
  801d77:	01 d0                	add    %edx,%eax
  801d79:	c1 e0 03             	shl    $0x3,%eax
  801d7c:	01 c8                	add    %ecx,%eax
  801d7e:	8a 40 04             	mov    0x4(%eax),%al
  801d81:	3c 01                	cmp    $0x1,%al
  801d83:	75 03                	jne    801d88 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801d85:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d88:	ff 45 e0             	incl   -0x20(%ebp)
  801d8b:	a1 38 62 94 00       	mov    0x946238,%eax
  801d90:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d96:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801d99:	39 c2                	cmp    %eax,%edx
  801d9b:	77 c8                	ja     801d65 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801d9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801da0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801da3:	74 14                	je     801db9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801da5:	83 ec 04             	sub    $0x4,%esp
  801da8:	68 0c 51 80 00       	push   $0x80510c
  801dad:	6a 44                	push   $0x44
  801daf:	68 ac 50 80 00       	push   $0x8050ac
  801db4:	e8 15 fe ff ff       	call   801bce <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801db9:	90                   	nop
  801dba:	c9                   	leave  
  801dbb:	c3                   	ret    

00801dbc <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801dbc:	55                   	push   %ebp
  801dbd:	89 e5                	mov    %esp,%ebp
  801dbf:	53                   	push   %ebx
  801dc0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801dc3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc6:	8b 00                	mov    (%eax),%eax
  801dc8:	8d 48 01             	lea    0x1(%eax),%ecx
  801dcb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dce:	89 0a                	mov    %ecx,(%edx)
  801dd0:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd3:	88 d1                	mov    %dl,%cl
  801dd5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dd8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801ddc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ddf:	8b 00                	mov    (%eax),%eax
  801de1:	3d ff 00 00 00       	cmp    $0xff,%eax
  801de6:	75 30                	jne    801e18 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801de8:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801dee:	a0 40 62 94 00       	mov    0x946240,%al
  801df3:	0f b6 c0             	movzbl %al,%eax
  801df6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801df9:	8b 09                	mov    (%ecx),%ecx
  801dfb:	89 cb                	mov    %ecx,%ebx
  801dfd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801e00:	83 c1 08             	add    $0x8,%ecx
  801e03:	52                   	push   %edx
  801e04:	50                   	push   %eax
  801e05:	53                   	push   %ebx
  801e06:	51                   	push   %ecx
  801e07:	e8 29 17 00 00       	call   803535 <sys_cputs>
  801e0c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801e0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e12:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801e18:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1b:	8b 40 04             	mov    0x4(%eax),%eax
  801e1e:	8d 50 01             	lea    0x1(%eax),%edx
  801e21:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e24:	89 50 04             	mov    %edx,0x4(%eax)
}
  801e27:	90                   	nop
  801e28:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e2b:	c9                   	leave  
  801e2c:	c3                   	ret    

00801e2d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801e2d:	55                   	push   %ebp
  801e2e:	89 e5                	mov    %esp,%ebp
  801e30:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801e36:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801e3d:	00 00 00 
	b.cnt = 0;
  801e40:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801e47:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801e4a:	ff 75 0c             	pushl  0xc(%ebp)
  801e4d:	ff 75 08             	pushl  0x8(%ebp)
  801e50:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e56:	50                   	push   %eax
  801e57:	68 bc 1d 80 00       	push   $0x801dbc
  801e5c:	e8 5a 02 00 00       	call   8020bb <vprintfmt>
  801e61:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801e64:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801e6a:	a0 40 62 94 00       	mov    0x946240,%al
  801e6f:	0f b6 c0             	movzbl %al,%eax
  801e72:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801e78:	52                   	push   %edx
  801e79:	50                   	push   %eax
  801e7a:	51                   	push   %ecx
  801e7b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801e81:	83 c0 08             	add    $0x8,%eax
  801e84:	50                   	push   %eax
  801e85:	e8 ab 16 00 00       	call   803535 <sys_cputs>
  801e8a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801e8d:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801e94:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801e9a:	c9                   	leave  
  801e9b:	c3                   	ret    

00801e9c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801e9c:	55                   	push   %ebp
  801e9d:	89 e5                	mov    %esp,%ebp
  801e9f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801ea2:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801ea9:	8d 45 0c             	lea    0xc(%ebp),%eax
  801eac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801eaf:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb2:	83 ec 08             	sub    $0x8,%esp
  801eb5:	ff 75 f4             	pushl  -0xc(%ebp)
  801eb8:	50                   	push   %eax
  801eb9:	e8 6f ff ff ff       	call   801e2d <vcprintf>
  801ebe:	83 c4 10             	add    $0x10,%esp
  801ec1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ec7:	c9                   	leave  
  801ec8:	c3                   	ret    

00801ec9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801ec9:	55                   	push   %ebp
  801eca:	89 e5                	mov    %esp,%ebp
  801ecc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801ecf:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801ed6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ed9:	c1 e0 08             	shl    $0x8,%eax
  801edc:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801ee1:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ee4:	83 c0 04             	add    $0x4,%eax
  801ee7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801eea:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eed:	83 ec 08             	sub    $0x8,%esp
  801ef0:	ff 75 f4             	pushl  -0xc(%ebp)
  801ef3:	50                   	push   %eax
  801ef4:	e8 34 ff ff ff       	call   801e2d <vcprintf>
  801ef9:	83 c4 10             	add    $0x10,%esp
  801efc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801eff:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801f06:	07 00 00 

	return cnt;
  801f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f0c:	c9                   	leave  
  801f0d:	c3                   	ret    

00801f0e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801f0e:	55                   	push   %ebp
  801f0f:	89 e5                	mov    %esp,%ebp
  801f11:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801f14:	e8 60 16 00 00       	call   803579 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801f19:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f1c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f22:	83 ec 08             	sub    $0x8,%esp
  801f25:	ff 75 f4             	pushl  -0xc(%ebp)
  801f28:	50                   	push   %eax
  801f29:	e8 ff fe ff ff       	call   801e2d <vcprintf>
  801f2e:	83 c4 10             	add    $0x10,%esp
  801f31:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801f34:	e8 5a 16 00 00       	call   803593 <sys_unlock_cons>
	return cnt;
  801f39:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f3c:	c9                   	leave  
  801f3d:	c3                   	ret    

00801f3e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801f3e:	55                   	push   %ebp
  801f3f:	89 e5                	mov    %esp,%ebp
  801f41:	53                   	push   %ebx
  801f42:	83 ec 14             	sub    $0x14,%esp
  801f45:	8b 45 10             	mov    0x10(%ebp),%eax
  801f48:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801f4b:	8b 45 14             	mov    0x14(%ebp),%eax
  801f4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801f51:	8b 45 18             	mov    0x18(%ebp),%eax
  801f54:	ba 00 00 00 00       	mov    $0x0,%edx
  801f59:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f5c:	77 55                	ja     801fb3 <printnum+0x75>
  801f5e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801f61:	72 05                	jb     801f68 <printnum+0x2a>
  801f63:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801f66:	77 4b                	ja     801fb3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801f68:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801f6b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801f6e:	8b 45 18             	mov    0x18(%ebp),%eax
  801f71:	ba 00 00 00 00       	mov    $0x0,%edx
  801f76:	52                   	push   %edx
  801f77:	50                   	push   %eax
  801f78:	ff 75 f4             	pushl  -0xc(%ebp)
  801f7b:	ff 75 f0             	pushl  -0x10(%ebp)
  801f7e:	e8 25 22 00 00       	call   8041a8 <__udivdi3>
  801f83:	83 c4 10             	add    $0x10,%esp
  801f86:	83 ec 04             	sub    $0x4,%esp
  801f89:	ff 75 20             	pushl  0x20(%ebp)
  801f8c:	53                   	push   %ebx
  801f8d:	ff 75 18             	pushl  0x18(%ebp)
  801f90:	52                   	push   %edx
  801f91:	50                   	push   %eax
  801f92:	ff 75 0c             	pushl  0xc(%ebp)
  801f95:	ff 75 08             	pushl  0x8(%ebp)
  801f98:	e8 a1 ff ff ff       	call   801f3e <printnum>
  801f9d:	83 c4 20             	add    $0x20,%esp
  801fa0:	eb 1a                	jmp    801fbc <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801fa2:	83 ec 08             	sub    $0x8,%esp
  801fa5:	ff 75 0c             	pushl  0xc(%ebp)
  801fa8:	ff 75 20             	pushl  0x20(%ebp)
  801fab:	8b 45 08             	mov    0x8(%ebp),%eax
  801fae:	ff d0                	call   *%eax
  801fb0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801fb3:	ff 4d 1c             	decl   0x1c(%ebp)
  801fb6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801fba:	7f e6                	jg     801fa2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801fbc:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801fbf:	bb 00 00 00 00       	mov    $0x0,%ebx
  801fc4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801fca:	53                   	push   %ebx
  801fcb:	51                   	push   %ecx
  801fcc:	52                   	push   %edx
  801fcd:	50                   	push   %eax
  801fce:	e8 e5 22 00 00       	call   8042b8 <__umoddi3>
  801fd3:	83 c4 10             	add    $0x10,%esp
  801fd6:	05 74 53 80 00       	add    $0x805374,%eax
  801fdb:	8a 00                	mov    (%eax),%al
  801fdd:	0f be c0             	movsbl %al,%eax
  801fe0:	83 ec 08             	sub    $0x8,%esp
  801fe3:	ff 75 0c             	pushl  0xc(%ebp)
  801fe6:	50                   	push   %eax
  801fe7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fea:	ff d0                	call   *%eax
  801fec:	83 c4 10             	add    $0x10,%esp
}
  801fef:	90                   	nop
  801ff0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ff3:	c9                   	leave  
  801ff4:	c3                   	ret    

00801ff5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801ff5:	55                   	push   %ebp
  801ff6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801ff8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801ffc:	7e 1c                	jle    80201a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801ffe:	8b 45 08             	mov    0x8(%ebp),%eax
  802001:	8b 00                	mov    (%eax),%eax
  802003:	8d 50 08             	lea    0x8(%eax),%edx
  802006:	8b 45 08             	mov    0x8(%ebp),%eax
  802009:	89 10                	mov    %edx,(%eax)
  80200b:	8b 45 08             	mov    0x8(%ebp),%eax
  80200e:	8b 00                	mov    (%eax),%eax
  802010:	83 e8 08             	sub    $0x8,%eax
  802013:	8b 50 04             	mov    0x4(%eax),%edx
  802016:	8b 00                	mov    (%eax),%eax
  802018:	eb 40                	jmp    80205a <getuint+0x65>
	else if (lflag)
  80201a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80201e:	74 1e                	je     80203e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802020:	8b 45 08             	mov    0x8(%ebp),%eax
  802023:	8b 00                	mov    (%eax),%eax
  802025:	8d 50 04             	lea    0x4(%eax),%edx
  802028:	8b 45 08             	mov    0x8(%ebp),%eax
  80202b:	89 10                	mov    %edx,(%eax)
  80202d:	8b 45 08             	mov    0x8(%ebp),%eax
  802030:	8b 00                	mov    (%eax),%eax
  802032:	83 e8 04             	sub    $0x4,%eax
  802035:	8b 00                	mov    (%eax),%eax
  802037:	ba 00 00 00 00       	mov    $0x0,%edx
  80203c:	eb 1c                	jmp    80205a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80203e:	8b 45 08             	mov    0x8(%ebp),%eax
  802041:	8b 00                	mov    (%eax),%eax
  802043:	8d 50 04             	lea    0x4(%eax),%edx
  802046:	8b 45 08             	mov    0x8(%ebp),%eax
  802049:	89 10                	mov    %edx,(%eax)
  80204b:	8b 45 08             	mov    0x8(%ebp),%eax
  80204e:	8b 00                	mov    (%eax),%eax
  802050:	83 e8 04             	sub    $0x4,%eax
  802053:	8b 00                	mov    (%eax),%eax
  802055:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80205a:	5d                   	pop    %ebp
  80205b:	c3                   	ret    

0080205c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80205c:	55                   	push   %ebp
  80205d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  80205f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802063:	7e 1c                	jle    802081 <getint+0x25>
		return va_arg(*ap, long long);
  802065:	8b 45 08             	mov    0x8(%ebp),%eax
  802068:	8b 00                	mov    (%eax),%eax
  80206a:	8d 50 08             	lea    0x8(%eax),%edx
  80206d:	8b 45 08             	mov    0x8(%ebp),%eax
  802070:	89 10                	mov    %edx,(%eax)
  802072:	8b 45 08             	mov    0x8(%ebp),%eax
  802075:	8b 00                	mov    (%eax),%eax
  802077:	83 e8 08             	sub    $0x8,%eax
  80207a:	8b 50 04             	mov    0x4(%eax),%edx
  80207d:	8b 00                	mov    (%eax),%eax
  80207f:	eb 38                	jmp    8020b9 <getint+0x5d>
	else if (lflag)
  802081:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802085:	74 1a                	je     8020a1 <getint+0x45>
		return va_arg(*ap, long);
  802087:	8b 45 08             	mov    0x8(%ebp),%eax
  80208a:	8b 00                	mov    (%eax),%eax
  80208c:	8d 50 04             	lea    0x4(%eax),%edx
  80208f:	8b 45 08             	mov    0x8(%ebp),%eax
  802092:	89 10                	mov    %edx,(%eax)
  802094:	8b 45 08             	mov    0x8(%ebp),%eax
  802097:	8b 00                	mov    (%eax),%eax
  802099:	83 e8 04             	sub    $0x4,%eax
  80209c:	8b 00                	mov    (%eax),%eax
  80209e:	99                   	cltd   
  80209f:	eb 18                	jmp    8020b9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8020a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a4:	8b 00                	mov    (%eax),%eax
  8020a6:	8d 50 04             	lea    0x4(%eax),%edx
  8020a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ac:	89 10                	mov    %edx,(%eax)
  8020ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b1:	8b 00                	mov    (%eax),%eax
  8020b3:	83 e8 04             	sub    $0x4,%eax
  8020b6:	8b 00                	mov    (%eax),%eax
  8020b8:	99                   	cltd   
}
  8020b9:	5d                   	pop    %ebp
  8020ba:	c3                   	ret    

008020bb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8020bb:	55                   	push   %ebp
  8020bc:	89 e5                	mov    %esp,%ebp
  8020be:	56                   	push   %esi
  8020bf:	53                   	push   %ebx
  8020c0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020c3:	eb 17                	jmp    8020dc <vprintfmt+0x21>
			if (ch == '\0')
  8020c5:	85 db                	test   %ebx,%ebx
  8020c7:	0f 84 c1 03 00 00    	je     80248e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8020cd:	83 ec 08             	sub    $0x8,%esp
  8020d0:	ff 75 0c             	pushl  0xc(%ebp)
  8020d3:	53                   	push   %ebx
  8020d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8020d7:	ff d0                	call   *%eax
  8020d9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8020dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8020df:	8d 50 01             	lea    0x1(%eax),%edx
  8020e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8020e5:	8a 00                	mov    (%eax),%al
  8020e7:	0f b6 d8             	movzbl %al,%ebx
  8020ea:	83 fb 25             	cmp    $0x25,%ebx
  8020ed:	75 d6                	jne    8020c5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8020ef:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8020f3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8020fa:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802101:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802108:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80210f:	8b 45 10             	mov    0x10(%ebp),%eax
  802112:	8d 50 01             	lea    0x1(%eax),%edx
  802115:	89 55 10             	mov    %edx,0x10(%ebp)
  802118:	8a 00                	mov    (%eax),%al
  80211a:	0f b6 d8             	movzbl %al,%ebx
  80211d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802120:	83 f8 5b             	cmp    $0x5b,%eax
  802123:	0f 87 3d 03 00 00    	ja     802466 <vprintfmt+0x3ab>
  802129:	8b 04 85 98 53 80 00 	mov    0x805398(,%eax,4),%eax
  802130:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802132:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802136:	eb d7                	jmp    80210f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802138:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80213c:	eb d1                	jmp    80210f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80213e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802145:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802148:	89 d0                	mov    %edx,%eax
  80214a:	c1 e0 02             	shl    $0x2,%eax
  80214d:	01 d0                	add    %edx,%eax
  80214f:	01 c0                	add    %eax,%eax
  802151:	01 d8                	add    %ebx,%eax
  802153:	83 e8 30             	sub    $0x30,%eax
  802156:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802159:	8b 45 10             	mov    0x10(%ebp),%eax
  80215c:	8a 00                	mov    (%eax),%al
  80215e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802161:	83 fb 2f             	cmp    $0x2f,%ebx
  802164:	7e 3e                	jle    8021a4 <vprintfmt+0xe9>
  802166:	83 fb 39             	cmp    $0x39,%ebx
  802169:	7f 39                	jg     8021a4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80216b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80216e:	eb d5                	jmp    802145 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802170:	8b 45 14             	mov    0x14(%ebp),%eax
  802173:	83 c0 04             	add    $0x4,%eax
  802176:	89 45 14             	mov    %eax,0x14(%ebp)
  802179:	8b 45 14             	mov    0x14(%ebp),%eax
  80217c:	83 e8 04             	sub    $0x4,%eax
  80217f:	8b 00                	mov    (%eax),%eax
  802181:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802184:	eb 1f                	jmp    8021a5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802186:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80218a:	79 83                	jns    80210f <vprintfmt+0x54>
				width = 0;
  80218c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802193:	e9 77 ff ff ff       	jmp    80210f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802198:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  80219f:	e9 6b ff ff ff       	jmp    80210f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8021a4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8021a5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021a9:	0f 89 60 ff ff ff    	jns    80210f <vprintfmt+0x54>
				width = precision, precision = -1;
  8021af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8021b5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8021bc:	e9 4e ff ff ff       	jmp    80210f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8021c1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8021c4:	e9 46 ff ff ff       	jmp    80210f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8021c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8021cc:	83 c0 04             	add    $0x4,%eax
  8021cf:	89 45 14             	mov    %eax,0x14(%ebp)
  8021d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8021d5:	83 e8 04             	sub    $0x4,%eax
  8021d8:	8b 00                	mov    (%eax),%eax
  8021da:	83 ec 08             	sub    $0x8,%esp
  8021dd:	ff 75 0c             	pushl  0xc(%ebp)
  8021e0:	50                   	push   %eax
  8021e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8021e4:	ff d0                	call   *%eax
  8021e6:	83 c4 10             	add    $0x10,%esp
			break;
  8021e9:	e9 9b 02 00 00       	jmp    802489 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8021ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8021f1:	83 c0 04             	add    $0x4,%eax
  8021f4:	89 45 14             	mov    %eax,0x14(%ebp)
  8021f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8021fa:	83 e8 04             	sub    $0x4,%eax
  8021fd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8021ff:	85 db                	test   %ebx,%ebx
  802201:	79 02                	jns    802205 <vprintfmt+0x14a>
				err = -err;
  802203:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802205:	83 fb 64             	cmp    $0x64,%ebx
  802208:	7f 0b                	jg     802215 <vprintfmt+0x15a>
  80220a:	8b 34 9d e0 51 80 00 	mov    0x8051e0(,%ebx,4),%esi
  802211:	85 f6                	test   %esi,%esi
  802213:	75 19                	jne    80222e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802215:	53                   	push   %ebx
  802216:	68 85 53 80 00       	push   $0x805385
  80221b:	ff 75 0c             	pushl  0xc(%ebp)
  80221e:	ff 75 08             	pushl  0x8(%ebp)
  802221:	e8 70 02 00 00       	call   802496 <printfmt>
  802226:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802229:	e9 5b 02 00 00       	jmp    802489 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80222e:	56                   	push   %esi
  80222f:	68 8e 53 80 00       	push   $0x80538e
  802234:	ff 75 0c             	pushl  0xc(%ebp)
  802237:	ff 75 08             	pushl  0x8(%ebp)
  80223a:	e8 57 02 00 00       	call   802496 <printfmt>
  80223f:	83 c4 10             	add    $0x10,%esp
			break;
  802242:	e9 42 02 00 00       	jmp    802489 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802247:	8b 45 14             	mov    0x14(%ebp),%eax
  80224a:	83 c0 04             	add    $0x4,%eax
  80224d:	89 45 14             	mov    %eax,0x14(%ebp)
  802250:	8b 45 14             	mov    0x14(%ebp),%eax
  802253:	83 e8 04             	sub    $0x4,%eax
  802256:	8b 30                	mov    (%eax),%esi
  802258:	85 f6                	test   %esi,%esi
  80225a:	75 05                	jne    802261 <vprintfmt+0x1a6>
				p = "(null)";
  80225c:	be 91 53 80 00       	mov    $0x805391,%esi
			if (width > 0 && padc != '-')
  802261:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802265:	7e 6d                	jle    8022d4 <vprintfmt+0x219>
  802267:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80226b:	74 67                	je     8022d4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80226d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802270:	83 ec 08             	sub    $0x8,%esp
  802273:	50                   	push   %eax
  802274:	56                   	push   %esi
  802275:	e8 1e 03 00 00       	call   802598 <strnlen>
  80227a:	83 c4 10             	add    $0x10,%esp
  80227d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802280:	eb 16                	jmp    802298 <vprintfmt+0x1dd>
					putch(padc, putdat);
  802282:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802286:	83 ec 08             	sub    $0x8,%esp
  802289:	ff 75 0c             	pushl  0xc(%ebp)
  80228c:	50                   	push   %eax
  80228d:	8b 45 08             	mov    0x8(%ebp),%eax
  802290:	ff d0                	call   *%eax
  802292:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802295:	ff 4d e4             	decl   -0x1c(%ebp)
  802298:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80229c:	7f e4                	jg     802282 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80229e:	eb 34                	jmp    8022d4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8022a0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8022a4:	74 1c                	je     8022c2 <vprintfmt+0x207>
  8022a6:	83 fb 1f             	cmp    $0x1f,%ebx
  8022a9:	7e 05                	jle    8022b0 <vprintfmt+0x1f5>
  8022ab:	83 fb 7e             	cmp    $0x7e,%ebx
  8022ae:	7e 12                	jle    8022c2 <vprintfmt+0x207>
					putch('?', putdat);
  8022b0:	83 ec 08             	sub    $0x8,%esp
  8022b3:	ff 75 0c             	pushl  0xc(%ebp)
  8022b6:	6a 3f                	push   $0x3f
  8022b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bb:	ff d0                	call   *%eax
  8022bd:	83 c4 10             	add    $0x10,%esp
  8022c0:	eb 0f                	jmp    8022d1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8022c2:	83 ec 08             	sub    $0x8,%esp
  8022c5:	ff 75 0c             	pushl  0xc(%ebp)
  8022c8:	53                   	push   %ebx
  8022c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022cc:	ff d0                	call   *%eax
  8022ce:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8022d1:	ff 4d e4             	decl   -0x1c(%ebp)
  8022d4:	89 f0                	mov    %esi,%eax
  8022d6:	8d 70 01             	lea    0x1(%eax),%esi
  8022d9:	8a 00                	mov    (%eax),%al
  8022db:	0f be d8             	movsbl %al,%ebx
  8022de:	85 db                	test   %ebx,%ebx
  8022e0:	74 24                	je     802306 <vprintfmt+0x24b>
  8022e2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022e6:	78 b8                	js     8022a0 <vprintfmt+0x1e5>
  8022e8:	ff 4d e0             	decl   -0x20(%ebp)
  8022eb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8022ef:	79 af                	jns    8022a0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8022f1:	eb 13                	jmp    802306 <vprintfmt+0x24b>
				putch(' ', putdat);
  8022f3:	83 ec 08             	sub    $0x8,%esp
  8022f6:	ff 75 0c             	pushl  0xc(%ebp)
  8022f9:	6a 20                	push   $0x20
  8022fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fe:	ff d0                	call   *%eax
  802300:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802303:	ff 4d e4             	decl   -0x1c(%ebp)
  802306:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80230a:	7f e7                	jg     8022f3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80230c:	e9 78 01 00 00       	jmp    802489 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802311:	83 ec 08             	sub    $0x8,%esp
  802314:	ff 75 e8             	pushl  -0x18(%ebp)
  802317:	8d 45 14             	lea    0x14(%ebp),%eax
  80231a:	50                   	push   %eax
  80231b:	e8 3c fd ff ff       	call   80205c <getint>
  802320:	83 c4 10             	add    $0x10,%esp
  802323:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802326:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802329:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80232c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80232f:	85 d2                	test   %edx,%edx
  802331:	79 23                	jns    802356 <vprintfmt+0x29b>
				putch('-', putdat);
  802333:	83 ec 08             	sub    $0x8,%esp
  802336:	ff 75 0c             	pushl  0xc(%ebp)
  802339:	6a 2d                	push   $0x2d
  80233b:	8b 45 08             	mov    0x8(%ebp),%eax
  80233e:	ff d0                	call   *%eax
  802340:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802343:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802346:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802349:	f7 d8                	neg    %eax
  80234b:	83 d2 00             	adc    $0x0,%edx
  80234e:	f7 da                	neg    %edx
  802350:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802353:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802356:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80235d:	e9 bc 00 00 00       	jmp    80241e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802362:	83 ec 08             	sub    $0x8,%esp
  802365:	ff 75 e8             	pushl  -0x18(%ebp)
  802368:	8d 45 14             	lea    0x14(%ebp),%eax
  80236b:	50                   	push   %eax
  80236c:	e8 84 fc ff ff       	call   801ff5 <getuint>
  802371:	83 c4 10             	add    $0x10,%esp
  802374:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802377:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80237a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802381:	e9 98 00 00 00       	jmp    80241e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802386:	83 ec 08             	sub    $0x8,%esp
  802389:	ff 75 0c             	pushl  0xc(%ebp)
  80238c:	6a 58                	push   $0x58
  80238e:	8b 45 08             	mov    0x8(%ebp),%eax
  802391:	ff d0                	call   *%eax
  802393:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802396:	83 ec 08             	sub    $0x8,%esp
  802399:	ff 75 0c             	pushl  0xc(%ebp)
  80239c:	6a 58                	push   $0x58
  80239e:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a1:	ff d0                	call   *%eax
  8023a3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8023a6:	83 ec 08             	sub    $0x8,%esp
  8023a9:	ff 75 0c             	pushl  0xc(%ebp)
  8023ac:	6a 58                	push   $0x58
  8023ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b1:	ff d0                	call   *%eax
  8023b3:	83 c4 10             	add    $0x10,%esp
			break;
  8023b6:	e9 ce 00 00 00       	jmp    802489 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8023bb:	83 ec 08             	sub    $0x8,%esp
  8023be:	ff 75 0c             	pushl  0xc(%ebp)
  8023c1:	6a 30                	push   $0x30
  8023c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c6:	ff d0                	call   *%eax
  8023c8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8023cb:	83 ec 08             	sub    $0x8,%esp
  8023ce:	ff 75 0c             	pushl  0xc(%ebp)
  8023d1:	6a 78                	push   $0x78
  8023d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d6:	ff d0                	call   *%eax
  8023d8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8023db:	8b 45 14             	mov    0x14(%ebp),%eax
  8023de:	83 c0 04             	add    $0x4,%eax
  8023e1:	89 45 14             	mov    %eax,0x14(%ebp)
  8023e4:	8b 45 14             	mov    0x14(%ebp),%eax
  8023e7:	83 e8 04             	sub    $0x4,%eax
  8023ea:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8023ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023ef:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8023f6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8023fd:	eb 1f                	jmp    80241e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8023ff:	83 ec 08             	sub    $0x8,%esp
  802402:	ff 75 e8             	pushl  -0x18(%ebp)
  802405:	8d 45 14             	lea    0x14(%ebp),%eax
  802408:	50                   	push   %eax
  802409:	e8 e7 fb ff ff       	call   801ff5 <getuint>
  80240e:	83 c4 10             	add    $0x10,%esp
  802411:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802414:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802417:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80241e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802422:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802425:	83 ec 04             	sub    $0x4,%esp
  802428:	52                   	push   %edx
  802429:	ff 75 e4             	pushl  -0x1c(%ebp)
  80242c:	50                   	push   %eax
  80242d:	ff 75 f4             	pushl  -0xc(%ebp)
  802430:	ff 75 f0             	pushl  -0x10(%ebp)
  802433:	ff 75 0c             	pushl  0xc(%ebp)
  802436:	ff 75 08             	pushl  0x8(%ebp)
  802439:	e8 00 fb ff ff       	call   801f3e <printnum>
  80243e:	83 c4 20             	add    $0x20,%esp
			break;
  802441:	eb 46                	jmp    802489 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802443:	83 ec 08             	sub    $0x8,%esp
  802446:	ff 75 0c             	pushl  0xc(%ebp)
  802449:	53                   	push   %ebx
  80244a:	8b 45 08             	mov    0x8(%ebp),%eax
  80244d:	ff d0                	call   *%eax
  80244f:	83 c4 10             	add    $0x10,%esp
			break;
  802452:	eb 35                	jmp    802489 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802454:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80245b:	eb 2c                	jmp    802489 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80245d:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802464:	eb 23                	jmp    802489 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802466:	83 ec 08             	sub    $0x8,%esp
  802469:	ff 75 0c             	pushl  0xc(%ebp)
  80246c:	6a 25                	push   $0x25
  80246e:	8b 45 08             	mov    0x8(%ebp),%eax
  802471:	ff d0                	call   *%eax
  802473:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802476:	ff 4d 10             	decl   0x10(%ebp)
  802479:	eb 03                	jmp    80247e <vprintfmt+0x3c3>
  80247b:	ff 4d 10             	decl   0x10(%ebp)
  80247e:	8b 45 10             	mov    0x10(%ebp),%eax
  802481:	48                   	dec    %eax
  802482:	8a 00                	mov    (%eax),%al
  802484:	3c 25                	cmp    $0x25,%al
  802486:	75 f3                	jne    80247b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802488:	90                   	nop
		}
	}
  802489:	e9 35 fc ff ff       	jmp    8020c3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80248e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80248f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802492:	5b                   	pop    %ebx
  802493:	5e                   	pop    %esi
  802494:	5d                   	pop    %ebp
  802495:	c3                   	ret    

00802496 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802496:	55                   	push   %ebp
  802497:	89 e5                	mov    %esp,%ebp
  802499:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80249c:	8d 45 10             	lea    0x10(%ebp),%eax
  80249f:	83 c0 04             	add    $0x4,%eax
  8024a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8024a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8024a8:	ff 75 f4             	pushl  -0xc(%ebp)
  8024ab:	50                   	push   %eax
  8024ac:	ff 75 0c             	pushl  0xc(%ebp)
  8024af:	ff 75 08             	pushl  0x8(%ebp)
  8024b2:	e8 04 fc ff ff       	call   8020bb <vprintfmt>
  8024b7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8024ba:	90                   	nop
  8024bb:	c9                   	leave  
  8024bc:	c3                   	ret    

008024bd <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8024bd:	55                   	push   %ebp
  8024be:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8024c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024c3:	8b 40 08             	mov    0x8(%eax),%eax
  8024c6:	8d 50 01             	lea    0x1(%eax),%edx
  8024c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024cc:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8024cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d2:	8b 10                	mov    (%eax),%edx
  8024d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024d7:	8b 40 04             	mov    0x4(%eax),%eax
  8024da:	39 c2                	cmp    %eax,%edx
  8024dc:	73 12                	jae    8024f0 <sprintputch+0x33>
		*b->buf++ = ch;
  8024de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024e1:	8b 00                	mov    (%eax),%eax
  8024e3:	8d 48 01             	lea    0x1(%eax),%ecx
  8024e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e9:	89 0a                	mov    %ecx,(%edx)
  8024eb:	8b 55 08             	mov    0x8(%ebp),%edx
  8024ee:	88 10                	mov    %dl,(%eax)
}
  8024f0:	90                   	nop
  8024f1:	5d                   	pop    %ebp
  8024f2:	c3                   	ret    

008024f3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8024f3:	55                   	push   %ebp
  8024f4:	89 e5                	mov    %esp,%ebp
  8024f6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8024f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8024ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802502:	8d 50 ff             	lea    -0x1(%eax),%edx
  802505:	8b 45 08             	mov    0x8(%ebp),%eax
  802508:	01 d0                	add    %edx,%eax
  80250a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80250d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802514:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802518:	74 06                	je     802520 <vsnprintf+0x2d>
  80251a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80251e:	7f 07                	jg     802527 <vsnprintf+0x34>
		return -E_INVAL;
  802520:	b8 03 00 00 00       	mov    $0x3,%eax
  802525:	eb 20                	jmp    802547 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802527:	ff 75 14             	pushl  0x14(%ebp)
  80252a:	ff 75 10             	pushl  0x10(%ebp)
  80252d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802530:	50                   	push   %eax
  802531:	68 bd 24 80 00       	push   $0x8024bd
  802536:	e8 80 fb ff ff       	call   8020bb <vprintfmt>
  80253b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80253e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802541:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802544:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802547:	c9                   	leave  
  802548:	c3                   	ret    

00802549 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802549:	55                   	push   %ebp
  80254a:	89 e5                	mov    %esp,%ebp
  80254c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80254f:	8d 45 10             	lea    0x10(%ebp),%eax
  802552:	83 c0 04             	add    $0x4,%eax
  802555:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802558:	8b 45 10             	mov    0x10(%ebp),%eax
  80255b:	ff 75 f4             	pushl  -0xc(%ebp)
  80255e:	50                   	push   %eax
  80255f:	ff 75 0c             	pushl  0xc(%ebp)
  802562:	ff 75 08             	pushl  0x8(%ebp)
  802565:	e8 89 ff ff ff       	call   8024f3 <vsnprintf>
  80256a:	83 c4 10             	add    $0x10,%esp
  80256d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802570:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802573:	c9                   	leave  
  802574:	c3                   	ret    

00802575 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802575:	55                   	push   %ebp
  802576:	89 e5                	mov    %esp,%ebp
  802578:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80257b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802582:	eb 06                	jmp    80258a <strlen+0x15>
		n++;
  802584:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  802587:	ff 45 08             	incl   0x8(%ebp)
  80258a:	8b 45 08             	mov    0x8(%ebp),%eax
  80258d:	8a 00                	mov    (%eax),%al
  80258f:	84 c0                	test   %al,%al
  802591:	75 f1                	jne    802584 <strlen+0xf>
		n++;
	return n;
  802593:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802596:	c9                   	leave  
  802597:	c3                   	ret    

00802598 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802598:	55                   	push   %ebp
  802599:	89 e5                	mov    %esp,%ebp
  80259b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80259e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8025a5:	eb 09                	jmp    8025b0 <strnlen+0x18>
		n++;
  8025a7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8025aa:	ff 45 08             	incl   0x8(%ebp)
  8025ad:	ff 4d 0c             	decl   0xc(%ebp)
  8025b0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025b4:	74 09                	je     8025bf <strnlen+0x27>
  8025b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b9:	8a 00                	mov    (%eax),%al
  8025bb:	84 c0                	test   %al,%al
  8025bd:	75 e8                	jne    8025a7 <strnlen+0xf>
		n++;
	return n;
  8025bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025c2:	c9                   	leave  
  8025c3:	c3                   	ret    

008025c4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8025c4:	55                   	push   %ebp
  8025c5:	89 e5                	mov    %esp,%ebp
  8025c7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8025ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8025d0:	90                   	nop
  8025d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d4:	8d 50 01             	lea    0x1(%eax),%edx
  8025d7:	89 55 08             	mov    %edx,0x8(%ebp)
  8025da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025dd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8025e0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8025e3:	8a 12                	mov    (%edx),%dl
  8025e5:	88 10                	mov    %dl,(%eax)
  8025e7:	8a 00                	mov    (%eax),%al
  8025e9:	84 c0                	test   %al,%al
  8025eb:	75 e4                	jne    8025d1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8025ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8025f0:	c9                   	leave  
  8025f1:	c3                   	ret    

008025f2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8025f2:	55                   	push   %ebp
  8025f3:	89 e5                	mov    %esp,%ebp
  8025f5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8025f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025fb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8025fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802605:	eb 1f                	jmp    802626 <strncpy+0x34>
		*dst++ = *src;
  802607:	8b 45 08             	mov    0x8(%ebp),%eax
  80260a:	8d 50 01             	lea    0x1(%eax),%edx
  80260d:	89 55 08             	mov    %edx,0x8(%ebp)
  802610:	8b 55 0c             	mov    0xc(%ebp),%edx
  802613:	8a 12                	mov    (%edx),%dl
  802615:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802617:	8b 45 0c             	mov    0xc(%ebp),%eax
  80261a:	8a 00                	mov    (%eax),%al
  80261c:	84 c0                	test   %al,%al
  80261e:	74 03                	je     802623 <strncpy+0x31>
			src++;
  802620:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802623:	ff 45 fc             	incl   -0x4(%ebp)
  802626:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802629:	3b 45 10             	cmp    0x10(%ebp),%eax
  80262c:	72 d9                	jb     802607 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80262e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802631:	c9                   	leave  
  802632:	c3                   	ret    

00802633 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802633:	55                   	push   %ebp
  802634:	89 e5                	mov    %esp,%ebp
  802636:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802639:	8b 45 08             	mov    0x8(%ebp),%eax
  80263c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80263f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802643:	74 30                	je     802675 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802645:	eb 16                	jmp    80265d <strlcpy+0x2a>
			*dst++ = *src++;
  802647:	8b 45 08             	mov    0x8(%ebp),%eax
  80264a:	8d 50 01             	lea    0x1(%eax),%edx
  80264d:	89 55 08             	mov    %edx,0x8(%ebp)
  802650:	8b 55 0c             	mov    0xc(%ebp),%edx
  802653:	8d 4a 01             	lea    0x1(%edx),%ecx
  802656:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802659:	8a 12                	mov    (%edx),%dl
  80265b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80265d:	ff 4d 10             	decl   0x10(%ebp)
  802660:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802664:	74 09                	je     80266f <strlcpy+0x3c>
  802666:	8b 45 0c             	mov    0xc(%ebp),%eax
  802669:	8a 00                	mov    (%eax),%al
  80266b:	84 c0                	test   %al,%al
  80266d:	75 d8                	jne    802647 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80266f:	8b 45 08             	mov    0x8(%ebp),%eax
  802672:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802675:	8b 55 08             	mov    0x8(%ebp),%edx
  802678:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80267b:	29 c2                	sub    %eax,%edx
  80267d:	89 d0                	mov    %edx,%eax
}
  80267f:	c9                   	leave  
  802680:	c3                   	ret    

00802681 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802681:	55                   	push   %ebp
  802682:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802684:	eb 06                	jmp    80268c <strcmp+0xb>
		p++, q++;
  802686:	ff 45 08             	incl   0x8(%ebp)
  802689:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80268c:	8b 45 08             	mov    0x8(%ebp),%eax
  80268f:	8a 00                	mov    (%eax),%al
  802691:	84 c0                	test   %al,%al
  802693:	74 0e                	je     8026a3 <strcmp+0x22>
  802695:	8b 45 08             	mov    0x8(%ebp),%eax
  802698:	8a 10                	mov    (%eax),%dl
  80269a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80269d:	8a 00                	mov    (%eax),%al
  80269f:	38 c2                	cmp    %al,%dl
  8026a1:	74 e3                	je     802686 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8026a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a6:	8a 00                	mov    (%eax),%al
  8026a8:	0f b6 d0             	movzbl %al,%edx
  8026ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026ae:	8a 00                	mov    (%eax),%al
  8026b0:	0f b6 c0             	movzbl %al,%eax
  8026b3:	29 c2                	sub    %eax,%edx
  8026b5:	89 d0                	mov    %edx,%eax
}
  8026b7:	5d                   	pop    %ebp
  8026b8:	c3                   	ret    

008026b9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8026b9:	55                   	push   %ebp
  8026ba:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8026bc:	eb 09                	jmp    8026c7 <strncmp+0xe>
		n--, p++, q++;
  8026be:	ff 4d 10             	decl   0x10(%ebp)
  8026c1:	ff 45 08             	incl   0x8(%ebp)
  8026c4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8026c7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026cb:	74 17                	je     8026e4 <strncmp+0x2b>
  8026cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d0:	8a 00                	mov    (%eax),%al
  8026d2:	84 c0                	test   %al,%al
  8026d4:	74 0e                	je     8026e4 <strncmp+0x2b>
  8026d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d9:	8a 10                	mov    (%eax),%dl
  8026db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026de:	8a 00                	mov    (%eax),%al
  8026e0:	38 c2                	cmp    %al,%dl
  8026e2:	74 da                	je     8026be <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8026e4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026e8:	75 07                	jne    8026f1 <strncmp+0x38>
		return 0;
  8026ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8026ef:	eb 14                	jmp    802705 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8026f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f4:	8a 00                	mov    (%eax),%al
  8026f6:	0f b6 d0             	movzbl %al,%edx
  8026f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026fc:	8a 00                	mov    (%eax),%al
  8026fe:	0f b6 c0             	movzbl %al,%eax
  802701:	29 c2                	sub    %eax,%edx
  802703:	89 d0                	mov    %edx,%eax
}
  802705:	5d                   	pop    %ebp
  802706:	c3                   	ret    

00802707 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802707:	55                   	push   %ebp
  802708:	89 e5                	mov    %esp,%ebp
  80270a:	83 ec 04             	sub    $0x4,%esp
  80270d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802710:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802713:	eb 12                	jmp    802727 <strchr+0x20>
		if (*s == c)
  802715:	8b 45 08             	mov    0x8(%ebp),%eax
  802718:	8a 00                	mov    (%eax),%al
  80271a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80271d:	75 05                	jne    802724 <strchr+0x1d>
			return (char *) s;
  80271f:	8b 45 08             	mov    0x8(%ebp),%eax
  802722:	eb 11                	jmp    802735 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802724:	ff 45 08             	incl   0x8(%ebp)
  802727:	8b 45 08             	mov    0x8(%ebp),%eax
  80272a:	8a 00                	mov    (%eax),%al
  80272c:	84 c0                	test   %al,%al
  80272e:	75 e5                	jne    802715 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802730:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802735:	c9                   	leave  
  802736:	c3                   	ret    

00802737 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802737:	55                   	push   %ebp
  802738:	89 e5                	mov    %esp,%ebp
  80273a:	83 ec 04             	sub    $0x4,%esp
  80273d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802740:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802743:	eb 0d                	jmp    802752 <strfind+0x1b>
		if (*s == c)
  802745:	8b 45 08             	mov    0x8(%ebp),%eax
  802748:	8a 00                	mov    (%eax),%al
  80274a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80274d:	74 0e                	je     80275d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80274f:	ff 45 08             	incl   0x8(%ebp)
  802752:	8b 45 08             	mov    0x8(%ebp),%eax
  802755:	8a 00                	mov    (%eax),%al
  802757:	84 c0                	test   %al,%al
  802759:	75 ea                	jne    802745 <strfind+0xe>
  80275b:	eb 01                	jmp    80275e <strfind+0x27>
		if (*s == c)
			break;
  80275d:	90                   	nop
	return (char *) s;
  80275e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802761:	c9                   	leave  
  802762:	c3                   	ret    

00802763 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802763:	55                   	push   %ebp
  802764:	89 e5                	mov    %esp,%ebp
  802766:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802769:	8b 45 08             	mov    0x8(%ebp),%eax
  80276c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80276f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802773:	76 63                	jbe    8027d8 <memset+0x75>
		uint64 data_block = c;
  802775:	8b 45 0c             	mov    0xc(%ebp),%eax
  802778:	99                   	cltd   
  802779:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80277c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80277f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802782:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802785:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802789:	c1 e0 08             	shl    $0x8,%eax
  80278c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80278f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802792:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802795:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802798:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80279c:	c1 e0 10             	shl    $0x10,%eax
  80279f:	09 45 f0             	or     %eax,-0x10(%ebp)
  8027a2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8027a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027a8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027ab:	89 c2                	mov    %eax,%edx
  8027ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8027b2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8027b5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8027b8:	eb 18                	jmp    8027d2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8027ba:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8027bd:	8d 41 08             	lea    0x8(%ecx),%eax
  8027c0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8027c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8027c6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8027c9:	89 01                	mov    %eax,(%ecx)
  8027cb:	89 51 04             	mov    %edx,0x4(%ecx)
  8027ce:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8027d2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8027d6:	77 e2                	ja     8027ba <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8027d8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027dc:	74 23                	je     802801 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8027de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027e1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027e4:	eb 0e                	jmp    8027f4 <memset+0x91>
			*p8++ = (uint8)c;
  8027e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027e9:	8d 50 01             	lea    0x1(%eax),%edx
  8027ec:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8027ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027f2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8027f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8027f7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027fa:	89 55 10             	mov    %edx,0x10(%ebp)
  8027fd:	85 c0                	test   %eax,%eax
  8027ff:	75 e5                	jne    8027e6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802801:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802804:	c9                   	leave  
  802805:	c3                   	ret    

00802806 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802806:	55                   	push   %ebp
  802807:	89 e5                	mov    %esp,%ebp
  802809:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80280c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80280f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802812:	8b 45 08             	mov    0x8(%ebp),%eax
  802815:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802818:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80281c:	76 24                	jbe    802842 <memcpy+0x3c>
		while(n >= 8){
  80281e:	eb 1c                	jmp    80283c <memcpy+0x36>
			*d64 = *s64;
  802820:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802823:	8b 50 04             	mov    0x4(%eax),%edx
  802826:	8b 00                	mov    (%eax),%eax
  802828:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80282b:	89 01                	mov    %eax,(%ecx)
  80282d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802830:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802834:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802838:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80283c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802840:	77 de                	ja     802820 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802842:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802846:	74 31                	je     802879 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802848:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80284b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80284e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802851:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802854:	eb 16                	jmp    80286c <memcpy+0x66>
			*d8++ = *s8++;
  802856:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802859:	8d 50 01             	lea    0x1(%eax),%edx
  80285c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80285f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802862:	8d 4a 01             	lea    0x1(%edx),%ecx
  802865:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802868:	8a 12                	mov    (%edx),%dl
  80286a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80286c:	8b 45 10             	mov    0x10(%ebp),%eax
  80286f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802872:	89 55 10             	mov    %edx,0x10(%ebp)
  802875:	85 c0                	test   %eax,%eax
  802877:	75 dd                	jne    802856 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802879:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80287c:	c9                   	leave  
  80287d:	c3                   	ret    

0080287e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80287e:	55                   	push   %ebp
  80287f:	89 e5                	mov    %esp,%ebp
  802881:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802884:	8b 45 0c             	mov    0xc(%ebp),%eax
  802887:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80288a:	8b 45 08             	mov    0x8(%ebp),%eax
  80288d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802890:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802893:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802896:	73 50                	jae    8028e8 <memmove+0x6a>
  802898:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80289b:	8b 45 10             	mov    0x10(%ebp),%eax
  80289e:	01 d0                	add    %edx,%eax
  8028a0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8028a3:	76 43                	jbe    8028e8 <memmove+0x6a>
		s += n;
  8028a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8028ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8028ae:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8028b1:	eb 10                	jmp    8028c3 <memmove+0x45>
			*--d = *--s;
  8028b3:	ff 4d f8             	decl   -0x8(%ebp)
  8028b6:	ff 4d fc             	decl   -0x4(%ebp)
  8028b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028bc:	8a 10                	mov    (%eax),%dl
  8028be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028c1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8028c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8028c6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028c9:	89 55 10             	mov    %edx,0x10(%ebp)
  8028cc:	85 c0                	test   %eax,%eax
  8028ce:	75 e3                	jne    8028b3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8028d0:	eb 23                	jmp    8028f5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8028d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028d5:	8d 50 01             	lea    0x1(%eax),%edx
  8028d8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8028db:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8028de:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028e1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8028e4:	8a 12                	mov    (%edx),%dl
  8028e6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8028e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8028eb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028ee:	89 55 10             	mov    %edx,0x10(%ebp)
  8028f1:	85 c0                	test   %eax,%eax
  8028f3:	75 dd                	jne    8028d2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8028f5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028f8:	c9                   	leave  
  8028f9:	c3                   	ret    

008028fa <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8028fa:	55                   	push   %ebp
  8028fb:	89 e5                	mov    %esp,%ebp
  8028fd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802900:	8b 45 08             	mov    0x8(%ebp),%eax
  802903:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802906:	8b 45 0c             	mov    0xc(%ebp),%eax
  802909:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80290c:	eb 2a                	jmp    802938 <memcmp+0x3e>
		if (*s1 != *s2)
  80290e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802911:	8a 10                	mov    (%eax),%dl
  802913:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802916:	8a 00                	mov    (%eax),%al
  802918:	38 c2                	cmp    %al,%dl
  80291a:	74 16                	je     802932 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80291c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80291f:	8a 00                	mov    (%eax),%al
  802921:	0f b6 d0             	movzbl %al,%edx
  802924:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802927:	8a 00                	mov    (%eax),%al
  802929:	0f b6 c0             	movzbl %al,%eax
  80292c:	29 c2                	sub    %eax,%edx
  80292e:	89 d0                	mov    %edx,%eax
  802930:	eb 18                	jmp    80294a <memcmp+0x50>
		s1++, s2++;
  802932:	ff 45 fc             	incl   -0x4(%ebp)
  802935:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802938:	8b 45 10             	mov    0x10(%ebp),%eax
  80293b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80293e:	89 55 10             	mov    %edx,0x10(%ebp)
  802941:	85 c0                	test   %eax,%eax
  802943:	75 c9                	jne    80290e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802945:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
  80294f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802952:	8b 55 08             	mov    0x8(%ebp),%edx
  802955:	8b 45 10             	mov    0x10(%ebp),%eax
  802958:	01 d0                	add    %edx,%eax
  80295a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80295d:	eb 15                	jmp    802974 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80295f:	8b 45 08             	mov    0x8(%ebp),%eax
  802962:	8a 00                	mov    (%eax),%al
  802964:	0f b6 d0             	movzbl %al,%edx
  802967:	8b 45 0c             	mov    0xc(%ebp),%eax
  80296a:	0f b6 c0             	movzbl %al,%eax
  80296d:	39 c2                	cmp    %eax,%edx
  80296f:	74 0d                	je     80297e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802971:	ff 45 08             	incl   0x8(%ebp)
  802974:	8b 45 08             	mov    0x8(%ebp),%eax
  802977:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80297a:	72 e3                	jb     80295f <memfind+0x13>
  80297c:	eb 01                	jmp    80297f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80297e:	90                   	nop
	return (void *) s;
  80297f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802982:	c9                   	leave  
  802983:	c3                   	ret    

00802984 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802984:	55                   	push   %ebp
  802985:	89 e5                	mov    %esp,%ebp
  802987:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80298a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802991:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802998:	eb 03                	jmp    80299d <strtol+0x19>
		s++;
  80299a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80299d:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a0:	8a 00                	mov    (%eax),%al
  8029a2:	3c 20                	cmp    $0x20,%al
  8029a4:	74 f4                	je     80299a <strtol+0x16>
  8029a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a9:	8a 00                	mov    (%eax),%al
  8029ab:	3c 09                	cmp    $0x9,%al
  8029ad:	74 eb                	je     80299a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8029af:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b2:	8a 00                	mov    (%eax),%al
  8029b4:	3c 2b                	cmp    $0x2b,%al
  8029b6:	75 05                	jne    8029bd <strtol+0x39>
		s++;
  8029b8:	ff 45 08             	incl   0x8(%ebp)
  8029bb:	eb 13                	jmp    8029d0 <strtol+0x4c>
	else if (*s == '-')
  8029bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029c0:	8a 00                	mov    (%eax),%al
  8029c2:	3c 2d                	cmp    $0x2d,%al
  8029c4:	75 0a                	jne    8029d0 <strtol+0x4c>
		s++, neg = 1;
  8029c6:	ff 45 08             	incl   0x8(%ebp)
  8029c9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8029d0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029d4:	74 06                	je     8029dc <strtol+0x58>
  8029d6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8029da:	75 20                	jne    8029fc <strtol+0x78>
  8029dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029df:	8a 00                	mov    (%eax),%al
  8029e1:	3c 30                	cmp    $0x30,%al
  8029e3:	75 17                	jne    8029fc <strtol+0x78>
  8029e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e8:	40                   	inc    %eax
  8029e9:	8a 00                	mov    (%eax),%al
  8029eb:	3c 78                	cmp    $0x78,%al
  8029ed:	75 0d                	jne    8029fc <strtol+0x78>
		s += 2, base = 16;
  8029ef:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8029f3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8029fa:	eb 28                	jmp    802a24 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8029fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a00:	75 15                	jne    802a17 <strtol+0x93>
  802a02:	8b 45 08             	mov    0x8(%ebp),%eax
  802a05:	8a 00                	mov    (%eax),%al
  802a07:	3c 30                	cmp    $0x30,%al
  802a09:	75 0c                	jne    802a17 <strtol+0x93>
		s++, base = 8;
  802a0b:	ff 45 08             	incl   0x8(%ebp)
  802a0e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802a15:	eb 0d                	jmp    802a24 <strtol+0xa0>
	else if (base == 0)
  802a17:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a1b:	75 07                	jne    802a24 <strtol+0xa0>
		base = 10;
  802a1d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802a24:	8b 45 08             	mov    0x8(%ebp),%eax
  802a27:	8a 00                	mov    (%eax),%al
  802a29:	3c 2f                	cmp    $0x2f,%al
  802a2b:	7e 19                	jle    802a46 <strtol+0xc2>
  802a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a30:	8a 00                	mov    (%eax),%al
  802a32:	3c 39                	cmp    $0x39,%al
  802a34:	7f 10                	jg     802a46 <strtol+0xc2>
			dig = *s - '0';
  802a36:	8b 45 08             	mov    0x8(%ebp),%eax
  802a39:	8a 00                	mov    (%eax),%al
  802a3b:	0f be c0             	movsbl %al,%eax
  802a3e:	83 e8 30             	sub    $0x30,%eax
  802a41:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a44:	eb 42                	jmp    802a88 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802a46:	8b 45 08             	mov    0x8(%ebp),%eax
  802a49:	8a 00                	mov    (%eax),%al
  802a4b:	3c 60                	cmp    $0x60,%al
  802a4d:	7e 19                	jle    802a68 <strtol+0xe4>
  802a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a52:	8a 00                	mov    (%eax),%al
  802a54:	3c 7a                	cmp    $0x7a,%al
  802a56:	7f 10                	jg     802a68 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802a58:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5b:	8a 00                	mov    (%eax),%al
  802a5d:	0f be c0             	movsbl %al,%eax
  802a60:	83 e8 57             	sub    $0x57,%eax
  802a63:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802a66:	eb 20                	jmp    802a88 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802a68:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6b:	8a 00                	mov    (%eax),%al
  802a6d:	3c 40                	cmp    $0x40,%al
  802a6f:	7e 39                	jle    802aaa <strtol+0x126>
  802a71:	8b 45 08             	mov    0x8(%ebp),%eax
  802a74:	8a 00                	mov    (%eax),%al
  802a76:	3c 5a                	cmp    $0x5a,%al
  802a78:	7f 30                	jg     802aaa <strtol+0x126>
			dig = *s - 'A' + 10;
  802a7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7d:	8a 00                	mov    (%eax),%al
  802a7f:	0f be c0             	movsbl %al,%eax
  802a82:	83 e8 37             	sub    $0x37,%eax
  802a85:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802a88:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a8b:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a8e:	7d 19                	jge    802aa9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802a90:	ff 45 08             	incl   0x8(%ebp)
  802a93:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a96:	0f af 45 10          	imul   0x10(%ebp),%eax
  802a9a:	89 c2                	mov    %eax,%edx
  802a9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a9f:	01 d0                	add    %edx,%eax
  802aa1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802aa4:	e9 7b ff ff ff       	jmp    802a24 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802aa9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802aaa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802aae:	74 08                	je     802ab8 <strtol+0x134>
		*endptr = (char *) s;
  802ab0:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab3:	8b 55 08             	mov    0x8(%ebp),%edx
  802ab6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ab8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802abc:	74 07                	je     802ac5 <strtol+0x141>
  802abe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ac1:	f7 d8                	neg    %eax
  802ac3:	eb 03                	jmp    802ac8 <strtol+0x144>
  802ac5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ac8:	c9                   	leave  
  802ac9:	c3                   	ret    

00802aca <ltostr>:

void
ltostr(long value, char *str)
{
  802aca:	55                   	push   %ebp
  802acb:	89 e5                	mov    %esp,%ebp
  802acd:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ad0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802ad7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ade:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ae2:	79 13                	jns    802af7 <ltostr+0x2d>
	{
		neg = 1;
  802ae4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802aeb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aee:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802af1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802af4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802af7:	8b 45 08             	mov    0x8(%ebp),%eax
  802afa:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802aff:	99                   	cltd   
  802b00:	f7 f9                	idiv   %ecx
  802b02:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802b05:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b08:	8d 50 01             	lea    0x1(%eax),%edx
  802b0b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b0e:	89 c2                	mov    %eax,%edx
  802b10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b13:	01 d0                	add    %edx,%eax
  802b15:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b18:	83 c2 30             	add    $0x30,%edx
  802b1b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802b1d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802b20:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802b25:	f7 e9                	imul   %ecx
  802b27:	c1 fa 02             	sar    $0x2,%edx
  802b2a:	89 c8                	mov    %ecx,%eax
  802b2c:	c1 f8 1f             	sar    $0x1f,%eax
  802b2f:	29 c2                	sub    %eax,%edx
  802b31:	89 d0                	mov    %edx,%eax
  802b33:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802b36:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b3a:	75 bb                	jne    802af7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802b3c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802b43:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b46:	48                   	dec    %eax
  802b47:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802b4a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b4e:	74 3d                	je     802b8d <ltostr+0xc3>
		start = 1 ;
  802b50:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802b57:	eb 34                	jmp    802b8d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802b59:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b5f:	01 d0                	add    %edx,%eax
  802b61:	8a 00                	mov    (%eax),%al
  802b63:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802b66:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b69:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b6c:	01 c2                	add    %eax,%edx
  802b6e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802b71:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b74:	01 c8                	add    %ecx,%eax
  802b76:	8a 00                	mov    (%eax),%al
  802b78:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802b7a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802b7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b80:	01 c2                	add    %eax,%edx
  802b82:	8a 45 eb             	mov    -0x15(%ebp),%al
  802b85:	88 02                	mov    %al,(%edx)
		start++ ;
  802b87:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802b8a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802b8d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b90:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b93:	7c c4                	jl     802b59 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802b95:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802b98:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b9b:	01 d0                	add    %edx,%eax
  802b9d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ba0:	90                   	nop
  802ba1:	c9                   	leave  
  802ba2:	c3                   	ret    

00802ba3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ba3:	55                   	push   %ebp
  802ba4:	89 e5                	mov    %esp,%ebp
  802ba6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ba9:	ff 75 08             	pushl  0x8(%ebp)
  802bac:	e8 c4 f9 ff ff       	call   802575 <strlen>
  802bb1:	83 c4 04             	add    $0x4,%esp
  802bb4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802bb7:	ff 75 0c             	pushl  0xc(%ebp)
  802bba:	e8 b6 f9 ff ff       	call   802575 <strlen>
  802bbf:	83 c4 04             	add    $0x4,%esp
  802bc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802bc5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802bcc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802bd3:	eb 17                	jmp    802bec <strcconcat+0x49>
		final[s] = str1[s] ;
  802bd5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bd8:	8b 45 10             	mov    0x10(%ebp),%eax
  802bdb:	01 c2                	add    %eax,%edx
  802bdd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802be0:	8b 45 08             	mov    0x8(%ebp),%eax
  802be3:	01 c8                	add    %ecx,%eax
  802be5:	8a 00                	mov    (%eax),%al
  802be7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802be9:	ff 45 fc             	incl   -0x4(%ebp)
  802bec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bef:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802bf2:	7c e1                	jl     802bd5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802bf4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802bfb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802c02:	eb 1f                	jmp    802c23 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802c04:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c07:	8d 50 01             	lea    0x1(%eax),%edx
  802c0a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802c0d:	89 c2                	mov    %eax,%edx
  802c0f:	8b 45 10             	mov    0x10(%ebp),%eax
  802c12:	01 c2                	add    %eax,%edx
  802c14:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c17:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c1a:	01 c8                	add    %ecx,%eax
  802c1c:	8a 00                	mov    (%eax),%al
  802c1e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802c20:	ff 45 f8             	incl   -0x8(%ebp)
  802c23:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c26:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c29:	7c d9                	jl     802c04 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802c2b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c2e:	8b 45 10             	mov    0x10(%ebp),%eax
  802c31:	01 d0                	add    %edx,%eax
  802c33:	c6 00 00             	movb   $0x0,(%eax)
}
  802c36:	90                   	nop
  802c37:	c9                   	leave  
  802c38:	c3                   	ret    

00802c39 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802c39:	55                   	push   %ebp
  802c3a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802c3c:	8b 45 14             	mov    0x14(%ebp),%eax
  802c3f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802c45:	8b 45 14             	mov    0x14(%ebp),%eax
  802c48:	8b 00                	mov    (%eax),%eax
  802c4a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c51:	8b 45 10             	mov    0x10(%ebp),%eax
  802c54:	01 d0                	add    %edx,%eax
  802c56:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c5c:	eb 0c                	jmp    802c6a <strsplit+0x31>
			*string++ = 0;
  802c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802c61:	8d 50 01             	lea    0x1(%eax),%edx
  802c64:	89 55 08             	mov    %edx,0x8(%ebp)
  802c67:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802c6a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c6d:	8a 00                	mov    (%eax),%al
  802c6f:	84 c0                	test   %al,%al
  802c71:	74 18                	je     802c8b <strsplit+0x52>
  802c73:	8b 45 08             	mov    0x8(%ebp),%eax
  802c76:	8a 00                	mov    (%eax),%al
  802c78:	0f be c0             	movsbl %al,%eax
  802c7b:	50                   	push   %eax
  802c7c:	ff 75 0c             	pushl  0xc(%ebp)
  802c7f:	e8 83 fa ff ff       	call   802707 <strchr>
  802c84:	83 c4 08             	add    $0x8,%esp
  802c87:	85 c0                	test   %eax,%eax
  802c89:	75 d3                	jne    802c5e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8e:	8a 00                	mov    (%eax),%al
  802c90:	84 c0                	test   %al,%al
  802c92:	74 5a                	je     802cee <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802c94:	8b 45 14             	mov    0x14(%ebp),%eax
  802c97:	8b 00                	mov    (%eax),%eax
  802c99:	83 f8 0f             	cmp    $0xf,%eax
  802c9c:	75 07                	jne    802ca5 <strsplit+0x6c>
		{
			return 0;
  802c9e:	b8 00 00 00 00       	mov    $0x0,%eax
  802ca3:	eb 66                	jmp    802d0b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802ca5:	8b 45 14             	mov    0x14(%ebp),%eax
  802ca8:	8b 00                	mov    (%eax),%eax
  802caa:	8d 48 01             	lea    0x1(%eax),%ecx
  802cad:	8b 55 14             	mov    0x14(%ebp),%edx
  802cb0:	89 0a                	mov    %ecx,(%edx)
  802cb2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802cb9:	8b 45 10             	mov    0x10(%ebp),%eax
  802cbc:	01 c2                	add    %eax,%edx
  802cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802cc3:	eb 03                	jmp    802cc8 <strsplit+0x8f>
			string++;
  802cc5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802cc8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ccb:	8a 00                	mov    (%eax),%al
  802ccd:	84 c0                	test   %al,%al
  802ccf:	74 8b                	je     802c5c <strsplit+0x23>
  802cd1:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd4:	8a 00                	mov    (%eax),%al
  802cd6:	0f be c0             	movsbl %al,%eax
  802cd9:	50                   	push   %eax
  802cda:	ff 75 0c             	pushl  0xc(%ebp)
  802cdd:	e8 25 fa ff ff       	call   802707 <strchr>
  802ce2:	83 c4 08             	add    $0x8,%esp
  802ce5:	85 c0                	test   %eax,%eax
  802ce7:	74 dc                	je     802cc5 <strsplit+0x8c>
			string++;
	}
  802ce9:	e9 6e ff ff ff       	jmp    802c5c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802cee:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802cef:	8b 45 14             	mov    0x14(%ebp),%eax
  802cf2:	8b 00                	mov    (%eax),%eax
  802cf4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802cfb:	8b 45 10             	mov    0x10(%ebp),%eax
  802cfe:	01 d0                	add    %edx,%eax
  802d00:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802d06:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802d0b:	c9                   	leave  
  802d0c:	c3                   	ret    

00802d0d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802d0d:	55                   	push   %ebp
  802d0e:	89 e5                	mov    %esp,%ebp
  802d10:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802d13:	8b 45 08             	mov    0x8(%ebp),%eax
  802d16:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802d19:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802d20:	eb 4a                	jmp    802d6c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802d22:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d25:	8b 45 08             	mov    0x8(%ebp),%eax
  802d28:	01 c2                	add    %eax,%edx
  802d2a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d30:	01 c8                	add    %ecx,%eax
  802d32:	8a 00                	mov    (%eax),%al
  802d34:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802d36:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d39:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d3c:	01 d0                	add    %edx,%eax
  802d3e:	8a 00                	mov    (%eax),%al
  802d40:	3c 40                	cmp    $0x40,%al
  802d42:	7e 25                	jle    802d69 <str2lower+0x5c>
  802d44:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d4a:	01 d0                	add    %edx,%eax
  802d4c:	8a 00                	mov    (%eax),%al
  802d4e:	3c 5a                	cmp    $0x5a,%al
  802d50:	7f 17                	jg     802d69 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802d52:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802d55:	8b 45 08             	mov    0x8(%ebp),%eax
  802d58:	01 d0                	add    %edx,%eax
  802d5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802d5d:	8b 55 08             	mov    0x8(%ebp),%edx
  802d60:	01 ca                	add    %ecx,%edx
  802d62:	8a 12                	mov    (%edx),%dl
  802d64:	83 c2 20             	add    $0x20,%edx
  802d67:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802d69:	ff 45 fc             	incl   -0x4(%ebp)
  802d6c:	ff 75 0c             	pushl  0xc(%ebp)
  802d6f:	e8 01 f8 ff ff       	call   802575 <strlen>
  802d74:	83 c4 04             	add    $0x4,%esp
  802d77:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d7a:	7f a6                	jg     802d22 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802d7c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d7f:	c9                   	leave  
  802d80:	c3                   	ret    

00802d81 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802d81:	55                   	push   %ebp
  802d82:	89 e5                	mov    %esp,%ebp
  802d84:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802d87:	a1 08 60 80 00       	mov    0x806008,%eax
  802d8c:	85 c0                	test   %eax,%eax
  802d8e:	74 2d                	je     802dbd <uheap_init+0x3c>
	{
		buddy_init();
  802d90:	e8 e8 0c 00 00       	call   803a7d <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802d95:	e8 92 0b 00 00       	call   80392c <sys_get_uheap_strategy>
  802d9a:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802d9f:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802da6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802da9:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802db0:	00 00 80 
		__firstTimeFlag = 0;
  802db3:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  802dba:	00 00 00 
	}
}
  802dbd:	90                   	nop
  802dbe:	c9                   	leave  
  802dbf:	c3                   	ret    

00802dc0 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802dc0:	55                   	push   %ebp
  802dc1:	89 e5                	mov    %esp,%ebp
  802dc3:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  802dc6:	83 ec 0c             	sub    $0xc,%esp
  802dc9:	68 00 10 00 00       	push   $0x1000
  802dce:	e8 52 01 00 00       	call   802f25 <malloc>
  802dd3:	83 c4 10             	add    $0x10,%esp
  802dd6:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  802dd9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802ddd:	75 0a                	jne    802de9 <create_buddy_space+0x29>
			return NULL;
  802ddf:	b8 00 00 00 00       	mov    $0x0,%eax
  802de4:	e9 9f 00 00 00       	jmp    802e88 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  802de9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dec:	a1 20 63 94 00       	mov    0x946320,%eax
  802df1:	29 c2                	sub    %eax,%edx
  802df3:	89 d0                	mov    %edx,%eax
  802df5:	c1 e8 0c             	shr    $0xc,%eax
  802df8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  802dfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802dfe:	01 c0                	add    %eax,%eax
  802e00:	c7 04 85 40 63 94 00 	movl   $0x20000001,0x946340(,%eax,4)
  802e07:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802e0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0e:	05 00 08 00 00       	add    $0x800,%eax
  802e13:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  802e16:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e19:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  802e1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  802e23:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802e27:	75 14                	jne    802e3d <create_buddy_space+0x7d>
  802e29:	83 ec 04             	sub    $0x4,%esp
  802e2c:	68 08 55 80 00       	push   $0x805508
  802e31:	6a 2f                	push   $0x2f
  802e33:	68 2b 55 80 00       	push   $0x80552b
  802e38:	e8 91 ed ff ff       	call   801bce <_panic>
  802e3d:	8b 15 10 63 94 00    	mov    0x946310,%edx
  802e43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e46:	89 50 02             	mov    %edx,0x2(%eax)
  802e49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e4c:	8b 40 02             	mov    0x2(%eax),%eax
  802e4f:	85 c0                	test   %eax,%eax
  802e51:	74 0d                	je     802e60 <create_buddy_space+0xa0>
  802e53:	a1 10 63 94 00       	mov    0x946310,%eax
  802e58:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e5b:	89 50 06             	mov    %edx,0x6(%eax)
  802e5e:	eb 08                	jmp    802e68 <create_buddy_space+0xa8>
  802e60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e63:	a3 14 63 94 00       	mov    %eax,0x946314
  802e68:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6b:	a3 10 63 94 00       	mov    %eax,0x946310
  802e70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e73:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e7a:	a1 1c 63 94 00       	mov    0x94631c,%eax
  802e7f:	40                   	inc    %eax
  802e80:	a3 1c 63 94 00       	mov    %eax,0x94631c
		return p;
  802e85:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802e88:	c9                   	leave  
  802e89:	c3                   	ret    

00802e8a <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802e8a:	55                   	push   %ebp
  802e8b:	89 e5                	mov    %esp,%ebp
  802e8d:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  802e90:	8b 45 08             	mov    0x8(%ebp),%eax
  802e93:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  802e96:	a1 20 63 94 00       	mov    0x946320,%eax
  802e9b:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802e9e:	72 16                	jb     802eb6 <delete_buddy_space+0x2c>
  802ea0:	a1 54 62 94 00       	mov    0x946254,%eax
  802ea5:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802ea8:	73 0c                	jae    802eb6 <delete_buddy_space+0x2c>
  802eaa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ead:	25 ff 0f 00 00       	and    $0xfff,%eax
  802eb2:	85 c0                	test   %eax,%eax
  802eb4:	74 14                	je     802eca <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  802eb6:	ff 75 f4             	pushl  -0xc(%ebp)
  802eb9:	68 38 55 80 00       	push   $0x805538
  802ebe:	6a 3e                	push   $0x3e
  802ec0:	68 2b 55 80 00       	push   $0x80552b
  802ec5:	e8 04 ed ff ff       	call   801bce <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  802eca:	a1 20 63 94 00       	mov    0x946320,%eax
  802ecf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ed2:	29 c2                	sub    %eax,%edx
  802ed4:	89 d0                	mov    %edx,%eax
  802ed6:	c1 e8 0c             	shr    $0xc,%eax
  802ed9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  802edc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802edf:	01 c0                	add    %eax,%eax
  802ee1:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802ee8:	c1 e8 1c             	shr    $0x1c,%eax
  802eeb:	83 f8 02             	cmp    $0x2,%eax
  802eee:	74 14                	je     802f04 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  802ef0:	ff 75 f4             	pushl  -0xc(%ebp)
  802ef3:	68 64 55 80 00       	push   $0x805564
  802ef8:	6a 41                	push   $0x41
  802efa:	68 2b 55 80 00       	push   $0x80552b
  802eff:	e8 ca ec ff ff       	call   801bce <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  802f04:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f07:	01 c0                	add    %eax,%eax
  802f09:	c7 04 85 40 63 94 00 	movl   $0x10000001,0x946340(,%eax,4)
  802f10:	01 00 00 10 
		free(va);
  802f14:	83 ec 0c             	sub    $0xc,%esp
  802f17:	ff 75 08             	pushl  0x8(%ebp)
  802f1a:	e8 8e 02 00 00       	call   8031ad <free>
  802f1f:	83 c4 10             	add    $0x10,%esp
}
  802f22:	90                   	nop
  802f23:	c9                   	leave  
  802f24:	c3                   	ret    

00802f25 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802f25:	55                   	push   %ebp
  802f26:	89 e5                	mov    %esp,%ebp
  802f28:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802f2b:	e8 51 fe ff ff       	call   802d81 <uheap_init>
	if (size == 0) return NULL ;
  802f30:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f34:	75 0a                	jne    802f40 <malloc+0x1b>
  802f36:	b8 00 00 00 00       	mov    $0x0,%eax
  802f3b:	e9 6b 02 00 00       	jmp    8031ab <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  802f40:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802f47:	77 13                	ja     802f5c <malloc+0x37>
			return alloc_block(size);
  802f49:	83 ec 0c             	sub    $0xc,%esp
  802f4c:	ff 75 08             	pushl  0x8(%ebp)
  802f4f:	e8 e4 0b 00 00       	call   803b38 <alloc_block>
  802f54:	83 c4 10             	add    $0x10,%esp
  802f57:	e9 4f 02 00 00       	jmp    8031ab <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  802f5c:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802f63:	76 0a                	jbe    802f6f <malloc+0x4a>
			return NULL;
  802f65:	b8 00 00 00 00       	mov    $0x0,%eax
  802f6a:	e9 3c 02 00 00       	jmp    8031ab <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802f6f:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802f76:	8b 55 08             	mov    0x8(%ebp),%edx
  802f79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802f7c:	01 d0                	add    %edx,%eax
  802f7e:	48                   	dec    %eax
  802f7f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802f82:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802f85:	ba 00 00 00 00       	mov    $0x0,%edx
  802f8a:	f7 75 d4             	divl   -0x2c(%ebp)
  802f8d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802f90:	29 d0                	sub    %edx,%eax
  802f92:	c1 e8 0c             	shr    $0xc,%eax
  802f95:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802f98:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  802f9f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fa2:	01 c0                	add    %eax,%eax
  802fa4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  802fa7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802faa:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802fb1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802fb4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  802fbb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  802fc2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802fc9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  802fd0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802fd7:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  802fde:	eb 64                	jmp    803044 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802fe0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fe3:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802fe8:	01 c0                	add    %eax,%eax
  802fea:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802ff1:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802ff6:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  802ff9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ffc:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802fff:	75 0e                	jne    80300f <malloc+0xea>
			{
				exLink = cur;
  803001:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803004:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  803007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80300a:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  80300d:	eb 3b                	jmp    80304a <malloc+0x125>
			}
			if (len > wLen)
  80300f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803012:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803015:	76 12                	jbe    803029 <malloc+0x104>
			{
				wLen = len;
  803017:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80301a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  80301d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803020:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  803023:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803026:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  803029:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80302f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803032:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803037:	01 c0                	add    %eax,%eax
  803039:	40                   	inc    %eax
  80303a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803041:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  803044:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803048:	75 96                	jne    802fe0 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  80304a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80304e:	74 4f                	je     80309f <malloc+0x17a>
		{
			idx = exLink - 1;
  803050:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803053:	48                   	dec    %eax
  803054:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  803057:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80305b:	75 1c                	jne    803079 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  80305d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803060:	01 c0                	add    %eax,%eax
  803062:	40                   	inc    %eax
  803063:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  80306a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80306d:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803074:	e9 e2 00 00 00       	jmp    80315b <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  803079:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80307c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803081:	01 c0                	add    %eax,%eax
  803083:	8d 50 01             	lea    0x1(%eax),%edx
  803086:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803089:	01 c0                	add    %eax,%eax
  80308b:	40                   	inc    %eax
  80308c:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803093:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
  80309a:	e9 bc 00 00 00       	jmp    80315b <malloc+0x236>
		}
		else if (wLen > need)
  80309f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030a2:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8030a5:	76 77                	jbe    80311e <malloc+0x1f9>
		{
			idx = wLink - 1;
  8030a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030aa:	48                   	dec    %eax
  8030ab:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8030ae:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8030b1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030b4:	01 d0                	add    %edx,%eax
  8030b6:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8030b9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030bc:	01 c0                	add    %eax,%eax
  8030be:	89 c2                	mov    %eax,%edx
  8030c0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8030c3:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8030c6:	0d 00 00 00 30       	or     $0x30000000,%eax
  8030cb:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8030d2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030d5:	01 c0                	add    %eax,%eax
  8030d7:	8d 50 01             	lea    0x1(%eax),%edx
  8030da:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030dd:	01 c0                	add    %eax,%eax
  8030df:	40                   	inc    %eax
  8030e0:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8030e7:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			if (wPrv == 0)
  8030ee:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8030f2:	75 12                	jne    803106 <malloc+0x1e1>
				__uhm[head] = r + 1;
  8030f4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f7:	8d 50 01             	lea    0x1(%eax),%edx
  8030fa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8030fd:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803104:	eb 55                	jmp    80315b <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  803106:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803109:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80310e:	01 c0                	add    %eax,%eax
  803110:	40                   	inc    %eax
  803111:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803114:	42                   	inc    %edx
  803115:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  80311c:	eb 3d                	jmp    80315b <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80311e:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803124:	a1 20 63 94 00       	mov    0x946320,%eax
  803129:	29 c2                	sub    %eax,%edx
  80312b:	89 d0                	mov    %edx,%eax
  80312d:	c1 e8 0c             	shr    $0xc,%eax
  803130:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  803133:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803136:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803139:	01 d0                	add    %edx,%eax
  80313b:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80313e:	76 07                	jbe    803147 <malloc+0x222>
				return NULL;
  803140:	b8 00 00 00 00       	mov    $0x0,%eax
  803145:	eb 64                	jmp    8031ab <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  803147:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80314a:	c1 e0 0c             	shl    $0xc,%eax
  80314d:	89 c2                	mov    %eax,%edx
  80314f:	a1 54 62 94 00       	mov    0x946254,%eax
  803154:	01 d0                	add    %edx,%eax
  803156:	a3 54 62 94 00       	mov    %eax,0x946254
		}

		__uhm[2 * idx] = need | (1u << 28);
  80315b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80315e:	01 c0                	add    %eax,%eax
  803160:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803163:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  803169:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  803170:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803173:	01 c0                	add    %eax,%eax
  803175:	40                   	inc    %eax
  803176:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80317d:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  803181:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803184:	c1 e0 0c             	shl    $0xc,%eax
  803187:	89 c2                	mov    %eax,%edx
  803189:	a1 20 63 94 00       	mov    0x946320,%eax
  80318e:	01 d0                	add    %edx,%eax
  803190:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  803193:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803196:	c1 e0 0c             	shl    $0xc,%eax
  803199:	83 ec 08             	sub    $0x8,%esp
  80319c:	50                   	push   %eax
  80319d:	ff 75 b8             	pushl  -0x48(%ebp)
  8031a0:	e8 bc 08 00 00       	call   803a61 <sys_allocate_user_mem>
  8031a5:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8031a8:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8031ab:	c9                   	leave  
  8031ac:	c3                   	ret    

008031ad <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8031ad:	55                   	push   %ebp
  8031ae:	89 e5                	mov    %esp,%ebp
  8031b0:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8031b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8031b6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8031b9:	a1 20 63 94 00       	mov    0x946320,%eax
  8031be:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8031c1:	72 0a                	jb     8031cd <free+0x20>
  8031c3:	a1 54 62 94 00       	mov    0x946254,%eax
  8031c8:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8031cb:	72 17                	jb     8031e4 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8031cd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8031d0:	68 98 55 80 00       	push   $0x805598
  8031d5:	68 a8 00 00 00       	push   $0xa8
  8031da:	68 2b 55 80 00       	push   $0x80552b
  8031df:	e8 ea e9 ff ff       	call   801bce <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8031e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031e7:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8031ea:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031ed:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8031f2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8031f5:	a1 20 63 94 00       	mov    0x946320,%eax
  8031fa:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8031fd:	29 c2                	sub    %eax,%edx
  8031ff:	89 d0                	mov    %edx,%eax
  803201:	c1 e8 0c             	shr    $0xc,%eax
  803204:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  803207:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80320a:	01 c0                	add    %eax,%eax
  80320c:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803213:	c1 e8 1c             	shr    $0x1c,%eax
  803216:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  803219:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  80321d:	75 1b                	jne    80323a <free+0x8d>
  80321f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803222:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803225:	74 13                	je     80323a <free+0x8d>
		{
			free_block(virtual_address);
  803227:	83 ec 0c             	sub    $0xc,%esp
  80322a:	ff 75 08             	pushl  0x8(%ebp)
  80322d:	e8 d5 0b 00 00       	call   803e07 <free_block>
  803232:	83 c4 10             	add    $0x10,%esp
			return;
  803235:	e9 58 02 00 00       	jmp    803492 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80323a:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  80323e:	75 08                	jne    803248 <free+0x9b>
  803240:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803243:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803246:	74 17                	je     80325f <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  803248:	ff 75 d4             	pushl  -0x2c(%ebp)
  80324b:	68 98 55 80 00       	push   $0x805598
  803250:	68 b4 00 00 00       	push   $0xb4
  803255:	68 2b 55 80 00       	push   $0x80552b
  80325a:	e8 6f e9 ff ff       	call   801bce <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  80325f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803262:	01 c0                	add    %eax,%eax
  803264:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80326b:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803270:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  803273:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803276:	c1 e0 0c             	shl    $0xc,%eax
  803279:	83 ec 08             	sub    $0x8,%esp
  80327c:	50                   	push   %eax
  80327d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803280:	e8 c0 07 00 00       	call   803a45 <sys_free_user_mem>
  803285:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  803288:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  80328f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803292:	01 c0                	add    %eax,%eax
  803294:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  803297:	8b 15 54 62 94 00    	mov    0x946254,%edx
  80329d:	a1 20 63 94 00       	mov    0x946320,%eax
  8032a2:	29 c2                	sub    %eax,%edx
  8032a4:	89 d0                	mov    %edx,%eax
  8032a6:	c1 e8 0c             	shr    $0xc,%eax
  8032a9:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8032ac:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8032b3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8032ba:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8032bd:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032c4:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8032c7:	eb 21                	jmp    8032ea <free+0x13d>
		{
			pp = prv;
  8032c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032cc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8032cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8032d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032d8:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8032dd:	01 c0                	add    %eax,%eax
  8032df:	40                   	inc    %eax
  8032e0:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032e7:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8032ea:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8032ee:	74 09                	je     8032f9 <free+0x14c>
  8032f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032f3:	48                   	dec    %eax
  8032f4:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8032f7:	72 d0                	jb     8032c9 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8032f9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032fc:	01 c0                	add    %eax,%eax
  8032fe:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803305:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  803309:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80330c:	01 c0                	add    %eax,%eax
  80330e:	40                   	inc    %eax
  80330f:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803316:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  80331a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80331d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803320:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803323:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803326:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803329:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80332c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80332f:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  803332:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803336:	74 6b                	je     8033a3 <free+0x1f6>
  803338:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80333b:	8d 48 ff             	lea    -0x1(%eax),%ecx
  80333e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803341:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803344:	01 d0                	add    %edx,%eax
  803346:	39 c1                	cmp    %eax,%ecx
  803348:	75 59                	jne    8033a3 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80334a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80334d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803352:	01 c0                	add    %eax,%eax
  803354:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80335b:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803360:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  803363:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803366:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80336b:	01 c0                	add    %eax,%eax
  80336d:	40                   	inc    %eax
  80336e:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803375:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  803378:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80337b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803380:	01 c0                	add    %eax,%eax
  803382:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803389:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  80338d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803390:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803395:	01 c0                	add    %eax,%eax
  803397:	40                   	inc    %eax
  803398:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80339f:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8033a3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8033a7:	74 44                	je     8033ed <free+0x240>
  8033a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033ac:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8033b1:	01 c0                	add    %eax,%eax
  8033b3:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8033ba:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8033bf:	89 c2                	mov    %eax,%edx
  8033c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033c4:	01 d0                	add    %edx,%eax
  8033c6:	48                   	dec    %eax
  8033c7:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8033ca:	75 21                	jne    8033ed <free+0x240>
		{
			start = prv - 1;
  8033cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033cf:	48                   	dec    %eax
  8033d0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8033d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d6:	01 c0                	add    %eax,%eax
  8033d8:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8033df:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8033e4:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8033e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ea:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8033ed:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8033f0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033f3:	01 d0                	add    %edx,%eax
  8033f5:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8033f8:	75 3e                	jne    803438 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8033fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033fd:	01 c0                	add    %eax,%eax
  8033ff:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803406:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  80340a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80340d:	01 c0                	add    %eax,%eax
  80340f:	40                   	inc    %eax
  803410:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803417:	00 00 00 00 
			link = 0;
  80341b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  803422:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803425:	c1 e0 0c             	shl    $0xc,%eax
  803428:	89 c2                	mov    %eax,%edx
  80342a:	a1 20 63 94 00       	mov    0x946320,%eax
  80342f:	01 d0                	add    %edx,%eax
  803431:	a3 54 62 94 00       	mov    %eax,0x946254
  803436:	eb 2e                	jmp    803466 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  803438:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80343b:	01 c0                	add    %eax,%eax
  80343d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803440:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  803446:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  80344d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803450:	01 c0                	add    %eax,%eax
  803452:	8d 50 01             	lea    0x1(%eax),%edx
  803455:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803458:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			link = start + 1;
  80345f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803462:	40                   	inc    %eax
  803463:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  803466:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80346a:	75 0f                	jne    80347b <free+0x2ce>
			__uhm[head] = link;
  80346c:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80346f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803472:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803479:	eb 17                	jmp    803492 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  80347b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80347e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803483:	01 c0                	add    %eax,%eax
  803485:	8d 50 01             	lea    0x1(%eax),%edx
  803488:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80348b:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
}
  803492:	c9                   	leave  
  803493:	c3                   	ret    

00803494 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803494:	55                   	push   %ebp
  803495:	89 e5                	mov    %esp,%ebp
  803497:	83 ec 18             	sub    $0x18,%esp
  80349a:	8b 45 10             	mov    0x10(%ebp),%eax
  80349d:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8034a0:	e8 dc f8 ff ff       	call   802d81 <uheap_init>
	if (size == 0) return NULL ;
  8034a5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8034a9:	75 07                	jne    8034b2 <smalloc+0x1e>
  8034ab:	b8 00 00 00 00       	mov    $0x0,%eax
  8034b0:	eb 17                	jmp    8034c9 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8034b2:	83 ec 04             	sub    $0x4,%esp
  8034b5:	68 bc 55 80 00       	push   $0x8055bc
  8034ba:	68 fa 00 00 00       	push   $0xfa
  8034bf:	68 2b 55 80 00       	push   $0x80552b
  8034c4:	e8 05 e7 ff ff       	call   801bce <_panic>
}
  8034c9:	c9                   	leave  
  8034ca:	c3                   	ret    

008034cb <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8034cb:	55                   	push   %ebp
  8034cc:	89 e5                	mov    %esp,%ebp
  8034ce:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8034d1:	e8 ab f8 ff ff       	call   802d81 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8034d6:	83 ec 04             	sub    $0x4,%esp
  8034d9:	68 e4 55 80 00       	push   $0x8055e4
  8034de:	68 0a 01 00 00       	push   $0x10a
  8034e3:	68 2b 55 80 00       	push   $0x80552b
  8034e8:	e8 e1 e6 ff ff       	call   801bce <_panic>

008034ed <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8034ed:	55                   	push   %ebp
  8034ee:	89 e5                	mov    %esp,%ebp
  8034f0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8034f3:	83 ec 04             	sub    $0x4,%esp
  8034f6:	68 08 56 80 00       	push   $0x805608
  8034fb:	68 19 01 00 00       	push   $0x119
  803500:	68 2b 55 80 00       	push   $0x80552b
  803505:	e8 c4 e6 ff ff       	call   801bce <_panic>

0080350a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80350a:	55                   	push   %ebp
  80350b:	89 e5                	mov    %esp,%ebp
  80350d:	57                   	push   %edi
  80350e:	56                   	push   %esi
  80350f:	53                   	push   %ebx
  803510:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803513:	8b 45 08             	mov    0x8(%ebp),%eax
  803516:	8b 55 0c             	mov    0xc(%ebp),%edx
  803519:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80351c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80351f:	8b 7d 18             	mov    0x18(%ebp),%edi
  803522:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803525:	cd 30                	int    $0x30
  803527:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80352a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80352d:	83 c4 10             	add    $0x10,%esp
  803530:	5b                   	pop    %ebx
  803531:	5e                   	pop    %esi
  803532:	5f                   	pop    %edi
  803533:	5d                   	pop    %ebp
  803534:	c3                   	ret    

00803535 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803535:	55                   	push   %ebp
  803536:	89 e5                	mov    %esp,%ebp
  803538:	83 ec 04             	sub    $0x4,%esp
  80353b:	8b 45 10             	mov    0x10(%ebp),%eax
  80353e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803541:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803544:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803548:	8b 45 08             	mov    0x8(%ebp),%eax
  80354b:	6a 00                	push   $0x0
  80354d:	51                   	push   %ecx
  80354e:	52                   	push   %edx
  80354f:	ff 75 0c             	pushl  0xc(%ebp)
  803552:	50                   	push   %eax
  803553:	6a 00                	push   $0x0
  803555:	e8 b0 ff ff ff       	call   80350a <syscall>
  80355a:	83 c4 18             	add    $0x18,%esp
}
  80355d:	90                   	nop
  80355e:	c9                   	leave  
  80355f:	c3                   	ret    

00803560 <sys_cgetc>:

int
sys_cgetc(void)
{
  803560:	55                   	push   %ebp
  803561:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803563:	6a 00                	push   $0x0
  803565:	6a 00                	push   $0x0
  803567:	6a 00                	push   $0x0
  803569:	6a 00                	push   $0x0
  80356b:	6a 00                	push   $0x0
  80356d:	6a 02                	push   $0x2
  80356f:	e8 96 ff ff ff       	call   80350a <syscall>
  803574:	83 c4 18             	add    $0x18,%esp
}
  803577:	c9                   	leave  
  803578:	c3                   	ret    

00803579 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803579:	55                   	push   %ebp
  80357a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80357c:	6a 00                	push   $0x0
  80357e:	6a 00                	push   $0x0
  803580:	6a 00                	push   $0x0
  803582:	6a 00                	push   $0x0
  803584:	6a 00                	push   $0x0
  803586:	6a 03                	push   $0x3
  803588:	e8 7d ff ff ff       	call   80350a <syscall>
  80358d:	83 c4 18             	add    $0x18,%esp
}
  803590:	90                   	nop
  803591:	c9                   	leave  
  803592:	c3                   	ret    

00803593 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803593:	55                   	push   %ebp
  803594:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803596:	6a 00                	push   $0x0
  803598:	6a 00                	push   $0x0
  80359a:	6a 00                	push   $0x0
  80359c:	6a 00                	push   $0x0
  80359e:	6a 00                	push   $0x0
  8035a0:	6a 04                	push   $0x4
  8035a2:	e8 63 ff ff ff       	call   80350a <syscall>
  8035a7:	83 c4 18             	add    $0x18,%esp
}
  8035aa:	90                   	nop
  8035ab:	c9                   	leave  
  8035ac:	c3                   	ret    

008035ad <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8035ad:	55                   	push   %ebp
  8035ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8035b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8035b6:	6a 00                	push   $0x0
  8035b8:	6a 00                	push   $0x0
  8035ba:	6a 00                	push   $0x0
  8035bc:	52                   	push   %edx
  8035bd:	50                   	push   %eax
  8035be:	6a 08                	push   $0x8
  8035c0:	e8 45 ff ff ff       	call   80350a <syscall>
  8035c5:	83 c4 18             	add    $0x18,%esp
}
  8035c8:	c9                   	leave  
  8035c9:	c3                   	ret    

008035ca <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8035ca:	55                   	push   %ebp
  8035cb:	89 e5                	mov    %esp,%ebp
  8035cd:	56                   	push   %esi
  8035ce:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8035cf:	8b 75 18             	mov    0x18(%ebp),%esi
  8035d2:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8035d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8035d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035db:	8b 45 08             	mov    0x8(%ebp),%eax
  8035de:	56                   	push   %esi
  8035df:	53                   	push   %ebx
  8035e0:	51                   	push   %ecx
  8035e1:	52                   	push   %edx
  8035e2:	50                   	push   %eax
  8035e3:	6a 09                	push   $0x9
  8035e5:	e8 20 ff ff ff       	call   80350a <syscall>
  8035ea:	83 c4 18             	add    $0x18,%esp
}
  8035ed:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8035f0:	5b                   	pop    %ebx
  8035f1:	5e                   	pop    %esi
  8035f2:	5d                   	pop    %ebp
  8035f3:	c3                   	ret    

008035f4 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8035f4:	55                   	push   %ebp
  8035f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8035f7:	6a 00                	push   $0x0
  8035f9:	6a 00                	push   $0x0
  8035fb:	6a 00                	push   $0x0
  8035fd:	6a 00                	push   $0x0
  8035ff:	ff 75 08             	pushl  0x8(%ebp)
  803602:	6a 0a                	push   $0xa
  803604:	e8 01 ff ff ff       	call   80350a <syscall>
  803609:	83 c4 18             	add    $0x18,%esp
}
  80360c:	c9                   	leave  
  80360d:	c3                   	ret    

0080360e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80360e:	55                   	push   %ebp
  80360f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803611:	6a 00                	push   $0x0
  803613:	6a 00                	push   $0x0
  803615:	6a 00                	push   $0x0
  803617:	ff 75 0c             	pushl  0xc(%ebp)
  80361a:	ff 75 08             	pushl  0x8(%ebp)
  80361d:	6a 0b                	push   $0xb
  80361f:	e8 e6 fe ff ff       	call   80350a <syscall>
  803624:	83 c4 18             	add    $0x18,%esp
}
  803627:	c9                   	leave  
  803628:	c3                   	ret    

00803629 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803629:	55                   	push   %ebp
  80362a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80362c:	6a 00                	push   $0x0
  80362e:	6a 00                	push   $0x0
  803630:	6a 00                	push   $0x0
  803632:	6a 00                	push   $0x0
  803634:	6a 00                	push   $0x0
  803636:	6a 0c                	push   $0xc
  803638:	e8 cd fe ff ff       	call   80350a <syscall>
  80363d:	83 c4 18             	add    $0x18,%esp
}
  803640:	c9                   	leave  
  803641:	c3                   	ret    

00803642 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803642:	55                   	push   %ebp
  803643:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803645:	6a 00                	push   $0x0
  803647:	6a 00                	push   $0x0
  803649:	6a 00                	push   $0x0
  80364b:	6a 00                	push   $0x0
  80364d:	6a 00                	push   $0x0
  80364f:	6a 0d                	push   $0xd
  803651:	e8 b4 fe ff ff       	call   80350a <syscall>
  803656:	83 c4 18             	add    $0x18,%esp
}
  803659:	c9                   	leave  
  80365a:	c3                   	ret    

0080365b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80365b:	55                   	push   %ebp
  80365c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80365e:	6a 00                	push   $0x0
  803660:	6a 00                	push   $0x0
  803662:	6a 00                	push   $0x0
  803664:	6a 00                	push   $0x0
  803666:	6a 00                	push   $0x0
  803668:	6a 0e                	push   $0xe
  80366a:	e8 9b fe ff ff       	call   80350a <syscall>
  80366f:	83 c4 18             	add    $0x18,%esp
}
  803672:	c9                   	leave  
  803673:	c3                   	ret    

00803674 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803674:	55                   	push   %ebp
  803675:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803677:	6a 00                	push   $0x0
  803679:	6a 00                	push   $0x0
  80367b:	6a 00                	push   $0x0
  80367d:	6a 00                	push   $0x0
  80367f:	6a 00                	push   $0x0
  803681:	6a 0f                	push   $0xf
  803683:	e8 82 fe ff ff       	call   80350a <syscall>
  803688:	83 c4 18             	add    $0x18,%esp
}
  80368b:	c9                   	leave  
  80368c:	c3                   	ret    

0080368d <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80368d:	55                   	push   %ebp
  80368e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803690:	6a 00                	push   $0x0
  803692:	6a 00                	push   $0x0
  803694:	6a 00                	push   $0x0
  803696:	6a 00                	push   $0x0
  803698:	ff 75 08             	pushl  0x8(%ebp)
  80369b:	6a 10                	push   $0x10
  80369d:	e8 68 fe ff ff       	call   80350a <syscall>
  8036a2:	83 c4 18             	add    $0x18,%esp
}
  8036a5:	c9                   	leave  
  8036a6:	c3                   	ret    

008036a7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8036a7:	55                   	push   %ebp
  8036a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8036aa:	6a 00                	push   $0x0
  8036ac:	6a 00                	push   $0x0
  8036ae:	6a 00                	push   $0x0
  8036b0:	6a 00                	push   $0x0
  8036b2:	6a 00                	push   $0x0
  8036b4:	6a 11                	push   $0x11
  8036b6:	e8 4f fe ff ff       	call   80350a <syscall>
  8036bb:	83 c4 18             	add    $0x18,%esp
}
  8036be:	90                   	nop
  8036bf:	c9                   	leave  
  8036c0:	c3                   	ret    

008036c1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8036c1:	55                   	push   %ebp
  8036c2:	89 e5                	mov    %esp,%ebp
  8036c4:	83 ec 04             	sub    $0x4,%esp
  8036c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8036ca:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8036cd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8036d1:	6a 00                	push   $0x0
  8036d3:	6a 00                	push   $0x0
  8036d5:	6a 00                	push   $0x0
  8036d7:	6a 00                	push   $0x0
  8036d9:	50                   	push   %eax
  8036da:	6a 01                	push   $0x1
  8036dc:	e8 29 fe ff ff       	call   80350a <syscall>
  8036e1:	83 c4 18             	add    $0x18,%esp
}
  8036e4:	90                   	nop
  8036e5:	c9                   	leave  
  8036e6:	c3                   	ret    

008036e7 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8036e7:	55                   	push   %ebp
  8036e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8036ea:	6a 00                	push   $0x0
  8036ec:	6a 00                	push   $0x0
  8036ee:	6a 00                	push   $0x0
  8036f0:	6a 00                	push   $0x0
  8036f2:	6a 00                	push   $0x0
  8036f4:	6a 14                	push   $0x14
  8036f6:	e8 0f fe ff ff       	call   80350a <syscall>
  8036fb:	83 c4 18             	add    $0x18,%esp
}
  8036fe:	90                   	nop
  8036ff:	c9                   	leave  
  803700:	c3                   	ret    

00803701 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803701:	55                   	push   %ebp
  803702:	89 e5                	mov    %esp,%ebp
  803704:	83 ec 04             	sub    $0x4,%esp
  803707:	8b 45 10             	mov    0x10(%ebp),%eax
  80370a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80370d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803710:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803714:	8b 45 08             	mov    0x8(%ebp),%eax
  803717:	6a 00                	push   $0x0
  803719:	51                   	push   %ecx
  80371a:	52                   	push   %edx
  80371b:	ff 75 0c             	pushl  0xc(%ebp)
  80371e:	50                   	push   %eax
  80371f:	6a 15                	push   $0x15
  803721:	e8 e4 fd ff ff       	call   80350a <syscall>
  803726:	83 c4 18             	add    $0x18,%esp
}
  803729:	c9                   	leave  
  80372a:	c3                   	ret    

0080372b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80372b:	55                   	push   %ebp
  80372c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80372e:	8b 55 10             	mov    0x10(%ebp),%edx
  803731:	8b 45 0c             	mov    0xc(%ebp),%eax
  803734:	6a 00                	push   $0x0
  803736:	6a 00                	push   $0x0
  803738:	52                   	push   %edx
  803739:	50                   	push   %eax
  80373a:	ff 75 08             	pushl  0x8(%ebp)
  80373d:	6a 16                	push   $0x16
  80373f:	e8 c6 fd ff ff       	call   80350a <syscall>
  803744:	83 c4 18             	add    $0x18,%esp
}
  803747:	c9                   	leave  
  803748:	c3                   	ret    

00803749 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803749:	55                   	push   %ebp
  80374a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80374c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80374f:	8b 45 08             	mov    0x8(%ebp),%eax
  803752:	6a 00                	push   $0x0
  803754:	6a 00                	push   $0x0
  803756:	6a 00                	push   $0x0
  803758:	52                   	push   %edx
  803759:	50                   	push   %eax
  80375a:	6a 17                	push   $0x17
  80375c:	e8 a9 fd ff ff       	call   80350a <syscall>
  803761:	83 c4 18             	add    $0x18,%esp
}
  803764:	c9                   	leave  
  803765:	c3                   	ret    

00803766 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803766:	55                   	push   %ebp
  803767:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803769:	8b 55 0c             	mov    0xc(%ebp),%edx
  80376c:	8b 45 08             	mov    0x8(%ebp),%eax
  80376f:	6a 00                	push   $0x0
  803771:	6a 00                	push   $0x0
  803773:	6a 00                	push   $0x0
  803775:	52                   	push   %edx
  803776:	50                   	push   %eax
  803777:	6a 18                	push   $0x18
  803779:	e8 8c fd ff ff       	call   80350a <syscall>
  80377e:	83 c4 18             	add    $0x18,%esp
}
  803781:	c9                   	leave  
  803782:	c3                   	ret    

00803783 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803783:	55                   	push   %ebp
  803784:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803786:	8b 45 08             	mov    0x8(%ebp),%eax
  803789:	6a 00                	push   $0x0
  80378b:	ff 75 14             	pushl  0x14(%ebp)
  80378e:	ff 75 10             	pushl  0x10(%ebp)
  803791:	ff 75 0c             	pushl  0xc(%ebp)
  803794:	50                   	push   %eax
  803795:	6a 19                	push   $0x19
  803797:	e8 6e fd ff ff       	call   80350a <syscall>
  80379c:	83 c4 18             	add    $0x18,%esp
}
  80379f:	c9                   	leave  
  8037a0:	c3                   	ret    

008037a1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8037a1:	55                   	push   %ebp
  8037a2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8037a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8037a7:	6a 00                	push   $0x0
  8037a9:	6a 00                	push   $0x0
  8037ab:	6a 00                	push   $0x0
  8037ad:	6a 00                	push   $0x0
  8037af:	50                   	push   %eax
  8037b0:	6a 1a                	push   $0x1a
  8037b2:	e8 53 fd ff ff       	call   80350a <syscall>
  8037b7:	83 c4 18             	add    $0x18,%esp
}
  8037ba:	90                   	nop
  8037bb:	c9                   	leave  
  8037bc:	c3                   	ret    

008037bd <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8037bd:	55                   	push   %ebp
  8037be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8037c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8037c3:	6a 00                	push   $0x0
  8037c5:	6a 00                	push   $0x0
  8037c7:	6a 00                	push   $0x0
  8037c9:	6a 00                	push   $0x0
  8037cb:	50                   	push   %eax
  8037cc:	6a 1b                	push   $0x1b
  8037ce:	e8 37 fd ff ff       	call   80350a <syscall>
  8037d3:	83 c4 18             	add    $0x18,%esp
}
  8037d6:	c9                   	leave  
  8037d7:	c3                   	ret    

008037d8 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8037d8:	55                   	push   %ebp
  8037d9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8037db:	6a 00                	push   $0x0
  8037dd:	6a 00                	push   $0x0
  8037df:	6a 00                	push   $0x0
  8037e1:	6a 00                	push   $0x0
  8037e3:	6a 00                	push   $0x0
  8037e5:	6a 05                	push   $0x5
  8037e7:	e8 1e fd ff ff       	call   80350a <syscall>
  8037ec:	83 c4 18             	add    $0x18,%esp
}
  8037ef:	c9                   	leave  
  8037f0:	c3                   	ret    

008037f1 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8037f1:	55                   	push   %ebp
  8037f2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8037f4:	6a 00                	push   $0x0
  8037f6:	6a 00                	push   $0x0
  8037f8:	6a 00                	push   $0x0
  8037fa:	6a 00                	push   $0x0
  8037fc:	6a 00                	push   $0x0
  8037fe:	6a 06                	push   $0x6
  803800:	e8 05 fd ff ff       	call   80350a <syscall>
  803805:	83 c4 18             	add    $0x18,%esp
}
  803808:	c9                   	leave  
  803809:	c3                   	ret    

0080380a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80380a:	55                   	push   %ebp
  80380b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80380d:	6a 00                	push   $0x0
  80380f:	6a 00                	push   $0x0
  803811:	6a 00                	push   $0x0
  803813:	6a 00                	push   $0x0
  803815:	6a 00                	push   $0x0
  803817:	6a 07                	push   $0x7
  803819:	e8 ec fc ff ff       	call   80350a <syscall>
  80381e:	83 c4 18             	add    $0x18,%esp
}
  803821:	c9                   	leave  
  803822:	c3                   	ret    

00803823 <sys_exit_env>:


void sys_exit_env(void)
{
  803823:	55                   	push   %ebp
  803824:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803826:	6a 00                	push   $0x0
  803828:	6a 00                	push   $0x0
  80382a:	6a 00                	push   $0x0
  80382c:	6a 00                	push   $0x0
  80382e:	6a 00                	push   $0x0
  803830:	6a 1c                	push   $0x1c
  803832:	e8 d3 fc ff ff       	call   80350a <syscall>
  803837:	83 c4 18             	add    $0x18,%esp
}
  80383a:	90                   	nop
  80383b:	c9                   	leave  
  80383c:	c3                   	ret    

0080383d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80383d:	55                   	push   %ebp
  80383e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803840:	6a 00                	push   $0x0
  803842:	6a 00                	push   $0x0
  803844:	ff 75 10             	pushl  0x10(%ebp)
  803847:	ff 75 0c             	pushl  0xc(%ebp)
  80384a:	ff 75 08             	pushl  0x8(%ebp)
  80384d:	6a 13                	push   $0x13
  80384f:	e8 b6 fc ff ff       	call   80350a <syscall>
  803854:	83 c4 18             	add    $0x18,%esp
	return ;
  803857:	90                   	nop
}
  803858:	c9                   	leave  
  803859:	c3                   	ret    

0080385a <sys_rcr2>:
uint32 sys_rcr2()
{
  80385a:	55                   	push   %ebp
  80385b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80385d:	6a 00                	push   $0x0
  80385f:	6a 00                	push   $0x0
  803861:	6a 00                	push   $0x0
  803863:	6a 00                	push   $0x0
  803865:	6a 00                	push   $0x0
  803867:	6a 1e                	push   $0x1e
  803869:	e8 9c fc ff ff       	call   80350a <syscall>
  80386e:	83 c4 18             	add    $0x18,%esp
}
  803871:	c9                   	leave  
  803872:	c3                   	ret    

00803873 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803873:	55                   	push   %ebp
  803874:	89 e5                	mov    %esp,%ebp
  803876:	83 ec 04             	sub    $0x4,%esp
  803879:	8b 45 08             	mov    0x8(%ebp),%eax
  80387c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80387f:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803883:	6a 00                	push   $0x0
  803885:	6a 00                	push   $0x0
  803887:	6a 00                	push   $0x0
  803889:	6a 00                	push   $0x0
  80388b:	50                   	push   %eax
  80388c:	6a 1f                	push   $0x1f
  80388e:	e8 77 fc ff ff       	call   80350a <syscall>
  803893:	83 c4 18             	add    $0x18,%esp
	return ;
  803896:	90                   	nop
}
  803897:	c9                   	leave  
  803898:	c3                   	ret    

00803899 <rsttst>:
void rsttst()
{
  803899:	55                   	push   %ebp
  80389a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80389c:	6a 00                	push   $0x0
  80389e:	6a 00                	push   $0x0
  8038a0:	6a 00                	push   $0x0
  8038a2:	6a 00                	push   $0x0
  8038a4:	6a 00                	push   $0x0
  8038a6:	6a 21                	push   $0x21
  8038a8:	e8 5d fc ff ff       	call   80350a <syscall>
  8038ad:	83 c4 18             	add    $0x18,%esp
	return ;
  8038b0:	90                   	nop
}
  8038b1:	c9                   	leave  
  8038b2:	c3                   	ret    

008038b3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8038b3:	55                   	push   %ebp
  8038b4:	89 e5                	mov    %esp,%ebp
  8038b6:	83 ec 04             	sub    $0x4,%esp
  8038b9:	8b 45 14             	mov    0x14(%ebp),%eax
  8038bc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8038bf:	8b 55 18             	mov    0x18(%ebp),%edx
  8038c2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8038c6:	52                   	push   %edx
  8038c7:	50                   	push   %eax
  8038c8:	ff 75 10             	pushl  0x10(%ebp)
  8038cb:	ff 75 0c             	pushl  0xc(%ebp)
  8038ce:	ff 75 08             	pushl  0x8(%ebp)
  8038d1:	6a 20                	push   $0x20
  8038d3:	e8 32 fc ff ff       	call   80350a <syscall>
  8038d8:	83 c4 18             	add    $0x18,%esp
	return ;
  8038db:	90                   	nop
}
  8038dc:	c9                   	leave  
  8038dd:	c3                   	ret    

008038de <chktst>:
void chktst(uint32 n)
{
  8038de:	55                   	push   %ebp
  8038df:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8038e1:	6a 00                	push   $0x0
  8038e3:	6a 00                	push   $0x0
  8038e5:	6a 00                	push   $0x0
  8038e7:	6a 00                	push   $0x0
  8038e9:	ff 75 08             	pushl  0x8(%ebp)
  8038ec:	6a 22                	push   $0x22
  8038ee:	e8 17 fc ff ff       	call   80350a <syscall>
  8038f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8038f6:	90                   	nop
}
  8038f7:	c9                   	leave  
  8038f8:	c3                   	ret    

008038f9 <inctst>:

void inctst()
{
  8038f9:	55                   	push   %ebp
  8038fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8038fc:	6a 00                	push   $0x0
  8038fe:	6a 00                	push   $0x0
  803900:	6a 00                	push   $0x0
  803902:	6a 00                	push   $0x0
  803904:	6a 00                	push   $0x0
  803906:	6a 23                	push   $0x23
  803908:	e8 fd fb ff ff       	call   80350a <syscall>
  80390d:	83 c4 18             	add    $0x18,%esp
	return ;
  803910:	90                   	nop
}
  803911:	c9                   	leave  
  803912:	c3                   	ret    

00803913 <gettst>:
uint32 gettst()
{
  803913:	55                   	push   %ebp
  803914:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803916:	6a 00                	push   $0x0
  803918:	6a 00                	push   $0x0
  80391a:	6a 00                	push   $0x0
  80391c:	6a 00                	push   $0x0
  80391e:	6a 00                	push   $0x0
  803920:	6a 24                	push   $0x24
  803922:	e8 e3 fb ff ff       	call   80350a <syscall>
  803927:	83 c4 18             	add    $0x18,%esp
}
  80392a:	c9                   	leave  
  80392b:	c3                   	ret    

0080392c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80392c:	55                   	push   %ebp
  80392d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80392f:	6a 00                	push   $0x0
  803931:	6a 00                	push   $0x0
  803933:	6a 00                	push   $0x0
  803935:	6a 00                	push   $0x0
  803937:	6a 00                	push   $0x0
  803939:	6a 25                	push   $0x25
  80393b:	e8 ca fb ff ff       	call   80350a <syscall>
  803940:	83 c4 18             	add    $0x18,%esp
  803943:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803948:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  80394d:	c9                   	leave  
  80394e:	c3                   	ret    

0080394f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80394f:	55                   	push   %ebp
  803950:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803952:	8b 45 08             	mov    0x8(%ebp),%eax
  803955:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80395a:	6a 00                	push   $0x0
  80395c:	6a 00                	push   $0x0
  80395e:	6a 00                	push   $0x0
  803960:	6a 00                	push   $0x0
  803962:	ff 75 08             	pushl  0x8(%ebp)
  803965:	6a 26                	push   $0x26
  803967:	e8 9e fb ff ff       	call   80350a <syscall>
  80396c:	83 c4 18             	add    $0x18,%esp
	return ;
  80396f:	90                   	nop
}
  803970:	c9                   	leave  
  803971:	c3                   	ret    

00803972 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803972:	55                   	push   %ebp
  803973:	89 e5                	mov    %esp,%ebp
  803975:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803976:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803979:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80397c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80397f:	8b 45 08             	mov    0x8(%ebp),%eax
  803982:	6a 00                	push   $0x0
  803984:	53                   	push   %ebx
  803985:	51                   	push   %ecx
  803986:	52                   	push   %edx
  803987:	50                   	push   %eax
  803988:	6a 27                	push   $0x27
  80398a:	e8 7b fb ff ff       	call   80350a <syscall>
  80398f:	83 c4 18             	add    $0x18,%esp
}
  803992:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803995:	c9                   	leave  
  803996:	c3                   	ret    

00803997 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803997:	55                   	push   %ebp
  803998:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80399a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80399d:	8b 45 08             	mov    0x8(%ebp),%eax
  8039a0:	6a 00                	push   $0x0
  8039a2:	6a 00                	push   $0x0
  8039a4:	6a 00                	push   $0x0
  8039a6:	52                   	push   %edx
  8039a7:	50                   	push   %eax
  8039a8:	6a 28                	push   $0x28
  8039aa:	e8 5b fb ff ff       	call   80350a <syscall>
  8039af:	83 c4 18             	add    $0x18,%esp
}
  8039b2:	c9                   	leave  
  8039b3:	c3                   	ret    

008039b4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8039b4:	55                   	push   %ebp
  8039b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8039b7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8039ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8039c0:	6a 00                	push   $0x0
  8039c2:	51                   	push   %ecx
  8039c3:	ff 75 10             	pushl  0x10(%ebp)
  8039c6:	52                   	push   %edx
  8039c7:	50                   	push   %eax
  8039c8:	6a 29                	push   $0x29
  8039ca:	e8 3b fb ff ff       	call   80350a <syscall>
  8039cf:	83 c4 18             	add    $0x18,%esp
}
  8039d2:	c9                   	leave  
  8039d3:	c3                   	ret    

008039d4 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8039d4:	55                   	push   %ebp
  8039d5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8039d7:	6a 00                	push   $0x0
  8039d9:	6a 00                	push   $0x0
  8039db:	ff 75 10             	pushl  0x10(%ebp)
  8039de:	ff 75 0c             	pushl  0xc(%ebp)
  8039e1:	ff 75 08             	pushl  0x8(%ebp)
  8039e4:	6a 12                	push   $0x12
  8039e6:	e8 1f fb ff ff       	call   80350a <syscall>
  8039eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8039ee:	90                   	nop
}
  8039ef:	c9                   	leave  
  8039f0:	c3                   	ret    

008039f1 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8039f1:	55                   	push   %ebp
  8039f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8039f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8039fa:	6a 00                	push   $0x0
  8039fc:	6a 00                	push   $0x0
  8039fe:	6a 00                	push   $0x0
  803a00:	52                   	push   %edx
  803a01:	50                   	push   %eax
  803a02:	6a 2a                	push   $0x2a
  803a04:	e8 01 fb ff ff       	call   80350a <syscall>
  803a09:	83 c4 18             	add    $0x18,%esp
	return;
  803a0c:	90                   	nop
}
  803a0d:	c9                   	leave  
  803a0e:	c3                   	ret    

00803a0f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803a0f:	55                   	push   %ebp
  803a10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803a12:	6a 00                	push   $0x0
  803a14:	6a 00                	push   $0x0
  803a16:	6a 00                	push   $0x0
  803a18:	6a 00                	push   $0x0
  803a1a:	6a 00                	push   $0x0
  803a1c:	6a 2b                	push   $0x2b
  803a1e:	e8 e7 fa ff ff       	call   80350a <syscall>
  803a23:	83 c4 18             	add    $0x18,%esp
}
  803a26:	c9                   	leave  
  803a27:	c3                   	ret    

00803a28 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803a28:	55                   	push   %ebp
  803a29:	89 e5                	mov    %esp,%ebp
  803a2b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803a2e:	83 ec 04             	sub    $0x4,%esp
  803a31:	68 2c 56 80 00       	push   $0x80562c
  803a36:	68 0a 01 00 00       	push   $0x10a
  803a3b:	68 3c 56 80 00       	push   $0x80563c
  803a40:	e8 89 e1 ff ff       	call   801bce <_panic>

00803a45 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803a45:	55                   	push   %ebp
  803a46:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	ff 75 0c             	pushl  0xc(%ebp)
  803a51:	ff 75 08             	pushl  0x8(%ebp)
  803a54:	6a 33                	push   $0x33
  803a56:	e8 af fa ff ff       	call   80350a <syscall>
  803a5b:	83 c4 18             	add    $0x18,%esp
	return;
  803a5e:	90                   	nop
}
  803a5f:	c9                   	leave  
  803a60:	c3                   	ret    

00803a61 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803a61:	55                   	push   %ebp
  803a62:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803a64:	6a 00                	push   $0x0
  803a66:	6a 00                	push   $0x0
  803a68:	6a 00                	push   $0x0
  803a6a:	ff 75 0c             	pushl  0xc(%ebp)
  803a6d:	ff 75 08             	pushl  0x8(%ebp)
  803a70:	6a 34                	push   $0x34
  803a72:	e8 93 fa ff ff       	call   80350a <syscall>
  803a77:	83 c4 18             	add    $0x18,%esp
	return ;
  803a7a:	90                   	nop
}
  803a7b:	c9                   	leave  
  803a7c:	c3                   	ret    

00803a7d <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803a7d:	55                   	push   %ebp
  803a7e:	89 e5                	mov    %esp,%ebp
  803a80:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803a83:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803a8a:	eb 36                	jmp    803ac2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803a8c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a8f:	c1 e0 04             	shl    $0x4,%eax
  803a92:	05 60 62 94 00       	add    $0x946260,%eax
  803a97:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803a9d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803aa0:	c1 e0 04             	shl    $0x4,%eax
  803aa3:	05 64 62 94 00       	add    $0x946264,%eax
  803aa8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803aae:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ab1:	c1 e0 04             	shl    $0x4,%eax
  803ab4:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ab9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803abf:	ff 45 fc             	incl   -0x4(%ebp)
  803ac2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803ac6:	7e c4                	jle    803a8c <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803ac8:	90                   	nop
  803ac9:	c9                   	leave  
  803aca:	c3                   	ret    

00803acb <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803acb:	55                   	push   %ebp
  803acc:	89 e5                	mov    %esp,%ebp
  803ace:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803ad1:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803ad8:	eb 24                	jmp    803afe <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803ada:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803add:	c1 e0 04             	shl    $0x4,%eax
  803ae0:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ae5:	8b 00                	mov    (%eax),%eax
  803ae7:	83 ec 04             	sub    $0x4,%esp
  803aea:	50                   	push   %eax
  803aeb:	ff 75 f4             	pushl  -0xc(%ebp)
  803aee:	68 4c 56 80 00       	push   $0x80564c
  803af3:	e8 a4 e3 ff ff       	call   801e9c <cprintf>
  803af8:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803afb:	ff 45 f4             	incl   -0xc(%ebp)
  803afe:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803b02:	7e d6                	jle    803ada <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803b04:	90                   	nop
  803b05:	c9                   	leave  
  803b06:	c3                   	ret    

00803b07 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803b07:	55                   	push   %ebp
  803b08:	89 e5                	mov    %esp,%ebp
  803b0a:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803b0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b11:	75 07                	jne    803b1a <get_block_size+0x13>
			return 0;
  803b13:	b8 00 00 00 00       	mov    $0x0,%eax
  803b18:	eb 1c                	jmp    803b36 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  803b1d:	83 e8 0a             	sub    $0xa,%eax
  803b20:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  803b23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b26:	8a 00                	mov    (%eax),%al
  803b28:	0f b6 c0             	movzbl %al,%eax
  803b2b:	ba 01 00 00 00       	mov    $0x1,%edx
  803b30:	88 c1                	mov    %al,%cl
  803b32:	d3 e2                	shl    %cl,%edx
  803b34:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  803b36:	c9                   	leave  
  803b37:	c3                   	ret    

00803b38 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803b38:	55                   	push   %ebp
  803b39:	89 e5                	mov    %esp,%ebp
  803b3b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  803b3e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b42:	75 0a                	jne    803b4e <alloc_block+0x16>
			return NULL;
  803b44:	b8 00 00 00 00       	mov    $0x0,%eax
  803b49:	e9 b7 02 00 00       	jmp    803e05 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  803b4e:	8b 45 08             	mov    0x8(%ebp),%eax
  803b51:	83 c0 0a             	add    $0xa,%eax
  803b54:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803b57:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803b5e:	eb 03                	jmp    803b63 <alloc_block+0x2b>
		{
			target_level++;
  803b60:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803b63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b66:	ba 01 00 00 00       	mov    $0x1,%edx
  803b6b:	88 c1                	mov    %al,%cl
  803b6d:	d3 e2                	shl    %cl,%edx
  803b6f:	89 d0                	mov    %edx,%eax
  803b71:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803b74:	72 ea                	jb     803b60 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803b76:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803b7a:	7e 0a                	jle    803b86 <alloc_block+0x4e>
			return NULL;
  803b7c:	b8 00 00 00 00       	mov    $0x0,%eax
  803b81:	e9 7f 02 00 00       	jmp    803e05 <alloc_block+0x2cd>

		int current_level = target_level;
  803b86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b89:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803b8c:	eb 03                	jmp    803b91 <alloc_block+0x59>
		{
			current_level++;
  803b8e:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803b91:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803b95:	7f 11                	jg     803ba8 <alloc_block+0x70>
  803b97:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b9a:	c1 e0 04             	shl    $0x4,%eax
  803b9d:	05 60 62 94 00       	add    $0x946260,%eax
  803ba2:	8b 00                	mov    (%eax),%eax
  803ba4:	85 c0                	test   %eax,%eax
  803ba6:	74 e6                	je     803b8e <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803ba8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803bac:	0f 8e 94 00 00 00    	jle    803c46 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803bb2:	e8 09 f2 ff ff       	call   802dc0 <create_buddy_space>
  803bb7:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803bba:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803bbe:	75 0a                	jne    803bca <alloc_block+0x92>
				return NULL;
  803bc0:	b8 00 00 00 00       	mov    $0x0,%eax
  803bc5:	e9 3b 02 00 00       	jmp    803e05 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803bca:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803bcd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  803bd0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803bd3:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803bd6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803bd9:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  803bdd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803be1:	75 14                	jne    803bf7 <alloc_block+0xbf>
  803be3:	83 ec 04             	sub    $0x4,%esp
  803be6:	68 5c 56 80 00       	push   $0x80565c
  803beb:	6a 5b                	push   $0x5b
  803bed:	68 7f 56 80 00       	push   $0x80567f
  803bf2:	e8 d7 df ff ff       	call   801bce <_panic>
  803bf7:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803bfd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c00:	89 50 02             	mov    %edx,0x2(%eax)
  803c03:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c06:	8b 40 02             	mov    0x2(%eax),%eax
  803c09:	85 c0                	test   %eax,%eax
  803c0b:	74 0d                	je     803c1a <alloc_block+0xe2>
  803c0d:	a1 10 63 94 00       	mov    0x946310,%eax
  803c12:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803c15:	89 50 06             	mov    %edx,0x6(%eax)
  803c18:	eb 08                	jmp    803c22 <alloc_block+0xea>
  803c1a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c1d:	a3 14 63 94 00       	mov    %eax,0x946314
  803c22:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c25:	a3 10 63 94 00       	mov    %eax,0x946310
  803c2a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c2d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c34:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803c39:	40                   	inc    %eax
  803c3a:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  803c3f:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  803c46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c49:	c1 e0 04             	shl    $0x4,%eax
  803c4c:	05 60 62 94 00       	add    $0x946260,%eax
  803c51:	8b 00                	mov    (%eax),%eax
  803c53:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  803c56:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803c5a:	75 14                	jne    803c70 <alloc_block+0x138>
  803c5c:	83 ec 04             	sub    $0x4,%esp
  803c5f:	68 97 56 80 00       	push   $0x805697
  803c64:	6a 60                	push   $0x60
  803c66:	68 7f 56 80 00       	push   $0x80567f
  803c6b:	e8 5e df ff ff       	call   801bce <_panic>
  803c70:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c73:	8b 40 02             	mov    0x2(%eax),%eax
  803c76:	85 c0                	test   %eax,%eax
  803c78:	74 11                	je     803c8b <alloc_block+0x153>
  803c7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c7d:	8b 40 02             	mov    0x2(%eax),%eax
  803c80:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803c83:	8b 52 06             	mov    0x6(%edx),%edx
  803c86:	89 50 06             	mov    %edx,0x6(%eax)
  803c89:	eb 14                	jmp    803c9f <alloc_block+0x167>
  803c8b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c8e:	8b 40 06             	mov    0x6(%eax),%eax
  803c91:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803c94:	c1 e2 04             	shl    $0x4,%edx
  803c97:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803c9d:	89 02                	mov    %eax,(%edx)
  803c9f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ca2:	8b 40 06             	mov    0x6(%eax),%eax
  803ca5:	85 c0                	test   %eax,%eax
  803ca7:	74 11                	je     803cba <alloc_block+0x182>
  803ca9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803cac:	8b 40 06             	mov    0x6(%eax),%eax
  803caf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803cb2:	8b 52 02             	mov    0x2(%edx),%edx
  803cb5:	89 50 02             	mov    %edx,0x2(%eax)
  803cb8:	eb 14                	jmp    803cce <alloc_block+0x196>
  803cba:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803cbd:	8b 40 02             	mov    0x2(%eax),%eax
  803cc0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803cc3:	c1 e2 04             	shl    $0x4,%edx
  803cc6:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803ccc:	89 02                	mov    %eax,(%edx)
  803cce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803cd1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803cd8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803cdb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ce2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ce5:	c1 e0 04             	shl    $0x4,%eax
  803ce8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ced:	8b 00                	mov    (%eax),%eax
  803cef:	8d 50 ff             	lea    -0x1(%eax),%edx
  803cf2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cf5:	c1 e0 04             	shl    $0x4,%eax
  803cf8:	05 6c 62 94 00       	add    $0x94626c,%eax
  803cfd:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  803cff:	e9 de 00 00 00       	jmp    803de2 <alloc_block+0x2aa>
		{
			current_level--;
  803d04:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  803d07:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d0a:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  803d0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d10:	ba 01 00 00 00       	mov    $0x1,%edx
  803d15:	88 c1                	mov    %al,%cl
  803d17:	d3 e2                	shl    %cl,%edx
  803d19:	89 d0                	mov    %edx,%eax
  803d1b:	89 c2                	mov    %eax,%edx
  803d1d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803d20:	01 d0                	add    %edx,%eax
  803d22:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803d25:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803d28:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  803d2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d2e:	88 c2                	mov    %al,%dl
  803d30:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d33:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803d35:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d38:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  803d3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d3f:	88 c2                	mov    %al,%dl
  803d41:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d44:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803d46:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d49:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  803d4d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803d51:	75 14                	jne    803d67 <alloc_block+0x22f>
  803d53:	83 ec 04             	sub    $0x4,%esp
  803d56:	68 5c 56 80 00       	push   $0x80565c
  803d5b:	6a 70                	push   $0x70
  803d5d:	68 7f 56 80 00       	push   $0x80567f
  803d62:	e8 67 de ff ff       	call   801bce <_panic>
  803d67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d6a:	c1 e0 04             	shl    $0x4,%eax
  803d6d:	05 60 62 94 00       	add    $0x946260,%eax
  803d72:	8b 10                	mov    (%eax),%edx
  803d74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d77:	89 50 02             	mov    %edx,0x2(%eax)
  803d7a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d7d:	8b 40 02             	mov    0x2(%eax),%eax
  803d80:	85 c0                	test   %eax,%eax
  803d82:	74 15                	je     803d99 <alloc_block+0x261>
  803d84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d87:	c1 e0 04             	shl    $0x4,%eax
  803d8a:	05 60 62 94 00       	add    $0x946260,%eax
  803d8f:	8b 00                	mov    (%eax),%eax
  803d91:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803d94:	89 50 06             	mov    %edx,0x6(%eax)
  803d97:	eb 11                	jmp    803daa <alloc_block+0x272>
  803d99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d9c:	c1 e0 04             	shl    $0x4,%eax
  803d9f:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803da5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803da8:	89 02                	mov    %eax,(%edx)
  803daa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dad:	c1 e0 04             	shl    $0x4,%eax
  803db0:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803db6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803db9:	89 02                	mov    %eax,(%edx)
  803dbb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dbe:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803dc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dc8:	c1 e0 04             	shl    $0x4,%eax
  803dcb:	05 6c 62 94 00       	add    $0x94626c,%eax
  803dd0:	8b 00                	mov    (%eax),%eax
  803dd2:	8d 50 01             	lea    0x1(%eax),%edx
  803dd5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dd8:	c1 e0 04             	shl    $0x4,%eax
  803ddb:	05 6c 62 94 00       	add    $0x94626c,%eax
  803de0:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  803de2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803de5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803de8:	0f 8f 16 ff ff ff    	jg     803d04 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  803dee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803df1:	88 c2                	mov    %al,%dl
  803df3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803df6:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  803df8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803dfb:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  803dff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803e02:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  803e05:	c9                   	leave  
  803e06:	c3                   	ret    

00803e07 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803e07:	55                   	push   %ebp
  803e08:	89 e5                	mov    %esp,%ebp
  803e0a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803e0d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803e11:	0f 84 6e 03 00 00    	je     804185 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803e17:	8b 45 08             	mov    0x8(%ebp),%eax
  803e1a:	83 e8 0a             	sub    $0xa,%eax
  803e1d:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  803e20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e23:	8a 40 01             	mov    0x1(%eax),%al
  803e26:	84 c0                	test   %al,%al
  803e28:	0f 85 5a 03 00 00    	jne    804188 <free_block+0x381>
			return;

		int current_level = block->level;
  803e2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e31:	8a 00                	mov    (%eax),%al
  803e33:	0f b6 c0             	movzbl %al,%eax
  803e36:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  803e39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e3c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  803e40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e43:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  803e46:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e49:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803e4c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803e4f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803e54:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  803e57:	e9 34 01 00 00       	jmp    803f90 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  803e5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803e5f:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803e62:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803e65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e68:	ba 01 00 00 00       	mov    $0x1,%edx
  803e6d:	88 c1                	mov    %al,%cl
  803e6f:	d3 e2                	shl    %cl,%edx
  803e71:	89 d0                	mov    %edx,%eax
  803e73:	33 45 e0             	xor    -0x20(%ebp),%eax
  803e76:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803e79:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803e7c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803e7f:	01 d0                	add    %edx,%eax
  803e81:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803e84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e87:	05 00 10 00 00       	add    $0x1000,%eax
  803e8c:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803e8f:	0f 86 07 01 00 00    	jbe    803f9c <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803e95:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803e98:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  803e9b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e9e:	8a 40 01             	mov    0x1(%eax),%al
  803ea1:	84 c0                	test   %al,%al
  803ea3:	0f 84 f4 00 00 00    	je     803f9d <free_block+0x196>
  803ea9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803eac:	8a 00                	mov    (%eax),%al
  803eae:	0f b6 c0             	movzbl %al,%eax
  803eb1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803eb4:	0f 85 e3 00 00 00    	jne    803f9d <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803eba:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803ebe:	75 17                	jne    803ed7 <free_block+0xd0>
  803ec0:	83 ec 04             	sub    $0x4,%esp
  803ec3:	68 97 56 80 00       	push   $0x805697
  803ec8:	68 9f 00 00 00       	push   $0x9f
  803ecd:	68 7f 56 80 00       	push   $0x80567f
  803ed2:	e8 f7 dc ff ff       	call   801bce <_panic>
  803ed7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803eda:	8b 40 02             	mov    0x2(%eax),%eax
  803edd:	85 c0                	test   %eax,%eax
  803edf:	74 11                	je     803ef2 <free_block+0xeb>
  803ee1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ee4:	8b 40 02             	mov    0x2(%eax),%eax
  803ee7:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803eea:	8b 52 06             	mov    0x6(%edx),%edx
  803eed:	89 50 06             	mov    %edx,0x6(%eax)
  803ef0:	eb 14                	jmp    803f06 <free_block+0xff>
  803ef2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ef5:	8b 40 06             	mov    0x6(%eax),%eax
  803ef8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803efb:	c1 e2 04             	shl    $0x4,%edx
  803efe:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803f04:	89 02                	mov    %eax,(%edx)
  803f06:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f09:	8b 40 06             	mov    0x6(%eax),%eax
  803f0c:	85 c0                	test   %eax,%eax
  803f0e:	74 11                	je     803f21 <free_block+0x11a>
  803f10:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f13:	8b 40 06             	mov    0x6(%eax),%eax
  803f16:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803f19:	8b 52 02             	mov    0x2(%edx),%edx
  803f1c:	89 50 02             	mov    %edx,0x2(%eax)
  803f1f:	eb 14                	jmp    803f35 <free_block+0x12e>
  803f21:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f24:	8b 40 02             	mov    0x2(%eax),%eax
  803f27:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803f2a:	c1 e2 04             	shl    $0x4,%edx
  803f2d:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803f33:	89 02                	mov    %eax,(%edx)
  803f35:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f38:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f42:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f4c:	c1 e0 04             	shl    $0x4,%eax
  803f4f:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f54:	8b 00                	mov    (%eax),%eax
  803f56:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f5c:	c1 e0 04             	shl    $0x4,%eax
  803f5f:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f64:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803f66:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803f69:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f6c:	39 c2                	cmp    %eax,%edx
  803f6e:	73 06                	jae    803f76 <free_block+0x16f>
				{
					block = buddy;
  803f70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f73:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803f76:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803f79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f7c:	88 c2                	mov    %al,%dl
  803f7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f81:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803f83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f86:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803f8a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f8d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803f90:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803f94:	0f 8e c2 fe ff ff    	jle    803e5c <free_block+0x55>
  803f9a:	eb 01                	jmp    803f9d <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  803f9c:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  803f9d:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803fa1:	0f 85 44 01 00 00    	jne    8040eb <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803fa7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803faa:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803fad:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803fb0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803fb3:	80 f4 08             	xor    $0x8,%ah
  803fb6:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803fb9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803fbc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803fbf:	01 d0                	add    %edx,%eax
  803fc1:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803fc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803fc7:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803fca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803fcd:	8a 40 01             	mov    0x1(%eax),%al
  803fd0:	84 c0                	test   %al,%al
  803fd2:	0f 84 a9 00 00 00    	je     804081 <free_block+0x27a>
  803fd8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803fdb:	8a 00                	mov    (%eax),%al
  803fdd:	3c 0b                	cmp    $0xb,%al
  803fdf:	0f 85 9c 00 00 00    	jne    804081 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  803fe5:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803fe9:	75 17                	jne    804002 <free_block+0x1fb>
  803feb:	83 ec 04             	sub    $0x4,%esp
  803fee:	68 97 56 80 00       	push   $0x805697
  803ff3:	68 bb 00 00 00       	push   $0xbb
  803ff8:	68 7f 56 80 00       	push   $0x80567f
  803ffd:	e8 cc db ff ff       	call   801bce <_panic>
  804002:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804005:	8b 40 02             	mov    0x2(%eax),%eax
  804008:	85 c0                	test   %eax,%eax
  80400a:	74 11                	je     80401d <free_block+0x216>
  80400c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80400f:	8b 40 02             	mov    0x2(%eax),%eax
  804012:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804015:	8b 52 06             	mov    0x6(%edx),%edx
  804018:	89 50 06             	mov    %edx,0x6(%eax)
  80401b:	eb 0b                	jmp    804028 <free_block+0x221>
  80401d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804020:	8b 40 06             	mov    0x6(%eax),%eax
  804023:	a3 14 63 94 00       	mov    %eax,0x946314
  804028:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80402b:	8b 40 06             	mov    0x6(%eax),%eax
  80402e:	85 c0                	test   %eax,%eax
  804030:	74 11                	je     804043 <free_block+0x23c>
  804032:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804035:	8b 40 06             	mov    0x6(%eax),%eax
  804038:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80403b:	8b 52 02             	mov    0x2(%edx),%edx
  80403e:	89 50 02             	mov    %edx,0x2(%eax)
  804041:	eb 0b                	jmp    80404e <free_block+0x247>
  804043:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804046:	8b 40 02             	mov    0x2(%eax),%eax
  804049:	a3 10 63 94 00       	mov    %eax,0x946310
  80404e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804051:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804058:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80405b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804062:	a1 1c 63 94 00       	mov    0x94631c,%eax
  804067:	48                   	dec    %eax
  804068:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  80406d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804070:	83 ec 0c             	sub    $0xc,%esp
  804073:	50                   	push   %eax
  804074:	e8 11 ee ff ff       	call   802e8a <delete_buddy_space>
  804079:	83 c4 10             	add    $0x10,%esp
  80407c:	e9 08 01 00 00       	jmp    804189 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  804081:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804085:	75 17                	jne    80409e <free_block+0x297>
  804087:	83 ec 04             	sub    $0x4,%esp
  80408a:	68 b8 56 80 00       	push   $0x8056b8
  80408f:	68 c0 00 00 00       	push   $0xc0
  804094:	68 7f 56 80 00       	push   $0x80567f
  804099:	e8 30 db ff ff       	call   801bce <_panic>
  80409e:	8b 15 14 63 94 00    	mov    0x946314,%edx
  8040a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040a7:	89 50 06             	mov    %edx,0x6(%eax)
  8040aa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040ad:	8b 40 06             	mov    0x6(%eax),%eax
  8040b0:	85 c0                	test   %eax,%eax
  8040b2:	74 0d                	je     8040c1 <free_block+0x2ba>
  8040b4:	a1 14 63 94 00       	mov    0x946314,%eax
  8040b9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8040bc:	89 50 02             	mov    %edx,0x2(%eax)
  8040bf:	eb 08                	jmp    8040c9 <free_block+0x2c2>
  8040c1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040c4:	a3 10 63 94 00       	mov    %eax,0x946310
  8040c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040cc:	a3 14 63 94 00       	mov    %eax,0x946314
  8040d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8040d4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8040db:	a1 1c 63 94 00       	mov    0x94631c,%eax
  8040e0:	40                   	inc    %eax
  8040e1:	a3 1c 63 94 00       	mov    %eax,0x94631c
  8040e6:	e9 9e 00 00 00       	jmp    804189 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8040eb:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8040ef:	75 17                	jne    804108 <free_block+0x301>
  8040f1:	83 ec 04             	sub    $0x4,%esp
  8040f4:	68 b8 56 80 00       	push   $0x8056b8
  8040f9:	68 c5 00 00 00       	push   $0xc5
  8040fe:	68 7f 56 80 00       	push   $0x80567f
  804103:	e8 c6 da ff ff       	call   801bce <_panic>
  804108:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80410b:	c1 e0 04             	shl    $0x4,%eax
  80410e:	05 64 62 94 00       	add    $0x946264,%eax
  804113:	8b 10                	mov    (%eax),%edx
  804115:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804118:	89 50 06             	mov    %edx,0x6(%eax)
  80411b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80411e:	8b 40 06             	mov    0x6(%eax),%eax
  804121:	85 c0                	test   %eax,%eax
  804123:	74 15                	je     80413a <free_block+0x333>
  804125:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804128:	c1 e0 04             	shl    $0x4,%eax
  80412b:	05 64 62 94 00       	add    $0x946264,%eax
  804130:	8b 00                	mov    (%eax),%eax
  804132:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804135:	89 50 02             	mov    %edx,0x2(%eax)
  804138:	eb 11                	jmp    80414b <free_block+0x344>
  80413a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80413d:	c1 e0 04             	shl    $0x4,%eax
  804140:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804146:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804149:	89 02                	mov    %eax,(%edx)
  80414b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80414e:	c1 e0 04             	shl    $0x4,%eax
  804151:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  804157:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80415a:	89 02                	mov    %eax,(%edx)
  80415c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80415f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804166:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804169:	c1 e0 04             	shl    $0x4,%eax
  80416c:	05 6c 62 94 00       	add    $0x94626c,%eax
  804171:	8b 00                	mov    (%eax),%eax
  804173:	8d 50 01             	lea    0x1(%eax),%edx
  804176:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804179:	c1 e0 04             	shl    $0x4,%eax
  80417c:	05 6c 62 94 00       	add    $0x94626c,%eax
  804181:	89 10                	mov    %edx,(%eax)
  804183:	eb 04                	jmp    804189 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  804185:	90                   	nop
  804186:	eb 01                	jmp    804189 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  804188:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  804189:	c9                   	leave  
  80418a:	c3                   	ret    

0080418b <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80418b:	55                   	push   %ebp
  80418c:	89 e5                	mov    %esp,%ebp
  80418e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804191:	83 ec 04             	sub    $0x4,%esp
  804194:	68 dc 56 80 00       	push   $0x8056dc
  804199:	68 d6 00 00 00       	push   $0xd6
  80419e:	68 7f 56 80 00       	push   $0x80567f
  8041a3:	e8 26 da ff ff       	call   801bce <_panic>

008041a8 <__udivdi3>:
  8041a8:	55                   	push   %ebp
  8041a9:	57                   	push   %edi
  8041aa:	56                   	push   %esi
  8041ab:	53                   	push   %ebx
  8041ac:	83 ec 1c             	sub    $0x1c,%esp
  8041af:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8041b3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8041b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8041bb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8041bf:	89 ca                	mov    %ecx,%edx
  8041c1:	89 f8                	mov    %edi,%eax
  8041c3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8041c7:	85 f6                	test   %esi,%esi
  8041c9:	75 2d                	jne    8041f8 <__udivdi3+0x50>
  8041cb:	39 cf                	cmp    %ecx,%edi
  8041cd:	77 65                	ja     804234 <__udivdi3+0x8c>
  8041cf:	89 fd                	mov    %edi,%ebp
  8041d1:	85 ff                	test   %edi,%edi
  8041d3:	75 0b                	jne    8041e0 <__udivdi3+0x38>
  8041d5:	b8 01 00 00 00       	mov    $0x1,%eax
  8041da:	31 d2                	xor    %edx,%edx
  8041dc:	f7 f7                	div    %edi
  8041de:	89 c5                	mov    %eax,%ebp
  8041e0:	31 d2                	xor    %edx,%edx
  8041e2:	89 c8                	mov    %ecx,%eax
  8041e4:	f7 f5                	div    %ebp
  8041e6:	89 c1                	mov    %eax,%ecx
  8041e8:	89 d8                	mov    %ebx,%eax
  8041ea:	f7 f5                	div    %ebp
  8041ec:	89 cf                	mov    %ecx,%edi
  8041ee:	89 fa                	mov    %edi,%edx
  8041f0:	83 c4 1c             	add    $0x1c,%esp
  8041f3:	5b                   	pop    %ebx
  8041f4:	5e                   	pop    %esi
  8041f5:	5f                   	pop    %edi
  8041f6:	5d                   	pop    %ebp
  8041f7:	c3                   	ret    
  8041f8:	39 ce                	cmp    %ecx,%esi
  8041fa:	77 28                	ja     804224 <__udivdi3+0x7c>
  8041fc:	0f bd fe             	bsr    %esi,%edi
  8041ff:	83 f7 1f             	xor    $0x1f,%edi
  804202:	75 40                	jne    804244 <__udivdi3+0x9c>
  804204:	39 ce                	cmp    %ecx,%esi
  804206:	72 0a                	jb     804212 <__udivdi3+0x6a>
  804208:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80420c:	0f 87 9e 00 00 00    	ja     8042b0 <__udivdi3+0x108>
  804212:	b8 01 00 00 00       	mov    $0x1,%eax
  804217:	89 fa                	mov    %edi,%edx
  804219:	83 c4 1c             	add    $0x1c,%esp
  80421c:	5b                   	pop    %ebx
  80421d:	5e                   	pop    %esi
  80421e:	5f                   	pop    %edi
  80421f:	5d                   	pop    %ebp
  804220:	c3                   	ret    
  804221:	8d 76 00             	lea    0x0(%esi),%esi
  804224:	31 ff                	xor    %edi,%edi
  804226:	31 c0                	xor    %eax,%eax
  804228:	89 fa                	mov    %edi,%edx
  80422a:	83 c4 1c             	add    $0x1c,%esp
  80422d:	5b                   	pop    %ebx
  80422e:	5e                   	pop    %esi
  80422f:	5f                   	pop    %edi
  804230:	5d                   	pop    %ebp
  804231:	c3                   	ret    
  804232:	66 90                	xchg   %ax,%ax
  804234:	89 d8                	mov    %ebx,%eax
  804236:	f7 f7                	div    %edi
  804238:	31 ff                	xor    %edi,%edi
  80423a:	89 fa                	mov    %edi,%edx
  80423c:	83 c4 1c             	add    $0x1c,%esp
  80423f:	5b                   	pop    %ebx
  804240:	5e                   	pop    %esi
  804241:	5f                   	pop    %edi
  804242:	5d                   	pop    %ebp
  804243:	c3                   	ret    
  804244:	bd 20 00 00 00       	mov    $0x20,%ebp
  804249:	89 eb                	mov    %ebp,%ebx
  80424b:	29 fb                	sub    %edi,%ebx
  80424d:	89 f9                	mov    %edi,%ecx
  80424f:	d3 e6                	shl    %cl,%esi
  804251:	89 c5                	mov    %eax,%ebp
  804253:	88 d9                	mov    %bl,%cl
  804255:	d3 ed                	shr    %cl,%ebp
  804257:	89 e9                	mov    %ebp,%ecx
  804259:	09 f1                	or     %esi,%ecx
  80425b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80425f:	89 f9                	mov    %edi,%ecx
  804261:	d3 e0                	shl    %cl,%eax
  804263:	89 c5                	mov    %eax,%ebp
  804265:	89 d6                	mov    %edx,%esi
  804267:	88 d9                	mov    %bl,%cl
  804269:	d3 ee                	shr    %cl,%esi
  80426b:	89 f9                	mov    %edi,%ecx
  80426d:	d3 e2                	shl    %cl,%edx
  80426f:	8b 44 24 08          	mov    0x8(%esp),%eax
  804273:	88 d9                	mov    %bl,%cl
  804275:	d3 e8                	shr    %cl,%eax
  804277:	09 c2                	or     %eax,%edx
  804279:	89 d0                	mov    %edx,%eax
  80427b:	89 f2                	mov    %esi,%edx
  80427d:	f7 74 24 0c          	divl   0xc(%esp)
  804281:	89 d6                	mov    %edx,%esi
  804283:	89 c3                	mov    %eax,%ebx
  804285:	f7 e5                	mul    %ebp
  804287:	39 d6                	cmp    %edx,%esi
  804289:	72 19                	jb     8042a4 <__udivdi3+0xfc>
  80428b:	74 0b                	je     804298 <__udivdi3+0xf0>
  80428d:	89 d8                	mov    %ebx,%eax
  80428f:	31 ff                	xor    %edi,%edi
  804291:	e9 58 ff ff ff       	jmp    8041ee <__udivdi3+0x46>
  804296:	66 90                	xchg   %ax,%ax
  804298:	8b 54 24 08          	mov    0x8(%esp),%edx
  80429c:	89 f9                	mov    %edi,%ecx
  80429e:	d3 e2                	shl    %cl,%edx
  8042a0:	39 c2                	cmp    %eax,%edx
  8042a2:	73 e9                	jae    80428d <__udivdi3+0xe5>
  8042a4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8042a7:	31 ff                	xor    %edi,%edi
  8042a9:	e9 40 ff ff ff       	jmp    8041ee <__udivdi3+0x46>
  8042ae:	66 90                	xchg   %ax,%ax
  8042b0:	31 c0                	xor    %eax,%eax
  8042b2:	e9 37 ff ff ff       	jmp    8041ee <__udivdi3+0x46>
  8042b7:	90                   	nop

008042b8 <__umoddi3>:
  8042b8:	55                   	push   %ebp
  8042b9:	57                   	push   %edi
  8042ba:	56                   	push   %esi
  8042bb:	53                   	push   %ebx
  8042bc:	83 ec 1c             	sub    $0x1c,%esp
  8042bf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8042c3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8042c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8042cb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8042cf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8042d3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8042d7:	89 f3                	mov    %esi,%ebx
  8042d9:	89 fa                	mov    %edi,%edx
  8042db:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8042df:	89 34 24             	mov    %esi,(%esp)
  8042e2:	85 c0                	test   %eax,%eax
  8042e4:	75 1a                	jne    804300 <__umoddi3+0x48>
  8042e6:	39 f7                	cmp    %esi,%edi
  8042e8:	0f 86 a2 00 00 00    	jbe    804390 <__umoddi3+0xd8>
  8042ee:	89 c8                	mov    %ecx,%eax
  8042f0:	89 f2                	mov    %esi,%edx
  8042f2:	f7 f7                	div    %edi
  8042f4:	89 d0                	mov    %edx,%eax
  8042f6:	31 d2                	xor    %edx,%edx
  8042f8:	83 c4 1c             	add    $0x1c,%esp
  8042fb:	5b                   	pop    %ebx
  8042fc:	5e                   	pop    %esi
  8042fd:	5f                   	pop    %edi
  8042fe:	5d                   	pop    %ebp
  8042ff:	c3                   	ret    
  804300:	39 f0                	cmp    %esi,%eax
  804302:	0f 87 ac 00 00 00    	ja     8043b4 <__umoddi3+0xfc>
  804308:	0f bd e8             	bsr    %eax,%ebp
  80430b:	83 f5 1f             	xor    $0x1f,%ebp
  80430e:	0f 84 ac 00 00 00    	je     8043c0 <__umoddi3+0x108>
  804314:	bf 20 00 00 00       	mov    $0x20,%edi
  804319:	29 ef                	sub    %ebp,%edi
  80431b:	89 fe                	mov    %edi,%esi
  80431d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804321:	89 e9                	mov    %ebp,%ecx
  804323:	d3 e0                	shl    %cl,%eax
  804325:	89 d7                	mov    %edx,%edi
  804327:	89 f1                	mov    %esi,%ecx
  804329:	d3 ef                	shr    %cl,%edi
  80432b:	09 c7                	or     %eax,%edi
  80432d:	89 e9                	mov    %ebp,%ecx
  80432f:	d3 e2                	shl    %cl,%edx
  804331:	89 14 24             	mov    %edx,(%esp)
  804334:	89 d8                	mov    %ebx,%eax
  804336:	d3 e0                	shl    %cl,%eax
  804338:	89 c2                	mov    %eax,%edx
  80433a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80433e:	d3 e0                	shl    %cl,%eax
  804340:	89 44 24 04          	mov    %eax,0x4(%esp)
  804344:	8b 44 24 08          	mov    0x8(%esp),%eax
  804348:	89 f1                	mov    %esi,%ecx
  80434a:	d3 e8                	shr    %cl,%eax
  80434c:	09 d0                	or     %edx,%eax
  80434e:	d3 eb                	shr    %cl,%ebx
  804350:	89 da                	mov    %ebx,%edx
  804352:	f7 f7                	div    %edi
  804354:	89 d3                	mov    %edx,%ebx
  804356:	f7 24 24             	mull   (%esp)
  804359:	89 c6                	mov    %eax,%esi
  80435b:	89 d1                	mov    %edx,%ecx
  80435d:	39 d3                	cmp    %edx,%ebx
  80435f:	0f 82 87 00 00 00    	jb     8043ec <__umoddi3+0x134>
  804365:	0f 84 91 00 00 00    	je     8043fc <__umoddi3+0x144>
  80436b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80436f:	29 f2                	sub    %esi,%edx
  804371:	19 cb                	sbb    %ecx,%ebx
  804373:	89 d8                	mov    %ebx,%eax
  804375:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804379:	d3 e0                	shl    %cl,%eax
  80437b:	89 e9                	mov    %ebp,%ecx
  80437d:	d3 ea                	shr    %cl,%edx
  80437f:	09 d0                	or     %edx,%eax
  804381:	89 e9                	mov    %ebp,%ecx
  804383:	d3 eb                	shr    %cl,%ebx
  804385:	89 da                	mov    %ebx,%edx
  804387:	83 c4 1c             	add    $0x1c,%esp
  80438a:	5b                   	pop    %ebx
  80438b:	5e                   	pop    %esi
  80438c:	5f                   	pop    %edi
  80438d:	5d                   	pop    %ebp
  80438e:	c3                   	ret    
  80438f:	90                   	nop
  804390:	89 fd                	mov    %edi,%ebp
  804392:	85 ff                	test   %edi,%edi
  804394:	75 0b                	jne    8043a1 <__umoddi3+0xe9>
  804396:	b8 01 00 00 00       	mov    $0x1,%eax
  80439b:	31 d2                	xor    %edx,%edx
  80439d:	f7 f7                	div    %edi
  80439f:	89 c5                	mov    %eax,%ebp
  8043a1:	89 f0                	mov    %esi,%eax
  8043a3:	31 d2                	xor    %edx,%edx
  8043a5:	f7 f5                	div    %ebp
  8043a7:	89 c8                	mov    %ecx,%eax
  8043a9:	f7 f5                	div    %ebp
  8043ab:	89 d0                	mov    %edx,%eax
  8043ad:	e9 44 ff ff ff       	jmp    8042f6 <__umoddi3+0x3e>
  8043b2:	66 90                	xchg   %ax,%ax
  8043b4:	89 c8                	mov    %ecx,%eax
  8043b6:	89 f2                	mov    %esi,%edx
  8043b8:	83 c4 1c             	add    $0x1c,%esp
  8043bb:	5b                   	pop    %ebx
  8043bc:	5e                   	pop    %esi
  8043bd:	5f                   	pop    %edi
  8043be:	5d                   	pop    %ebp
  8043bf:	c3                   	ret    
  8043c0:	3b 04 24             	cmp    (%esp),%eax
  8043c3:	72 06                	jb     8043cb <__umoddi3+0x113>
  8043c5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8043c9:	77 0f                	ja     8043da <__umoddi3+0x122>
  8043cb:	89 f2                	mov    %esi,%edx
  8043cd:	29 f9                	sub    %edi,%ecx
  8043cf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8043d3:	89 14 24             	mov    %edx,(%esp)
  8043d6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8043da:	8b 44 24 04          	mov    0x4(%esp),%eax
  8043de:	8b 14 24             	mov    (%esp),%edx
  8043e1:	83 c4 1c             	add    $0x1c,%esp
  8043e4:	5b                   	pop    %ebx
  8043e5:	5e                   	pop    %esi
  8043e6:	5f                   	pop    %edi
  8043e7:	5d                   	pop    %ebp
  8043e8:	c3                   	ret    
  8043e9:	8d 76 00             	lea    0x0(%esi),%esi
  8043ec:	2b 04 24             	sub    (%esp),%eax
  8043ef:	19 fa                	sbb    %edi,%edx
  8043f1:	89 d1                	mov    %edx,%ecx
  8043f3:	89 c6                	mov    %eax,%esi
  8043f5:	e9 71 ff ff ff       	jmp    80436b <__umoddi3+0xb3>
  8043fa:	66 90                	xchg   %ax,%ax
  8043fc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804400:	72 ea                	jb     8043ec <__umoddi3+0x134>
  804402:	89 d9                	mov    %ebx,%ecx
  804404:	e9 62 ff ff ff       	jmp    80436b <__umoddi3+0xb3>
