
obj/user/tst_sharing_3:     file format elf32-i386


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
  800031:	e8 6c 1b 00 00       	call   801ba2 <libmain>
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
  800067:	e8 0d 38 00 00       	call   803879 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 50 38 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 ae 30 00 00       	call   803175 <malloc>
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
  8000df:	e8 95 37 00 00       	call   803879 <sys_calculate_free_frames>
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
  800125:	68 60 46 80 00       	push   $0x804660
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 e8 1f 00 00       	call   802119 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 8b 37 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 dc 46 80 00       	push   $0x8046dc
  800150:	6a 0c                	push   $0xc
  800152:	e8 c2 1f 00 00       	call   802119 <cprintf_colored>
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
  800174:	e8 00 37 00 00       	call   803879 <sys_calculate_free_frames>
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
  8001b9:	e8 bb 36 00 00       	call   803879 <sys_calculate_free_frames>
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
  8001f8:	68 54 47 80 00       	push   $0x804754
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 15 1f 00 00       	call   802119 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 b8 36 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 e0 47 80 00       	push   $0x8047e0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 e8 1e 00 00       	call   802119 <cprintf_colored>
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
  800270:	e8 8f 39 00 00       	call   803c04 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 58 48 80 00       	push   $0x804858
  80028f:	6a 0c                	push   $0xc
  800291:	e8 83 1e 00 00       	call   802119 <cprintf_colored>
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
  8002ae:	e8 c6 35 00 00       	call   803879 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 09 36 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 2c 31 00 00       	call   8033fd <free>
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
  8002fc:	e8 c3 35 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 90 48 80 00       	push   $0x804890
  800318:	6a 0c                	push   $0xc
  80031a:	e8 fa 1d 00 00       	call   802119 <cprintf_colored>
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
  8003b4:	68 dc 48 80 00       	push   $0x8048dc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 59 1d 00 00       	call   802119 <cprintf_colored>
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
  8003d8:	e8 27 38 00 00       	call   803c04 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 18 49 80 00       	push   $0x804918
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 1b 1d 00 00       	call   802119 <cprintf_colored>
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
  800414:	68 50 49 80 00       	push   $0x804950
  800419:	6a 03                	push   $0x3
  80041b:	e8 f9 1c 00 00       	call   802119 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 48 2d 00 00       	call   803175 <malloc>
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
  800479:	68 9c 49 80 00       	push   $0x80499c
  80047e:	6a 03                	push   $0x3
  800480:	e8 94 1c 00 00       	call   802119 <cprintf_colored>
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
  800542:	68 cc 49 80 00       	push   $0x8049cc
  800547:	6a 0c                	push   $0xc
  800549:	e8 cb 1b 00 00       	call   802119 <cprintf_colored>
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
  80061c:	68 cc 49 80 00       	push   $0x8049cc
  800621:	6a 0c                	push   $0xc
  800623:	e8 f1 1a 00 00       	call   802119 <cprintf_colored>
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
  8006f6:	68 cc 49 80 00       	push   $0x8049cc
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 17 1a 00 00       	call   802119 <cprintf_colored>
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
  8007d0:	68 cc 49 80 00       	push   $0x8049cc
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 3d 19 00 00       	call   802119 <cprintf_colored>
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
  8008aa:	68 cc 49 80 00       	push   $0x8049cc
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 63 18 00 00       	call   802119 <cprintf_colored>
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
  800984:	68 cc 49 80 00       	push   $0x8049cc
  800989:	6a 0c                	push   $0xc
  80098b:	e8 89 17 00 00       	call   802119 <cprintf_colored>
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
  800a82:	68 cc 49 80 00       	push   $0x8049cc
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 8b 16 00 00       	call   802119 <cprintf_colored>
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
  800b80:	68 cc 49 80 00       	push   $0x8049cc
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 8d 15 00 00       	call   802119 <cprintf_colored>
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
  800c7e:	68 cc 49 80 00       	push   $0x8049cc
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 8f 14 00 00       	call   802119 <cprintf_colored>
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
  800d7c:	68 cc 49 80 00       	push   $0x8049cc
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 91 13 00 00       	call   802119 <cprintf_colored>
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
  800e69:	68 cc 49 80 00       	push   $0x8049cc
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 a4 12 00 00       	call   802119 <cprintf_colored>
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
  800f56:	68 cc 49 80 00       	push   $0x8049cc
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 b7 11 00 00       	call   802119 <cprintf_colored>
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
  801043:	68 cc 49 80 00       	push   $0x8049cc
  801048:	6a 0c                	push   $0xc
  80104a:	e8 ca 10 00 00       	call   802119 <cprintf_colored>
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
  801066:	68 1e 4a 80 00       	push   $0x804a1e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 a7 10 00 00       	call   802119 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 ee 27 00 00       	call   803879 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 2e 28 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 af 20 00 00       	call   803175 <malloc>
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
  8010f0:	68 3c 4a 80 00       	push   $0x804a3c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 1d 10 00 00       	call   802119 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 c0 27 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 78 4a 80 00       	push   $0x804a78
  801121:	6a 0c                	push   $0xc
  801123:	e8 f1 0f 00 00       	call   802119 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 49 27 00 00       	call   803879 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 e8 4a 80 00       	push   $0x804ae8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 c5 0f 00 00       	call   802119 <cprintf_colored>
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
  80117e:	e8 f2 1f 00 00       	call   803175 <malloc>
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
  801225:	68 30 4b 80 00       	push   $0x804b30
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 e8 0e 00 00       	call   802119 <cprintf_colored>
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
  801256:	e8 a9 29 00 00       	call   803c04 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 90 4b 80 00       	push   $0x804b90
  801275:	6a 0c                	push   $0xc
  801277:	e8 9d 0e 00 00       	call   802119 <cprintf_colored>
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
  801297:	e8 17 17 00 00       	call   8029b3 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 bd 25 00 00       	call   803879 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 00 26 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 d4 4b 80 00       	push   $0x804bd4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 27 0e 00 00       	call   802119 <cprintf_colored>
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
  801339:	68 0c 4c 80 00       	push   $0x804c0c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 2b 4c 80 00       	push   $0x804c2b
  801348:	e8 d1 0a 00 00       	call   801e1e <_panic>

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
  801391:	68 48 4c 80 00       	push   $0x804c48
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 2b 4c 80 00       	push   $0x804c2b
  8013a0:	e8 79 0a 00 00       	call   801e1e <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 68 4c 80 00       	push   $0x804c68
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 65 0d 00 00       	call   802119 <cprintf_colored>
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
  8013e3:	68 c0 4c 80 00       	push   $0x804cc0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 2a 0d 00 00       	call   802119 <cprintf_colored>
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
  801420:	68 0c 4d 80 00       	push   $0x804d0c
  801425:	6a 03                	push   $0x3
  801427:	e8 ed 0c 00 00       	call   802119 <cprintf_colored>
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
  80149f:	68 4c 4d 80 00       	push   $0x804d4c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 6e 0c 00 00       	call   802119 <cprintf_colored>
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
  80155a:	68 a4 4d 80 00       	push   $0x804da4
  80155f:	6a 03                	push   $0x3
  801561:	e8 b3 0b 00 00       	call   802119 <cprintf_colored>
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
  8015fe:	68 cb 4d 80 00       	push   $0x804dcb
  801603:	6a 0c                	push   $0xc
  801605:	e8 0f 0b 00 00       	call   802119 <cprintf_colored>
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
  80162b:	68 e0 4d 80 00       	push   $0x804de0
  801630:	6a 03                	push   $0x3
  801632:	e8 e2 0a 00 00       	call   802119 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 77 22 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 0c 4e 80 00       	push   $0x804e0c
  801667:	6a 0c                	push   $0xc
  801669:	e8 ab 0a 00 00       	call   802119 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 00 22 00 00       	call   803879 <sys_calculate_free_frames>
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
  8016cd:	68 78 4e 80 00       	push   $0x804e78
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 40 0a 00 00       	call   802119 <cprintf_colored>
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

extern volatile bool printStats;

void
_main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	81 ec 88 00 00 00    	sub    $0x88,%esp
	printStats = 0;
  8016f7:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016fe:	00 00 00 

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  80170c:	a1 38 62 94 00       	mov    0x946238,%eax
  801711:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801717:	39 c2                	cmp    %eax,%edx
  801719:	72 14                	jb     80172f <_main+0x41>
			panic("InitialWSError1: Please increase the WS size");
  80171b:	83 ec 04             	sub    $0x4,%esp
  80171e:	68 d0 4e 80 00       	push   $0x804ed0
  801723:	6a 11                	push   $0x11
  801725:	68 fd 4e 80 00       	push   $0x804efd
  80172a:	e8 ef 06 00 00       	call   801e1e <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  80172f:	83 ec 08             	sub    $0x8,%esp
  801732:	68 14 4f 80 00       	push   $0x804f14
  801737:	6a 0e                	push   $0xe
  801739:	e8 db 09 00 00       	call   802119 <cprintf_colored>
  80173e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801741:	83 ec 08             	sub    $0x8,%esp
  801744:	68 48 4f 80 00       	push   $0x804f48
  801749:	6a 0e                	push   $0xe
  80174b:	e8 c9 09 00 00       	call   802119 <cprintf_colored>
  801750:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801753:	83 ec 08             	sub    $0x8,%esp
  801756:	68 a4 4f 80 00       	push   $0x804fa4
  80175b:	6a 0e                	push   $0xe
  80175d:	e8 b7 09 00 00       	call   802119 <cprintf_colored>
  801762:	83 c4 10             	add    $0x10,%esp

	int eval = 0;
  801765:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS + 32MB + 4KB
  80176c:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	int freeFrames, usedDiskPages ;

	uint32 *x, *y, *z ;
	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking creation of shared object that is already exists... [20%] \n\n");
  801773:	83 ec 08             	sub    $0x8,%esp
  801776:	68 dc 4f 80 00       	push   $0x804fdc
  80177b:	6a 03                	push   $0x3
  80177d:	e8 97 09 00 00       	call   802119 <cprintf_colored>
  801782:	83 c4 10             	add    $0x10,%esp
	bool is_correct = 1;
  801785:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		//int ret = sys_createSharedObject("x", PAGE_SIZE, 1, (void*)&x);
		x = smalloc("x", PAGE_SIZE, 1);
  80178c:	83 ec 04             	sub    $0x4,%esp
  80178f:	6a 01                	push   $0x1
  801791:	68 00 10 00 00       	push   $0x1000
  801796:	68 2d 50 80 00       	push   $0x80502d
  80179b:	e8 44 1f 00 00       	call   8036e4 <smalloc>
  8017a0:	83 c4 10             	add    $0x10,%esp
  8017a3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8017a6:	e8 ce 20 00 00       	call   803879 <sys_calculate_free_frames>
  8017ab:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017ae:	e8 11 21 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  8017b3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017b6:	83 ec 04             	sub    $0x4,%esp
  8017b9:	6a 01                	push   $0x1
  8017bb:	68 00 10 00 00       	push   $0x1000
  8017c0:	68 2d 50 80 00       	push   $0x80502d
  8017c5:	e8 1a 1f 00 00       	call   8036e4 <smalloc>
  8017ca:	83 c4 10             	add    $0x10,%esp
  8017cd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if (x != NULL) {is_correct = 0;
  8017d0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8017d4:	74 19                	je     8017ef <_main+0x101>
  8017d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create an already exists object and corresponding error is not returned!!");}
  8017dd:	83 ec 08             	sub    $0x8,%esp
  8017e0:	68 30 50 80 00       	push   $0x805030
  8017e5:	6a 0c                	push   $0xc
  8017e7:	e8 2d 09 00 00       	call   802119 <cprintf_colored>
  8017ec:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8017ef:	e8 85 20 00 00       	call   803879 <sys_calculate_free_frames>
  8017f4:	89 c2                	mov    %eax,%edx
  8017f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8017f9:	39 c2                	cmp    %eax,%edx
  8017fb:	74 19                	je     801816 <_main+0x128>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exists");}
  8017fd:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801804:	83 ec 08             	sub    $0x8,%esp
  801807:	68 88 50 80 00       	push   $0x805088
  80180c:	6a 0c                	push   $0xc
  80180e:	e8 06 09 00 00       	call   802119 <cprintf_colored>
  801813:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801816:	e8 a9 20 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  80181b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80181e:	74 19                	je     801839 <_main+0x14b>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801820:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801827:	83 ec 08             	sub    $0x8,%esp
  80182a:	68 e8 50 80 00       	push   $0x8050e8
  80182f:	6a 0c                	push   $0xc
  801831:	e8 e3 08 00 00       	call   802119 <cprintf_colored>
  801836:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801839:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80183d:	74 04                	je     801843 <_main+0x155>
  80183f:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking getting shared object that is NOT exists... [40%]\n\n");
  801843:	83 ec 08             	sub    $0x8,%esp
  801846:	68 08 51 80 00       	push   $0x805108
  80184b:	6a 03                	push   $0x3
  80184d:	e8 c7 08 00 00       	call   802119 <cprintf_colored>
  801852:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801855:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		int ret ;
		x = sget(myEnv->env_id, "xx");
  80185c:	a1 38 62 94 00       	mov    0x946238,%eax
  801861:	8b 00                	mov    (%eax),%eax
  801863:	83 ec 08             	sub    $0x8,%esp
  801866:	68 50 51 80 00       	push   $0x805150
  80186b:	50                   	push   %eax
  80186c:	e8 aa 1e 00 00       	call   80371b <sget>
  801871:	83 c4 10             	add    $0x10,%esp
  801874:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801877:	e8 fd 1f 00 00       	call   803879 <sys_calculate_free_frames>
  80187c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  80187f:	e8 40 20 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  801884:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != NULL)
  801887:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80188b:	74 19                	je     8018a6 <_main+0x1b8>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  80188d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801894:	83 ec 08             	sub    $0x8,%esp
  801897:	68 54 51 80 00       	push   $0x805154
  80189c:	6a 0c                	push   $0xc
  80189e:	e8 76 08 00 00       	call   802119 <cprintf_colored>
  8018a3:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  8018a6:	e8 ce 1f 00 00       	call   803879 <sys_calculate_free_frames>
  8018ab:	89 c2                	mov    %eax,%edx
  8018ad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8018b0:	39 c2                	cmp    %eax,%edx
  8018b2:	74 19                	je     8018cd <_main+0x1df>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  8018b4:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018bb:	83 ec 08             	sub    $0x8,%esp
  8018be:	68 a8 51 80 00       	push   $0x8051a8
  8018c3:	6a 0c                	push   $0xc
  8018c5:	e8 4f 08 00 00       	call   802119 <cprintf_colored>
  8018ca:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  8018cd:	e8 f2 1f 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  8018d2:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8018d5:	74 19                	je     8018f0 <_main+0x202>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  8018d7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018de:	83 ec 08             	sub    $0x8,%esp
  8018e1:	68 e8 50 80 00       	push   $0x8050e8
  8018e6:	6a 0c                	push   $0xc
  8018e8:	e8 2c 08 00 00       	call   802119 <cprintf_colored>
  8018ed:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8018f0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018f4:	74 04                	je     8018fa <_main+0x20c>
  8018f6:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
		is_correct = 1;
  8018fa:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		int size;
		int xID = sys_get_share_info(myEnv->env_id, "x", &size);
  801901:	a1 38 62 94 00       	mov    0x946238,%eax
  801906:	8b 00                	mov    (%eax),%eax
  801908:	89 c2                	mov    %eax,%edx
  80190a:	83 ec 04             	sub    $0x4,%esp
  80190d:	8d 45 c4             	lea    -0x3c(%ebp),%eax
  801910:	50                   	push   %eax
  801911:	68 2d 50 80 00       	push   $0x80502d
  801916:	52                   	push   %edx
  801917:	e8 5f 20 00 00       	call   80397b <sys_get_share_info>
  80191c:	83 c4 10             	add    $0x10,%esp
  80191f:	89 45 d8             	mov    %eax,-0x28(%ebp)
		int wrongID = xID & 0xfffffff1 ;
  801922:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801925:	83 e0 f1             	and    $0xfffffff1,%eax
  801928:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		ret = sys_get_shared_object(wrongID, (void*)x);
  80192b:	83 ec 08             	sub    $0x8,%esp
  80192e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801931:	ff 75 d4             	pushl  -0x2c(%ebp)
  801934:	e8 60 20 00 00       	call   803999 <sys_get_shared_object>
  801939:	83 c4 10             	add    $0x10,%esp
  80193c:	89 45 d0             	mov    %eax,-0x30(%ebp)

		freeFrames = sys_calculate_free_frames() ;
  80193f:	e8 35 1f 00 00       	call   803879 <sys_calculate_free_frames>
  801944:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801947:	e8 78 1f 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  80194c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (ret != E_SHARED_MEM_NOT_EXISTS)
  80194f:	83 7d d0 ef          	cmpl   $0xffffffef,-0x30(%ebp)
  801953:	74 19                	je     80196e <_main+0x280>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to get a NONE existing object and corresponding error is not returned!!");}
  801955:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80195c:	83 ec 08             	sub    $0x8,%esp
  80195f:	68 54 51 80 00       	push   $0x805154
  801964:	6a 0c                	push   $0xc
  801966:	e8 ae 07 00 00       	call   802119 <cprintf_colored>
  80196b:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  80196e:	e8 06 1f 00 00       	call   803879 <sys_calculate_free_frames>
  801973:	89 c2                	mov    %eax,%edx
  801975:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801978:	39 c2                	cmp    %eax,%edx
  80197a:	74 19                	je     801995 <_main+0x2a7>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong get: make sure that you don't allocate any memory if the shared object not exists");}
  80197c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801983:	83 ec 08             	sub    $0x8,%esp
  801986:	68 a8 51 80 00       	push   $0x8051a8
  80198b:	6a 0c                	push   $0xc
  80198d:	e8 87 07 00 00       	call   802119 <cprintf_colored>
  801992:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801995:	e8 2a 1f 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  80199a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80199d:	74 19                	je     8019b8 <_main+0x2ca>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  80199f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019a6:	83 ec 08             	sub    $0x8,%esp
  8019a9:	68 e8 50 80 00       	push   $0x8050e8
  8019ae:	6a 0c                	push   $0xc
  8019b0:	e8 64 07 00 00       	call   802119 <cprintf_colored>
  8019b5:	83 c4 10             	add    $0x10,%esp
		if (is_correct)	eval+=20;
  8019b8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019bc:	74 04                	je     8019c2 <_main+0x2d4>
  8019be:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)
	}

	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking the creation of shared object that exceeds the SHARED area limit... [20%]\n\n");
  8019c2:	83 ec 08             	sub    $0x8,%esp
  8019c5:	68 04 52 80 00       	push   $0x805204
  8019ca:	6a 03                	push   $0x3
  8019cc:	e8 48 07 00 00       	call   802119 <cprintf_colored>
  8019d1:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  8019d4:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		freeFrames = sys_calculate_free_frames() ;
  8019db:	e8 99 1e 00 00       	call   803879 <sys_calculate_free_frames>
  8019e0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019e3:	e8 dc 1e 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  8019e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 size = USER_HEAP_MAX - pagealloc_start - PAGE_SIZE + 1;
  8019eb:	b8 01 f0 ff 9f       	mov    $0x9ffff001,%eax
  8019f0:	2b 45 e8             	sub    -0x18(%ebp),%eax
  8019f3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		y = smalloc("y", size, 1);
  8019f6:	83 ec 04             	sub    $0x4,%esp
  8019f9:	6a 01                	push   $0x1
  8019fb:	ff 75 cc             	pushl  -0x34(%ebp)
  8019fe:	68 64 52 80 00       	push   $0x805264
  801a03:	e8 dc 1c 00 00       	call   8036e4 <smalloc>
  801a08:	83 c4 10             	add    $0x10,%esp
  801a0b:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801a0e:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801a12:	74 19                	je     801a2d <_main+0x33f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the SHARED area limit and the corresponding error is not returned!!");}
  801a14:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a1b:	83 ec 08             	sub    $0x8,%esp
  801a1e:	68 68 52 80 00       	push   $0x805268
  801a23:	6a 0c                	push   $0xc
  801a25:	e8 ef 06 00 00       	call   802119 <cprintf_colored>
  801a2a:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801a2d:	e8 47 1e 00 00       	call   803879 <sys_calculate_free_frames>
  801a32:	89 c2                	mov    %eax,%edx
  801a34:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801a37:	39 c2                	cmp    %eax,%edx
  801a39:	74 19                	je     801a54 <_main+0x366>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the SHARED area limit");}
  801a3b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a42:	83 ec 08             	sub    $0x8,%esp
  801a45:	68 dc 52 80 00       	push   $0x8052dc
  801a4a:	6a 0c                	push   $0xc
  801a4c:	e8 c8 06 00 00       	call   802119 <cprintf_colored>
  801a51:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a54:	e8 6b 1e 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  801a59:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801a5c:	74 19                	je     801a77 <_main+0x389>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801a5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a65:	83 ec 08             	sub    $0x8,%esp
  801a68:	68 e8 50 80 00       	push   $0x8050e8
  801a6d:	6a 0c                	push   $0xc
  801a6f:	e8 a5 06 00 00       	call   802119 <cprintf_colored>
  801a74:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801a77:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a7b:	74 04                	je     801a81 <_main+0x393>
  801a7d:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
  801a81:	83 ec 08             	sub    $0x8,%esp
  801a84:	68 50 53 80 00       	push   $0x805350
  801a89:	6a 03                	push   $0x3
  801a8b:	e8 89 06 00 00       	call   802119 <cprintf_colored>
  801a90:	83 c4 10             	add    $0x10,%esp
	is_correct = 1;
  801a93:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801a9a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa1:	eb 2b                	jmp    801ace <_main+0x3e0>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
  801aa3:	83 ec 08             	sub    $0x8,%esp
  801aa6:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801aa9:	50                   	push   %eax
  801aaa:	ff 75 ec             	pushl  -0x14(%ebp)
  801aad:	e8 68 12 00 00       	call   802d1a <ltostr>
  801ab2:	83 c4 10             	add    $0x10,%esp
			y = smalloc(name, 4, 1);
  801ab5:	83 ec 04             	sub    $0x4,%esp
  801ab8:	6a 01                	push   $0x1
  801aba:	6a 04                	push   $0x4
  801abc:	8d 45 84             	lea    -0x7c(%ebp),%eax
  801abf:	50                   	push   %eax
  801ac0:	e8 1f 1c 00 00       	call   8036e4 <smalloc>
  801ac5:	83 c4 10             	add    $0x10,%esp
  801ac8:	89 45 c8             	mov    %eax,-0x38(%ebp)

	cprintf_colored(TEXT_cyan, "\n%~STEP D: check exceeding the number of allowed share handles... [20%]\n\n");
	is_correct = 1;
	{
		//Fill-up the share handles
		for (int i = 0; i < SHARE_MAX_HANDLES - 1; ++i)
  801acb:	ff 45 ec             	incl   -0x14(%ebp)
  801ace:	83 7d ec 1e          	cmpl   $0x1e,-0x14(%ebp)
  801ad2:	7e cf                	jle    801aa3 <_main+0x3b5>
		{
			char name[NAMELEN] ;
			ltostr(i, name);
			y = smalloc(name, 4, 1);
		}
		cprintf("free share handles = %d\n", LIST_SIZE(&(myEnv->shareHandles.share_handles_list)));
  801ad4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ad9:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801adf:	83 ec 08             	sub    $0x8,%esp
  801ae2:	50                   	push   %eax
  801ae3:	68 9a 53 80 00       	push   $0x80539a
  801ae8:	e8 ff 05 00 00       	call   8020ec <cprintf>
  801aed:	83 c4 10             	add    $0x10,%esp
		freeFrames = sys_calculate_free_frames() ;
  801af0:	e8 84 1d 00 00       	call   803879 <sys_calculate_free_frames>
  801af5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801af8:	e8 c7 1d 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  801afd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		y = smalloc("ExtraVar", 5, 1);
  801b00:	83 ec 04             	sub    $0x4,%esp
  801b03:	6a 01                	push   $0x1
  801b05:	6a 05                	push   $0x5
  801b07:	68 b3 53 80 00       	push   $0x8053b3
  801b0c:	e8 d3 1b 00 00       	call   8036e4 <smalloc>
  801b11:	83 c4 10             	add    $0x10,%esp
  801b14:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (y != NULL)
  801b17:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  801b1b:	74 19                	je     801b36 <_main+0x448>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Trying to create a shared object that exceed the number of allowed share handles!!");}
  801b1d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b24:	83 ec 08             	sub    $0x8,%esp
  801b27:	68 bc 53 80 00       	push   $0x8053bc
  801b2c:	6a 0c                	push   $0xc
  801b2e:	e8 e6 05 00 00       	call   802119 <cprintf_colored>
  801b33:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - sys_calculate_free_frames()) !=  0)
  801b36:	e8 3e 1d 00 00       	call   803879 <sys_calculate_free_frames>
  801b3b:	89 c2                	mov    %eax,%edx
  801b3d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801b40:	39 c2                	cmp    %eax,%edx
  801b42:	74 19                	je     801b5d <_main+0x46f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong allocation: make sure that you don't allocate any memory if the shared object exceed the # share handles");}
  801b44:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b4b:	83 ec 08             	sub    $0x8,%esp
  801b4e:	68 14 54 80 00       	push   $0x805414
  801b53:	6a 0c                	push   $0xc
  801b55:	e8 bf 05 00 00       	call   802119 <cprintf_colored>
  801b5a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801b5d:	e8 62 1d 00 00       	call   8038c4 <sys_pf_calculate_allocated_pages>
  801b62:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801b65:	74 19                	je     801b80 <_main+0x492>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Wrong page file allocation: ");}
  801b67:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b6e:	83 ec 08             	sub    $0x8,%esp
  801b71:	68 e8 50 80 00       	push   $0x8050e8
  801b76:	6a 0c                	push   $0xc
  801b78:	e8 9c 05 00 00       	call   802119 <cprintf_colored>
  801b7d:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)	eval+=20;
  801b80:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801b84:	74 04                	je     801b8a <_main+0x49c>
  801b86:	83 45 f4 14          	addl   $0x14,-0xc(%ebp)

	cprintf_colored(TEXT_light_green, "%~\nTest of Shared Variables [Create & Get: Special Cases] completed. Eval = %d%%\n\n", eval);
  801b8a:	83 ec 04             	sub    $0x4,%esp
  801b8d:	ff 75 f4             	pushl  -0xc(%ebp)
  801b90:	68 88 54 80 00       	push   $0x805488
  801b95:	6a 0a                	push   $0xa
  801b97:	e8 7d 05 00 00       	call   802119 <cprintf_colored>
  801b9c:	83 c4 10             	add    $0x10,%esp

}
  801b9f:	90                   	nop
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
  801ba5:	57                   	push   %edi
  801ba6:	56                   	push   %esi
  801ba7:	53                   	push   %ebx
  801ba8:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801bae:	e8 8e 1e 00 00       	call   803a41 <sys_getenvindex>
  801bb3:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801bb6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801bb9:	89 d0                	mov    %edx,%eax
  801bbb:	c1 e0 03             	shl    $0x3,%eax
  801bbe:	01 d0                	add    %edx,%eax
  801bc0:	c1 e0 06             	shl    $0x6,%eax
  801bc3:	01 d0                	add    %edx,%eax
  801bc5:	c1 e0 03             	shl    $0x3,%eax
  801bc8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801bcd:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801bd2:	a1 38 62 94 00       	mov    0x946238,%eax
  801bd7:	8a 40 10             	mov    0x10(%eax),%al
  801bda:	84 c0                	test   %al,%al
  801bdc:	74 0d                	je     801beb <libmain+0x49>
		binaryname = myEnv->prog_name;
  801bde:	a1 38 62 94 00       	mov    0x946238,%eax
  801be3:	83 c0 10             	add    $0x10,%eax
  801be6:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801beb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bef:	7e 0a                	jle    801bfb <libmain+0x59>
		binaryname = argv[0];
  801bf1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf4:	8b 00                	mov    (%eax),%eax
  801bf6:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801bfb:	83 ec 08             	sub    $0x8,%esp
  801bfe:	ff 75 0c             	pushl  0xc(%ebp)
  801c01:	ff 75 08             	pushl  0x8(%ebp)
  801c04:	e8 e5 fa ff ff       	call   8016ee <_main>
  801c09:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801c0c:	a1 00 60 80 00       	mov    0x806000,%eax
  801c11:	85 c0                	test   %eax,%eax
  801c13:	0f 84 d3 01 00 00    	je     801dec <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801c19:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c1f:	bb 57 56 80 00       	mov    $0x805657,%ebx
  801c24:	ba 0e 00 00 00       	mov    $0xe,%edx
  801c29:	89 c7                	mov    %eax,%edi
  801c2b:	89 de                	mov    %ebx,%esi
  801c2d:	89 d1                	mov    %edx,%ecx
  801c2f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c31:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801c37:	b9 56 00 00 00       	mov    $0x56,%ecx
  801c3c:	b0 00                	mov    $0x0,%al
  801c3e:	89 d7                	mov    %edx,%edi
  801c40:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801c42:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801c49:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801c4c:	83 ec 08             	sub    $0x8,%esp
  801c4f:	50                   	push   %eax
  801c50:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801c56:	50                   	push   %eax
  801c57:	e8 e5 1f 00 00       	call   803c41 <sys_utilities>
  801c5c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801c5f:	e8 65 1b 00 00       	call   8037c9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801c64:	83 ec 0c             	sub    $0xc,%esp
  801c67:	68 f4 54 80 00       	push   $0x8054f4
  801c6c:	e8 7b 04 00 00       	call   8020ec <cprintf>
  801c71:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801c74:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801c77:	85 c0                	test   %eax,%eax
  801c79:	74 58                	je     801cd3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801c7b:	e8 df 1f 00 00       	call   803c5f <sys_get_optimal_num_faults>
  801c80:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801c83:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801c89:	bb bb 56 80 00       	mov    $0x8056bb,%ebx
  801c8e:	ba 11 00 00 00       	mov    $0x11,%edx
  801c93:	89 c7                	mov    %eax,%edi
  801c95:	89 de                	mov    %ebx,%esi
  801c97:	89 d1                	mov    %edx,%ecx
  801c99:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801c9b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801c9e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801ca3:	b0 00                	mov    $0x0,%al
  801ca5:	89 d7                	mov    %edx,%edi
  801ca7:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	ff 75 dc             	pushl  -0x24(%ebp)
  801caf:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801cb5:	50                   	push   %eax
  801cb6:	e8 86 1f 00 00       	call   803c41 <sys_utilities>
  801cbb:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801cbe:	83 ec 08             	sub    $0x8,%esp
  801cc1:	ff 75 dc             	pushl  -0x24(%ebp)
  801cc4:	68 1c 55 80 00       	push   $0x80551c
  801cc9:	e8 1e 04 00 00       	call   8020ec <cprintf>
  801cce:	83 c4 10             	add    $0x10,%esp
  801cd1:	eb 59                	jmp    801d2c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801cd3:	a1 38 62 94 00       	mov    0x946238,%eax
  801cd8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801cde:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801ce9:	83 ec 04             	sub    $0x4,%esp
  801cec:	52                   	push   %edx
  801ced:	50                   	push   %eax
  801cee:	68 40 55 80 00       	push   $0x805540
  801cf3:	e8 f4 03 00 00       	call   8020ec <cprintf>
  801cf8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801cfb:	a1 38 62 94 00       	mov    0x946238,%eax
  801d00:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801d06:	a1 38 62 94 00       	mov    0x946238,%eax
  801d0b:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801d11:	a1 38 62 94 00       	mov    0x946238,%eax
  801d16:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801d1c:	51                   	push   %ecx
  801d1d:	52                   	push   %edx
  801d1e:	50                   	push   %eax
  801d1f:	68 6c 55 80 00       	push   $0x80556c
  801d24:	e8 c3 03 00 00       	call   8020ec <cprintf>
  801d29:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801d2c:	a1 38 62 94 00       	mov    0x946238,%eax
  801d31:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801d37:	83 ec 08             	sub    $0x8,%esp
  801d3a:	50                   	push   %eax
  801d3b:	68 c9 55 80 00       	push   $0x8055c9
  801d40:	e8 a7 03 00 00       	call   8020ec <cprintf>
  801d45:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801d48:	83 ec 0c             	sub    $0xc,%esp
  801d4b:	68 e2 55 80 00       	push   $0x8055e2
  801d50:	e8 97 03 00 00       	call   8020ec <cprintf>
  801d55:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d58:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801d5f:	eb 28                	jmp    801d89 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801d61:	a1 38 62 94 00       	mov    0x946238,%eax
  801d66:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801d69:	81 c2 74 04 00 00    	add    $0x474,%edx
  801d6f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801d72:	83 ec 04             	sub    $0x4,%esp
  801d75:	50                   	push   %eax
  801d76:	ff 75 e4             	pushl  -0x1c(%ebp)
  801d79:	68 fe 55 80 00       	push   $0x8055fe
  801d7e:	e8 69 03 00 00       	call   8020ec <cprintf>
  801d83:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801d86:	ff 45 e4             	incl   -0x1c(%ebp)
  801d89:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801d8d:	7e d2                	jle    801d61 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801d8f:	83 ec 0c             	sub    $0xc,%esp
  801d92:	68 0d 56 80 00       	push   $0x80560d
  801d97:	e8 50 03 00 00       	call   8020ec <cprintf>
  801d9c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801d9f:	a1 38 62 94 00       	mov    0x946238,%eax
  801da4:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801daa:	83 ec 08             	sub    $0x8,%esp
  801dad:	50                   	push   %eax
  801dae:	68 14 56 80 00       	push   $0x805614
  801db3:	e8 34 03 00 00       	call   8020ec <cprintf>
  801db8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801dbb:	a1 38 62 94 00       	mov    0x946238,%eax
  801dc0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801dc6:	83 ec 08             	sub    $0x8,%esp
  801dc9:	50                   	push   %eax
  801dca:	68 34 56 80 00       	push   $0x805634
  801dcf:	e8 18 03 00 00       	call   8020ec <cprintf>
  801dd4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801dd7:	83 ec 0c             	sub    $0xc,%esp
  801dda:	68 f4 54 80 00       	push   $0x8054f4
  801ddf:	e8 08 03 00 00       	call   8020ec <cprintf>
  801de4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801de7:	e8 f7 19 00 00       	call   8037e3 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801dec:	e8 1f 00 00 00       	call   801e10 <exit>
}
  801df1:	90                   	nop
  801df2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801df5:	5b                   	pop    %ebx
  801df6:	5e                   	pop    %esi
  801df7:	5f                   	pop    %edi
  801df8:	5d                   	pop    %ebp
  801df9:	c3                   	ret    

00801dfa <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801e00:	83 ec 0c             	sub    $0xc,%esp
  801e03:	6a 00                	push   $0x0
  801e05:	e8 03 1c 00 00       	call   803a0d <sys_destroy_env>
  801e0a:	83 c4 10             	add    $0x10,%esp
}
  801e0d:	90                   	nop
  801e0e:	c9                   	leave  
  801e0f:	c3                   	ret    

00801e10 <exit>:

void
exit(void)
{
  801e10:	55                   	push   %ebp
  801e11:	89 e5                	mov    %esp,%ebp
  801e13:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801e16:	e8 58 1c 00 00       	call   803a73 <sys_exit_env>
}
  801e1b:	90                   	nop
  801e1c:	c9                   	leave  
  801e1d:	c3                   	ret    

00801e1e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801e1e:	55                   	push   %ebp
  801e1f:	89 e5                	mov    %esp,%ebp
  801e21:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801e24:	8d 45 10             	lea    0x10(%ebp),%eax
  801e27:	83 c0 04             	add    $0x4,%eax
  801e2a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801e2d:	a1 28 63 94 00       	mov    0x946328,%eax
  801e32:	85 c0                	test   %eax,%eax
  801e34:	74 16                	je     801e4c <_panic+0x2e>
		cprintf("%s: ", argv0);
  801e36:	a1 28 63 94 00       	mov    0x946328,%eax
  801e3b:	83 ec 08             	sub    $0x8,%esp
  801e3e:	50                   	push   %eax
  801e3f:	68 20 57 80 00       	push   $0x805720
  801e44:	e8 a3 02 00 00       	call   8020ec <cprintf>
  801e49:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801e4c:	a1 04 60 80 00       	mov    0x806004,%eax
  801e51:	83 ec 0c             	sub    $0xc,%esp
  801e54:	ff 75 0c             	pushl  0xc(%ebp)
  801e57:	ff 75 08             	pushl  0x8(%ebp)
  801e5a:	50                   	push   %eax
  801e5b:	68 28 57 80 00       	push   $0x805728
  801e60:	6a 74                	push   $0x74
  801e62:	e8 b2 02 00 00       	call   802119 <cprintf_colored>
  801e67:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801e6a:	8b 45 10             	mov    0x10(%ebp),%eax
  801e6d:	83 ec 08             	sub    $0x8,%esp
  801e70:	ff 75 f4             	pushl  -0xc(%ebp)
  801e73:	50                   	push   %eax
  801e74:	e8 04 02 00 00       	call   80207d <vcprintf>
  801e79:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801e7c:	83 ec 08             	sub    $0x8,%esp
  801e7f:	6a 00                	push   $0x0
  801e81:	68 50 57 80 00       	push   $0x805750
  801e86:	e8 f2 01 00 00       	call   80207d <vcprintf>
  801e8b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801e8e:	e8 7d ff ff ff       	call   801e10 <exit>

	// should not return here
	while (1) ;
  801e93:	eb fe                	jmp    801e93 <_panic+0x75>

00801e95 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801e95:	55                   	push   %ebp
  801e96:	89 e5                	mov    %esp,%ebp
  801e98:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801e9b:	a1 38 62 94 00       	mov    0x946238,%eax
  801ea0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ea6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ea9:	39 c2                	cmp    %eax,%edx
  801eab:	74 14                	je     801ec1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801ead:	83 ec 04             	sub    $0x4,%esp
  801eb0:	68 54 57 80 00       	push   $0x805754
  801eb5:	6a 26                	push   $0x26
  801eb7:	68 a0 57 80 00       	push   $0x8057a0
  801ebc:	e8 5d ff ff ff       	call   801e1e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ec1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801ec8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ecf:	e9 c5 00 00 00       	jmp    801f99 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801ed4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ede:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee1:	01 d0                	add    %edx,%eax
  801ee3:	8b 00                	mov    (%eax),%eax
  801ee5:	85 c0                	test   %eax,%eax
  801ee7:	75 08                	jne    801ef1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801ee9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801eec:	e9 a5 00 00 00       	jmp    801f96 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ef1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801ef8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801eff:	eb 69                	jmp    801f6a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801f01:	a1 38 62 94 00       	mov    0x946238,%eax
  801f06:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801f0c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f0f:	89 d0                	mov    %edx,%eax
  801f11:	01 c0                	add    %eax,%eax
  801f13:	01 d0                	add    %edx,%eax
  801f15:	c1 e0 03             	shl    $0x3,%eax
  801f18:	01 c8                	add    %ecx,%eax
  801f1a:	8a 40 04             	mov    0x4(%eax),%al
  801f1d:	84 c0                	test   %al,%al
  801f1f:	75 46                	jne    801f67 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f21:	a1 38 62 94 00       	mov    0x946238,%eax
  801f26:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801f2c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801f2f:	89 d0                	mov    %edx,%eax
  801f31:	01 c0                	add    %eax,%eax
  801f33:	01 d0                	add    %edx,%eax
  801f35:	c1 e0 03             	shl    $0x3,%eax
  801f38:	01 c8                	add    %ecx,%eax
  801f3a:	8b 00                	mov    (%eax),%eax
  801f3c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801f3f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f42:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801f47:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801f53:	8b 45 08             	mov    0x8(%ebp),%eax
  801f56:	01 c8                	add    %ecx,%eax
  801f58:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801f5a:	39 c2                	cmp    %eax,%edx
  801f5c:	75 09                	jne    801f67 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801f5e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801f65:	eb 15                	jmp    801f7c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801f67:	ff 45 e8             	incl   -0x18(%ebp)
  801f6a:	a1 38 62 94 00       	mov    0x946238,%eax
  801f6f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801f75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801f78:	39 c2                	cmp    %eax,%edx
  801f7a:	77 85                	ja     801f01 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801f7c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801f80:	75 14                	jne    801f96 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801f82:	83 ec 04             	sub    $0x4,%esp
  801f85:	68 ac 57 80 00       	push   $0x8057ac
  801f8a:	6a 3a                	push   $0x3a
  801f8c:	68 a0 57 80 00       	push   $0x8057a0
  801f91:	e8 88 fe ff ff       	call   801e1e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801f96:	ff 45 f0             	incl   -0x10(%ebp)
  801f99:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801f9f:	0f 8c 2f ff ff ff    	jl     801ed4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801fa5:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fac:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801fb3:	eb 26                	jmp    801fdb <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801fb5:	a1 38 62 94 00       	mov    0x946238,%eax
  801fba:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801fc0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fc3:	89 d0                	mov    %edx,%eax
  801fc5:	01 c0                	add    %eax,%eax
  801fc7:	01 d0                	add    %edx,%eax
  801fc9:	c1 e0 03             	shl    $0x3,%eax
  801fcc:	01 c8                	add    %ecx,%eax
  801fce:	8a 40 04             	mov    0x4(%eax),%al
  801fd1:	3c 01                	cmp    $0x1,%al
  801fd3:	75 03                	jne    801fd8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801fd5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801fd8:	ff 45 e0             	incl   -0x20(%ebp)
  801fdb:	a1 38 62 94 00       	mov    0x946238,%eax
  801fe0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801fe6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801fe9:	39 c2                	cmp    %eax,%edx
  801feb:	77 c8                	ja     801fb5 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801fed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801ff3:	74 14                	je     802009 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801ff5:	83 ec 04             	sub    $0x4,%esp
  801ff8:	68 00 58 80 00       	push   $0x805800
  801ffd:	6a 44                	push   $0x44
  801fff:	68 a0 57 80 00       	push   $0x8057a0
  802004:	e8 15 fe ff ff       	call   801e1e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802009:	90                   	nop
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
  80200f:	53                   	push   %ebx
  802010:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  802013:	8b 45 0c             	mov    0xc(%ebp),%eax
  802016:	8b 00                	mov    (%eax),%eax
  802018:	8d 48 01             	lea    0x1(%eax),%ecx
  80201b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80201e:	89 0a                	mov    %ecx,(%edx)
  802020:	8b 55 08             	mov    0x8(%ebp),%edx
  802023:	88 d1                	mov    %dl,%cl
  802025:	8b 55 0c             	mov    0xc(%ebp),%edx
  802028:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  80202c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80202f:	8b 00                	mov    (%eax),%eax
  802031:	3d ff 00 00 00       	cmp    $0xff,%eax
  802036:	75 30                	jne    802068 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802038:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  80203e:	a0 40 62 94 00       	mov    0x946240,%al
  802043:	0f b6 c0             	movzbl %al,%eax
  802046:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802049:	8b 09                	mov    (%ecx),%ecx
  80204b:	89 cb                	mov    %ecx,%ebx
  80204d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802050:	83 c1 08             	add    $0x8,%ecx
  802053:	52                   	push   %edx
  802054:	50                   	push   %eax
  802055:	53                   	push   %ebx
  802056:	51                   	push   %ecx
  802057:	e8 29 17 00 00       	call   803785 <sys_cputs>
  80205c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  80205f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802062:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802068:	8b 45 0c             	mov    0xc(%ebp),%eax
  80206b:	8b 40 04             	mov    0x4(%eax),%eax
  80206e:	8d 50 01             	lea    0x1(%eax),%edx
  802071:	8b 45 0c             	mov    0xc(%ebp),%eax
  802074:	89 50 04             	mov    %edx,0x4(%eax)
}
  802077:	90                   	nop
  802078:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80207b:	c9                   	leave  
  80207c:	c3                   	ret    

0080207d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  80207d:	55                   	push   %ebp
  80207e:	89 e5                	mov    %esp,%ebp
  802080:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802086:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  80208d:	00 00 00 
	b.cnt = 0;
  802090:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  802097:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80209a:	ff 75 0c             	pushl  0xc(%ebp)
  80209d:	ff 75 08             	pushl  0x8(%ebp)
  8020a0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020a6:	50                   	push   %eax
  8020a7:	68 0c 20 80 00       	push   $0x80200c
  8020ac:	e8 5a 02 00 00       	call   80230b <vprintfmt>
  8020b1:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8020b4:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  8020ba:	a0 40 62 94 00       	mov    0x946240,%al
  8020bf:	0f b6 c0             	movzbl %al,%eax
  8020c2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8020c8:	52                   	push   %edx
  8020c9:	50                   	push   %eax
  8020ca:	51                   	push   %ecx
  8020cb:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8020d1:	83 c0 08             	add    $0x8,%eax
  8020d4:	50                   	push   %eax
  8020d5:	e8 ab 16 00 00       	call   803785 <sys_cputs>
  8020da:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8020dd:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  8020e4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8020ea:	c9                   	leave  
  8020eb:	c3                   	ret    

008020ec <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8020ec:	55                   	push   %ebp
  8020ed:	89 e5                	mov    %esp,%ebp
  8020ef:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8020f2:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8020f9:	8d 45 0c             	lea    0xc(%ebp),%eax
  8020fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8020ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802102:	83 ec 08             	sub    $0x8,%esp
  802105:	ff 75 f4             	pushl  -0xc(%ebp)
  802108:	50                   	push   %eax
  802109:	e8 6f ff ff ff       	call   80207d <vcprintf>
  80210e:	83 c4 10             	add    $0x10,%esp
  802111:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  802114:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802117:	c9                   	leave  
  802118:	c3                   	ret    

00802119 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802119:	55                   	push   %ebp
  80211a:	89 e5                	mov    %esp,%ebp
  80211c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  80211f:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802126:	8b 45 08             	mov    0x8(%ebp),%eax
  802129:	c1 e0 08             	shl    $0x8,%eax
  80212c:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  802131:	8d 45 0c             	lea    0xc(%ebp),%eax
  802134:	83 c0 04             	add    $0x4,%eax
  802137:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  80213a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80213d:	83 ec 08             	sub    $0x8,%esp
  802140:	ff 75 f4             	pushl  -0xc(%ebp)
  802143:	50                   	push   %eax
  802144:	e8 34 ff ff ff       	call   80207d <vcprintf>
  802149:	83 c4 10             	add    $0x10,%esp
  80214c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  80214f:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  802156:	07 00 00 

	return cnt;
  802159:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80215c:	c9                   	leave  
  80215d:	c3                   	ret    

0080215e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  80215e:	55                   	push   %ebp
  80215f:	89 e5                	mov    %esp,%ebp
  802161:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802164:	e8 60 16 00 00       	call   8037c9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802169:	8d 45 0c             	lea    0xc(%ebp),%eax
  80216c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  80216f:	8b 45 08             	mov    0x8(%ebp),%eax
  802172:	83 ec 08             	sub    $0x8,%esp
  802175:	ff 75 f4             	pushl  -0xc(%ebp)
  802178:	50                   	push   %eax
  802179:	e8 ff fe ff ff       	call   80207d <vcprintf>
  80217e:	83 c4 10             	add    $0x10,%esp
  802181:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802184:	e8 5a 16 00 00       	call   8037e3 <sys_unlock_cons>
	return cnt;
  802189:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80218c:	c9                   	leave  
  80218d:	c3                   	ret    

0080218e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  80218e:	55                   	push   %ebp
  80218f:	89 e5                	mov    %esp,%ebp
  802191:	53                   	push   %ebx
  802192:	83 ec 14             	sub    $0x14,%esp
  802195:	8b 45 10             	mov    0x10(%ebp),%eax
  802198:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80219b:	8b 45 14             	mov    0x14(%ebp),%eax
  80219e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8021a1:	8b 45 18             	mov    0x18(%ebp),%eax
  8021a4:	ba 00 00 00 00       	mov    $0x0,%edx
  8021a9:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8021ac:	77 55                	ja     802203 <printnum+0x75>
  8021ae:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8021b1:	72 05                	jb     8021b8 <printnum+0x2a>
  8021b3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8021b6:	77 4b                	ja     802203 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8021b8:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8021bb:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8021be:	8b 45 18             	mov    0x18(%ebp),%eax
  8021c1:	ba 00 00 00 00       	mov    $0x0,%edx
  8021c6:	52                   	push   %edx
  8021c7:	50                   	push   %eax
  8021c8:	ff 75 f4             	pushl  -0xc(%ebp)
  8021cb:	ff 75 f0             	pushl  -0x10(%ebp)
  8021ce:	e8 25 22 00 00       	call   8043f8 <__udivdi3>
  8021d3:	83 c4 10             	add    $0x10,%esp
  8021d6:	83 ec 04             	sub    $0x4,%esp
  8021d9:	ff 75 20             	pushl  0x20(%ebp)
  8021dc:	53                   	push   %ebx
  8021dd:	ff 75 18             	pushl  0x18(%ebp)
  8021e0:	52                   	push   %edx
  8021e1:	50                   	push   %eax
  8021e2:	ff 75 0c             	pushl  0xc(%ebp)
  8021e5:	ff 75 08             	pushl  0x8(%ebp)
  8021e8:	e8 a1 ff ff ff       	call   80218e <printnum>
  8021ed:	83 c4 20             	add    $0x20,%esp
  8021f0:	eb 1a                	jmp    80220c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8021f2:	83 ec 08             	sub    $0x8,%esp
  8021f5:	ff 75 0c             	pushl  0xc(%ebp)
  8021f8:	ff 75 20             	pushl  0x20(%ebp)
  8021fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fe:	ff d0                	call   *%eax
  802200:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  802203:	ff 4d 1c             	decl   0x1c(%ebp)
  802206:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  80220a:	7f e6                	jg     8021f2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  80220c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  80220f:	bb 00 00 00 00       	mov    $0x0,%ebx
  802214:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802217:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80221a:	53                   	push   %ebx
  80221b:	51                   	push   %ecx
  80221c:	52                   	push   %edx
  80221d:	50                   	push   %eax
  80221e:	e8 e5 22 00 00       	call   804508 <__umoddi3>
  802223:	83 c4 10             	add    $0x10,%esp
  802226:	05 74 5a 80 00       	add    $0x805a74,%eax
  80222b:	8a 00                	mov    (%eax),%al
  80222d:	0f be c0             	movsbl %al,%eax
  802230:	83 ec 08             	sub    $0x8,%esp
  802233:	ff 75 0c             	pushl  0xc(%ebp)
  802236:	50                   	push   %eax
  802237:	8b 45 08             	mov    0x8(%ebp),%eax
  80223a:	ff d0                	call   *%eax
  80223c:	83 c4 10             	add    $0x10,%esp
}
  80223f:	90                   	nop
  802240:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802243:	c9                   	leave  
  802244:	c3                   	ret    

00802245 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  802245:	55                   	push   %ebp
  802246:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802248:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80224c:	7e 1c                	jle    80226a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  80224e:	8b 45 08             	mov    0x8(%ebp),%eax
  802251:	8b 00                	mov    (%eax),%eax
  802253:	8d 50 08             	lea    0x8(%eax),%edx
  802256:	8b 45 08             	mov    0x8(%ebp),%eax
  802259:	89 10                	mov    %edx,(%eax)
  80225b:	8b 45 08             	mov    0x8(%ebp),%eax
  80225e:	8b 00                	mov    (%eax),%eax
  802260:	83 e8 08             	sub    $0x8,%eax
  802263:	8b 50 04             	mov    0x4(%eax),%edx
  802266:	8b 00                	mov    (%eax),%eax
  802268:	eb 40                	jmp    8022aa <getuint+0x65>
	else if (lflag)
  80226a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80226e:	74 1e                	je     80228e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802270:	8b 45 08             	mov    0x8(%ebp),%eax
  802273:	8b 00                	mov    (%eax),%eax
  802275:	8d 50 04             	lea    0x4(%eax),%edx
  802278:	8b 45 08             	mov    0x8(%ebp),%eax
  80227b:	89 10                	mov    %edx,(%eax)
  80227d:	8b 45 08             	mov    0x8(%ebp),%eax
  802280:	8b 00                	mov    (%eax),%eax
  802282:	83 e8 04             	sub    $0x4,%eax
  802285:	8b 00                	mov    (%eax),%eax
  802287:	ba 00 00 00 00       	mov    $0x0,%edx
  80228c:	eb 1c                	jmp    8022aa <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  80228e:	8b 45 08             	mov    0x8(%ebp),%eax
  802291:	8b 00                	mov    (%eax),%eax
  802293:	8d 50 04             	lea    0x4(%eax),%edx
  802296:	8b 45 08             	mov    0x8(%ebp),%eax
  802299:	89 10                	mov    %edx,(%eax)
  80229b:	8b 45 08             	mov    0x8(%ebp),%eax
  80229e:	8b 00                	mov    (%eax),%eax
  8022a0:	83 e8 04             	sub    $0x4,%eax
  8022a3:	8b 00                	mov    (%eax),%eax
  8022a5:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8022aa:	5d                   	pop    %ebp
  8022ab:	c3                   	ret    

008022ac <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8022ac:	55                   	push   %ebp
  8022ad:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8022af:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8022b3:	7e 1c                	jle    8022d1 <getint+0x25>
		return va_arg(*ap, long long);
  8022b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b8:	8b 00                	mov    (%eax),%eax
  8022ba:	8d 50 08             	lea    0x8(%eax),%edx
  8022bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c0:	89 10                	mov    %edx,(%eax)
  8022c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c5:	8b 00                	mov    (%eax),%eax
  8022c7:	83 e8 08             	sub    $0x8,%eax
  8022ca:	8b 50 04             	mov    0x4(%eax),%edx
  8022cd:	8b 00                	mov    (%eax),%eax
  8022cf:	eb 38                	jmp    802309 <getint+0x5d>
	else if (lflag)
  8022d1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022d5:	74 1a                	je     8022f1 <getint+0x45>
		return va_arg(*ap, long);
  8022d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8022da:	8b 00                	mov    (%eax),%eax
  8022dc:	8d 50 04             	lea    0x4(%eax),%edx
  8022df:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e2:	89 10                	mov    %edx,(%eax)
  8022e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e7:	8b 00                	mov    (%eax),%eax
  8022e9:	83 e8 04             	sub    $0x4,%eax
  8022ec:	8b 00                	mov    (%eax),%eax
  8022ee:	99                   	cltd   
  8022ef:	eb 18                	jmp    802309 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8022f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f4:	8b 00                	mov    (%eax),%eax
  8022f6:	8d 50 04             	lea    0x4(%eax),%edx
  8022f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fc:	89 10                	mov    %edx,(%eax)
  8022fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802301:	8b 00                	mov    (%eax),%eax
  802303:	83 e8 04             	sub    $0x4,%eax
  802306:	8b 00                	mov    (%eax),%eax
  802308:	99                   	cltd   
}
  802309:	5d                   	pop    %ebp
  80230a:	c3                   	ret    

0080230b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  80230b:	55                   	push   %ebp
  80230c:	89 e5                	mov    %esp,%ebp
  80230e:	56                   	push   %esi
  80230f:	53                   	push   %ebx
  802310:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802313:	eb 17                	jmp    80232c <vprintfmt+0x21>
			if (ch == '\0')
  802315:	85 db                	test   %ebx,%ebx
  802317:	0f 84 c1 03 00 00    	je     8026de <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  80231d:	83 ec 08             	sub    $0x8,%esp
  802320:	ff 75 0c             	pushl  0xc(%ebp)
  802323:	53                   	push   %ebx
  802324:	8b 45 08             	mov    0x8(%ebp),%eax
  802327:	ff d0                	call   *%eax
  802329:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80232c:	8b 45 10             	mov    0x10(%ebp),%eax
  80232f:	8d 50 01             	lea    0x1(%eax),%edx
  802332:	89 55 10             	mov    %edx,0x10(%ebp)
  802335:	8a 00                	mov    (%eax),%al
  802337:	0f b6 d8             	movzbl %al,%ebx
  80233a:	83 fb 25             	cmp    $0x25,%ebx
  80233d:	75 d6                	jne    802315 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80233f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802343:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80234a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802351:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802358:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80235f:	8b 45 10             	mov    0x10(%ebp),%eax
  802362:	8d 50 01             	lea    0x1(%eax),%edx
  802365:	89 55 10             	mov    %edx,0x10(%ebp)
  802368:	8a 00                	mov    (%eax),%al
  80236a:	0f b6 d8             	movzbl %al,%ebx
  80236d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802370:	83 f8 5b             	cmp    $0x5b,%eax
  802373:	0f 87 3d 03 00 00    	ja     8026b6 <vprintfmt+0x3ab>
  802379:	8b 04 85 98 5a 80 00 	mov    0x805a98(,%eax,4),%eax
  802380:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802382:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802386:	eb d7                	jmp    80235f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802388:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80238c:	eb d1                	jmp    80235f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80238e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802395:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802398:	89 d0                	mov    %edx,%eax
  80239a:	c1 e0 02             	shl    $0x2,%eax
  80239d:	01 d0                	add    %edx,%eax
  80239f:	01 c0                	add    %eax,%eax
  8023a1:	01 d8                	add    %ebx,%eax
  8023a3:	83 e8 30             	sub    $0x30,%eax
  8023a6:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8023a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8023ac:	8a 00                	mov    (%eax),%al
  8023ae:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8023b1:	83 fb 2f             	cmp    $0x2f,%ebx
  8023b4:	7e 3e                	jle    8023f4 <vprintfmt+0xe9>
  8023b6:	83 fb 39             	cmp    $0x39,%ebx
  8023b9:	7f 39                	jg     8023f4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8023bb:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8023be:	eb d5                	jmp    802395 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8023c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8023c3:	83 c0 04             	add    $0x4,%eax
  8023c6:	89 45 14             	mov    %eax,0x14(%ebp)
  8023c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8023cc:	83 e8 04             	sub    $0x4,%eax
  8023cf:	8b 00                	mov    (%eax),%eax
  8023d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8023d4:	eb 1f                	jmp    8023f5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8023d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023da:	79 83                	jns    80235f <vprintfmt+0x54>
				width = 0;
  8023dc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8023e3:	e9 77 ff ff ff       	jmp    80235f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8023e8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8023ef:	e9 6b ff ff ff       	jmp    80235f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8023f4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8023f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f9:	0f 89 60 ff ff ff    	jns    80235f <vprintfmt+0x54>
				width = precision, precision = -1;
  8023ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802402:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802405:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80240c:	e9 4e ff ff ff       	jmp    80235f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802411:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  802414:	e9 46 ff ff ff       	jmp    80235f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802419:	8b 45 14             	mov    0x14(%ebp),%eax
  80241c:	83 c0 04             	add    $0x4,%eax
  80241f:	89 45 14             	mov    %eax,0x14(%ebp)
  802422:	8b 45 14             	mov    0x14(%ebp),%eax
  802425:	83 e8 04             	sub    $0x4,%eax
  802428:	8b 00                	mov    (%eax),%eax
  80242a:	83 ec 08             	sub    $0x8,%esp
  80242d:	ff 75 0c             	pushl  0xc(%ebp)
  802430:	50                   	push   %eax
  802431:	8b 45 08             	mov    0x8(%ebp),%eax
  802434:	ff d0                	call   *%eax
  802436:	83 c4 10             	add    $0x10,%esp
			break;
  802439:	e9 9b 02 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80243e:	8b 45 14             	mov    0x14(%ebp),%eax
  802441:	83 c0 04             	add    $0x4,%eax
  802444:	89 45 14             	mov    %eax,0x14(%ebp)
  802447:	8b 45 14             	mov    0x14(%ebp),%eax
  80244a:	83 e8 04             	sub    $0x4,%eax
  80244d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80244f:	85 db                	test   %ebx,%ebx
  802451:	79 02                	jns    802455 <vprintfmt+0x14a>
				err = -err;
  802453:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802455:	83 fb 64             	cmp    $0x64,%ebx
  802458:	7f 0b                	jg     802465 <vprintfmt+0x15a>
  80245a:	8b 34 9d e0 58 80 00 	mov    0x8058e0(,%ebx,4),%esi
  802461:	85 f6                	test   %esi,%esi
  802463:	75 19                	jne    80247e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802465:	53                   	push   %ebx
  802466:	68 85 5a 80 00       	push   $0x805a85
  80246b:	ff 75 0c             	pushl  0xc(%ebp)
  80246e:	ff 75 08             	pushl  0x8(%ebp)
  802471:	e8 70 02 00 00       	call   8026e6 <printfmt>
  802476:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802479:	e9 5b 02 00 00       	jmp    8026d9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80247e:	56                   	push   %esi
  80247f:	68 8e 5a 80 00       	push   $0x805a8e
  802484:	ff 75 0c             	pushl  0xc(%ebp)
  802487:	ff 75 08             	pushl  0x8(%ebp)
  80248a:	e8 57 02 00 00       	call   8026e6 <printfmt>
  80248f:	83 c4 10             	add    $0x10,%esp
			break;
  802492:	e9 42 02 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802497:	8b 45 14             	mov    0x14(%ebp),%eax
  80249a:	83 c0 04             	add    $0x4,%eax
  80249d:	89 45 14             	mov    %eax,0x14(%ebp)
  8024a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8024a3:	83 e8 04             	sub    $0x4,%eax
  8024a6:	8b 30                	mov    (%eax),%esi
  8024a8:	85 f6                	test   %esi,%esi
  8024aa:	75 05                	jne    8024b1 <vprintfmt+0x1a6>
				p = "(null)";
  8024ac:	be 91 5a 80 00       	mov    $0x805a91,%esi
			if (width > 0 && padc != '-')
  8024b1:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024b5:	7e 6d                	jle    802524 <vprintfmt+0x219>
  8024b7:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8024bb:	74 67                	je     802524 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8024bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8024c0:	83 ec 08             	sub    $0x8,%esp
  8024c3:	50                   	push   %eax
  8024c4:	56                   	push   %esi
  8024c5:	e8 1e 03 00 00       	call   8027e8 <strnlen>
  8024ca:	83 c4 10             	add    $0x10,%esp
  8024cd:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8024d0:	eb 16                	jmp    8024e8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8024d2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8024d6:	83 ec 08             	sub    $0x8,%esp
  8024d9:	ff 75 0c             	pushl  0xc(%ebp)
  8024dc:	50                   	push   %eax
  8024dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e0:	ff d0                	call   *%eax
  8024e2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8024e5:	ff 4d e4             	decl   -0x1c(%ebp)
  8024e8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024ec:	7f e4                	jg     8024d2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8024ee:	eb 34                	jmp    802524 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8024f0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8024f4:	74 1c                	je     802512 <vprintfmt+0x207>
  8024f6:	83 fb 1f             	cmp    $0x1f,%ebx
  8024f9:	7e 05                	jle    802500 <vprintfmt+0x1f5>
  8024fb:	83 fb 7e             	cmp    $0x7e,%ebx
  8024fe:	7e 12                	jle    802512 <vprintfmt+0x207>
					putch('?', putdat);
  802500:	83 ec 08             	sub    $0x8,%esp
  802503:	ff 75 0c             	pushl  0xc(%ebp)
  802506:	6a 3f                	push   $0x3f
  802508:	8b 45 08             	mov    0x8(%ebp),%eax
  80250b:	ff d0                	call   *%eax
  80250d:	83 c4 10             	add    $0x10,%esp
  802510:	eb 0f                	jmp    802521 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  802512:	83 ec 08             	sub    $0x8,%esp
  802515:	ff 75 0c             	pushl  0xc(%ebp)
  802518:	53                   	push   %ebx
  802519:	8b 45 08             	mov    0x8(%ebp),%eax
  80251c:	ff d0                	call   *%eax
  80251e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802521:	ff 4d e4             	decl   -0x1c(%ebp)
  802524:	89 f0                	mov    %esi,%eax
  802526:	8d 70 01             	lea    0x1(%eax),%esi
  802529:	8a 00                	mov    (%eax),%al
  80252b:	0f be d8             	movsbl %al,%ebx
  80252e:	85 db                	test   %ebx,%ebx
  802530:	74 24                	je     802556 <vprintfmt+0x24b>
  802532:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802536:	78 b8                	js     8024f0 <vprintfmt+0x1e5>
  802538:	ff 4d e0             	decl   -0x20(%ebp)
  80253b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80253f:	79 af                	jns    8024f0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802541:	eb 13                	jmp    802556 <vprintfmt+0x24b>
				putch(' ', putdat);
  802543:	83 ec 08             	sub    $0x8,%esp
  802546:	ff 75 0c             	pushl  0xc(%ebp)
  802549:	6a 20                	push   $0x20
  80254b:	8b 45 08             	mov    0x8(%ebp),%eax
  80254e:	ff d0                	call   *%eax
  802550:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802553:	ff 4d e4             	decl   -0x1c(%ebp)
  802556:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80255a:	7f e7                	jg     802543 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80255c:	e9 78 01 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802561:	83 ec 08             	sub    $0x8,%esp
  802564:	ff 75 e8             	pushl  -0x18(%ebp)
  802567:	8d 45 14             	lea    0x14(%ebp),%eax
  80256a:	50                   	push   %eax
  80256b:	e8 3c fd ff ff       	call   8022ac <getint>
  802570:	83 c4 10             	add    $0x10,%esp
  802573:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802576:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80257c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80257f:	85 d2                	test   %edx,%edx
  802581:	79 23                	jns    8025a6 <vprintfmt+0x29b>
				putch('-', putdat);
  802583:	83 ec 08             	sub    $0x8,%esp
  802586:	ff 75 0c             	pushl  0xc(%ebp)
  802589:	6a 2d                	push   $0x2d
  80258b:	8b 45 08             	mov    0x8(%ebp),%eax
  80258e:	ff d0                	call   *%eax
  802590:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802593:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802596:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802599:	f7 d8                	neg    %eax
  80259b:	83 d2 00             	adc    $0x0,%edx
  80259e:	f7 da                	neg    %edx
  8025a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025a3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8025a6:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025ad:	e9 bc 00 00 00       	jmp    80266e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8025b2:	83 ec 08             	sub    $0x8,%esp
  8025b5:	ff 75 e8             	pushl  -0x18(%ebp)
  8025b8:	8d 45 14             	lea    0x14(%ebp),%eax
  8025bb:	50                   	push   %eax
  8025bc:	e8 84 fc ff ff       	call   802245 <getuint>
  8025c1:	83 c4 10             	add    $0x10,%esp
  8025c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025c7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8025ca:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8025d1:	e9 98 00 00 00       	jmp    80266e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8025d6:	83 ec 08             	sub    $0x8,%esp
  8025d9:	ff 75 0c             	pushl  0xc(%ebp)
  8025dc:	6a 58                	push   $0x58
  8025de:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e1:	ff d0                	call   *%eax
  8025e3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025e6:	83 ec 08             	sub    $0x8,%esp
  8025e9:	ff 75 0c             	pushl  0xc(%ebp)
  8025ec:	6a 58                	push   $0x58
  8025ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f1:	ff d0                	call   *%eax
  8025f3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8025f6:	83 ec 08             	sub    $0x8,%esp
  8025f9:	ff 75 0c             	pushl  0xc(%ebp)
  8025fc:	6a 58                	push   $0x58
  8025fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802601:	ff d0                	call   *%eax
  802603:	83 c4 10             	add    $0x10,%esp
			break;
  802606:	e9 ce 00 00 00       	jmp    8026d9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80260b:	83 ec 08             	sub    $0x8,%esp
  80260e:	ff 75 0c             	pushl  0xc(%ebp)
  802611:	6a 30                	push   $0x30
  802613:	8b 45 08             	mov    0x8(%ebp),%eax
  802616:	ff d0                	call   *%eax
  802618:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80261b:	83 ec 08             	sub    $0x8,%esp
  80261e:	ff 75 0c             	pushl  0xc(%ebp)
  802621:	6a 78                	push   $0x78
  802623:	8b 45 08             	mov    0x8(%ebp),%eax
  802626:	ff d0                	call   *%eax
  802628:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80262b:	8b 45 14             	mov    0x14(%ebp),%eax
  80262e:	83 c0 04             	add    $0x4,%eax
  802631:	89 45 14             	mov    %eax,0x14(%ebp)
  802634:	8b 45 14             	mov    0x14(%ebp),%eax
  802637:	83 e8 04             	sub    $0x4,%eax
  80263a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80263c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80263f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802646:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80264d:	eb 1f                	jmp    80266e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80264f:	83 ec 08             	sub    $0x8,%esp
  802652:	ff 75 e8             	pushl  -0x18(%ebp)
  802655:	8d 45 14             	lea    0x14(%ebp),%eax
  802658:	50                   	push   %eax
  802659:	e8 e7 fb ff ff       	call   802245 <getuint>
  80265e:	83 c4 10             	add    $0x10,%esp
  802661:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802664:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802667:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80266e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802672:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802675:	83 ec 04             	sub    $0x4,%esp
  802678:	52                   	push   %edx
  802679:	ff 75 e4             	pushl  -0x1c(%ebp)
  80267c:	50                   	push   %eax
  80267d:	ff 75 f4             	pushl  -0xc(%ebp)
  802680:	ff 75 f0             	pushl  -0x10(%ebp)
  802683:	ff 75 0c             	pushl  0xc(%ebp)
  802686:	ff 75 08             	pushl  0x8(%ebp)
  802689:	e8 00 fb ff ff       	call   80218e <printnum>
  80268e:	83 c4 20             	add    $0x20,%esp
			break;
  802691:	eb 46                	jmp    8026d9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802693:	83 ec 08             	sub    $0x8,%esp
  802696:	ff 75 0c             	pushl  0xc(%ebp)
  802699:	53                   	push   %ebx
  80269a:	8b 45 08             	mov    0x8(%ebp),%eax
  80269d:	ff d0                	call   *%eax
  80269f:	83 c4 10             	add    $0x10,%esp
			break;
  8026a2:	eb 35                	jmp    8026d9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8026a4:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8026ab:	eb 2c                	jmp    8026d9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8026ad:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8026b4:	eb 23                	jmp    8026d9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8026b6:	83 ec 08             	sub    $0x8,%esp
  8026b9:	ff 75 0c             	pushl  0xc(%ebp)
  8026bc:	6a 25                	push   $0x25
  8026be:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c1:	ff d0                	call   *%eax
  8026c3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8026c6:	ff 4d 10             	decl   0x10(%ebp)
  8026c9:	eb 03                	jmp    8026ce <vprintfmt+0x3c3>
  8026cb:	ff 4d 10             	decl   0x10(%ebp)
  8026ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8026d1:	48                   	dec    %eax
  8026d2:	8a 00                	mov    (%eax),%al
  8026d4:	3c 25                	cmp    $0x25,%al
  8026d6:	75 f3                	jne    8026cb <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8026d8:	90                   	nop
		}
	}
  8026d9:	e9 35 fc ff ff       	jmp    802313 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8026de:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8026df:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026e2:	5b                   	pop    %ebx
  8026e3:	5e                   	pop    %esi
  8026e4:	5d                   	pop    %ebp
  8026e5:	c3                   	ret    

008026e6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8026e6:	55                   	push   %ebp
  8026e7:	89 e5                	mov    %esp,%ebp
  8026e9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8026ec:	8d 45 10             	lea    0x10(%ebp),%eax
  8026ef:	83 c0 04             	add    $0x4,%eax
  8026f2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8026f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8026f8:	ff 75 f4             	pushl  -0xc(%ebp)
  8026fb:	50                   	push   %eax
  8026fc:	ff 75 0c             	pushl  0xc(%ebp)
  8026ff:	ff 75 08             	pushl  0x8(%ebp)
  802702:	e8 04 fc ff ff       	call   80230b <vprintfmt>
  802707:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80270a:	90                   	nop
  80270b:	c9                   	leave  
  80270c:	c3                   	ret    

0080270d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80270d:	55                   	push   %ebp
  80270e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802710:	8b 45 0c             	mov    0xc(%ebp),%eax
  802713:	8b 40 08             	mov    0x8(%eax),%eax
  802716:	8d 50 01             	lea    0x1(%eax),%edx
  802719:	8b 45 0c             	mov    0xc(%ebp),%eax
  80271c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80271f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802722:	8b 10                	mov    (%eax),%edx
  802724:	8b 45 0c             	mov    0xc(%ebp),%eax
  802727:	8b 40 04             	mov    0x4(%eax),%eax
  80272a:	39 c2                	cmp    %eax,%edx
  80272c:	73 12                	jae    802740 <sprintputch+0x33>
		*b->buf++ = ch;
  80272e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802731:	8b 00                	mov    (%eax),%eax
  802733:	8d 48 01             	lea    0x1(%eax),%ecx
  802736:	8b 55 0c             	mov    0xc(%ebp),%edx
  802739:	89 0a                	mov    %ecx,(%edx)
  80273b:	8b 55 08             	mov    0x8(%ebp),%edx
  80273e:	88 10                	mov    %dl,(%eax)
}
  802740:	90                   	nop
  802741:	5d                   	pop    %ebp
  802742:	c3                   	ret    

00802743 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802743:	55                   	push   %ebp
  802744:	89 e5                	mov    %esp,%ebp
  802746:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802749:	8b 45 08             	mov    0x8(%ebp),%eax
  80274c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80274f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802752:	8d 50 ff             	lea    -0x1(%eax),%edx
  802755:	8b 45 08             	mov    0x8(%ebp),%eax
  802758:	01 d0                	add    %edx,%eax
  80275a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80275d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802764:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802768:	74 06                	je     802770 <vsnprintf+0x2d>
  80276a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80276e:	7f 07                	jg     802777 <vsnprintf+0x34>
		return -E_INVAL;
  802770:	b8 03 00 00 00       	mov    $0x3,%eax
  802775:	eb 20                	jmp    802797 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802777:	ff 75 14             	pushl  0x14(%ebp)
  80277a:	ff 75 10             	pushl  0x10(%ebp)
  80277d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802780:	50                   	push   %eax
  802781:	68 0d 27 80 00       	push   $0x80270d
  802786:	e8 80 fb ff ff       	call   80230b <vprintfmt>
  80278b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80278e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802791:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802794:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802797:	c9                   	leave  
  802798:	c3                   	ret    

00802799 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802799:	55                   	push   %ebp
  80279a:	89 e5                	mov    %esp,%ebp
  80279c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80279f:	8d 45 10             	lea    0x10(%ebp),%eax
  8027a2:	83 c0 04             	add    $0x4,%eax
  8027a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8027a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8027ae:	50                   	push   %eax
  8027af:	ff 75 0c             	pushl  0xc(%ebp)
  8027b2:	ff 75 08             	pushl  0x8(%ebp)
  8027b5:	e8 89 ff ff ff       	call   802743 <vsnprintf>
  8027ba:	83 c4 10             	add    $0x10,%esp
  8027bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8027c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8027c3:	c9                   	leave  
  8027c4:	c3                   	ret    

008027c5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8027c5:	55                   	push   %ebp
  8027c6:	89 e5                	mov    %esp,%ebp
  8027c8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8027cb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027d2:	eb 06                	jmp    8027da <strlen+0x15>
		n++;
  8027d4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8027d7:	ff 45 08             	incl   0x8(%ebp)
  8027da:	8b 45 08             	mov    0x8(%ebp),%eax
  8027dd:	8a 00                	mov    (%eax),%al
  8027df:	84 c0                	test   %al,%al
  8027e1:	75 f1                	jne    8027d4 <strlen+0xf>
		n++;
	return n;
  8027e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8027e6:	c9                   	leave  
  8027e7:	c3                   	ret    

008027e8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
  8027eb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027ee:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8027f5:	eb 09                	jmp    802800 <strnlen+0x18>
		n++;
  8027f7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8027fa:	ff 45 08             	incl   0x8(%ebp)
  8027fd:	ff 4d 0c             	decl   0xc(%ebp)
  802800:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802804:	74 09                	je     80280f <strnlen+0x27>
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	8a 00                	mov    (%eax),%al
  80280b:	84 c0                	test   %al,%al
  80280d:	75 e8                	jne    8027f7 <strnlen+0xf>
		n++;
	return n;
  80280f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802812:	c9                   	leave  
  802813:	c3                   	ret    

00802814 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
  802817:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80281a:	8b 45 08             	mov    0x8(%ebp),%eax
  80281d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802820:	90                   	nop
  802821:	8b 45 08             	mov    0x8(%ebp),%eax
  802824:	8d 50 01             	lea    0x1(%eax),%edx
  802827:	89 55 08             	mov    %edx,0x8(%ebp)
  80282a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80282d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802830:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802833:	8a 12                	mov    (%edx),%dl
  802835:	88 10                	mov    %dl,(%eax)
  802837:	8a 00                	mov    (%eax),%al
  802839:	84 c0                	test   %al,%al
  80283b:	75 e4                	jne    802821 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80283d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802840:	c9                   	leave  
  802841:	c3                   	ret    

00802842 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802842:	55                   	push   %ebp
  802843:	89 e5                	mov    %esp,%ebp
  802845:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802848:	8b 45 08             	mov    0x8(%ebp),%eax
  80284b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80284e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802855:	eb 1f                	jmp    802876 <strncpy+0x34>
		*dst++ = *src;
  802857:	8b 45 08             	mov    0x8(%ebp),%eax
  80285a:	8d 50 01             	lea    0x1(%eax),%edx
  80285d:	89 55 08             	mov    %edx,0x8(%ebp)
  802860:	8b 55 0c             	mov    0xc(%ebp),%edx
  802863:	8a 12                	mov    (%edx),%dl
  802865:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802867:	8b 45 0c             	mov    0xc(%ebp),%eax
  80286a:	8a 00                	mov    (%eax),%al
  80286c:	84 c0                	test   %al,%al
  80286e:	74 03                	je     802873 <strncpy+0x31>
			src++;
  802870:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802873:	ff 45 fc             	incl   -0x4(%ebp)
  802876:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802879:	3b 45 10             	cmp    0x10(%ebp),%eax
  80287c:	72 d9                	jb     802857 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80287e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802881:	c9                   	leave  
  802882:	c3                   	ret    

00802883 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802883:	55                   	push   %ebp
  802884:	89 e5                	mov    %esp,%ebp
  802886:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802889:	8b 45 08             	mov    0x8(%ebp),%eax
  80288c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80288f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802893:	74 30                	je     8028c5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802895:	eb 16                	jmp    8028ad <strlcpy+0x2a>
			*dst++ = *src++;
  802897:	8b 45 08             	mov    0x8(%ebp),%eax
  80289a:	8d 50 01             	lea    0x1(%eax),%edx
  80289d:	89 55 08             	mov    %edx,0x8(%ebp)
  8028a0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8028a6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8028a9:	8a 12                	mov    (%edx),%dl
  8028ab:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8028ad:	ff 4d 10             	decl   0x10(%ebp)
  8028b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028b4:	74 09                	je     8028bf <strlcpy+0x3c>
  8028b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028b9:	8a 00                	mov    (%eax),%al
  8028bb:	84 c0                	test   %al,%al
  8028bd:	75 d8                	jne    802897 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8028bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8028c5:	8b 55 08             	mov    0x8(%ebp),%edx
  8028c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028cb:	29 c2                	sub    %eax,%edx
  8028cd:	89 d0                	mov    %edx,%eax
}
  8028cf:	c9                   	leave  
  8028d0:	c3                   	ret    

008028d1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8028d1:	55                   	push   %ebp
  8028d2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8028d4:	eb 06                	jmp    8028dc <strcmp+0xb>
		p++, q++;
  8028d6:	ff 45 08             	incl   0x8(%ebp)
  8028d9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8028dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028df:	8a 00                	mov    (%eax),%al
  8028e1:	84 c0                	test   %al,%al
  8028e3:	74 0e                	je     8028f3 <strcmp+0x22>
  8028e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e8:	8a 10                	mov    (%eax),%dl
  8028ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028ed:	8a 00                	mov    (%eax),%al
  8028ef:	38 c2                	cmp    %al,%dl
  8028f1:	74 e3                	je     8028d6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8028f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f6:	8a 00                	mov    (%eax),%al
  8028f8:	0f b6 d0             	movzbl %al,%edx
  8028fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028fe:	8a 00                	mov    (%eax),%al
  802900:	0f b6 c0             	movzbl %al,%eax
  802903:	29 c2                	sub    %eax,%edx
  802905:	89 d0                	mov    %edx,%eax
}
  802907:	5d                   	pop    %ebp
  802908:	c3                   	ret    

00802909 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80290c:	eb 09                	jmp    802917 <strncmp+0xe>
		n--, p++, q++;
  80290e:	ff 4d 10             	decl   0x10(%ebp)
  802911:	ff 45 08             	incl   0x8(%ebp)
  802914:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802917:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80291b:	74 17                	je     802934 <strncmp+0x2b>
  80291d:	8b 45 08             	mov    0x8(%ebp),%eax
  802920:	8a 00                	mov    (%eax),%al
  802922:	84 c0                	test   %al,%al
  802924:	74 0e                	je     802934 <strncmp+0x2b>
  802926:	8b 45 08             	mov    0x8(%ebp),%eax
  802929:	8a 10                	mov    (%eax),%dl
  80292b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80292e:	8a 00                	mov    (%eax),%al
  802930:	38 c2                	cmp    %al,%dl
  802932:	74 da                	je     80290e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802934:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802938:	75 07                	jne    802941 <strncmp+0x38>
		return 0;
  80293a:	b8 00 00 00 00       	mov    $0x0,%eax
  80293f:	eb 14                	jmp    802955 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802941:	8b 45 08             	mov    0x8(%ebp),%eax
  802944:	8a 00                	mov    (%eax),%al
  802946:	0f b6 d0             	movzbl %al,%edx
  802949:	8b 45 0c             	mov    0xc(%ebp),%eax
  80294c:	8a 00                	mov    (%eax),%al
  80294e:	0f b6 c0             	movzbl %al,%eax
  802951:	29 c2                	sub    %eax,%edx
  802953:	89 d0                	mov    %edx,%eax
}
  802955:	5d                   	pop    %ebp
  802956:	c3                   	ret    

00802957 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802957:	55                   	push   %ebp
  802958:	89 e5                	mov    %esp,%ebp
  80295a:	83 ec 04             	sub    $0x4,%esp
  80295d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802960:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802963:	eb 12                	jmp    802977 <strchr+0x20>
		if (*s == c)
  802965:	8b 45 08             	mov    0x8(%ebp),%eax
  802968:	8a 00                	mov    (%eax),%al
  80296a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80296d:	75 05                	jne    802974 <strchr+0x1d>
			return (char *) s;
  80296f:	8b 45 08             	mov    0x8(%ebp),%eax
  802972:	eb 11                	jmp    802985 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802974:	ff 45 08             	incl   0x8(%ebp)
  802977:	8b 45 08             	mov    0x8(%ebp),%eax
  80297a:	8a 00                	mov    (%eax),%al
  80297c:	84 c0                	test   %al,%al
  80297e:	75 e5                	jne    802965 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802980:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802985:	c9                   	leave  
  802986:	c3                   	ret    

00802987 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802987:	55                   	push   %ebp
  802988:	89 e5                	mov    %esp,%ebp
  80298a:	83 ec 04             	sub    $0x4,%esp
  80298d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802990:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802993:	eb 0d                	jmp    8029a2 <strfind+0x1b>
		if (*s == c)
  802995:	8b 45 08             	mov    0x8(%ebp),%eax
  802998:	8a 00                	mov    (%eax),%al
  80299a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80299d:	74 0e                	je     8029ad <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80299f:	ff 45 08             	incl   0x8(%ebp)
  8029a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a5:	8a 00                	mov    (%eax),%al
  8029a7:	84 c0                	test   %al,%al
  8029a9:	75 ea                	jne    802995 <strfind+0xe>
  8029ab:	eb 01                	jmp    8029ae <strfind+0x27>
		if (*s == c)
			break;
  8029ad:	90                   	nop
	return (char *) s;
  8029ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029b1:	c9                   	leave  
  8029b2:	c3                   	ret    

008029b3 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8029b3:	55                   	push   %ebp
  8029b4:	89 e5                	mov    %esp,%ebp
  8029b6:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8029b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8029bf:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8029c3:	76 63                	jbe    802a28 <memset+0x75>
		uint64 data_block = c;
  8029c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c8:	99                   	cltd   
  8029c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8029cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8029cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029d5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8029d9:	c1 e0 08             	shl    $0x8,%eax
  8029dc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029df:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8029e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029e8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8029ec:	c1 e0 10             	shl    $0x10,%eax
  8029ef:	09 45 f0             	or     %eax,-0x10(%ebp)
  8029f2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8029f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8029fb:	89 c2                	mov    %eax,%edx
  8029fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802a02:	09 45 f0             	or     %eax,-0x10(%ebp)
  802a05:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802a08:	eb 18                	jmp    802a22 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802a0a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802a0d:	8d 41 08             	lea    0x8(%ecx),%eax
  802a10:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802a13:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a16:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a19:	89 01                	mov    %eax,(%ecx)
  802a1b:	89 51 04             	mov    %edx,0x4(%ecx)
  802a1e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802a22:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a26:	77 e2                	ja     802a0a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802a28:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a2c:	74 23                	je     802a51 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802a2e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a31:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802a34:	eb 0e                	jmp    802a44 <memset+0x91>
			*p8++ = (uint8)c;
  802a36:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a39:	8d 50 01             	lea    0x1(%eax),%edx
  802a3c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a3f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a42:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802a44:	8b 45 10             	mov    0x10(%ebp),%eax
  802a47:	8d 50 ff             	lea    -0x1(%eax),%edx
  802a4a:	89 55 10             	mov    %edx,0x10(%ebp)
  802a4d:	85 c0                	test   %eax,%eax
  802a4f:	75 e5                	jne    802a36 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802a51:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a54:	c9                   	leave  
  802a55:	c3                   	ret    

00802a56 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802a56:	55                   	push   %ebp
  802a57:	89 e5                	mov    %esp,%ebp
  802a59:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802a5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a5f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802a62:	8b 45 08             	mov    0x8(%ebp),%eax
  802a65:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802a68:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a6c:	76 24                	jbe    802a92 <memcpy+0x3c>
		while(n >= 8){
  802a6e:	eb 1c                	jmp    802a8c <memcpy+0x36>
			*d64 = *s64;
  802a70:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a73:	8b 50 04             	mov    0x4(%eax),%edx
  802a76:	8b 00                	mov    (%eax),%eax
  802a78:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802a7b:	89 01                	mov    %eax,(%ecx)
  802a7d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802a80:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802a84:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802a88:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802a8c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802a90:	77 de                	ja     802a70 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802a92:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a96:	74 31                	je     802ac9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802a98:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802a9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802aa1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802aa4:	eb 16                	jmp    802abc <memcpy+0x66>
			*d8++ = *s8++;
  802aa6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aa9:	8d 50 01             	lea    0x1(%eax),%edx
  802aac:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802aaf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ab2:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ab5:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802ab8:	8a 12                	mov    (%edx),%dl
  802aba:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802abc:	8b 45 10             	mov    0x10(%ebp),%eax
  802abf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ac2:	89 55 10             	mov    %edx,0x10(%ebp)
  802ac5:	85 c0                	test   %eax,%eax
  802ac7:	75 dd                	jne    802aa6 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802ac9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802acc:	c9                   	leave  
  802acd:	c3                   	ret    

00802ace <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802ace:	55                   	push   %ebp
  802acf:	89 e5                	mov    %esp,%ebp
  802ad1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802ad4:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802ada:	8b 45 08             	mov    0x8(%ebp),%eax
  802add:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802ae0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ae3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ae6:	73 50                	jae    802b38 <memmove+0x6a>
  802ae8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802aeb:	8b 45 10             	mov    0x10(%ebp),%eax
  802aee:	01 d0                	add    %edx,%eax
  802af0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802af3:	76 43                	jbe    802b38 <memmove+0x6a>
		s += n;
  802af5:	8b 45 10             	mov    0x10(%ebp),%eax
  802af8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802afb:	8b 45 10             	mov    0x10(%ebp),%eax
  802afe:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b01:	eb 10                	jmp    802b13 <memmove+0x45>
			*--d = *--s;
  802b03:	ff 4d f8             	decl   -0x8(%ebp)
  802b06:	ff 4d fc             	decl   -0x4(%ebp)
  802b09:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b0c:	8a 10                	mov    (%eax),%dl
  802b0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b11:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802b13:	8b 45 10             	mov    0x10(%ebp),%eax
  802b16:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b19:	89 55 10             	mov    %edx,0x10(%ebp)
  802b1c:	85 c0                	test   %eax,%eax
  802b1e:	75 e3                	jne    802b03 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802b20:	eb 23                	jmp    802b45 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802b22:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b25:	8d 50 01             	lea    0x1(%eax),%edx
  802b28:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b2b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b2e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802b31:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802b34:	8a 12                	mov    (%edx),%dl
  802b36:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802b38:	8b 45 10             	mov    0x10(%ebp),%eax
  802b3b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b3e:	89 55 10             	mov    %edx,0x10(%ebp)
  802b41:	85 c0                	test   %eax,%eax
  802b43:	75 dd                	jne    802b22 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802b45:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b48:	c9                   	leave  
  802b49:	c3                   	ret    

00802b4a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802b4a:	55                   	push   %ebp
  802b4b:	89 e5                	mov    %esp,%ebp
  802b4d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802b50:	8b 45 08             	mov    0x8(%ebp),%eax
  802b53:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802b56:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b59:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802b5c:	eb 2a                	jmp    802b88 <memcmp+0x3e>
		if (*s1 != *s2)
  802b5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b61:	8a 10                	mov    (%eax),%dl
  802b63:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b66:	8a 00                	mov    (%eax),%al
  802b68:	38 c2                	cmp    %al,%dl
  802b6a:	74 16                	je     802b82 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802b6c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b6f:	8a 00                	mov    (%eax),%al
  802b71:	0f b6 d0             	movzbl %al,%edx
  802b74:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b77:	8a 00                	mov    (%eax),%al
  802b79:	0f b6 c0             	movzbl %al,%eax
  802b7c:	29 c2                	sub    %eax,%edx
  802b7e:	89 d0                	mov    %edx,%eax
  802b80:	eb 18                	jmp    802b9a <memcmp+0x50>
		s1++, s2++;
  802b82:	ff 45 fc             	incl   -0x4(%ebp)
  802b85:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802b88:	8b 45 10             	mov    0x10(%ebp),%eax
  802b8b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b8e:	89 55 10             	mov    %edx,0x10(%ebp)
  802b91:	85 c0                	test   %eax,%eax
  802b93:	75 c9                	jne    802b5e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802b95:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b9a:	c9                   	leave  
  802b9b:	c3                   	ret    

00802b9c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802b9c:	55                   	push   %ebp
  802b9d:	89 e5                	mov    %esp,%ebp
  802b9f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802ba2:	8b 55 08             	mov    0x8(%ebp),%edx
  802ba5:	8b 45 10             	mov    0x10(%ebp),%eax
  802ba8:	01 d0                	add    %edx,%eax
  802baa:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802bad:	eb 15                	jmp    802bc4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802baf:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb2:	8a 00                	mov    (%eax),%al
  802bb4:	0f b6 d0             	movzbl %al,%edx
  802bb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bba:	0f b6 c0             	movzbl %al,%eax
  802bbd:	39 c2                	cmp    %eax,%edx
  802bbf:	74 0d                	je     802bce <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802bc1:	ff 45 08             	incl   0x8(%ebp)
  802bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802bca:	72 e3                	jb     802baf <memfind+0x13>
  802bcc:	eb 01                	jmp    802bcf <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802bce:	90                   	nop
	return (void *) s;
  802bcf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bd2:	c9                   	leave  
  802bd3:	c3                   	ret    

00802bd4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802bd4:	55                   	push   %ebp
  802bd5:	89 e5                	mov    %esp,%ebp
  802bd7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802bda:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802be1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802be8:	eb 03                	jmp    802bed <strtol+0x19>
		s++;
  802bea:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802bed:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf0:	8a 00                	mov    (%eax),%al
  802bf2:	3c 20                	cmp    $0x20,%al
  802bf4:	74 f4                	je     802bea <strtol+0x16>
  802bf6:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf9:	8a 00                	mov    (%eax),%al
  802bfb:	3c 09                	cmp    $0x9,%al
  802bfd:	74 eb                	je     802bea <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802bff:	8b 45 08             	mov    0x8(%ebp),%eax
  802c02:	8a 00                	mov    (%eax),%al
  802c04:	3c 2b                	cmp    $0x2b,%al
  802c06:	75 05                	jne    802c0d <strtol+0x39>
		s++;
  802c08:	ff 45 08             	incl   0x8(%ebp)
  802c0b:	eb 13                	jmp    802c20 <strtol+0x4c>
	else if (*s == '-')
  802c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c10:	8a 00                	mov    (%eax),%al
  802c12:	3c 2d                	cmp    $0x2d,%al
  802c14:	75 0a                	jne    802c20 <strtol+0x4c>
		s++, neg = 1;
  802c16:	ff 45 08             	incl   0x8(%ebp)
  802c19:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802c20:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c24:	74 06                	je     802c2c <strtol+0x58>
  802c26:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802c2a:	75 20                	jne    802c4c <strtol+0x78>
  802c2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802c2f:	8a 00                	mov    (%eax),%al
  802c31:	3c 30                	cmp    $0x30,%al
  802c33:	75 17                	jne    802c4c <strtol+0x78>
  802c35:	8b 45 08             	mov    0x8(%ebp),%eax
  802c38:	40                   	inc    %eax
  802c39:	8a 00                	mov    (%eax),%al
  802c3b:	3c 78                	cmp    $0x78,%al
  802c3d:	75 0d                	jne    802c4c <strtol+0x78>
		s += 2, base = 16;
  802c3f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802c43:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802c4a:	eb 28                	jmp    802c74 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802c4c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c50:	75 15                	jne    802c67 <strtol+0x93>
  802c52:	8b 45 08             	mov    0x8(%ebp),%eax
  802c55:	8a 00                	mov    (%eax),%al
  802c57:	3c 30                	cmp    $0x30,%al
  802c59:	75 0c                	jne    802c67 <strtol+0x93>
		s++, base = 8;
  802c5b:	ff 45 08             	incl   0x8(%ebp)
  802c5e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802c65:	eb 0d                	jmp    802c74 <strtol+0xa0>
	else if (base == 0)
  802c67:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c6b:	75 07                	jne    802c74 <strtol+0xa0>
		base = 10;
  802c6d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802c74:	8b 45 08             	mov    0x8(%ebp),%eax
  802c77:	8a 00                	mov    (%eax),%al
  802c79:	3c 2f                	cmp    $0x2f,%al
  802c7b:	7e 19                	jle    802c96 <strtol+0xc2>
  802c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c80:	8a 00                	mov    (%eax),%al
  802c82:	3c 39                	cmp    $0x39,%al
  802c84:	7f 10                	jg     802c96 <strtol+0xc2>
			dig = *s - '0';
  802c86:	8b 45 08             	mov    0x8(%ebp),%eax
  802c89:	8a 00                	mov    (%eax),%al
  802c8b:	0f be c0             	movsbl %al,%eax
  802c8e:	83 e8 30             	sub    $0x30,%eax
  802c91:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802c94:	eb 42                	jmp    802cd8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802c96:	8b 45 08             	mov    0x8(%ebp),%eax
  802c99:	8a 00                	mov    (%eax),%al
  802c9b:	3c 60                	cmp    $0x60,%al
  802c9d:	7e 19                	jle    802cb8 <strtol+0xe4>
  802c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ca2:	8a 00                	mov    (%eax),%al
  802ca4:	3c 7a                	cmp    $0x7a,%al
  802ca6:	7f 10                	jg     802cb8 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cab:	8a 00                	mov    (%eax),%al
  802cad:	0f be c0             	movsbl %al,%eax
  802cb0:	83 e8 57             	sub    $0x57,%eax
  802cb3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802cb6:	eb 20                	jmp    802cd8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbb:	8a 00                	mov    (%eax),%al
  802cbd:	3c 40                	cmp    $0x40,%al
  802cbf:	7e 39                	jle    802cfa <strtol+0x126>
  802cc1:	8b 45 08             	mov    0x8(%ebp),%eax
  802cc4:	8a 00                	mov    (%eax),%al
  802cc6:	3c 5a                	cmp    $0x5a,%al
  802cc8:	7f 30                	jg     802cfa <strtol+0x126>
			dig = *s - 'A' + 10;
  802cca:	8b 45 08             	mov    0x8(%ebp),%eax
  802ccd:	8a 00                	mov    (%eax),%al
  802ccf:	0f be c0             	movsbl %al,%eax
  802cd2:	83 e8 37             	sub    $0x37,%eax
  802cd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802cd8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cdb:	3b 45 10             	cmp    0x10(%ebp),%eax
  802cde:	7d 19                	jge    802cf9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802ce0:	ff 45 08             	incl   0x8(%ebp)
  802ce3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ce6:	0f af 45 10          	imul   0x10(%ebp),%eax
  802cea:	89 c2                	mov    %eax,%edx
  802cec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cef:	01 d0                	add    %edx,%eax
  802cf1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802cf4:	e9 7b ff ff ff       	jmp    802c74 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802cf9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802cfa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802cfe:	74 08                	je     802d08 <strtol+0x134>
		*endptr = (char *) s;
  802d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d03:	8b 55 08             	mov    0x8(%ebp),%edx
  802d06:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802d08:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d0c:	74 07                	je     802d15 <strtol+0x141>
  802d0e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d11:	f7 d8                	neg    %eax
  802d13:	eb 03                	jmp    802d18 <strtol+0x144>
  802d15:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802d18:	c9                   	leave  
  802d19:	c3                   	ret    

00802d1a <ltostr>:

void
ltostr(long value, char *str)
{
  802d1a:	55                   	push   %ebp
  802d1b:	89 e5                	mov    %esp,%ebp
  802d1d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802d20:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802d27:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802d2e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d32:	79 13                	jns    802d47 <ltostr+0x2d>
	{
		neg = 1;
  802d34:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802d3b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d3e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802d41:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802d44:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802d47:	8b 45 08             	mov    0x8(%ebp),%eax
  802d4a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802d4f:	99                   	cltd   
  802d50:	f7 f9                	idiv   %ecx
  802d52:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802d55:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d58:	8d 50 01             	lea    0x1(%eax),%edx
  802d5b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802d5e:	89 c2                	mov    %eax,%edx
  802d60:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d63:	01 d0                	add    %edx,%eax
  802d65:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d68:	83 c2 30             	add    $0x30,%edx
  802d6b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802d6d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802d70:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802d75:	f7 e9                	imul   %ecx
  802d77:	c1 fa 02             	sar    $0x2,%edx
  802d7a:	89 c8                	mov    %ecx,%eax
  802d7c:	c1 f8 1f             	sar    $0x1f,%eax
  802d7f:	29 c2                	sub    %eax,%edx
  802d81:	89 d0                	mov    %edx,%eax
  802d83:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802d86:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d8a:	75 bb                	jne    802d47 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802d8c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802d93:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d96:	48                   	dec    %eax
  802d97:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802d9a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802d9e:	74 3d                	je     802ddd <ltostr+0xc3>
		start = 1 ;
  802da0:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802da7:	eb 34                	jmp    802ddd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802da9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dac:	8b 45 0c             	mov    0xc(%ebp),%eax
  802daf:	01 d0                	add    %edx,%eax
  802db1:	8a 00                	mov    (%eax),%al
  802db3:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802db6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dbc:	01 c2                	add    %eax,%edx
  802dbe:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802dc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dc4:	01 c8                	add    %ecx,%eax
  802dc6:	8a 00                	mov    (%eax),%al
  802dc8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802dca:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802dcd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802dd0:	01 c2                	add    %eax,%edx
  802dd2:	8a 45 eb             	mov    -0x15(%ebp),%al
  802dd5:	88 02                	mov    %al,(%edx)
		start++ ;
  802dd7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802dda:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ddd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802de3:	7c c4                	jl     802da9 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802de5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802de8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802deb:	01 d0                	add    %edx,%eax
  802ded:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802df0:	90                   	nop
  802df1:	c9                   	leave  
  802df2:	c3                   	ret    

00802df3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802df3:	55                   	push   %ebp
  802df4:	89 e5                	mov    %esp,%ebp
  802df6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802df9:	ff 75 08             	pushl  0x8(%ebp)
  802dfc:	e8 c4 f9 ff ff       	call   8027c5 <strlen>
  802e01:	83 c4 04             	add    $0x4,%esp
  802e04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802e07:	ff 75 0c             	pushl  0xc(%ebp)
  802e0a:	e8 b6 f9 ff ff       	call   8027c5 <strlen>
  802e0f:	83 c4 04             	add    $0x4,%esp
  802e12:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802e15:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802e1c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802e23:	eb 17                	jmp    802e3c <strcconcat+0x49>
		final[s] = str1[s] ;
  802e25:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e28:	8b 45 10             	mov    0x10(%ebp),%eax
  802e2b:	01 c2                	add    %eax,%edx
  802e2d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e30:	8b 45 08             	mov    0x8(%ebp),%eax
  802e33:	01 c8                	add    %ecx,%eax
  802e35:	8a 00                	mov    (%eax),%al
  802e37:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802e39:	ff 45 fc             	incl   -0x4(%ebp)
  802e3c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e3f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e42:	7c e1                	jl     802e25 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802e44:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802e4b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802e52:	eb 1f                	jmp    802e73 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802e54:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802e57:	8d 50 01             	lea    0x1(%eax),%edx
  802e5a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802e5d:	89 c2                	mov    %eax,%edx
  802e5f:	8b 45 10             	mov    0x10(%ebp),%eax
  802e62:	01 c2                	add    %eax,%edx
  802e64:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802e67:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6a:	01 c8                	add    %ecx,%eax
  802e6c:	8a 00                	mov    (%eax),%al
  802e6e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802e70:	ff 45 f8             	incl   -0x8(%ebp)
  802e73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e76:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802e79:	7c d9                	jl     802e54 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802e7b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e7e:	8b 45 10             	mov    0x10(%ebp),%eax
  802e81:	01 d0                	add    %edx,%eax
  802e83:	c6 00 00             	movb   $0x0,(%eax)
}
  802e86:	90                   	nop
  802e87:	c9                   	leave  
  802e88:	c3                   	ret    

00802e89 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802e89:	55                   	push   %ebp
  802e8a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802e8c:	8b 45 14             	mov    0x14(%ebp),%eax
  802e8f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802e95:	8b 45 14             	mov    0x14(%ebp),%eax
  802e98:	8b 00                	mov    (%eax),%eax
  802e9a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802ea1:	8b 45 10             	mov    0x10(%ebp),%eax
  802ea4:	01 d0                	add    %edx,%eax
  802ea6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802eac:	eb 0c                	jmp    802eba <strsplit+0x31>
			*string++ = 0;
  802eae:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb1:	8d 50 01             	lea    0x1(%eax),%edx
  802eb4:	89 55 08             	mov    %edx,0x8(%ebp)
  802eb7:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802eba:	8b 45 08             	mov    0x8(%ebp),%eax
  802ebd:	8a 00                	mov    (%eax),%al
  802ebf:	84 c0                	test   %al,%al
  802ec1:	74 18                	je     802edb <strsplit+0x52>
  802ec3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ec6:	8a 00                	mov    (%eax),%al
  802ec8:	0f be c0             	movsbl %al,%eax
  802ecb:	50                   	push   %eax
  802ecc:	ff 75 0c             	pushl  0xc(%ebp)
  802ecf:	e8 83 fa ff ff       	call   802957 <strchr>
  802ed4:	83 c4 08             	add    $0x8,%esp
  802ed7:	85 c0                	test   %eax,%eax
  802ed9:	75 d3                	jne    802eae <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802edb:	8b 45 08             	mov    0x8(%ebp),%eax
  802ede:	8a 00                	mov    (%eax),%al
  802ee0:	84 c0                	test   %al,%al
  802ee2:	74 5a                	je     802f3e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802ee4:	8b 45 14             	mov    0x14(%ebp),%eax
  802ee7:	8b 00                	mov    (%eax),%eax
  802ee9:	83 f8 0f             	cmp    $0xf,%eax
  802eec:	75 07                	jne    802ef5 <strsplit+0x6c>
		{
			return 0;
  802eee:	b8 00 00 00 00       	mov    $0x0,%eax
  802ef3:	eb 66                	jmp    802f5b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802ef5:	8b 45 14             	mov    0x14(%ebp),%eax
  802ef8:	8b 00                	mov    (%eax),%eax
  802efa:	8d 48 01             	lea    0x1(%eax),%ecx
  802efd:	8b 55 14             	mov    0x14(%ebp),%edx
  802f00:	89 0a                	mov    %ecx,(%edx)
  802f02:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f09:	8b 45 10             	mov    0x10(%ebp),%eax
  802f0c:	01 c2                	add    %eax,%edx
  802f0e:	8b 45 08             	mov    0x8(%ebp),%eax
  802f11:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802f13:	eb 03                	jmp    802f18 <strsplit+0x8f>
			string++;
  802f15:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802f18:	8b 45 08             	mov    0x8(%ebp),%eax
  802f1b:	8a 00                	mov    (%eax),%al
  802f1d:	84 c0                	test   %al,%al
  802f1f:	74 8b                	je     802eac <strsplit+0x23>
  802f21:	8b 45 08             	mov    0x8(%ebp),%eax
  802f24:	8a 00                	mov    (%eax),%al
  802f26:	0f be c0             	movsbl %al,%eax
  802f29:	50                   	push   %eax
  802f2a:	ff 75 0c             	pushl  0xc(%ebp)
  802f2d:	e8 25 fa ff ff       	call   802957 <strchr>
  802f32:	83 c4 08             	add    $0x8,%esp
  802f35:	85 c0                	test   %eax,%eax
  802f37:	74 dc                	je     802f15 <strsplit+0x8c>
			string++;
	}
  802f39:	e9 6e ff ff ff       	jmp    802eac <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802f3e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802f3f:	8b 45 14             	mov    0x14(%ebp),%eax
  802f42:	8b 00                	mov    (%eax),%eax
  802f44:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802f4b:	8b 45 10             	mov    0x10(%ebp),%eax
  802f4e:	01 d0                	add    %edx,%eax
  802f50:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802f56:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802f5b:	c9                   	leave  
  802f5c:	c3                   	ret    

00802f5d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802f5d:	55                   	push   %ebp
  802f5e:	89 e5                	mov    %esp,%ebp
  802f60:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802f63:	8b 45 08             	mov    0x8(%ebp),%eax
  802f66:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802f69:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f70:	eb 4a                	jmp    802fbc <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802f72:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f75:	8b 45 08             	mov    0x8(%ebp),%eax
  802f78:	01 c2                	add    %eax,%edx
  802f7a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f80:	01 c8                	add    %ecx,%eax
  802f82:	8a 00                	mov    (%eax),%al
  802f84:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802f86:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f89:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f8c:	01 d0                	add    %edx,%eax
  802f8e:	8a 00                	mov    (%eax),%al
  802f90:	3c 40                	cmp    $0x40,%al
  802f92:	7e 25                	jle    802fb9 <str2lower+0x5c>
  802f94:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f97:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9a:	01 d0                	add    %edx,%eax
  802f9c:	8a 00                	mov    (%eax),%al
  802f9e:	3c 5a                	cmp    $0x5a,%al
  802fa0:	7f 17                	jg     802fb9 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802fa2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  802fa8:	01 d0                	add    %edx,%eax
  802faa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fad:	8b 55 08             	mov    0x8(%ebp),%edx
  802fb0:	01 ca                	add    %ecx,%edx
  802fb2:	8a 12                	mov    (%edx),%dl
  802fb4:	83 c2 20             	add    $0x20,%edx
  802fb7:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802fb9:	ff 45 fc             	incl   -0x4(%ebp)
  802fbc:	ff 75 0c             	pushl  0xc(%ebp)
  802fbf:	e8 01 f8 ff ff       	call   8027c5 <strlen>
  802fc4:	83 c4 04             	add    $0x4,%esp
  802fc7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802fca:	7f a6                	jg     802f72 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802fcc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802fcf:	c9                   	leave  
  802fd0:	c3                   	ret    

00802fd1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802fd1:	55                   	push   %ebp
  802fd2:	89 e5                	mov    %esp,%ebp
  802fd4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802fd7:	a1 08 60 80 00       	mov    0x806008,%eax
  802fdc:	85 c0                	test   %eax,%eax
  802fde:	74 2d                	je     80300d <uheap_init+0x3c>
	{
		buddy_init();
  802fe0:	e8 e8 0c 00 00       	call   803ccd <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802fe5:	e8 92 0b 00 00       	call   803b7c <sys_get_uheap_strategy>
  802fea:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802fef:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802ff6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802ff9:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  803000:	00 00 80 
		__firstTimeFlag = 0;
  803003:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  80300a:	00 00 00 
	}
}
  80300d:	90                   	nop
  80300e:	c9                   	leave  
  80300f:	c3                   	ret    

00803010 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  803010:	55                   	push   %ebp
  803011:	89 e5                	mov    %esp,%ebp
  803013:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  803016:	83 ec 0c             	sub    $0xc,%esp
  803019:	68 00 10 00 00       	push   $0x1000
  80301e:	e8 52 01 00 00       	call   803175 <malloc>
  803023:	83 c4 10             	add    $0x10,%esp
  803026:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  803029:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80302d:	75 0a                	jne    803039 <create_buddy_space+0x29>
			return NULL;
  80302f:	b8 00 00 00 00       	mov    $0x0,%eax
  803034:	e9 9f 00 00 00       	jmp    8030d8 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  803039:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80303c:	a1 20 63 94 00       	mov    0x946320,%eax
  803041:	29 c2                	sub    %eax,%edx
  803043:	89 d0                	mov    %edx,%eax
  803045:	c1 e8 0c             	shr    $0xc,%eax
  803048:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  80304b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304e:	01 c0                	add    %eax,%eax
  803050:	c7 04 85 40 63 94 00 	movl   $0x20000001,0x946340(,%eax,4)
  803057:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80305b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80305e:	05 00 08 00 00       	add    $0x800,%eax
  803063:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  803066:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803069:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  80306c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80306f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  803073:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803077:	75 14                	jne    80308d <create_buddy_space+0x7d>
  803079:	83 ec 04             	sub    $0x4,%esp
  80307c:	68 08 5c 80 00       	push   $0x805c08
  803081:	6a 2f                	push   $0x2f
  803083:	68 2b 5c 80 00       	push   $0x805c2b
  803088:	e8 91 ed ff ff       	call   801e1e <_panic>
  80308d:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803093:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803096:	89 50 02             	mov    %edx,0x2(%eax)
  803099:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80309c:	8b 40 02             	mov    0x2(%eax),%eax
  80309f:	85 c0                	test   %eax,%eax
  8030a1:	74 0d                	je     8030b0 <create_buddy_space+0xa0>
  8030a3:	a1 10 63 94 00       	mov    0x946310,%eax
  8030a8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8030ab:	89 50 06             	mov    %edx,0x6(%eax)
  8030ae:	eb 08                	jmp    8030b8 <create_buddy_space+0xa8>
  8030b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030b3:	a3 14 63 94 00       	mov    %eax,0x946314
  8030b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030bb:	a3 10 63 94 00       	mov    %eax,0x946310
  8030c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030c3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030ca:	a1 1c 63 94 00       	mov    0x94631c,%eax
  8030cf:	40                   	inc    %eax
  8030d0:	a3 1c 63 94 00       	mov    %eax,0x94631c
		return p;
  8030d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8030d8:	c9                   	leave  
  8030d9:	c3                   	ret    

008030da <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8030da:	55                   	push   %ebp
  8030db:	89 e5                	mov    %esp,%ebp
  8030dd:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  8030e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  8030e6:	a1 20 63 94 00       	mov    0x946320,%eax
  8030eb:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8030ee:	72 16                	jb     803106 <delete_buddy_space+0x2c>
  8030f0:	a1 54 62 94 00       	mov    0x946254,%eax
  8030f5:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8030f8:	73 0c                	jae    803106 <delete_buddy_space+0x2c>
  8030fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030fd:	25 ff 0f 00 00       	and    $0xfff,%eax
  803102:	85 c0                	test   %eax,%eax
  803104:	74 14                	je     80311a <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  803106:	ff 75 f4             	pushl  -0xc(%ebp)
  803109:	68 38 5c 80 00       	push   $0x805c38
  80310e:	6a 3e                	push   $0x3e
  803110:	68 2b 5c 80 00       	push   $0x805c2b
  803115:	e8 04 ed ff ff       	call   801e1e <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  80311a:	a1 20 63 94 00       	mov    0x946320,%eax
  80311f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803122:	29 c2                	sub    %eax,%edx
  803124:	89 d0                	mov    %edx,%eax
  803126:	c1 e8 0c             	shr    $0xc,%eax
  803129:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  80312c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80312f:	01 c0                	add    %eax,%eax
  803131:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803138:	c1 e8 1c             	shr    $0x1c,%eax
  80313b:	83 f8 02             	cmp    $0x2,%eax
  80313e:	74 14                	je     803154 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  803140:	ff 75 f4             	pushl  -0xc(%ebp)
  803143:	68 64 5c 80 00       	push   $0x805c64
  803148:	6a 41                	push   $0x41
  80314a:	68 2b 5c 80 00       	push   $0x805c2b
  80314f:	e8 ca ec ff ff       	call   801e1e <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  803154:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803157:	01 c0                	add    %eax,%eax
  803159:	c7 04 85 40 63 94 00 	movl   $0x10000001,0x946340(,%eax,4)
  803160:	01 00 00 10 
		free(va);
  803164:	83 ec 0c             	sub    $0xc,%esp
  803167:	ff 75 08             	pushl  0x8(%ebp)
  80316a:	e8 8e 02 00 00       	call   8033fd <free>
  80316f:	83 c4 10             	add    $0x10,%esp
}
  803172:	90                   	nop
  803173:	c9                   	leave  
  803174:	c3                   	ret    

00803175 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803175:	55                   	push   %ebp
  803176:	89 e5                	mov    %esp,%ebp
  803178:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80317b:	e8 51 fe ff ff       	call   802fd1 <uheap_init>
	if (size == 0) return NULL ;
  803180:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803184:	75 0a                	jne    803190 <malloc+0x1b>
  803186:	b8 00 00 00 00       	mov    $0x0,%eax
  80318b:	e9 6b 02 00 00       	jmp    8033fb <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  803190:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  803197:	77 13                	ja     8031ac <malloc+0x37>
			return alloc_block(size);
  803199:	83 ec 0c             	sub    $0xc,%esp
  80319c:	ff 75 08             	pushl  0x8(%ebp)
  80319f:	e8 e4 0b 00 00       	call   803d88 <alloc_block>
  8031a4:	83 c4 10             	add    $0x10,%esp
  8031a7:	e9 4f 02 00 00       	jmp    8033fb <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  8031ac:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8031b3:	76 0a                	jbe    8031bf <malloc+0x4a>
			return NULL;
  8031b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8031ba:	e9 3c 02 00 00       	jmp    8033fb <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  8031bf:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  8031c6:	8b 55 08             	mov    0x8(%ebp),%edx
  8031c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031cc:	01 d0                	add    %edx,%eax
  8031ce:	48                   	dec    %eax
  8031cf:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8031d2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031d5:	ba 00 00 00 00       	mov    $0x0,%edx
  8031da:	f7 75 d4             	divl   -0x2c(%ebp)
  8031dd:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031e0:	29 d0                	sub    %edx,%eax
  8031e2:	c1 e8 0c             	shr    $0xc,%eax
  8031e5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8031e8:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  8031ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8031f2:	01 c0                	add    %eax,%eax
  8031f4:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  8031f7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031fa:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803201:	89 45 f4             	mov    %eax,-0xc(%ebp)
  803204:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  80320b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  803212:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803219:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  803220:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  803227:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  80322e:	eb 64                	jmp    803294 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  803230:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803233:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803238:	01 c0                	add    %eax,%eax
  80323a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803241:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803246:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  803249:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80324c:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80324f:	75 0e                	jne    80325f <malloc+0xea>
			{
				exLink = cur;
  803251:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803254:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  803257:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80325a:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  80325d:	eb 3b                	jmp    80329a <malloc+0x125>
			}
			if (len > wLen)
  80325f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803262:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803265:	76 12                	jbe    803279 <malloc+0x104>
			{
				wLen = len;
  803267:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80326a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  80326d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803270:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  803273:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803276:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  803279:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80327c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80327f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803282:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803287:	01 c0                	add    %eax,%eax
  803289:	40                   	inc    %eax
  80328a:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803291:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  803294:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803298:	75 96                	jne    803230 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  80329a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80329e:	74 4f                	je     8032ef <malloc+0x17a>
		{
			idx = exLink - 1;
  8032a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032a3:	48                   	dec    %eax
  8032a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  8032a7:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8032ab:	75 1c                	jne    8032c9 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  8032ad:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032b0:	01 c0                	add    %eax,%eax
  8032b2:	40                   	inc    %eax
  8032b3:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  8032ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032bd:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  8032c4:	e9 e2 00 00 00       	jmp    8033ab <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  8032c9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032cc:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8032d1:	01 c0                	add    %eax,%eax
  8032d3:	8d 50 01             	lea    0x1(%eax),%edx
  8032d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8032d9:	01 c0                	add    %eax,%eax
  8032db:	40                   	inc    %eax
  8032dc:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032e3:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
  8032ea:	e9 bc 00 00 00       	jmp    8033ab <malloc+0x236>
		}
		else if (wLen > need)
  8032ef:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8032f2:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8032f5:	76 77                	jbe    80336e <malloc+0x1f9>
		{
			idx = wLink - 1;
  8032f7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032fa:	48                   	dec    %eax
  8032fb:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8032fe:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803301:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803304:	01 d0                	add    %edx,%eax
  803306:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  803309:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80330c:	01 c0                	add    %eax,%eax
  80330e:	89 c2                	mov    %eax,%edx
  803310:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803313:	2b 45 cc             	sub    -0x34(%ebp),%eax
  803316:	0d 00 00 00 30       	or     $0x30000000,%eax
  80331b:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  803322:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803325:	01 c0                	add    %eax,%eax
  803327:	8d 50 01             	lea    0x1(%eax),%edx
  80332a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80332d:	01 c0                	add    %eax,%eax
  80332f:	40                   	inc    %eax
  803330:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803337:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			if (wPrv == 0)
  80333e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803342:	75 12                	jne    803356 <malloc+0x1e1>
				__uhm[head] = r + 1;
  803344:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803347:	8d 50 01             	lea    0x1(%eax),%edx
  80334a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80334d:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803354:	eb 55                	jmp    8033ab <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  803356:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803359:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80335e:	01 c0                	add    %eax,%eax
  803360:	40                   	inc    %eax
  803361:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803364:	42                   	inc    %edx
  803365:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  80336c:	eb 3d                	jmp    8033ab <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80336e:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803374:	a1 20 63 94 00       	mov    0x946320,%eax
  803379:	29 c2                	sub    %eax,%edx
  80337b:	89 d0                	mov    %edx,%eax
  80337d:	c1 e8 0c             	shr    $0xc,%eax
  803380:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  803383:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803386:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803389:	01 d0                	add    %edx,%eax
  80338b:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80338e:	76 07                	jbe    803397 <malloc+0x222>
				return NULL;
  803390:	b8 00 00 00 00       	mov    $0x0,%eax
  803395:	eb 64                	jmp    8033fb <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  803397:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80339a:	c1 e0 0c             	shl    $0xc,%eax
  80339d:	89 c2                	mov    %eax,%edx
  80339f:	a1 54 62 94 00       	mov    0x946254,%eax
  8033a4:	01 d0                	add    %edx,%eax
  8033a6:	a3 54 62 94 00       	mov    %eax,0x946254
		}

		__uhm[2 * idx] = need | (1u << 28);
  8033ab:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033ae:	01 c0                	add    %eax,%eax
  8033b0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8033b3:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  8033b9:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8033c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033c3:	01 c0                	add    %eax,%eax
  8033c5:	40                   	inc    %eax
  8033c6:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8033cd:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8033d1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033d4:	c1 e0 0c             	shl    $0xc,%eax
  8033d7:	89 c2                	mov    %eax,%edx
  8033d9:	a1 20 63 94 00       	mov    0x946320,%eax
  8033de:	01 d0                	add    %edx,%eax
  8033e0:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8033e3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033e6:	c1 e0 0c             	shl    $0xc,%eax
  8033e9:	83 ec 08             	sub    $0x8,%esp
  8033ec:	50                   	push   %eax
  8033ed:	ff 75 b8             	pushl  -0x48(%ebp)
  8033f0:	e8 bc 08 00 00       	call   803cb1 <sys_allocate_user_mem>
  8033f5:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8033f8:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8033fb:	c9                   	leave  
  8033fc:	c3                   	ret    

008033fd <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8033fd:	55                   	push   %ebp
  8033fe:	89 e5                	mov    %esp,%ebp
  803400:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  803403:	8b 45 08             	mov    0x8(%ebp),%eax
  803406:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  803409:	a1 20 63 94 00       	mov    0x946320,%eax
  80340e:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  803411:	72 0a                	jb     80341d <free+0x20>
  803413:	a1 54 62 94 00       	mov    0x946254,%eax
  803418:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  80341b:	72 17                	jb     803434 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  80341d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803420:	68 98 5c 80 00       	push   $0x805c98
  803425:	68 a8 00 00 00       	push   $0xa8
  80342a:	68 2b 5c 80 00       	push   $0x805c2b
  80342f:	e8 ea e9 ff ff       	call   801e1e <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  803434:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803437:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80343a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80343d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803442:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  803445:	a1 20 63 94 00       	mov    0x946320,%eax
  80344a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80344d:	29 c2                	sub    %eax,%edx
  80344f:	89 d0                	mov    %edx,%eax
  803451:	c1 e8 0c             	shr    $0xc,%eax
  803454:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  803457:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80345a:	01 c0                	add    %eax,%eax
  80345c:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803463:	c1 e8 1c             	shr    $0x1c,%eax
  803466:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  803469:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  80346d:	75 1b                	jne    80348a <free+0x8d>
  80346f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803472:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803475:	74 13                	je     80348a <free+0x8d>
		{
			free_block(virtual_address);
  803477:	83 ec 0c             	sub    $0xc,%esp
  80347a:	ff 75 08             	pushl  0x8(%ebp)
  80347d:	e8 d5 0b 00 00       	call   804057 <free_block>
  803482:	83 c4 10             	add    $0x10,%esp
			return;
  803485:	e9 58 02 00 00       	jmp    8036e2 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80348a:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  80348e:	75 08                	jne    803498 <free+0x9b>
  803490:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803493:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803496:	74 17                	je     8034af <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  803498:	ff 75 d4             	pushl  -0x2c(%ebp)
  80349b:	68 98 5c 80 00       	push   $0x805c98
  8034a0:	68 b4 00 00 00       	push   $0xb4
  8034a5:	68 2b 5c 80 00       	push   $0x805c2b
  8034aa:	e8 6f e9 ff ff       	call   801e1e <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  8034af:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034b2:	01 c0                	add    %eax,%eax
  8034b4:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8034bb:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8034c0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  8034c3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8034c6:	c1 e0 0c             	shl    $0xc,%eax
  8034c9:	83 ec 08             	sub    $0x8,%esp
  8034cc:	50                   	push   %eax
  8034cd:	ff 75 d4             	pushl  -0x2c(%ebp)
  8034d0:	e8 c0 07 00 00       	call   803c95 <sys_free_user_mem>
  8034d5:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8034d8:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  8034df:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034e2:	01 c0                	add    %eax,%eax
  8034e4:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8034e7:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8034ed:	a1 20 63 94 00       	mov    0x946320,%eax
  8034f2:	29 c2                	sub    %eax,%edx
  8034f4:	89 d0                	mov    %edx,%eax
  8034f6:	c1 e8 0c             	shr    $0xc,%eax
  8034f9:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8034fc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  803503:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80350a:	8b 45 b8             	mov    -0x48(%ebp),%eax
  80350d:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803514:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  803517:	eb 21                	jmp    80353a <free+0x13d>
		{
			pp = prv;
  803519:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80351c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  80351f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803522:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  803525:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803528:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80352d:	01 c0                	add    %eax,%eax
  80352f:	40                   	inc    %eax
  803530:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803537:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  80353a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80353e:	74 09                	je     803549 <free+0x14c>
  803540:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803543:	48                   	dec    %eax
  803544:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803547:	72 d0                	jb     803519 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  803549:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80354c:	01 c0                	add    %eax,%eax
  80354e:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803555:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  803559:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80355c:	01 c0                	add    %eax,%eax
  80355e:	40                   	inc    %eax
  80355f:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803566:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  80356a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80356d:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803570:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803573:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803576:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803579:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80357c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80357f:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  803582:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803586:	74 6b                	je     8035f3 <free+0x1f6>
  803588:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80358b:	8d 48 ff             	lea    -0x1(%eax),%ecx
  80358e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803591:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803594:	01 d0                	add    %edx,%eax
  803596:	39 c1                	cmp    %eax,%ecx
  803598:	75 59                	jne    8035f3 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80359a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80359d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8035a2:	01 c0                	add    %eax,%eax
  8035a4:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8035ab:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8035b0:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  8035b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035b6:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8035bb:	01 c0                	add    %eax,%eax
  8035bd:	40                   	inc    %eax
  8035be:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8035c5:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  8035c8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035cb:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8035d0:	01 c0                	add    %eax,%eax
  8035d2:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8035d9:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  8035dd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8035e0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8035e5:	01 c0                	add    %eax,%eax
  8035e7:	40                   	inc    %eax
  8035e8:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8035ef:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8035f3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8035f7:	74 44                	je     80363d <free+0x240>
  8035f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035fc:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803601:	01 c0                	add    %eax,%eax
  803603:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80360a:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80360f:	89 c2                	mov    %eax,%edx
  803611:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803614:	01 d0                	add    %edx,%eax
  803616:	48                   	dec    %eax
  803617:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80361a:	75 21                	jne    80363d <free+0x240>
		{
			start = prv - 1;
  80361c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80361f:	48                   	dec    %eax
  803620:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  803623:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803626:	01 c0                	add    %eax,%eax
  803628:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80362f:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803634:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  803637:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80363a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  80363d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803640:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803643:	01 d0                	add    %edx,%eax
  803645:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  803648:	75 3e                	jne    803688 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  80364a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80364d:	01 c0                	add    %eax,%eax
  80364f:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803656:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  80365a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80365d:	01 c0                	add    %eax,%eax
  80365f:	40                   	inc    %eax
  803660:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803667:	00 00 00 00 
			link = 0;
  80366b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  803672:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803675:	c1 e0 0c             	shl    $0xc,%eax
  803678:	89 c2                	mov    %eax,%edx
  80367a:	a1 20 63 94 00       	mov    0x946320,%eax
  80367f:	01 d0                	add    %edx,%eax
  803681:	a3 54 62 94 00       	mov    %eax,0x946254
  803686:	eb 2e                	jmp    8036b6 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  803688:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80368b:	01 c0                	add    %eax,%eax
  80368d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803690:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  803696:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  80369d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036a0:	01 c0                	add    %eax,%eax
  8036a2:	8d 50 01             	lea    0x1(%eax),%edx
  8036a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036a8:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			link = start + 1;
  8036af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036b2:	40                   	inc    %eax
  8036b3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  8036b6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8036ba:	75 0f                	jne    8036cb <free+0x2ce>
			__uhm[head] = link;
  8036bc:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8036bf:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8036c2:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  8036c9:	eb 17                	jmp    8036e2 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  8036cb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036ce:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8036d3:	01 c0                	add    %eax,%eax
  8036d5:	8d 50 01             	lea    0x1(%eax),%edx
  8036d8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036db:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
}
  8036e2:	c9                   	leave  
  8036e3:	c3                   	ret    

008036e4 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8036e4:	55                   	push   %ebp
  8036e5:	89 e5                	mov    %esp,%ebp
  8036e7:	83 ec 18             	sub    $0x18,%esp
  8036ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8036ed:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8036f0:	e8 dc f8 ff ff       	call   802fd1 <uheap_init>
	if (size == 0) return NULL ;
  8036f5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8036f9:	75 07                	jne    803702 <smalloc+0x1e>
  8036fb:	b8 00 00 00 00       	mov    $0x0,%eax
  803700:	eb 17                	jmp    803719 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  803702:	83 ec 04             	sub    $0x4,%esp
  803705:	68 bc 5c 80 00       	push   $0x805cbc
  80370a:	68 fa 00 00 00       	push   $0xfa
  80370f:	68 2b 5c 80 00       	push   $0x805c2b
  803714:	e8 05 e7 ff ff       	call   801e1e <_panic>
}
  803719:	c9                   	leave  
  80371a:	c3                   	ret    

0080371b <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80371b:	55                   	push   %ebp
  80371c:	89 e5                	mov    %esp,%ebp
  80371e:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803721:	e8 ab f8 ff ff       	call   802fd1 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  803726:	83 ec 04             	sub    $0x4,%esp
  803729:	68 e4 5c 80 00       	push   $0x805ce4
  80372e:	68 0a 01 00 00       	push   $0x10a
  803733:	68 2b 5c 80 00       	push   $0x805c2b
  803738:	e8 e1 e6 ff ff       	call   801e1e <_panic>

0080373d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80373d:	55                   	push   %ebp
  80373e:	89 e5                	mov    %esp,%ebp
  803740:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803743:	83 ec 04             	sub    $0x4,%esp
  803746:	68 08 5d 80 00       	push   $0x805d08
  80374b:	68 19 01 00 00       	push   $0x119
  803750:	68 2b 5c 80 00       	push   $0x805c2b
  803755:	e8 c4 e6 ff ff       	call   801e1e <_panic>

0080375a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80375a:	55                   	push   %ebp
  80375b:	89 e5                	mov    %esp,%ebp
  80375d:	57                   	push   %edi
  80375e:	56                   	push   %esi
  80375f:	53                   	push   %ebx
  803760:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803763:	8b 45 08             	mov    0x8(%ebp),%eax
  803766:	8b 55 0c             	mov    0xc(%ebp),%edx
  803769:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80376c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80376f:	8b 7d 18             	mov    0x18(%ebp),%edi
  803772:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803775:	cd 30                	int    $0x30
  803777:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80377a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80377d:	83 c4 10             	add    $0x10,%esp
  803780:	5b                   	pop    %ebx
  803781:	5e                   	pop    %esi
  803782:	5f                   	pop    %edi
  803783:	5d                   	pop    %ebp
  803784:	c3                   	ret    

00803785 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803785:	55                   	push   %ebp
  803786:	89 e5                	mov    %esp,%ebp
  803788:	83 ec 04             	sub    $0x4,%esp
  80378b:	8b 45 10             	mov    0x10(%ebp),%eax
  80378e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803791:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803794:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803798:	8b 45 08             	mov    0x8(%ebp),%eax
  80379b:	6a 00                	push   $0x0
  80379d:	51                   	push   %ecx
  80379e:	52                   	push   %edx
  80379f:	ff 75 0c             	pushl  0xc(%ebp)
  8037a2:	50                   	push   %eax
  8037a3:	6a 00                	push   $0x0
  8037a5:	e8 b0 ff ff ff       	call   80375a <syscall>
  8037aa:	83 c4 18             	add    $0x18,%esp
}
  8037ad:	90                   	nop
  8037ae:	c9                   	leave  
  8037af:	c3                   	ret    

008037b0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8037b0:	55                   	push   %ebp
  8037b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8037b3:	6a 00                	push   $0x0
  8037b5:	6a 00                	push   $0x0
  8037b7:	6a 00                	push   $0x0
  8037b9:	6a 00                	push   $0x0
  8037bb:	6a 00                	push   $0x0
  8037bd:	6a 02                	push   $0x2
  8037bf:	e8 96 ff ff ff       	call   80375a <syscall>
  8037c4:	83 c4 18             	add    $0x18,%esp
}
  8037c7:	c9                   	leave  
  8037c8:	c3                   	ret    

008037c9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8037c9:	55                   	push   %ebp
  8037ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8037cc:	6a 00                	push   $0x0
  8037ce:	6a 00                	push   $0x0
  8037d0:	6a 00                	push   $0x0
  8037d2:	6a 00                	push   $0x0
  8037d4:	6a 00                	push   $0x0
  8037d6:	6a 03                	push   $0x3
  8037d8:	e8 7d ff ff ff       	call   80375a <syscall>
  8037dd:	83 c4 18             	add    $0x18,%esp
}
  8037e0:	90                   	nop
  8037e1:	c9                   	leave  
  8037e2:	c3                   	ret    

008037e3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8037e3:	55                   	push   %ebp
  8037e4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8037e6:	6a 00                	push   $0x0
  8037e8:	6a 00                	push   $0x0
  8037ea:	6a 00                	push   $0x0
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	6a 04                	push   $0x4
  8037f2:	e8 63 ff ff ff       	call   80375a <syscall>
  8037f7:	83 c4 18             	add    $0x18,%esp
}
  8037fa:	90                   	nop
  8037fb:	c9                   	leave  
  8037fc:	c3                   	ret    

008037fd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8037fd:	55                   	push   %ebp
  8037fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803800:	8b 55 0c             	mov    0xc(%ebp),%edx
  803803:	8b 45 08             	mov    0x8(%ebp),%eax
  803806:	6a 00                	push   $0x0
  803808:	6a 00                	push   $0x0
  80380a:	6a 00                	push   $0x0
  80380c:	52                   	push   %edx
  80380d:	50                   	push   %eax
  80380e:	6a 08                	push   $0x8
  803810:	e8 45 ff ff ff       	call   80375a <syscall>
  803815:	83 c4 18             	add    $0x18,%esp
}
  803818:	c9                   	leave  
  803819:	c3                   	ret    

0080381a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80381a:	55                   	push   %ebp
  80381b:	89 e5                	mov    %esp,%ebp
  80381d:	56                   	push   %esi
  80381e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80381f:	8b 75 18             	mov    0x18(%ebp),%esi
  803822:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803825:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803828:	8b 55 0c             	mov    0xc(%ebp),%edx
  80382b:	8b 45 08             	mov    0x8(%ebp),%eax
  80382e:	56                   	push   %esi
  80382f:	53                   	push   %ebx
  803830:	51                   	push   %ecx
  803831:	52                   	push   %edx
  803832:	50                   	push   %eax
  803833:	6a 09                	push   $0x9
  803835:	e8 20 ff ff ff       	call   80375a <syscall>
  80383a:	83 c4 18             	add    $0x18,%esp
}
  80383d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803840:	5b                   	pop    %ebx
  803841:	5e                   	pop    %esi
  803842:	5d                   	pop    %ebp
  803843:	c3                   	ret    

00803844 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803844:	55                   	push   %ebp
  803845:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803847:	6a 00                	push   $0x0
  803849:	6a 00                	push   $0x0
  80384b:	6a 00                	push   $0x0
  80384d:	6a 00                	push   $0x0
  80384f:	ff 75 08             	pushl  0x8(%ebp)
  803852:	6a 0a                	push   $0xa
  803854:	e8 01 ff ff ff       	call   80375a <syscall>
  803859:	83 c4 18             	add    $0x18,%esp
}
  80385c:	c9                   	leave  
  80385d:	c3                   	ret    

0080385e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80385e:	55                   	push   %ebp
  80385f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803861:	6a 00                	push   $0x0
  803863:	6a 00                	push   $0x0
  803865:	6a 00                	push   $0x0
  803867:	ff 75 0c             	pushl  0xc(%ebp)
  80386a:	ff 75 08             	pushl  0x8(%ebp)
  80386d:	6a 0b                	push   $0xb
  80386f:	e8 e6 fe ff ff       	call   80375a <syscall>
  803874:	83 c4 18             	add    $0x18,%esp
}
  803877:	c9                   	leave  
  803878:	c3                   	ret    

00803879 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803879:	55                   	push   %ebp
  80387a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80387c:	6a 00                	push   $0x0
  80387e:	6a 00                	push   $0x0
  803880:	6a 00                	push   $0x0
  803882:	6a 00                	push   $0x0
  803884:	6a 00                	push   $0x0
  803886:	6a 0c                	push   $0xc
  803888:	e8 cd fe ff ff       	call   80375a <syscall>
  80388d:	83 c4 18             	add    $0x18,%esp
}
  803890:	c9                   	leave  
  803891:	c3                   	ret    

00803892 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803892:	55                   	push   %ebp
  803893:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803895:	6a 00                	push   $0x0
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	6a 00                	push   $0x0
  80389f:	6a 0d                	push   $0xd
  8038a1:	e8 b4 fe ff ff       	call   80375a <syscall>
  8038a6:	83 c4 18             	add    $0x18,%esp
}
  8038a9:	c9                   	leave  
  8038aa:	c3                   	ret    

008038ab <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8038ab:	55                   	push   %ebp
  8038ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8038ae:	6a 00                	push   $0x0
  8038b0:	6a 00                	push   $0x0
  8038b2:	6a 00                	push   $0x0
  8038b4:	6a 00                	push   $0x0
  8038b6:	6a 00                	push   $0x0
  8038b8:	6a 0e                	push   $0xe
  8038ba:	e8 9b fe ff ff       	call   80375a <syscall>
  8038bf:	83 c4 18             	add    $0x18,%esp
}
  8038c2:	c9                   	leave  
  8038c3:	c3                   	ret    

008038c4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8038c4:	55                   	push   %ebp
  8038c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8038c7:	6a 00                	push   $0x0
  8038c9:	6a 00                	push   $0x0
  8038cb:	6a 00                	push   $0x0
  8038cd:	6a 00                	push   $0x0
  8038cf:	6a 00                	push   $0x0
  8038d1:	6a 0f                	push   $0xf
  8038d3:	e8 82 fe ff ff       	call   80375a <syscall>
  8038d8:	83 c4 18             	add    $0x18,%esp
}
  8038db:	c9                   	leave  
  8038dc:	c3                   	ret    

008038dd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8038dd:	55                   	push   %ebp
  8038de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 00                	push   $0x0
  8038e4:	6a 00                	push   $0x0
  8038e6:	6a 00                	push   $0x0
  8038e8:	ff 75 08             	pushl  0x8(%ebp)
  8038eb:	6a 10                	push   $0x10
  8038ed:	e8 68 fe ff ff       	call   80375a <syscall>
  8038f2:	83 c4 18             	add    $0x18,%esp
}
  8038f5:	c9                   	leave  
  8038f6:	c3                   	ret    

008038f7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8038f7:	55                   	push   %ebp
  8038f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8038fa:	6a 00                	push   $0x0
  8038fc:	6a 00                	push   $0x0
  8038fe:	6a 00                	push   $0x0
  803900:	6a 00                	push   $0x0
  803902:	6a 00                	push   $0x0
  803904:	6a 11                	push   $0x11
  803906:	e8 4f fe ff ff       	call   80375a <syscall>
  80390b:	83 c4 18             	add    $0x18,%esp
}
  80390e:	90                   	nop
  80390f:	c9                   	leave  
  803910:	c3                   	ret    

00803911 <sys_cputc>:

void
sys_cputc(const char c)
{
  803911:	55                   	push   %ebp
  803912:	89 e5                	mov    %esp,%ebp
  803914:	83 ec 04             	sub    $0x4,%esp
  803917:	8b 45 08             	mov    0x8(%ebp),%eax
  80391a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80391d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803921:	6a 00                	push   $0x0
  803923:	6a 00                	push   $0x0
  803925:	6a 00                	push   $0x0
  803927:	6a 00                	push   $0x0
  803929:	50                   	push   %eax
  80392a:	6a 01                	push   $0x1
  80392c:	e8 29 fe ff ff       	call   80375a <syscall>
  803931:	83 c4 18             	add    $0x18,%esp
}
  803934:	90                   	nop
  803935:	c9                   	leave  
  803936:	c3                   	ret    

00803937 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803937:	55                   	push   %ebp
  803938:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80393a:	6a 00                	push   $0x0
  80393c:	6a 00                	push   $0x0
  80393e:	6a 00                	push   $0x0
  803940:	6a 00                	push   $0x0
  803942:	6a 00                	push   $0x0
  803944:	6a 14                	push   $0x14
  803946:	e8 0f fe ff ff       	call   80375a <syscall>
  80394b:	83 c4 18             	add    $0x18,%esp
}
  80394e:	90                   	nop
  80394f:	c9                   	leave  
  803950:	c3                   	ret    

00803951 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803951:	55                   	push   %ebp
  803952:	89 e5                	mov    %esp,%ebp
  803954:	83 ec 04             	sub    $0x4,%esp
  803957:	8b 45 10             	mov    0x10(%ebp),%eax
  80395a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80395d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803960:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803964:	8b 45 08             	mov    0x8(%ebp),%eax
  803967:	6a 00                	push   $0x0
  803969:	51                   	push   %ecx
  80396a:	52                   	push   %edx
  80396b:	ff 75 0c             	pushl  0xc(%ebp)
  80396e:	50                   	push   %eax
  80396f:	6a 15                	push   $0x15
  803971:	e8 e4 fd ff ff       	call   80375a <syscall>
  803976:	83 c4 18             	add    $0x18,%esp
}
  803979:	c9                   	leave  
  80397a:	c3                   	ret    

0080397b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80397b:	55                   	push   %ebp
  80397c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80397e:	8b 55 10             	mov    0x10(%ebp),%edx
  803981:	8b 45 0c             	mov    0xc(%ebp),%eax
  803984:	6a 00                	push   $0x0
  803986:	6a 00                	push   $0x0
  803988:	52                   	push   %edx
  803989:	50                   	push   %eax
  80398a:	ff 75 08             	pushl  0x8(%ebp)
  80398d:	6a 16                	push   $0x16
  80398f:	e8 c6 fd ff ff       	call   80375a <syscall>
  803994:	83 c4 18             	add    $0x18,%esp
}
  803997:	c9                   	leave  
  803998:	c3                   	ret    

00803999 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803999:	55                   	push   %ebp
  80399a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80399c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80399f:	8b 45 08             	mov    0x8(%ebp),%eax
  8039a2:	6a 00                	push   $0x0
  8039a4:	6a 00                	push   $0x0
  8039a6:	6a 00                	push   $0x0
  8039a8:	52                   	push   %edx
  8039a9:	50                   	push   %eax
  8039aa:	6a 17                	push   $0x17
  8039ac:	e8 a9 fd ff ff       	call   80375a <syscall>
  8039b1:	83 c4 18             	add    $0x18,%esp
}
  8039b4:	c9                   	leave  
  8039b5:	c3                   	ret    

008039b6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8039b6:	55                   	push   %ebp
  8039b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8039b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8039bf:	6a 00                	push   $0x0
  8039c1:	6a 00                	push   $0x0
  8039c3:	6a 00                	push   $0x0
  8039c5:	52                   	push   %edx
  8039c6:	50                   	push   %eax
  8039c7:	6a 18                	push   $0x18
  8039c9:	e8 8c fd ff ff       	call   80375a <syscall>
  8039ce:	83 c4 18             	add    $0x18,%esp
}
  8039d1:	c9                   	leave  
  8039d2:	c3                   	ret    

008039d3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8039d3:	55                   	push   %ebp
  8039d4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8039d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8039d9:	6a 00                	push   $0x0
  8039db:	ff 75 14             	pushl  0x14(%ebp)
  8039de:	ff 75 10             	pushl  0x10(%ebp)
  8039e1:	ff 75 0c             	pushl  0xc(%ebp)
  8039e4:	50                   	push   %eax
  8039e5:	6a 19                	push   $0x19
  8039e7:	e8 6e fd ff ff       	call   80375a <syscall>
  8039ec:	83 c4 18             	add    $0x18,%esp
}
  8039ef:	c9                   	leave  
  8039f0:	c3                   	ret    

008039f1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8039f1:	55                   	push   %ebp
  8039f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8039f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8039f7:	6a 00                	push   $0x0
  8039f9:	6a 00                	push   $0x0
  8039fb:	6a 00                	push   $0x0
  8039fd:	6a 00                	push   $0x0
  8039ff:	50                   	push   %eax
  803a00:	6a 1a                	push   $0x1a
  803a02:	e8 53 fd ff ff       	call   80375a <syscall>
  803a07:	83 c4 18             	add    $0x18,%esp
}
  803a0a:	90                   	nop
  803a0b:	c9                   	leave  
  803a0c:	c3                   	ret    

00803a0d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803a0d:	55                   	push   %ebp
  803a0e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803a10:	8b 45 08             	mov    0x8(%ebp),%eax
  803a13:	6a 00                	push   $0x0
  803a15:	6a 00                	push   $0x0
  803a17:	6a 00                	push   $0x0
  803a19:	6a 00                	push   $0x0
  803a1b:	50                   	push   %eax
  803a1c:	6a 1b                	push   $0x1b
  803a1e:	e8 37 fd ff ff       	call   80375a <syscall>
  803a23:	83 c4 18             	add    $0x18,%esp
}
  803a26:	c9                   	leave  
  803a27:	c3                   	ret    

00803a28 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803a28:	55                   	push   %ebp
  803a29:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803a2b:	6a 00                	push   $0x0
  803a2d:	6a 00                	push   $0x0
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 05                	push   $0x5
  803a37:	e8 1e fd ff ff       	call   80375a <syscall>
  803a3c:	83 c4 18             	add    $0x18,%esp
}
  803a3f:	c9                   	leave  
  803a40:	c3                   	ret    

00803a41 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803a41:	55                   	push   %ebp
  803a42:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803a44:	6a 00                	push   $0x0
  803a46:	6a 00                	push   $0x0
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	6a 06                	push   $0x6
  803a50:	e8 05 fd ff ff       	call   80375a <syscall>
  803a55:	83 c4 18             	add    $0x18,%esp
}
  803a58:	c9                   	leave  
  803a59:	c3                   	ret    

00803a5a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803a5a:	55                   	push   %ebp
  803a5b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803a5d:	6a 00                	push   $0x0
  803a5f:	6a 00                	push   $0x0
  803a61:	6a 00                	push   $0x0
  803a63:	6a 00                	push   $0x0
  803a65:	6a 00                	push   $0x0
  803a67:	6a 07                	push   $0x7
  803a69:	e8 ec fc ff ff       	call   80375a <syscall>
  803a6e:	83 c4 18             	add    $0x18,%esp
}
  803a71:	c9                   	leave  
  803a72:	c3                   	ret    

00803a73 <sys_exit_env>:


void sys_exit_env(void)
{
  803a73:	55                   	push   %ebp
  803a74:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803a76:	6a 00                	push   $0x0
  803a78:	6a 00                	push   $0x0
  803a7a:	6a 00                	push   $0x0
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 1c                	push   $0x1c
  803a82:	e8 d3 fc ff ff       	call   80375a <syscall>
  803a87:	83 c4 18             	add    $0x18,%esp
}
  803a8a:	90                   	nop
  803a8b:	c9                   	leave  
  803a8c:	c3                   	ret    

00803a8d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803a8d:	55                   	push   %ebp
  803a8e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803a90:	6a 00                	push   $0x0
  803a92:	6a 00                	push   $0x0
  803a94:	ff 75 10             	pushl  0x10(%ebp)
  803a97:	ff 75 0c             	pushl  0xc(%ebp)
  803a9a:	ff 75 08             	pushl  0x8(%ebp)
  803a9d:	6a 13                	push   $0x13
  803a9f:	e8 b6 fc ff ff       	call   80375a <syscall>
  803aa4:	83 c4 18             	add    $0x18,%esp
	return ;
  803aa7:	90                   	nop
}
  803aa8:	c9                   	leave  
  803aa9:	c3                   	ret    

00803aaa <sys_rcr2>:
uint32 sys_rcr2()
{
  803aaa:	55                   	push   %ebp
  803aab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803aad:	6a 00                	push   $0x0
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 00                	push   $0x0
  803ab5:	6a 00                	push   $0x0
  803ab7:	6a 1e                	push   $0x1e
  803ab9:	e8 9c fc ff ff       	call   80375a <syscall>
  803abe:	83 c4 18             	add    $0x18,%esp
}
  803ac1:	c9                   	leave  
  803ac2:	c3                   	ret    

00803ac3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803ac3:	55                   	push   %ebp
  803ac4:	89 e5                	mov    %esp,%ebp
  803ac6:	83 ec 04             	sub    $0x4,%esp
  803ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  803acc:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803acf:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803ad3:	6a 00                	push   $0x0
  803ad5:	6a 00                	push   $0x0
  803ad7:	6a 00                	push   $0x0
  803ad9:	6a 00                	push   $0x0
  803adb:	50                   	push   %eax
  803adc:	6a 1f                	push   $0x1f
  803ade:	e8 77 fc ff ff       	call   80375a <syscall>
  803ae3:	83 c4 18             	add    $0x18,%esp
	return ;
  803ae6:	90                   	nop
}
  803ae7:	c9                   	leave  
  803ae8:	c3                   	ret    

00803ae9 <rsttst>:
void rsttst()
{
  803ae9:	55                   	push   %ebp
  803aea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803aec:	6a 00                	push   $0x0
  803aee:	6a 00                	push   $0x0
  803af0:	6a 00                	push   $0x0
  803af2:	6a 00                	push   $0x0
  803af4:	6a 00                	push   $0x0
  803af6:	6a 21                	push   $0x21
  803af8:	e8 5d fc ff ff       	call   80375a <syscall>
  803afd:	83 c4 18             	add    $0x18,%esp
	return ;
  803b00:	90                   	nop
}
  803b01:	c9                   	leave  
  803b02:	c3                   	ret    

00803b03 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803b03:	55                   	push   %ebp
  803b04:	89 e5                	mov    %esp,%ebp
  803b06:	83 ec 04             	sub    $0x4,%esp
  803b09:	8b 45 14             	mov    0x14(%ebp),%eax
  803b0c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803b0f:	8b 55 18             	mov    0x18(%ebp),%edx
  803b12:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803b16:	52                   	push   %edx
  803b17:	50                   	push   %eax
  803b18:	ff 75 10             	pushl  0x10(%ebp)
  803b1b:	ff 75 0c             	pushl  0xc(%ebp)
  803b1e:	ff 75 08             	pushl  0x8(%ebp)
  803b21:	6a 20                	push   $0x20
  803b23:	e8 32 fc ff ff       	call   80375a <syscall>
  803b28:	83 c4 18             	add    $0x18,%esp
	return ;
  803b2b:	90                   	nop
}
  803b2c:	c9                   	leave  
  803b2d:	c3                   	ret    

00803b2e <chktst>:
void chktst(uint32 n)
{
  803b2e:	55                   	push   %ebp
  803b2f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803b31:	6a 00                	push   $0x0
  803b33:	6a 00                	push   $0x0
  803b35:	6a 00                	push   $0x0
  803b37:	6a 00                	push   $0x0
  803b39:	ff 75 08             	pushl  0x8(%ebp)
  803b3c:	6a 22                	push   $0x22
  803b3e:	e8 17 fc ff ff       	call   80375a <syscall>
  803b43:	83 c4 18             	add    $0x18,%esp
	return ;
  803b46:	90                   	nop
}
  803b47:	c9                   	leave  
  803b48:	c3                   	ret    

00803b49 <inctst>:

void inctst()
{
  803b49:	55                   	push   %ebp
  803b4a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803b4c:	6a 00                	push   $0x0
  803b4e:	6a 00                	push   $0x0
  803b50:	6a 00                	push   $0x0
  803b52:	6a 00                	push   $0x0
  803b54:	6a 00                	push   $0x0
  803b56:	6a 23                	push   $0x23
  803b58:	e8 fd fb ff ff       	call   80375a <syscall>
  803b5d:	83 c4 18             	add    $0x18,%esp
	return ;
  803b60:	90                   	nop
}
  803b61:	c9                   	leave  
  803b62:	c3                   	ret    

00803b63 <gettst>:
uint32 gettst()
{
  803b63:	55                   	push   %ebp
  803b64:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803b66:	6a 00                	push   $0x0
  803b68:	6a 00                	push   $0x0
  803b6a:	6a 00                	push   $0x0
  803b6c:	6a 00                	push   $0x0
  803b6e:	6a 00                	push   $0x0
  803b70:	6a 24                	push   $0x24
  803b72:	e8 e3 fb ff ff       	call   80375a <syscall>
  803b77:	83 c4 18             	add    $0x18,%esp
}
  803b7a:	c9                   	leave  
  803b7b:	c3                   	ret    

00803b7c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803b7c:	55                   	push   %ebp
  803b7d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803b7f:	6a 00                	push   $0x0
  803b81:	6a 00                	push   $0x0
  803b83:	6a 00                	push   $0x0
  803b85:	6a 00                	push   $0x0
  803b87:	6a 00                	push   $0x0
  803b89:	6a 25                	push   $0x25
  803b8b:	e8 ca fb ff ff       	call   80375a <syscall>
  803b90:	83 c4 18             	add    $0x18,%esp
  803b93:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803b98:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803b9d:	c9                   	leave  
  803b9e:	c3                   	ret    

00803b9f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803b9f:	55                   	push   %ebp
  803ba0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803ba2:	8b 45 08             	mov    0x8(%ebp),%eax
  803ba5:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803baa:	6a 00                	push   $0x0
  803bac:	6a 00                	push   $0x0
  803bae:	6a 00                	push   $0x0
  803bb0:	6a 00                	push   $0x0
  803bb2:	ff 75 08             	pushl  0x8(%ebp)
  803bb5:	6a 26                	push   $0x26
  803bb7:	e8 9e fb ff ff       	call   80375a <syscall>
  803bbc:	83 c4 18             	add    $0x18,%esp
	return ;
  803bbf:	90                   	nop
}
  803bc0:	c9                   	leave  
  803bc1:	c3                   	ret    

00803bc2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803bc2:	55                   	push   %ebp
  803bc3:	89 e5                	mov    %esp,%ebp
  803bc5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803bc6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803bc9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803bcc:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bcf:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd2:	6a 00                	push   $0x0
  803bd4:	53                   	push   %ebx
  803bd5:	51                   	push   %ecx
  803bd6:	52                   	push   %edx
  803bd7:	50                   	push   %eax
  803bd8:	6a 27                	push   $0x27
  803bda:	e8 7b fb ff ff       	call   80375a <syscall>
  803bdf:	83 c4 18             	add    $0x18,%esp
}
  803be2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803be5:	c9                   	leave  
  803be6:	c3                   	ret    

00803be7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803be7:	55                   	push   %ebp
  803be8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803bea:	8b 55 0c             	mov    0xc(%ebp),%edx
  803bed:	8b 45 08             	mov    0x8(%ebp),%eax
  803bf0:	6a 00                	push   $0x0
  803bf2:	6a 00                	push   $0x0
  803bf4:	6a 00                	push   $0x0
  803bf6:	52                   	push   %edx
  803bf7:	50                   	push   %eax
  803bf8:	6a 28                	push   $0x28
  803bfa:	e8 5b fb ff ff       	call   80375a <syscall>
  803bff:	83 c4 18             	add    $0x18,%esp
}
  803c02:	c9                   	leave  
  803c03:	c3                   	ret    

00803c04 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803c04:	55                   	push   %ebp
  803c05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803c07:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803c0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  803c10:	6a 00                	push   $0x0
  803c12:	51                   	push   %ecx
  803c13:	ff 75 10             	pushl  0x10(%ebp)
  803c16:	52                   	push   %edx
  803c17:	50                   	push   %eax
  803c18:	6a 29                	push   $0x29
  803c1a:	e8 3b fb ff ff       	call   80375a <syscall>
  803c1f:	83 c4 18             	add    $0x18,%esp
}
  803c22:	c9                   	leave  
  803c23:	c3                   	ret    

00803c24 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803c24:	55                   	push   %ebp
  803c25:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803c27:	6a 00                	push   $0x0
  803c29:	6a 00                	push   $0x0
  803c2b:	ff 75 10             	pushl  0x10(%ebp)
  803c2e:	ff 75 0c             	pushl  0xc(%ebp)
  803c31:	ff 75 08             	pushl  0x8(%ebp)
  803c34:	6a 12                	push   $0x12
  803c36:	e8 1f fb ff ff       	call   80375a <syscall>
  803c3b:	83 c4 18             	add    $0x18,%esp
	return ;
  803c3e:	90                   	nop
}
  803c3f:	c9                   	leave  
  803c40:	c3                   	ret    

00803c41 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803c41:	55                   	push   %ebp
  803c42:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803c44:	8b 55 0c             	mov    0xc(%ebp),%edx
  803c47:	8b 45 08             	mov    0x8(%ebp),%eax
  803c4a:	6a 00                	push   $0x0
  803c4c:	6a 00                	push   $0x0
  803c4e:	6a 00                	push   $0x0
  803c50:	52                   	push   %edx
  803c51:	50                   	push   %eax
  803c52:	6a 2a                	push   $0x2a
  803c54:	e8 01 fb ff ff       	call   80375a <syscall>
  803c59:	83 c4 18             	add    $0x18,%esp
	return;
  803c5c:	90                   	nop
}
  803c5d:	c9                   	leave  
  803c5e:	c3                   	ret    

00803c5f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803c5f:	55                   	push   %ebp
  803c60:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803c62:	6a 00                	push   $0x0
  803c64:	6a 00                	push   $0x0
  803c66:	6a 00                	push   $0x0
  803c68:	6a 00                	push   $0x0
  803c6a:	6a 00                	push   $0x0
  803c6c:	6a 2b                	push   $0x2b
  803c6e:	e8 e7 fa ff ff       	call   80375a <syscall>
  803c73:	83 c4 18             	add    $0x18,%esp
}
  803c76:	c9                   	leave  
  803c77:	c3                   	ret    

00803c78 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803c78:	55                   	push   %ebp
  803c79:	89 e5                	mov    %esp,%ebp
  803c7b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803c7e:	83 ec 04             	sub    $0x4,%esp
  803c81:	68 2c 5d 80 00       	push   $0x805d2c
  803c86:	68 0a 01 00 00       	push   $0x10a
  803c8b:	68 3c 5d 80 00       	push   $0x805d3c
  803c90:	e8 89 e1 ff ff       	call   801e1e <_panic>

00803c95 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803c95:	55                   	push   %ebp
  803c96:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803c98:	6a 00                	push   $0x0
  803c9a:	6a 00                	push   $0x0
  803c9c:	6a 00                	push   $0x0
  803c9e:	ff 75 0c             	pushl  0xc(%ebp)
  803ca1:	ff 75 08             	pushl  0x8(%ebp)
  803ca4:	6a 33                	push   $0x33
  803ca6:	e8 af fa ff ff       	call   80375a <syscall>
  803cab:	83 c4 18             	add    $0x18,%esp
	return;
  803cae:	90                   	nop
}
  803caf:	c9                   	leave  
  803cb0:	c3                   	ret    

00803cb1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803cb1:	55                   	push   %ebp
  803cb2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803cb4:	6a 00                	push   $0x0
  803cb6:	6a 00                	push   $0x0
  803cb8:	6a 00                	push   $0x0
  803cba:	ff 75 0c             	pushl  0xc(%ebp)
  803cbd:	ff 75 08             	pushl  0x8(%ebp)
  803cc0:	6a 34                	push   $0x34
  803cc2:	e8 93 fa ff ff       	call   80375a <syscall>
  803cc7:	83 c4 18             	add    $0x18,%esp
	return ;
  803cca:	90                   	nop
}
  803ccb:	c9                   	leave  
  803ccc:	c3                   	ret    

00803ccd <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803ccd:	55                   	push   %ebp
  803cce:	89 e5                	mov    %esp,%ebp
  803cd0:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803cd3:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803cda:	eb 36                	jmp    803d12 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803cdc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cdf:	c1 e0 04             	shl    $0x4,%eax
  803ce2:	05 60 62 94 00       	add    $0x946260,%eax
  803ce7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ced:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803cf0:	c1 e0 04             	shl    $0x4,%eax
  803cf3:	05 64 62 94 00       	add    $0x946264,%eax
  803cf8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803cfe:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d01:	c1 e0 04             	shl    $0x4,%eax
  803d04:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d09:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803d0f:	ff 45 fc             	incl   -0x4(%ebp)
  803d12:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803d16:	7e c4                	jle    803cdc <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803d18:	90                   	nop
  803d19:	c9                   	leave  
  803d1a:	c3                   	ret    

00803d1b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803d1b:	55                   	push   %ebp
  803d1c:	89 e5                	mov    %esp,%ebp
  803d1e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d21:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803d28:	eb 24                	jmp    803d4e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803d2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d2d:	c1 e0 04             	shl    $0x4,%eax
  803d30:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d35:	8b 00                	mov    (%eax),%eax
  803d37:	83 ec 04             	sub    $0x4,%esp
  803d3a:	50                   	push   %eax
  803d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  803d3e:	68 4c 5d 80 00       	push   $0x805d4c
  803d43:	e8 a4 e3 ff ff       	call   8020ec <cprintf>
  803d48:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803d4b:	ff 45 f4             	incl   -0xc(%ebp)
  803d4e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803d52:	7e d6                	jle    803d2a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803d54:	90                   	nop
  803d55:	c9                   	leave  
  803d56:	c3                   	ret    

00803d57 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803d57:	55                   	push   %ebp
  803d58:	89 e5                	mov    %esp,%ebp
  803d5a:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803d5d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803d61:	75 07                	jne    803d6a <get_block_size+0x13>
			return 0;
  803d63:	b8 00 00 00 00       	mov    $0x0,%eax
  803d68:	eb 1c                	jmp    803d86 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  803d6d:	83 e8 0a             	sub    $0xa,%eax
  803d70:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  803d73:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803d76:	8a 00                	mov    (%eax),%al
  803d78:	0f b6 c0             	movzbl %al,%eax
  803d7b:	ba 01 00 00 00       	mov    $0x1,%edx
  803d80:	88 c1                	mov    %al,%cl
  803d82:	d3 e2                	shl    %cl,%edx
  803d84:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  803d86:	c9                   	leave  
  803d87:	c3                   	ret    

00803d88 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803d88:	55                   	push   %ebp
  803d89:	89 e5                	mov    %esp,%ebp
  803d8b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  803d8e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803d92:	75 0a                	jne    803d9e <alloc_block+0x16>
			return NULL;
  803d94:	b8 00 00 00 00       	mov    $0x0,%eax
  803d99:	e9 b7 02 00 00       	jmp    804055 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  803d9e:	8b 45 08             	mov    0x8(%ebp),%eax
  803da1:	83 c0 0a             	add    $0xa,%eax
  803da4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803da7:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803dae:	eb 03                	jmp    803db3 <alloc_block+0x2b>
		{
			target_level++;
  803db0:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803db3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803db6:	ba 01 00 00 00       	mov    $0x1,%edx
  803dbb:	88 c1                	mov    %al,%cl
  803dbd:	d3 e2                	shl    %cl,%edx
  803dbf:	89 d0                	mov    %edx,%eax
  803dc1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803dc4:	72 ea                	jb     803db0 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803dc6:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803dca:	7e 0a                	jle    803dd6 <alloc_block+0x4e>
			return NULL;
  803dcc:	b8 00 00 00 00       	mov    $0x0,%eax
  803dd1:	e9 7f 02 00 00       	jmp    804055 <alloc_block+0x2cd>

		int current_level = target_level;
  803dd6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dd9:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803ddc:	eb 03                	jmp    803de1 <alloc_block+0x59>
		{
			current_level++;
  803dde:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803de1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803de5:	7f 11                	jg     803df8 <alloc_block+0x70>
  803de7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dea:	c1 e0 04             	shl    $0x4,%eax
  803ded:	05 60 62 94 00       	add    $0x946260,%eax
  803df2:	8b 00                	mov    (%eax),%eax
  803df4:	85 c0                	test   %eax,%eax
  803df6:	74 e6                	je     803dde <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803df8:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803dfc:	0f 8e 94 00 00 00    	jle    803e96 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803e02:	e8 09 f2 ff ff       	call   803010 <create_buddy_space>
  803e07:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803e0a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803e0e:	75 0a                	jne    803e1a <alloc_block+0x92>
				return NULL;
  803e10:	b8 00 00 00 00       	mov    $0x0,%eax
  803e15:	e9 3b 02 00 00       	jmp    804055 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803e1a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803e1d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  803e20:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e23:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803e26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e29:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  803e2d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803e31:	75 14                	jne    803e47 <alloc_block+0xbf>
  803e33:	83 ec 04             	sub    $0x4,%esp
  803e36:	68 5c 5d 80 00       	push   $0x805d5c
  803e3b:	6a 5b                	push   $0x5b
  803e3d:	68 7f 5d 80 00       	push   $0x805d7f
  803e42:	e8 d7 df ff ff       	call   801e1e <_panic>
  803e47:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803e4d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e50:	89 50 02             	mov    %edx,0x2(%eax)
  803e53:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e56:	8b 40 02             	mov    0x2(%eax),%eax
  803e59:	85 c0                	test   %eax,%eax
  803e5b:	74 0d                	je     803e6a <alloc_block+0xe2>
  803e5d:	a1 10 63 94 00       	mov    0x946310,%eax
  803e62:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803e65:	89 50 06             	mov    %edx,0x6(%eax)
  803e68:	eb 08                	jmp    803e72 <alloc_block+0xea>
  803e6a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e6d:	a3 14 63 94 00       	mov    %eax,0x946314
  803e72:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e75:	a3 10 63 94 00       	mov    %eax,0x946310
  803e7a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e7d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e84:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803e89:	40                   	inc    %eax
  803e8a:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  803e8f:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  803e96:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e99:	c1 e0 04             	shl    $0x4,%eax
  803e9c:	05 60 62 94 00       	add    $0x946260,%eax
  803ea1:	8b 00                	mov    (%eax),%eax
  803ea3:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  803ea6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803eaa:	75 14                	jne    803ec0 <alloc_block+0x138>
  803eac:	83 ec 04             	sub    $0x4,%esp
  803eaf:	68 97 5d 80 00       	push   $0x805d97
  803eb4:	6a 60                	push   $0x60
  803eb6:	68 7f 5d 80 00       	push   $0x805d7f
  803ebb:	e8 5e df ff ff       	call   801e1e <_panic>
  803ec0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ec3:	8b 40 02             	mov    0x2(%eax),%eax
  803ec6:	85 c0                	test   %eax,%eax
  803ec8:	74 11                	je     803edb <alloc_block+0x153>
  803eca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ecd:	8b 40 02             	mov    0x2(%eax),%eax
  803ed0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803ed3:	8b 52 06             	mov    0x6(%edx),%edx
  803ed6:	89 50 06             	mov    %edx,0x6(%eax)
  803ed9:	eb 14                	jmp    803eef <alloc_block+0x167>
  803edb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ede:	8b 40 06             	mov    0x6(%eax),%eax
  803ee1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803ee4:	c1 e2 04             	shl    $0x4,%edx
  803ee7:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803eed:	89 02                	mov    %eax,(%edx)
  803eef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ef2:	8b 40 06             	mov    0x6(%eax),%eax
  803ef5:	85 c0                	test   %eax,%eax
  803ef7:	74 11                	je     803f0a <alloc_block+0x182>
  803ef9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803efc:	8b 40 06             	mov    0x6(%eax),%eax
  803eff:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803f02:	8b 52 02             	mov    0x2(%edx),%edx
  803f05:	89 50 02             	mov    %edx,0x2(%eax)
  803f08:	eb 14                	jmp    803f1e <alloc_block+0x196>
  803f0a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803f0d:	8b 40 02             	mov    0x2(%eax),%eax
  803f10:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803f13:	c1 e2 04             	shl    $0x4,%edx
  803f16:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803f1c:	89 02                	mov    %eax,(%edx)
  803f1e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803f21:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803f2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f35:	c1 e0 04             	shl    $0x4,%eax
  803f38:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f3d:	8b 00                	mov    (%eax),%eax
  803f3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  803f42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f45:	c1 e0 04             	shl    $0x4,%eax
  803f48:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f4d:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  803f4f:	e9 de 00 00 00       	jmp    804032 <alloc_block+0x2aa>
		{
			current_level--;
  803f54:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  803f57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803f5a:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  803f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f60:	ba 01 00 00 00       	mov    $0x1,%edx
  803f65:	88 c1                	mov    %al,%cl
  803f67:	d3 e2                	shl    %cl,%edx
  803f69:	89 d0                	mov    %edx,%eax
  803f6b:	89 c2                	mov    %eax,%edx
  803f6d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f70:	01 d0                	add    %edx,%eax
  803f72:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803f75:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803f78:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  803f7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f7e:	88 c2                	mov    %al,%dl
  803f80:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803f83:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803f85:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803f88:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  803f8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f8f:	88 c2                	mov    %al,%dl
  803f91:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f94:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803f96:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f99:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  803f9d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803fa1:	75 14                	jne    803fb7 <alloc_block+0x22f>
  803fa3:	83 ec 04             	sub    $0x4,%esp
  803fa6:	68 5c 5d 80 00       	push   $0x805d5c
  803fab:	6a 70                	push   $0x70
  803fad:	68 7f 5d 80 00       	push   $0x805d7f
  803fb2:	e8 67 de ff ff       	call   801e1e <_panic>
  803fb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fba:	c1 e0 04             	shl    $0x4,%eax
  803fbd:	05 60 62 94 00       	add    $0x946260,%eax
  803fc2:	8b 10                	mov    (%eax),%edx
  803fc4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fc7:	89 50 02             	mov    %edx,0x2(%eax)
  803fca:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fcd:	8b 40 02             	mov    0x2(%eax),%eax
  803fd0:	85 c0                	test   %eax,%eax
  803fd2:	74 15                	je     803fe9 <alloc_block+0x261>
  803fd4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fd7:	c1 e0 04             	shl    $0x4,%eax
  803fda:	05 60 62 94 00       	add    $0x946260,%eax
  803fdf:	8b 00                	mov    (%eax),%eax
  803fe1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803fe4:	89 50 06             	mov    %edx,0x6(%eax)
  803fe7:	eb 11                	jmp    803ffa <alloc_block+0x272>
  803fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803fec:	c1 e0 04             	shl    $0x4,%eax
  803fef:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803ff5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ff8:	89 02                	mov    %eax,(%edx)
  803ffa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ffd:	c1 e0 04             	shl    $0x4,%eax
  804000:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804006:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804009:	89 02                	mov    %eax,(%edx)
  80400b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80400e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804015:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804018:	c1 e0 04             	shl    $0x4,%eax
  80401b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804020:	8b 00                	mov    (%eax),%eax
  804022:	8d 50 01             	lea    0x1(%eax),%edx
  804025:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804028:	c1 e0 04             	shl    $0x4,%eax
  80402b:	05 6c 62 94 00       	add    $0x94626c,%eax
  804030:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  804032:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804035:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  804038:	0f 8f 16 ff ff ff    	jg     803f54 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80403e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804041:	88 c2                	mov    %al,%dl
  804043:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804046:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  804048:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80404b:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80404f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804052:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  804055:	c9                   	leave  
  804056:	c3                   	ret    

00804057 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  804057:	55                   	push   %ebp
  804058:	89 e5                	mov    %esp,%ebp
  80405a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  80405d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804061:	0f 84 6e 03 00 00    	je     8043d5 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  804067:	8b 45 08             	mov    0x8(%ebp),%eax
  80406a:	83 e8 0a             	sub    $0xa,%eax
  80406d:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  804070:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804073:	8a 40 01             	mov    0x1(%eax),%al
  804076:	84 c0                	test   %al,%al
  804078:	0f 85 5a 03 00 00    	jne    8043d8 <free_block+0x381>
			return;

		int current_level = block->level;
  80407e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804081:	8a 00                	mov    (%eax),%al
  804083:	0f b6 c0             	movzbl %al,%eax
  804086:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  804089:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80408c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  804090:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804093:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  804096:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804099:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80409c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80409f:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8040a4:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8040a7:	e9 34 01 00 00       	jmp    8041e0 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8040ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8040af:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8040b2:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  8040b5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040b8:	ba 01 00 00 00       	mov    $0x1,%edx
  8040bd:	88 c1                	mov    %al,%cl
  8040bf:	d3 e2                	shl    %cl,%edx
  8040c1:	89 d0                	mov    %edx,%eax
  8040c3:	33 45 e0             	xor    -0x20(%ebp),%eax
  8040c6:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8040c9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8040cc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8040cf:	01 d0                	add    %edx,%eax
  8040d1:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  8040d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8040d7:	05 00 10 00 00       	add    $0x1000,%eax
  8040dc:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  8040df:	0f 86 07 01 00 00    	jbe    8041ec <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8040e5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8040e8:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  8040eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040ee:	8a 40 01             	mov    0x1(%eax),%al
  8040f1:	84 c0                	test   %al,%al
  8040f3:	0f 84 f4 00 00 00    	je     8041ed <free_block+0x196>
  8040f9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8040fc:	8a 00                	mov    (%eax),%al
  8040fe:	0f b6 c0             	movzbl %al,%eax
  804101:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  804104:	0f 85 e3 00 00 00    	jne    8041ed <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  80410a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80410e:	75 17                	jne    804127 <free_block+0xd0>
  804110:	83 ec 04             	sub    $0x4,%esp
  804113:	68 97 5d 80 00       	push   $0x805d97
  804118:	68 9f 00 00 00       	push   $0x9f
  80411d:	68 7f 5d 80 00       	push   $0x805d7f
  804122:	e8 f7 dc ff ff       	call   801e1e <_panic>
  804127:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80412a:	8b 40 02             	mov    0x2(%eax),%eax
  80412d:	85 c0                	test   %eax,%eax
  80412f:	74 11                	je     804142 <free_block+0xeb>
  804131:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804134:	8b 40 02             	mov    0x2(%eax),%eax
  804137:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80413a:	8b 52 06             	mov    0x6(%edx),%edx
  80413d:	89 50 06             	mov    %edx,0x6(%eax)
  804140:	eb 14                	jmp    804156 <free_block+0xff>
  804142:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804145:	8b 40 06             	mov    0x6(%eax),%eax
  804148:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80414b:	c1 e2 04             	shl    $0x4,%edx
  80414e:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804154:	89 02                	mov    %eax,(%edx)
  804156:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804159:	8b 40 06             	mov    0x6(%eax),%eax
  80415c:	85 c0                	test   %eax,%eax
  80415e:	74 11                	je     804171 <free_block+0x11a>
  804160:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804163:	8b 40 06             	mov    0x6(%eax),%eax
  804166:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804169:	8b 52 02             	mov    0x2(%edx),%edx
  80416c:	89 50 02             	mov    %edx,0x2(%eax)
  80416f:	eb 14                	jmp    804185 <free_block+0x12e>
  804171:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804174:	8b 40 02             	mov    0x2(%eax),%eax
  804177:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80417a:	c1 e2 04             	shl    $0x4,%edx
  80417d:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804183:	89 02                	mov    %eax,(%edx)
  804185:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804188:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80418f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804192:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804199:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80419c:	c1 e0 04             	shl    $0x4,%eax
  80419f:	05 6c 62 94 00       	add    $0x94626c,%eax
  8041a4:	8b 00                	mov    (%eax),%eax
  8041a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8041a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041ac:	c1 e0 04             	shl    $0x4,%eax
  8041af:	05 6c 62 94 00       	add    $0x94626c,%eax
  8041b4:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  8041b6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8041b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041bc:	39 c2                	cmp    %eax,%edx
  8041be:	73 06                	jae    8041c6 <free_block+0x16f>
				{
					block = buddy;
  8041c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041c3:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  8041c6:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  8041c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041cc:	88 c2                	mov    %al,%dl
  8041ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041d1:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  8041d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041d6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  8041da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041dd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  8041e0:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  8041e4:	0f 8e c2 fe ff ff    	jle    8040ac <free_block+0x55>
  8041ea:	eb 01                	jmp    8041ed <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  8041ec:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8041ed:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8041f1:	0f 85 44 01 00 00    	jne    80433b <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8041f7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8041fa:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8041fd:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804200:	8b 45 d0             	mov    -0x30(%ebp),%eax
  804203:	80 f4 08             	xor    $0x8,%ah
  804206:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  804209:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80420c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80420f:	01 d0                	add    %edx,%eax
  804211:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  804214:	8b 45 c8             	mov    -0x38(%ebp),%eax
  804217:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  80421a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80421d:	8a 40 01             	mov    0x1(%eax),%al
  804220:	84 c0                	test   %al,%al
  804222:	0f 84 a9 00 00 00    	je     8042d1 <free_block+0x27a>
  804228:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80422b:	8a 00                	mov    (%eax),%al
  80422d:	3c 0b                	cmp    $0xb,%al
  80422f:	0f 85 9c 00 00 00    	jne    8042d1 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  804235:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  804239:	75 17                	jne    804252 <free_block+0x1fb>
  80423b:	83 ec 04             	sub    $0x4,%esp
  80423e:	68 97 5d 80 00       	push   $0x805d97
  804243:	68 bb 00 00 00       	push   $0xbb
  804248:	68 7f 5d 80 00       	push   $0x805d7f
  80424d:	e8 cc db ff ff       	call   801e1e <_panic>
  804252:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804255:	8b 40 02             	mov    0x2(%eax),%eax
  804258:	85 c0                	test   %eax,%eax
  80425a:	74 11                	je     80426d <free_block+0x216>
  80425c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80425f:	8b 40 02             	mov    0x2(%eax),%eax
  804262:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804265:	8b 52 06             	mov    0x6(%edx),%edx
  804268:	89 50 06             	mov    %edx,0x6(%eax)
  80426b:	eb 0b                	jmp    804278 <free_block+0x221>
  80426d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804270:	8b 40 06             	mov    0x6(%eax),%eax
  804273:	a3 14 63 94 00       	mov    %eax,0x946314
  804278:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80427b:	8b 40 06             	mov    0x6(%eax),%eax
  80427e:	85 c0                	test   %eax,%eax
  804280:	74 11                	je     804293 <free_block+0x23c>
  804282:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804285:	8b 40 06             	mov    0x6(%eax),%eax
  804288:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80428b:	8b 52 02             	mov    0x2(%edx),%edx
  80428e:	89 50 02             	mov    %edx,0x2(%eax)
  804291:	eb 0b                	jmp    80429e <free_block+0x247>
  804293:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804296:	8b 40 02             	mov    0x2(%eax),%eax
  804299:	a3 10 63 94 00       	mov    %eax,0x946310
  80429e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8042a1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8042a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8042ab:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8042b2:	a1 1c 63 94 00       	mov    0x94631c,%eax
  8042b7:	48                   	dec    %eax
  8042b8:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  8042bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8042c0:	83 ec 0c             	sub    $0xc,%esp
  8042c3:	50                   	push   %eax
  8042c4:	e8 11 ee ff ff       	call   8030da <delete_buddy_space>
  8042c9:	83 c4 10             	add    $0x10,%esp
  8042cc:	e9 08 01 00 00       	jmp    8043d9 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  8042d1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8042d5:	75 17                	jne    8042ee <free_block+0x297>
  8042d7:	83 ec 04             	sub    $0x4,%esp
  8042da:	68 b8 5d 80 00       	push   $0x805db8
  8042df:	68 c0 00 00 00       	push   $0xc0
  8042e4:	68 7f 5d 80 00       	push   $0x805d7f
  8042e9:	e8 30 db ff ff       	call   801e1e <_panic>
  8042ee:	8b 15 14 63 94 00    	mov    0x946314,%edx
  8042f4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042f7:	89 50 06             	mov    %edx,0x6(%eax)
  8042fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8042fd:	8b 40 06             	mov    0x6(%eax),%eax
  804300:	85 c0                	test   %eax,%eax
  804302:	74 0d                	je     804311 <free_block+0x2ba>
  804304:	a1 14 63 94 00       	mov    0x946314,%eax
  804309:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80430c:	89 50 02             	mov    %edx,0x2(%eax)
  80430f:	eb 08                	jmp    804319 <free_block+0x2c2>
  804311:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804314:	a3 10 63 94 00       	mov    %eax,0x946310
  804319:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80431c:	a3 14 63 94 00       	mov    %eax,0x946314
  804321:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804324:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80432b:	a1 1c 63 94 00       	mov    0x94631c,%eax
  804330:	40                   	inc    %eax
  804331:	a3 1c 63 94 00       	mov    %eax,0x94631c
  804336:	e9 9e 00 00 00       	jmp    8043d9 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  80433b:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80433f:	75 17                	jne    804358 <free_block+0x301>
  804341:	83 ec 04             	sub    $0x4,%esp
  804344:	68 b8 5d 80 00       	push   $0x805db8
  804349:	68 c5 00 00 00       	push   $0xc5
  80434e:	68 7f 5d 80 00       	push   $0x805d7f
  804353:	e8 c6 da ff ff       	call   801e1e <_panic>
  804358:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80435b:	c1 e0 04             	shl    $0x4,%eax
  80435e:	05 64 62 94 00       	add    $0x946264,%eax
  804363:	8b 10                	mov    (%eax),%edx
  804365:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804368:	89 50 06             	mov    %edx,0x6(%eax)
  80436b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80436e:	8b 40 06             	mov    0x6(%eax),%eax
  804371:	85 c0                	test   %eax,%eax
  804373:	74 15                	je     80438a <free_block+0x333>
  804375:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804378:	c1 e0 04             	shl    $0x4,%eax
  80437b:	05 64 62 94 00       	add    $0x946264,%eax
  804380:	8b 00                	mov    (%eax),%eax
  804382:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804385:	89 50 02             	mov    %edx,0x2(%eax)
  804388:	eb 11                	jmp    80439b <free_block+0x344>
  80438a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80438d:	c1 e0 04             	shl    $0x4,%eax
  804390:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804396:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804399:	89 02                	mov    %eax,(%edx)
  80439b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80439e:	c1 e0 04             	shl    $0x4,%eax
  8043a1:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8043a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043aa:	89 02                	mov    %eax,(%edx)
  8043ac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8043af:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8043b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043b9:	c1 e0 04             	shl    $0x4,%eax
  8043bc:	05 6c 62 94 00       	add    $0x94626c,%eax
  8043c1:	8b 00                	mov    (%eax),%eax
  8043c3:	8d 50 01             	lea    0x1(%eax),%edx
  8043c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8043c9:	c1 e0 04             	shl    $0x4,%eax
  8043cc:	05 6c 62 94 00       	add    $0x94626c,%eax
  8043d1:	89 10                	mov    %edx,(%eax)
  8043d3:	eb 04                	jmp    8043d9 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8043d5:	90                   	nop
  8043d6:	eb 01                	jmp    8043d9 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8043d8:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8043d9:	c9                   	leave  
  8043da:	c3                   	ret    

008043db <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8043db:	55                   	push   %ebp
  8043dc:	89 e5                	mov    %esp,%ebp
  8043de:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8043e1:	83 ec 04             	sub    $0x4,%esp
  8043e4:	68 dc 5d 80 00       	push   $0x805ddc
  8043e9:	68 d6 00 00 00       	push   $0xd6
  8043ee:	68 7f 5d 80 00       	push   $0x805d7f
  8043f3:	e8 26 da ff ff       	call   801e1e <_panic>

008043f8 <__udivdi3>:
  8043f8:	55                   	push   %ebp
  8043f9:	57                   	push   %edi
  8043fa:	56                   	push   %esi
  8043fb:	53                   	push   %ebx
  8043fc:	83 ec 1c             	sub    $0x1c,%esp
  8043ff:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  804403:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  804407:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80440b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80440f:	89 ca                	mov    %ecx,%edx
  804411:	89 f8                	mov    %edi,%eax
  804413:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  804417:	85 f6                	test   %esi,%esi
  804419:	75 2d                	jne    804448 <__udivdi3+0x50>
  80441b:	39 cf                	cmp    %ecx,%edi
  80441d:	77 65                	ja     804484 <__udivdi3+0x8c>
  80441f:	89 fd                	mov    %edi,%ebp
  804421:	85 ff                	test   %edi,%edi
  804423:	75 0b                	jne    804430 <__udivdi3+0x38>
  804425:	b8 01 00 00 00       	mov    $0x1,%eax
  80442a:	31 d2                	xor    %edx,%edx
  80442c:	f7 f7                	div    %edi
  80442e:	89 c5                	mov    %eax,%ebp
  804430:	31 d2                	xor    %edx,%edx
  804432:	89 c8                	mov    %ecx,%eax
  804434:	f7 f5                	div    %ebp
  804436:	89 c1                	mov    %eax,%ecx
  804438:	89 d8                	mov    %ebx,%eax
  80443a:	f7 f5                	div    %ebp
  80443c:	89 cf                	mov    %ecx,%edi
  80443e:	89 fa                	mov    %edi,%edx
  804440:	83 c4 1c             	add    $0x1c,%esp
  804443:	5b                   	pop    %ebx
  804444:	5e                   	pop    %esi
  804445:	5f                   	pop    %edi
  804446:	5d                   	pop    %ebp
  804447:	c3                   	ret    
  804448:	39 ce                	cmp    %ecx,%esi
  80444a:	77 28                	ja     804474 <__udivdi3+0x7c>
  80444c:	0f bd fe             	bsr    %esi,%edi
  80444f:	83 f7 1f             	xor    $0x1f,%edi
  804452:	75 40                	jne    804494 <__udivdi3+0x9c>
  804454:	39 ce                	cmp    %ecx,%esi
  804456:	72 0a                	jb     804462 <__udivdi3+0x6a>
  804458:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80445c:	0f 87 9e 00 00 00    	ja     804500 <__udivdi3+0x108>
  804462:	b8 01 00 00 00       	mov    $0x1,%eax
  804467:	89 fa                	mov    %edi,%edx
  804469:	83 c4 1c             	add    $0x1c,%esp
  80446c:	5b                   	pop    %ebx
  80446d:	5e                   	pop    %esi
  80446e:	5f                   	pop    %edi
  80446f:	5d                   	pop    %ebp
  804470:	c3                   	ret    
  804471:	8d 76 00             	lea    0x0(%esi),%esi
  804474:	31 ff                	xor    %edi,%edi
  804476:	31 c0                	xor    %eax,%eax
  804478:	89 fa                	mov    %edi,%edx
  80447a:	83 c4 1c             	add    $0x1c,%esp
  80447d:	5b                   	pop    %ebx
  80447e:	5e                   	pop    %esi
  80447f:	5f                   	pop    %edi
  804480:	5d                   	pop    %ebp
  804481:	c3                   	ret    
  804482:	66 90                	xchg   %ax,%ax
  804484:	89 d8                	mov    %ebx,%eax
  804486:	f7 f7                	div    %edi
  804488:	31 ff                	xor    %edi,%edi
  80448a:	89 fa                	mov    %edi,%edx
  80448c:	83 c4 1c             	add    $0x1c,%esp
  80448f:	5b                   	pop    %ebx
  804490:	5e                   	pop    %esi
  804491:	5f                   	pop    %edi
  804492:	5d                   	pop    %ebp
  804493:	c3                   	ret    
  804494:	bd 20 00 00 00       	mov    $0x20,%ebp
  804499:	89 eb                	mov    %ebp,%ebx
  80449b:	29 fb                	sub    %edi,%ebx
  80449d:	89 f9                	mov    %edi,%ecx
  80449f:	d3 e6                	shl    %cl,%esi
  8044a1:	89 c5                	mov    %eax,%ebp
  8044a3:	88 d9                	mov    %bl,%cl
  8044a5:	d3 ed                	shr    %cl,%ebp
  8044a7:	89 e9                	mov    %ebp,%ecx
  8044a9:	09 f1                	or     %esi,%ecx
  8044ab:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8044af:	89 f9                	mov    %edi,%ecx
  8044b1:	d3 e0                	shl    %cl,%eax
  8044b3:	89 c5                	mov    %eax,%ebp
  8044b5:	89 d6                	mov    %edx,%esi
  8044b7:	88 d9                	mov    %bl,%cl
  8044b9:	d3 ee                	shr    %cl,%esi
  8044bb:	89 f9                	mov    %edi,%ecx
  8044bd:	d3 e2                	shl    %cl,%edx
  8044bf:	8b 44 24 08          	mov    0x8(%esp),%eax
  8044c3:	88 d9                	mov    %bl,%cl
  8044c5:	d3 e8                	shr    %cl,%eax
  8044c7:	09 c2                	or     %eax,%edx
  8044c9:	89 d0                	mov    %edx,%eax
  8044cb:	89 f2                	mov    %esi,%edx
  8044cd:	f7 74 24 0c          	divl   0xc(%esp)
  8044d1:	89 d6                	mov    %edx,%esi
  8044d3:	89 c3                	mov    %eax,%ebx
  8044d5:	f7 e5                	mul    %ebp
  8044d7:	39 d6                	cmp    %edx,%esi
  8044d9:	72 19                	jb     8044f4 <__udivdi3+0xfc>
  8044db:	74 0b                	je     8044e8 <__udivdi3+0xf0>
  8044dd:	89 d8                	mov    %ebx,%eax
  8044df:	31 ff                	xor    %edi,%edi
  8044e1:	e9 58 ff ff ff       	jmp    80443e <__udivdi3+0x46>
  8044e6:	66 90                	xchg   %ax,%ax
  8044e8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8044ec:	89 f9                	mov    %edi,%ecx
  8044ee:	d3 e2                	shl    %cl,%edx
  8044f0:	39 c2                	cmp    %eax,%edx
  8044f2:	73 e9                	jae    8044dd <__udivdi3+0xe5>
  8044f4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8044f7:	31 ff                	xor    %edi,%edi
  8044f9:	e9 40 ff ff ff       	jmp    80443e <__udivdi3+0x46>
  8044fe:	66 90                	xchg   %ax,%ax
  804500:	31 c0                	xor    %eax,%eax
  804502:	e9 37 ff ff ff       	jmp    80443e <__udivdi3+0x46>
  804507:	90                   	nop

00804508 <__umoddi3>:
  804508:	55                   	push   %ebp
  804509:	57                   	push   %edi
  80450a:	56                   	push   %esi
  80450b:	53                   	push   %ebx
  80450c:	83 ec 1c             	sub    $0x1c,%esp
  80450f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804513:	8b 74 24 34          	mov    0x34(%esp),%esi
  804517:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80451b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80451f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804523:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  804527:	89 f3                	mov    %esi,%ebx
  804529:	89 fa                	mov    %edi,%edx
  80452b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80452f:	89 34 24             	mov    %esi,(%esp)
  804532:	85 c0                	test   %eax,%eax
  804534:	75 1a                	jne    804550 <__umoddi3+0x48>
  804536:	39 f7                	cmp    %esi,%edi
  804538:	0f 86 a2 00 00 00    	jbe    8045e0 <__umoddi3+0xd8>
  80453e:	89 c8                	mov    %ecx,%eax
  804540:	89 f2                	mov    %esi,%edx
  804542:	f7 f7                	div    %edi
  804544:	89 d0                	mov    %edx,%eax
  804546:	31 d2                	xor    %edx,%edx
  804548:	83 c4 1c             	add    $0x1c,%esp
  80454b:	5b                   	pop    %ebx
  80454c:	5e                   	pop    %esi
  80454d:	5f                   	pop    %edi
  80454e:	5d                   	pop    %ebp
  80454f:	c3                   	ret    
  804550:	39 f0                	cmp    %esi,%eax
  804552:	0f 87 ac 00 00 00    	ja     804604 <__umoddi3+0xfc>
  804558:	0f bd e8             	bsr    %eax,%ebp
  80455b:	83 f5 1f             	xor    $0x1f,%ebp
  80455e:	0f 84 ac 00 00 00    	je     804610 <__umoddi3+0x108>
  804564:	bf 20 00 00 00       	mov    $0x20,%edi
  804569:	29 ef                	sub    %ebp,%edi
  80456b:	89 fe                	mov    %edi,%esi
  80456d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804571:	89 e9                	mov    %ebp,%ecx
  804573:	d3 e0                	shl    %cl,%eax
  804575:	89 d7                	mov    %edx,%edi
  804577:	89 f1                	mov    %esi,%ecx
  804579:	d3 ef                	shr    %cl,%edi
  80457b:	09 c7                	or     %eax,%edi
  80457d:	89 e9                	mov    %ebp,%ecx
  80457f:	d3 e2                	shl    %cl,%edx
  804581:	89 14 24             	mov    %edx,(%esp)
  804584:	89 d8                	mov    %ebx,%eax
  804586:	d3 e0                	shl    %cl,%eax
  804588:	89 c2                	mov    %eax,%edx
  80458a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80458e:	d3 e0                	shl    %cl,%eax
  804590:	89 44 24 04          	mov    %eax,0x4(%esp)
  804594:	8b 44 24 08          	mov    0x8(%esp),%eax
  804598:	89 f1                	mov    %esi,%ecx
  80459a:	d3 e8                	shr    %cl,%eax
  80459c:	09 d0                	or     %edx,%eax
  80459e:	d3 eb                	shr    %cl,%ebx
  8045a0:	89 da                	mov    %ebx,%edx
  8045a2:	f7 f7                	div    %edi
  8045a4:	89 d3                	mov    %edx,%ebx
  8045a6:	f7 24 24             	mull   (%esp)
  8045a9:	89 c6                	mov    %eax,%esi
  8045ab:	89 d1                	mov    %edx,%ecx
  8045ad:	39 d3                	cmp    %edx,%ebx
  8045af:	0f 82 87 00 00 00    	jb     80463c <__umoddi3+0x134>
  8045b5:	0f 84 91 00 00 00    	je     80464c <__umoddi3+0x144>
  8045bb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8045bf:	29 f2                	sub    %esi,%edx
  8045c1:	19 cb                	sbb    %ecx,%ebx
  8045c3:	89 d8                	mov    %ebx,%eax
  8045c5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8045c9:	d3 e0                	shl    %cl,%eax
  8045cb:	89 e9                	mov    %ebp,%ecx
  8045cd:	d3 ea                	shr    %cl,%edx
  8045cf:	09 d0                	or     %edx,%eax
  8045d1:	89 e9                	mov    %ebp,%ecx
  8045d3:	d3 eb                	shr    %cl,%ebx
  8045d5:	89 da                	mov    %ebx,%edx
  8045d7:	83 c4 1c             	add    $0x1c,%esp
  8045da:	5b                   	pop    %ebx
  8045db:	5e                   	pop    %esi
  8045dc:	5f                   	pop    %edi
  8045dd:	5d                   	pop    %ebp
  8045de:	c3                   	ret    
  8045df:	90                   	nop
  8045e0:	89 fd                	mov    %edi,%ebp
  8045e2:	85 ff                	test   %edi,%edi
  8045e4:	75 0b                	jne    8045f1 <__umoddi3+0xe9>
  8045e6:	b8 01 00 00 00       	mov    $0x1,%eax
  8045eb:	31 d2                	xor    %edx,%edx
  8045ed:	f7 f7                	div    %edi
  8045ef:	89 c5                	mov    %eax,%ebp
  8045f1:	89 f0                	mov    %esi,%eax
  8045f3:	31 d2                	xor    %edx,%edx
  8045f5:	f7 f5                	div    %ebp
  8045f7:	89 c8                	mov    %ecx,%eax
  8045f9:	f7 f5                	div    %ebp
  8045fb:	89 d0                	mov    %edx,%eax
  8045fd:	e9 44 ff ff ff       	jmp    804546 <__umoddi3+0x3e>
  804602:	66 90                	xchg   %ax,%ax
  804604:	89 c8                	mov    %ecx,%eax
  804606:	89 f2                	mov    %esi,%edx
  804608:	83 c4 1c             	add    $0x1c,%esp
  80460b:	5b                   	pop    %ebx
  80460c:	5e                   	pop    %esi
  80460d:	5f                   	pop    %edi
  80460e:	5d                   	pop    %ebp
  80460f:	c3                   	ret    
  804610:	3b 04 24             	cmp    (%esp),%eax
  804613:	72 06                	jb     80461b <__umoddi3+0x113>
  804615:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804619:	77 0f                	ja     80462a <__umoddi3+0x122>
  80461b:	89 f2                	mov    %esi,%edx
  80461d:	29 f9                	sub    %edi,%ecx
  80461f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804623:	89 14 24             	mov    %edx,(%esp)
  804626:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80462a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80462e:	8b 14 24             	mov    (%esp),%edx
  804631:	83 c4 1c             	add    $0x1c,%esp
  804634:	5b                   	pop    %ebx
  804635:	5e                   	pop    %esi
  804636:	5f                   	pop    %edi
  804637:	5d                   	pop    %ebp
  804638:	c3                   	ret    
  804639:	8d 76 00             	lea    0x0(%esi),%esi
  80463c:	2b 04 24             	sub    (%esp),%eax
  80463f:	19 fa                	sbb    %edi,%edx
  804641:	89 d1                	mov    %edx,%ecx
  804643:	89 c6                	mov    %eax,%esi
  804645:	e9 71 ff ff ff       	jmp    8045bb <__umoddi3+0xb3>
  80464a:	66 90                	xchg   %ax,%ax
  80464c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804650:	72 ea                	jb     80463c <__umoddi3+0x134>
  804652:	89 d9                	mov    %ebx,%ecx
  804654:	e9 62 ff ff ff       	jmp    8045bb <__umoddi3+0xb3>
