
obj/user/tst_sharing_2slave2:     file format elf32-i386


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
  800031:	e8 d4 19 00 00       	call   801a0a <libmain>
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
  800067:	e8 75 36 00 00       	call   8036e1 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 b8 36 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 16 2f 00 00       	call   802fdd <malloc>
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
  8000df:	e8 fd 35 00 00       	call   8036e1 <sys_calculate_free_frames>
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
  800125:	68 e0 44 80 00       	push   $0x8044e0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 50 1e 00 00       	call   801f81 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 f3 35 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 45 80 00       	push   $0x80455c
  800150:	6a 0c                	push   $0xc
  800152:	e8 2a 1e 00 00       	call   801f81 <cprintf_colored>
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
  800174:	e8 68 35 00 00       	call   8036e1 <sys_calculate_free_frames>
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
  8001b9:	e8 23 35 00 00       	call   8036e1 <sys_calculate_free_frames>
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
  8001f8:	68 d4 45 80 00       	push   $0x8045d4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 7d 1d 00 00       	call   801f81 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 20 35 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 46 80 00       	push   $0x804660
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 50 1d 00 00       	call   801f81 <cprintf_colored>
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
  800270:	e8 f7 37 00 00       	call   803a6c <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 46 80 00       	push   $0x8046d8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 eb 1c 00 00       	call   801f81 <cprintf_colored>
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
  8002ae:	e8 2e 34 00 00       	call   8036e1 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 71 34 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 94 2f 00 00       	call   803265 <free>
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
  8002fc:	e8 2b 34 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 47 80 00       	push   $0x804710
  800318:	6a 0c                	push   $0xc
  80031a:	e8 62 1c 00 00       	call   801f81 <cprintf_colored>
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
  8003b4:	68 5c 47 80 00       	push   $0x80475c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 c1 1b 00 00       	call   801f81 <cprintf_colored>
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
  8003d8:	e8 8f 36 00 00       	call   803a6c <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 47 80 00       	push   $0x804798
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 83 1b 00 00       	call   801f81 <cprintf_colored>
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
  800414:	68 d0 47 80 00       	push   $0x8047d0
  800419:	6a 03                	push   $0x3
  80041b:	e8 61 1b 00 00       	call   801f81 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 b0 2b 00 00       	call   802fdd <malloc>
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
  800479:	68 1c 48 80 00       	push   $0x80481c
  80047e:	6a 03                	push   $0x3
  800480:	e8 fc 1a 00 00       	call   801f81 <cprintf_colored>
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
  800542:	68 4c 48 80 00       	push   $0x80484c
  800547:	6a 0c                	push   $0xc
  800549:	e8 33 1a 00 00       	call   801f81 <cprintf_colored>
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
  80061c:	68 4c 48 80 00       	push   $0x80484c
  800621:	6a 0c                	push   $0xc
  800623:	e8 59 19 00 00       	call   801f81 <cprintf_colored>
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
  8006f6:	68 4c 48 80 00       	push   $0x80484c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 7f 18 00 00       	call   801f81 <cprintf_colored>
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
  8007d0:	68 4c 48 80 00       	push   $0x80484c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 a5 17 00 00       	call   801f81 <cprintf_colored>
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
  8008aa:	68 4c 48 80 00       	push   $0x80484c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 cb 16 00 00       	call   801f81 <cprintf_colored>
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
  800984:	68 4c 48 80 00       	push   $0x80484c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 f1 15 00 00       	call   801f81 <cprintf_colored>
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
  800a82:	68 4c 48 80 00       	push   $0x80484c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 f3 14 00 00       	call   801f81 <cprintf_colored>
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
  800b80:	68 4c 48 80 00       	push   $0x80484c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 f5 13 00 00       	call   801f81 <cprintf_colored>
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
  800c7e:	68 4c 48 80 00       	push   $0x80484c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 f7 12 00 00       	call   801f81 <cprintf_colored>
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
  800d7c:	68 4c 48 80 00       	push   $0x80484c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 f9 11 00 00       	call   801f81 <cprintf_colored>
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
  800e69:	68 4c 48 80 00       	push   $0x80484c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 0c 11 00 00       	call   801f81 <cprintf_colored>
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
  800f56:	68 4c 48 80 00       	push   $0x80484c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 1f 10 00 00       	call   801f81 <cprintf_colored>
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
  801043:	68 4c 48 80 00       	push   $0x80484c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 32 0f 00 00       	call   801f81 <cprintf_colored>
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
  801066:	68 9e 48 80 00       	push   $0x80489e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 0f 0f 00 00       	call   801f81 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 56 26 00 00       	call   8036e1 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 96 26 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 17 1f 00 00       	call   802fdd <malloc>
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
  8010f0:	68 bc 48 80 00       	push   $0x8048bc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 85 0e 00 00       	call   801f81 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 28 26 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 48 80 00       	push   $0x8048f8
  801121:	6a 0c                	push   $0xc
  801123:	e8 59 0e 00 00       	call   801f81 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 b1 25 00 00       	call   8036e1 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 49 80 00       	push   $0x804968
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 2d 0e 00 00       	call   801f81 <cprintf_colored>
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
  80117e:	e8 5a 1e 00 00       	call   802fdd <malloc>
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
  801225:	68 b0 49 80 00       	push   $0x8049b0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 50 0d 00 00       	call   801f81 <cprintf_colored>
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
  801256:	e8 11 28 00 00       	call   803a6c <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 4a 80 00       	push   $0x804a10
  801275:	6a 0c                	push   $0xc
  801277:	e8 05 0d 00 00       	call   801f81 <cprintf_colored>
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
  801297:	e8 7f 15 00 00       	call   80281b <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 25 24 00 00       	call   8036e1 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 68 24 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 54 4a 80 00       	push   $0x804a54
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 8f 0c 00 00       	call   801f81 <cprintf_colored>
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
  801339:	68 8c 4a 80 00       	push   $0x804a8c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 ab 4a 80 00       	push   $0x804aab
  801348:	e8 39 09 00 00       	call   801c86 <_panic>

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
  801391:	68 c8 4a 80 00       	push   $0x804ac8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 ab 4a 80 00       	push   $0x804aab
  8013a0:	e8 e1 08 00 00       	call   801c86 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 4a 80 00       	push   $0x804ae8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 cd 0b 00 00       	call   801f81 <cprintf_colored>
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
  8013e3:	68 40 4b 80 00       	push   $0x804b40
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 92 0b 00 00       	call   801f81 <cprintf_colored>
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
  801420:	68 8c 4b 80 00       	push   $0x804b8c
  801425:	6a 03                	push   $0x3
  801427:	e8 55 0b 00 00       	call   801f81 <cprintf_colored>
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
  80149f:	68 cc 4b 80 00       	push   $0x804bcc
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 d6 0a 00 00       	call   801f81 <cprintf_colored>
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
  80155a:	68 24 4c 80 00       	push   $0x804c24
  80155f:	6a 03                	push   $0x3
  801561:	e8 1b 0a 00 00       	call   801f81 <cprintf_colored>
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
  8015fe:	68 4b 4c 80 00       	push   $0x804c4b
  801603:	6a 0c                	push   $0xc
  801605:	e8 77 09 00 00       	call   801f81 <cprintf_colored>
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
  80162b:	68 60 4c 80 00       	push   $0x804c60
  801630:	6a 03                	push   $0x3
  801632:	e8 4a 09 00 00       	call   801f81 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 df 20 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 4c 80 00       	push   $0x804c8c
  801667:	6a 0c                	push   $0xc
  801669:	e8 13 09 00 00       	call   801f81 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 68 20 00 00       	call   8036e1 <sys_calculate_free_frames>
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
  8016cd:	68 f8 4c 80 00       	push   $0x804cf8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 a8 08 00 00       	call   801f81 <cprintf_colored>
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

void
_main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	56                   	push   %esi
  8016f2:	53                   	push   %ebx
  8016f3:	83 ec 30             	sub    $0x30,%esp
	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8016fb:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801701:	a1 38 62 94 00       	mov    0x946238,%eax
  801706:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170c:	39 c2                	cmp    %eax,%edx
  80170e:	72 14                	jb     801724 <_main+0x36>
			panic("InitialWSError1: Please increase the WS size");
  801710:	83 ec 04             	sub    $0x4,%esp
  801713:	68 50 4d 80 00       	push   $0x804d50
  801718:	6a 0f                	push   $0xf
  80171a:	68 7d 4d 80 00       	push   $0x804d7d
  80171f:	e8 62 05 00 00       	call   801c86 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801724:	c7 45 f0 00 00 00 80 	movl   $0x80000000,-0x10(%ebp)

	int extraPages = 2;
  80172b:	c7 45 f4 02 00 00 00 	movl   $0x2,-0xc(%ebp)
	int32 parentenvID = sys_getparentenvid();
  801732:	e8 8b 21 00 00       	call   8038c2 <sys_getparentenvid>
  801737:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int diff, expected;
	int freeFrames, usedDiskPages ;

	//GET: z then x, opposite to creation order (x then y then z)
	//So, addresses here will be different from the OWNER addresses
	sys_lock_cons();
  80173a:	e8 f2 1e 00 00       	call   803631 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80173f:	e8 9d 1f 00 00       	call   8036e1 <sys_calculate_free_frames>
  801744:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801747:	e8 e0 1f 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  80174c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		z = sget(parentenvID,"z");
  80174f:	83 ec 08             	sub    $0x8,%esp
  801752:	68 98 4d 80 00       	push   $0x804d98
  801757:	ff 75 ec             	pushl  -0x14(%ebp)
  80175a:	e8 24 1e 00 00       	call   803583 <sget>
  80175f:	83 c4 10             	add    $0x10,%esp
  801762:	89 45 e0             	mov    %eax,-0x20(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 0 * PAGE_SIZE);
  801765:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801768:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (z != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, z);
  80176b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80176e:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801771:	74 1a                	je     80178d <_main+0x9f>
  801773:	83 ec 0c             	sub    $0xc,%esp
  801776:	ff 75 e0             	pushl  -0x20(%ebp)
  801779:	ff 75 dc             	pushl  -0x24(%ebp)
  80177c:	68 9c 4d 80 00       	push   $0x804d9c
  801781:	6a 26                	push   $0x26
  801783:	68 7d 4d 80 00       	push   $0x804d7d
  801788:	e8 f9 04 00 00       	call   801c86 <_panic>
		expected = 1 ; /* 1 table in UH*/
  80178d:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801794:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  801797:	e8 45 1f 00 00       	call   8036e1 <sys_calculate_free_frames>
  80179c:	29 c3                	sub    %eax,%ebx
  80179e:	89 d8                	mov    %ebx,%eax
  8017a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: max of 1 page for Buddy (if any)*/))
  8017a3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8017a6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017a9:	01 d0                	add    %edx,%eax
  8017ab:	83 ec 04             	sub    $0x4,%esp
  8017ae:	50                   	push   %eax
  8017af:	ff 75 d8             	pushl  -0x28(%ebp)
  8017b2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017b5:	e8 7e e8 ff ff       	call   800038 <inRange>
  8017ba:	83 c4 10             	add    $0x10,%esp
  8017bd:	85 c0                	test   %eax,%eax
  8017bf:	75 2b                	jne    8017ec <_main+0xfe>
			panic("Wrong allocation (current=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +2);
  8017c1:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017c4:	8d 58 02             	lea    0x2(%eax),%ebx
  8017c7:	8b 75 e8             	mov    -0x18(%ebp),%esi
  8017ca:	e8 12 1f 00 00       	call   8036e1 <sys_calculate_free_frames>
  8017cf:	29 c6                	sub    %eax,%esi
  8017d1:	89 f0                	mov    %esi,%eax
  8017d3:	83 ec 08             	sub    $0x8,%esp
  8017d6:	53                   	push   %ebx
  8017d7:	ff 75 d8             	pushl  -0x28(%ebp)
  8017da:	50                   	push   %eax
  8017db:	68 18 4e 80 00       	push   $0x804e18
  8017e0:	6a 2a                	push   $0x2a
  8017e2:	68 7d 4d 80 00       	push   $0x804d7d
  8017e7:	e8 9a 04 00 00       	call   801c86 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8017ec:	e8 3b 1f 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  8017f1:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8017f4:	74 14                	je     80180a <_main+0x11c>
  8017f6:	83 ec 04             	sub    $0x4,%esp
  8017f9:	68 b6 4e 80 00       	push   $0x804eb6
  8017fe:	6a 2b                	push   $0x2b
  801800:	68 7d 4d 80 00       	push   $0x804d7d
  801805:	e8 7c 04 00 00       	call   801c86 <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80180a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80180d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801810:	01 d0                	add    %edx,%eax
  801812:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801815:	75 09                	jne    801820 <_main+0x132>
  801817:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80181e:	eb 15                	jmp    801835 <_main+0x147>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801820:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801823:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801826:	01 d0                	add    %edx,%eax
  801828:	48                   	dec    %eax
  801829:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80182c:	75 07                	jne    801835 <_main+0x147>
  80182e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}
	sys_unlock_cons();
  801835:	e8 11 1e 00 00       	call   80364b <sys_unlock_cons>

	sys_lock_cons();
  80183a:	e8 f2 1d 00 00       	call   803631 <sys_lock_cons>
	{
		freeFrames = sys_calculate_free_frames() ;
  80183f:	e8 9d 1e 00 00       	call   8036e1 <sys_calculate_free_frames>
  801844:	89 45 e8             	mov    %eax,-0x18(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  801847:	e8 e0 1e 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  80184c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		x = sget(parentenvID,"x");
  80184f:	83 ec 08             	sub    $0x8,%esp
  801852:	68 d3 4e 80 00       	push   $0x804ed3
  801857:	ff 75 ec             	pushl  -0x14(%ebp)
  80185a:	e8 24 1d 00 00       	call   803583 <sget>
  80185f:	83 c4 10             	add    $0x10,%esp
  801862:	89 45 d0             	mov    %eax,-0x30(%ebp)
		expectedVA = (uint32*)(pagealloc_start + 1 * PAGE_SIZE);
  801865:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801868:	05 00 10 00 00       	add    $0x1000,%eax
  80186d:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if (x != expectedVA) panic("Get(): Returned address is not correct. Expected = %x, Actual = %x\nMake sure that you align the allocation on 4KB boundary", expectedVA, x);
  801870:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801873:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  801876:	74 1a                	je     801892 <_main+0x1a4>
  801878:	83 ec 0c             	sub    $0xc,%esp
  80187b:	ff 75 d0             	pushl  -0x30(%ebp)
  80187e:	ff 75 dc             	pushl  -0x24(%ebp)
  801881:	68 9c 4d 80 00       	push   $0x804d9c
  801886:	6a 37                	push   $0x37
  801888:	68 7d 4d 80 00       	push   $0x804d7d
  80188d:	e8 f4 03 00 00       	call   801c86 <_panic>
		expected = 0;
  801892:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801899:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  80189c:	e8 40 1e 00 00       	call   8036e1 <sys_calculate_free_frames>
  8018a1:	29 c3                	sub    %eax,%ebx
  8018a3:	89 d8                	mov    %ebx,%eax
  8018a5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (!inRange(diff, expected, expected + extraPages))
  8018a8:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018ab:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018ae:	01 d0                	add    %edx,%eax
  8018b0:	83 ec 04             	sub    $0x4,%esp
  8018b3:	50                   	push   %eax
  8018b4:	ff 75 d8             	pushl  -0x28(%ebp)
  8018b7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018ba:	e8 79 e7 ff ff       	call   800038 <inRange>
  8018bf:	83 c4 10             	add    $0x10,%esp
  8018c2:	85 c0                	test   %eax,%eax
  8018c4:	75 24                	jne    8018ea <_main+0x1fc>
			panic("Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);
  8018c6:	8b 5d e8             	mov    -0x18(%ebp),%ebx
  8018c9:	e8 13 1e 00 00       	call   8036e1 <sys_calculate_free_frames>
  8018ce:	29 c3                	sub    %eax,%ebx
  8018d0:	89 d8                	mov    %ebx,%eax
  8018d2:	83 ec 0c             	sub    $0xc,%esp
  8018d5:	ff 75 d8             	pushl  -0x28(%ebp)
  8018d8:	50                   	push   %eax
  8018d9:	68 d8 4e 80 00       	push   $0x804ed8
  8018de:	6a 3b                	push   $0x3b
  8018e0:	68 7d 4d 80 00       	push   $0x804d7d
  8018e5:	e8 9c 03 00 00       	call   801c86 <_panic>
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0) {panic("Wrong page file allocation: ");}
  8018ea:	e8 3d 1e 00 00       	call   80372c <sys_pf_calculate_allocated_pages>
  8018ef:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8018f2:	74 14                	je     801908 <_main+0x21a>
  8018f4:	83 ec 04             	sub    $0x4,%esp
  8018f7:	68 b6 4e 80 00       	push   $0x804eb6
  8018fc:	6a 3c                	push   $0x3c
  8018fe:	68 7d 4d 80 00       	push   $0x804d7d
  801903:	e8 7e 03 00 00       	call   801c86 <_panic>
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801908:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80190b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80190e:	01 d0                	add    %edx,%eax
  801910:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801913:	75 09                	jne    80191e <_main+0x230>
  801915:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80191c:	eb 15                	jmp    801933 <_main+0x245>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  80191e:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801921:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801924:	01 d0                	add    %edx,%eax
  801926:	48                   	dec    %eax
  801927:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80192a:	75 07                	jne    801933 <_main+0x245>
  80192c:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	}
	sys_unlock_cons();
  801933:	e8 13 1d 00 00       	call   80364b <sys_unlock_cons>

	if (*x != 10) panic("Get(): Shared Variable is not created or got correctly") ;
  801938:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80193b:	8b 00                	mov    (%eax),%eax
  80193d:	83 f8 0a             	cmp    $0xa,%eax
  801940:	74 14                	je     801956 <_main+0x268>
  801942:	83 ec 04             	sub    $0x4,%esp
  801945:	68 70 4f 80 00       	push   $0x804f70
  80194a:	6a 42                	push   $0x42
  80194c:	68 7d 4d 80 00       	push   $0x804d7d
  801951:	e8 30 03 00 00       	call   801c86 <_panic>

	//Edit the writable object
	*z = 50;
  801956:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801959:	c7 00 32 00 00 00    	movl   $0x32,(%eax)
	if (*z != 50) panic("Get(): Shared Variable is not created or got correctly") ;
  80195f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801962:	8b 00                	mov    (%eax),%eax
  801964:	83 f8 32             	cmp    $0x32,%eax
  801967:	74 14                	je     80197d <_main+0x28f>
  801969:	83 ec 04             	sub    $0x4,%esp
  80196c:	68 70 4f 80 00       	push   $0x804f70
  801971:	6a 46                	push   $0x46
  801973:	68 7d 4d 80 00       	push   $0x804d7d
  801978:	e8 09 03 00 00       	call   801c86 <_panic>

	inctst();
  80197d:	e8 2f 20 00 00       	call   8039b1 <inctst>

	//sync with master
	while (gettst() != 5) ;
  801982:	90                   	nop
  801983:	e8 43 20 00 00       	call   8039cb <gettst>
  801988:	83 f8 05             	cmp    $0x5,%eax
  80198b:	75 f6                	jne    801983 <_main+0x295>

	//Attempt to edit the ReadOnly object, it should panic
	sys_bypassPageFault(6);
  80198d:	83 ec 0c             	sub    $0xc,%esp
  801990:	6a 06                	push   $0x6
  801992:	e8 94 1f 00 00       	call   80392b <sys_bypassPageFault>
  801997:	83 c4 10             	add    $0x10,%esp
	atomic_cprintf("Attempt to edit the ReadOnly object @ va = %x\n", x);
  80199a:	83 ec 08             	sub    $0x8,%esp
  80199d:	ff 75 d0             	pushl  -0x30(%ebp)
  8019a0:	68 a8 4f 80 00       	push   $0x804fa8
  8019a5:	e8 1c 06 00 00       	call   801fc6 <atomic_cprintf>
  8019aa:	83 c4 10             	add    $0x10,%esp
	*x = 100;
  8019ad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019b0:	c7 00 64 00 00 00    	movl   $0x64,(%eax)

	sys_bypassPageFault(0);
  8019b6:	83 ec 0c             	sub    $0xc,%esp
  8019b9:	6a 00                	push   $0x0
  8019bb:	e8 6b 1f 00 00       	call   80392b <sys_bypassPageFault>
  8019c0:	83 c4 10             	add    $0x10,%esp

	inctst();
  8019c3:	e8 e9 1f 00 00       	call   8039b1 <inctst>
	if (*x == 100)
  8019c8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8019cb:	8b 00                	mov    (%eax),%eax
  8019cd:	83 f8 64             	cmp    $0x64,%eax
  8019d0:	75 14                	jne    8019e6 <_main+0x2f8>
		panic("Test FAILED! it should not edit the variable x since it's a read-only!") ;
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	68 d8 4f 80 00       	push   $0x804fd8
  8019da:	6a 56                	push   $0x56
  8019dc:	68 7d 4d 80 00       	push   $0x804d7d
  8019e1:	e8 a0 02 00 00       	call   801c86 <_panic>

	cprintf_colored(TEXT_green, "Slave2 completed.\n");
  8019e6:	83 ec 08             	sub    $0x8,%esp
  8019e9:	68 1f 50 80 00       	push   $0x80501f
  8019ee:	6a 02                	push   $0x2
  8019f0:	e8 8c 05 00 00       	call   801f81 <cprintf_colored>
  8019f5:	83 c4 10             	add    $0x10,%esp
	printStats = 0;
  8019f8:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8019ff:	00 00 00 

	return;
  801a02:	90                   	nop
}
  801a03:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801a06:	5b                   	pop    %ebx
  801a07:	5e                   	pop    %esi
  801a08:	5d                   	pop    %ebp
  801a09:	c3                   	ret    

00801a0a <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801a0a:	55                   	push   %ebp
  801a0b:	89 e5                	mov    %esp,%ebp
  801a0d:	57                   	push   %edi
  801a0e:	56                   	push   %esi
  801a0f:	53                   	push   %ebx
  801a10:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801a16:	e8 8e 1e 00 00       	call   8038a9 <sys_getenvindex>
  801a1b:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801a1e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801a21:	89 d0                	mov    %edx,%eax
  801a23:	c1 e0 03             	shl    $0x3,%eax
  801a26:	01 d0                	add    %edx,%eax
  801a28:	c1 e0 06             	shl    $0x6,%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	c1 e0 03             	shl    $0x3,%eax
  801a30:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801a35:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801a3a:	a1 38 62 94 00       	mov    0x946238,%eax
  801a3f:	8a 40 10             	mov    0x10(%eax),%al
  801a42:	84 c0                	test   %al,%al
  801a44:	74 0d                	je     801a53 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801a46:	a1 38 62 94 00       	mov    0x946238,%eax
  801a4b:	83 c0 10             	add    $0x10,%eax
  801a4e:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801a53:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a57:	7e 0a                	jle    801a63 <libmain+0x59>
		binaryname = argv[0];
  801a59:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a5c:	8b 00                	mov    (%eax),%eax
  801a5e:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801a63:	83 ec 08             	sub    $0x8,%esp
  801a66:	ff 75 0c             	pushl  0xc(%ebp)
  801a69:	ff 75 08             	pushl  0x8(%ebp)
  801a6c:	e8 7d fc ff ff       	call   8016ee <_main>
  801a71:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801a74:	a1 00 60 80 00       	mov    0x806000,%eax
  801a79:	85 c0                	test   %eax,%eax
  801a7b:	0f 84 d3 01 00 00    	je     801c54 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801a81:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801a87:	bb af 51 80 00       	mov    $0x8051af,%ebx
  801a8c:	ba 0e 00 00 00       	mov    $0xe,%edx
  801a91:	89 c7                	mov    %eax,%edi
  801a93:	89 de                	mov    %ebx,%esi
  801a95:	89 d1                	mov    %edx,%ecx
  801a97:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801a99:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801a9f:	b9 56 00 00 00       	mov    $0x56,%ecx
  801aa4:	b0 00                	mov    $0x0,%al
  801aa6:	89 d7                	mov    %edx,%edi
  801aa8:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801aaa:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801ab1:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801ab4:	83 ec 08             	sub    $0x8,%esp
  801ab7:	50                   	push   %eax
  801ab8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801abe:	50                   	push   %eax
  801abf:	e8 e5 1f 00 00       	call   803aa9 <sys_utilities>
  801ac4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801ac7:	e8 65 1b 00 00       	call   803631 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801acc:	83 ec 0c             	sub    $0xc,%esp
  801acf:	68 4c 50 80 00       	push   $0x80504c
  801ad4:	e8 7b 04 00 00       	call   801f54 <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801adc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801adf:	85 c0                	test   %eax,%eax
  801ae1:	74 58                	je     801b3b <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801ae3:	e8 df 1f 00 00       	call   803ac7 <sys_get_optimal_num_faults>
  801ae8:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801aeb:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801af1:	bb 13 52 80 00       	mov    $0x805213,%ebx
  801af6:	ba 11 00 00 00       	mov    $0x11,%edx
  801afb:	89 c7                	mov    %eax,%edi
  801afd:	89 de                	mov    %ebx,%esi
  801aff:	89 d1                	mov    %edx,%ecx
  801b01:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801b03:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801b06:	b9 53 00 00 00       	mov    $0x53,%ecx
  801b0b:	b0 00                	mov    $0x0,%al
  801b0d:	89 d7                	mov    %edx,%edi
  801b0f:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801b11:	83 ec 08             	sub    $0x8,%esp
  801b14:	ff 75 dc             	pushl  -0x24(%ebp)
  801b17:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801b1d:	50                   	push   %eax
  801b1e:	e8 86 1f 00 00       	call   803aa9 <sys_utilities>
  801b23:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801b26:	83 ec 08             	sub    $0x8,%esp
  801b29:	ff 75 dc             	pushl  -0x24(%ebp)
  801b2c:	68 74 50 80 00       	push   $0x805074
  801b31:	e8 1e 04 00 00       	call   801f54 <cprintf>
  801b36:	83 c4 10             	add    $0x10,%esp
  801b39:	eb 59                	jmp    801b94 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801b3b:	a1 38 62 94 00       	mov    0x946238,%eax
  801b40:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801b46:	a1 38 62 94 00       	mov    0x946238,%eax
  801b4b:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801b51:	83 ec 04             	sub    $0x4,%esp
  801b54:	52                   	push   %edx
  801b55:	50                   	push   %eax
  801b56:	68 98 50 80 00       	push   $0x805098
  801b5b:	e8 f4 03 00 00       	call   801f54 <cprintf>
  801b60:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801b63:	a1 38 62 94 00       	mov    0x946238,%eax
  801b68:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801b6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b73:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801b79:	a1 38 62 94 00       	mov    0x946238,%eax
  801b7e:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801b84:	51                   	push   %ecx
  801b85:	52                   	push   %edx
  801b86:	50                   	push   %eax
  801b87:	68 c4 50 80 00       	push   $0x8050c4
  801b8c:	e8 c3 03 00 00       	call   801f54 <cprintf>
  801b91:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801b94:	a1 38 62 94 00       	mov    0x946238,%eax
  801b99:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801b9f:	83 ec 08             	sub    $0x8,%esp
  801ba2:	50                   	push   %eax
  801ba3:	68 21 51 80 00       	push   $0x805121
  801ba8:	e8 a7 03 00 00       	call   801f54 <cprintf>
  801bad:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801bb0:	83 ec 0c             	sub    $0xc,%esp
  801bb3:	68 3a 51 80 00       	push   $0x80513a
  801bb8:	e8 97 03 00 00       	call   801f54 <cprintf>
  801bbd:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bc0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801bc7:	eb 28                	jmp    801bf1 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801bc9:	a1 38 62 94 00       	mov    0x946238,%eax
  801bce:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801bd1:	81 c2 74 04 00 00    	add    $0x474,%edx
  801bd7:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801bda:	83 ec 04             	sub    $0x4,%esp
  801bdd:	50                   	push   %eax
  801bde:	ff 75 e4             	pushl  -0x1c(%ebp)
  801be1:	68 56 51 80 00       	push   $0x805156
  801be6:	e8 69 03 00 00       	call   801f54 <cprintf>
  801beb:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801bee:	ff 45 e4             	incl   -0x1c(%ebp)
  801bf1:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801bf5:	7e d2                	jle    801bc9 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801bf7:	83 ec 0c             	sub    $0xc,%esp
  801bfa:	68 65 51 80 00       	push   $0x805165
  801bff:	e8 50 03 00 00       	call   801f54 <cprintf>
  801c04:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801c07:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801c12:	83 ec 08             	sub    $0x8,%esp
  801c15:	50                   	push   %eax
  801c16:	68 6c 51 80 00       	push   $0x80516c
  801c1b:	e8 34 03 00 00       	call   801f54 <cprintf>
  801c20:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801c23:	a1 38 62 94 00       	mov    0x946238,%eax
  801c28:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801c2e:	83 ec 08             	sub    $0x8,%esp
  801c31:	50                   	push   %eax
  801c32:	68 8c 51 80 00       	push   $0x80518c
  801c37:	e8 18 03 00 00       	call   801f54 <cprintf>
  801c3c:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801c3f:	83 ec 0c             	sub    $0xc,%esp
  801c42:	68 4c 50 80 00       	push   $0x80504c
  801c47:	e8 08 03 00 00       	call   801f54 <cprintf>
  801c4c:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801c4f:	e8 f7 19 00 00       	call   80364b <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801c54:	e8 1f 00 00 00       	call   801c78 <exit>
}
  801c59:	90                   	nop
  801c5a:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801c5d:	5b                   	pop    %ebx
  801c5e:	5e                   	pop    %esi
  801c5f:	5f                   	pop    %edi
  801c60:	5d                   	pop    %ebp
  801c61:	c3                   	ret    

00801c62 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801c62:	55                   	push   %ebp
  801c63:	89 e5                	mov    %esp,%ebp
  801c65:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801c68:	83 ec 0c             	sub    $0xc,%esp
  801c6b:	6a 00                	push   $0x0
  801c6d:	e8 03 1c 00 00       	call   803875 <sys_destroy_env>
  801c72:	83 c4 10             	add    $0x10,%esp
}
  801c75:	90                   	nop
  801c76:	c9                   	leave  
  801c77:	c3                   	ret    

00801c78 <exit>:

void
exit(void)
{
  801c78:	55                   	push   %ebp
  801c79:	89 e5                	mov    %esp,%ebp
  801c7b:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801c7e:	e8 58 1c 00 00       	call   8038db <sys_exit_env>
}
  801c83:	90                   	nop
  801c84:	c9                   	leave  
  801c85:	c3                   	ret    

00801c86 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801c86:	55                   	push   %ebp
  801c87:	89 e5                	mov    %esp,%ebp
  801c89:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801c8c:	8d 45 10             	lea    0x10(%ebp),%eax
  801c8f:	83 c0 04             	add    $0x4,%eax
  801c92:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801c95:	a1 28 63 94 00       	mov    0x946328,%eax
  801c9a:	85 c0                	test   %eax,%eax
  801c9c:	74 16                	je     801cb4 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801c9e:	a1 28 63 94 00       	mov    0x946328,%eax
  801ca3:	83 ec 08             	sub    $0x8,%esp
  801ca6:	50                   	push   %eax
  801ca7:	68 78 52 80 00       	push   $0x805278
  801cac:	e8 a3 02 00 00       	call   801f54 <cprintf>
  801cb1:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801cb4:	a1 04 60 80 00       	mov    0x806004,%eax
  801cb9:	83 ec 0c             	sub    $0xc,%esp
  801cbc:	ff 75 0c             	pushl  0xc(%ebp)
  801cbf:	ff 75 08             	pushl  0x8(%ebp)
  801cc2:	50                   	push   %eax
  801cc3:	68 80 52 80 00       	push   $0x805280
  801cc8:	6a 74                	push   $0x74
  801cca:	e8 b2 02 00 00       	call   801f81 <cprintf_colored>
  801ccf:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801cd2:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd5:	83 ec 08             	sub    $0x8,%esp
  801cd8:	ff 75 f4             	pushl  -0xc(%ebp)
  801cdb:	50                   	push   %eax
  801cdc:	e8 04 02 00 00       	call   801ee5 <vcprintf>
  801ce1:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801ce4:	83 ec 08             	sub    $0x8,%esp
  801ce7:	6a 00                	push   $0x0
  801ce9:	68 a8 52 80 00       	push   $0x8052a8
  801cee:	e8 f2 01 00 00       	call   801ee5 <vcprintf>
  801cf3:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801cf6:	e8 7d ff ff ff       	call   801c78 <exit>

	// should not return here
	while (1) ;
  801cfb:	eb fe                	jmp    801cfb <_panic+0x75>

00801cfd <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801cfd:	55                   	push   %ebp
  801cfe:	89 e5                	mov    %esp,%ebp
  801d00:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801d03:	a1 38 62 94 00       	mov    0x946238,%eax
  801d08:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801d0e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d11:	39 c2                	cmp    %eax,%edx
  801d13:	74 14                	je     801d29 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801d15:	83 ec 04             	sub    $0x4,%esp
  801d18:	68 ac 52 80 00       	push   $0x8052ac
  801d1d:	6a 26                	push   $0x26
  801d1f:	68 f8 52 80 00       	push   $0x8052f8
  801d24:	e8 5d ff ff ff       	call   801c86 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801d29:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801d30:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d37:	e9 c5 00 00 00       	jmp    801e01 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801d3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d3f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d46:	8b 45 08             	mov    0x8(%ebp),%eax
  801d49:	01 d0                	add    %edx,%eax
  801d4b:	8b 00                	mov    (%eax),%eax
  801d4d:	85 c0                	test   %eax,%eax
  801d4f:	75 08                	jne    801d59 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801d51:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801d54:	e9 a5 00 00 00       	jmp    801dfe <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801d59:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801d60:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801d67:	eb 69                	jmp    801dd2 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801d69:	a1 38 62 94 00       	mov    0x946238,%eax
  801d6e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d74:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d77:	89 d0                	mov    %edx,%eax
  801d79:	01 c0                	add    %eax,%eax
  801d7b:	01 d0                	add    %edx,%eax
  801d7d:	c1 e0 03             	shl    $0x3,%eax
  801d80:	01 c8                	add    %ecx,%eax
  801d82:	8a 40 04             	mov    0x4(%eax),%al
  801d85:	84 c0                	test   %al,%al
  801d87:	75 46                	jne    801dcf <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801d89:	a1 38 62 94 00       	mov    0x946238,%eax
  801d8e:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801d94:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801d97:	89 d0                	mov    %edx,%eax
  801d99:	01 c0                	add    %eax,%eax
  801d9b:	01 d0                	add    %edx,%eax
  801d9d:	c1 e0 03             	shl    $0x3,%eax
  801da0:	01 c8                	add    %ecx,%eax
  801da2:	8b 00                	mov    (%eax),%eax
  801da4:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801da7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801daa:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801daf:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801db1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801db4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801dbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dbe:	01 c8                	add    %ecx,%eax
  801dc0:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801dc2:	39 c2                	cmp    %eax,%edx
  801dc4:	75 09                	jne    801dcf <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801dc6:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801dcd:	eb 15                	jmp    801de4 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801dcf:	ff 45 e8             	incl   -0x18(%ebp)
  801dd2:	a1 38 62 94 00       	mov    0x946238,%eax
  801dd7:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ddd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de0:	39 c2                	cmp    %eax,%edx
  801de2:	77 85                	ja     801d69 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801de4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801de8:	75 14                	jne    801dfe <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801dea:	83 ec 04             	sub    $0x4,%esp
  801ded:	68 04 53 80 00       	push   $0x805304
  801df2:	6a 3a                	push   $0x3a
  801df4:	68 f8 52 80 00       	push   $0x8052f8
  801df9:	e8 88 fe ff ff       	call   801c86 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801dfe:	ff 45 f0             	incl   -0x10(%ebp)
  801e01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e04:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801e07:	0f 8c 2f ff ff ff    	jl     801d3c <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801e0d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e14:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801e1b:	eb 26                	jmp    801e43 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801e1d:	a1 38 62 94 00       	mov    0x946238,%eax
  801e22:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801e28:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801e2b:	89 d0                	mov    %edx,%eax
  801e2d:	01 c0                	add    %eax,%eax
  801e2f:	01 d0                	add    %edx,%eax
  801e31:	c1 e0 03             	shl    $0x3,%eax
  801e34:	01 c8                	add    %ecx,%eax
  801e36:	8a 40 04             	mov    0x4(%eax),%al
  801e39:	3c 01                	cmp    $0x1,%al
  801e3b:	75 03                	jne    801e40 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801e3d:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801e40:	ff 45 e0             	incl   -0x20(%ebp)
  801e43:	a1 38 62 94 00       	mov    0x946238,%eax
  801e48:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801e4e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801e51:	39 c2                	cmp    %eax,%edx
  801e53:	77 c8                	ja     801e1d <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801e55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e58:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801e5b:	74 14                	je     801e71 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801e5d:	83 ec 04             	sub    $0x4,%esp
  801e60:	68 58 53 80 00       	push   $0x805358
  801e65:	6a 44                	push   $0x44
  801e67:	68 f8 52 80 00       	push   $0x8052f8
  801e6c:	e8 15 fe ff ff       	call   801c86 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801e71:	90                   	nop
  801e72:	c9                   	leave  
  801e73:	c3                   	ret    

00801e74 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801e74:	55                   	push   %ebp
  801e75:	89 e5                	mov    %esp,%ebp
  801e77:	53                   	push   %ebx
  801e78:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801e7b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e7e:	8b 00                	mov    (%eax),%eax
  801e80:	8d 48 01             	lea    0x1(%eax),%ecx
  801e83:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e86:	89 0a                	mov    %ecx,(%edx)
  801e88:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8b:	88 d1                	mov    %dl,%cl
  801e8d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e90:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801e94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e97:	8b 00                	mov    (%eax),%eax
  801e99:	3d ff 00 00 00       	cmp    $0xff,%eax
  801e9e:	75 30                	jne    801ed0 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801ea0:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801ea6:	a0 40 62 94 00       	mov    0x946240,%al
  801eab:	0f b6 c0             	movzbl %al,%eax
  801eae:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801eb1:	8b 09                	mov    (%ecx),%ecx
  801eb3:	89 cb                	mov    %ecx,%ebx
  801eb5:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801eb8:	83 c1 08             	add    $0x8,%ecx
  801ebb:	52                   	push   %edx
  801ebc:	50                   	push   %eax
  801ebd:	53                   	push   %ebx
  801ebe:	51                   	push   %ecx
  801ebf:	e8 29 17 00 00       	call   8035ed <sys_cputs>
  801ec4:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801ec7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801eca:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801ed0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ed3:	8b 40 04             	mov    0x4(%eax),%eax
  801ed6:	8d 50 01             	lea    0x1(%eax),%edx
  801ed9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801edc:	89 50 04             	mov    %edx,0x4(%eax)
}
  801edf:	90                   	nop
  801ee0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801ee3:	c9                   	leave  
  801ee4:	c3                   	ret    

00801ee5 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801ee5:	55                   	push   %ebp
  801ee6:	89 e5                	mov    %esp,%ebp
  801ee8:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801eee:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801ef5:	00 00 00 
	b.cnt = 0;
  801ef8:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801eff:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801f02:	ff 75 0c             	pushl  0xc(%ebp)
  801f05:	ff 75 08             	pushl  0x8(%ebp)
  801f08:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f0e:	50                   	push   %eax
  801f0f:	68 74 1e 80 00       	push   $0x801e74
  801f14:	e8 5a 02 00 00       	call   802173 <vprintfmt>
  801f19:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801f1c:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801f22:	a0 40 62 94 00       	mov    0x946240,%al
  801f27:	0f b6 c0             	movzbl %al,%eax
  801f2a:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801f30:	52                   	push   %edx
  801f31:	50                   	push   %eax
  801f32:	51                   	push   %ecx
  801f33:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801f39:	83 c0 08             	add    $0x8,%eax
  801f3c:	50                   	push   %eax
  801f3d:	e8 ab 16 00 00       	call   8035ed <sys_cputs>
  801f42:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801f45:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801f4c:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801f52:	c9                   	leave  
  801f53:	c3                   	ret    

00801f54 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801f54:	55                   	push   %ebp
  801f55:	89 e5                	mov    %esp,%ebp
  801f57:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f5a:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801f61:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f64:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801f67:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6a:	83 ec 08             	sub    $0x8,%esp
  801f6d:	ff 75 f4             	pushl  -0xc(%ebp)
  801f70:	50                   	push   %eax
  801f71:	e8 6f ff ff ff       	call   801ee5 <vcprintf>
  801f76:	83 c4 10             	add    $0x10,%esp
  801f79:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801f7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801f7f:	c9                   	leave  
  801f80:	c3                   	ret    

00801f81 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801f81:	55                   	push   %ebp
  801f82:	89 e5                	mov    %esp,%ebp
  801f84:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801f87:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801f8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f91:	c1 e0 08             	shl    $0x8,%eax
  801f94:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801f99:	8d 45 0c             	lea    0xc(%ebp),%eax
  801f9c:	83 c0 04             	add    $0x4,%eax
  801f9f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801fa2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa5:	83 ec 08             	sub    $0x8,%esp
  801fa8:	ff 75 f4             	pushl  -0xc(%ebp)
  801fab:	50                   	push   %eax
  801fac:	e8 34 ff ff ff       	call   801ee5 <vcprintf>
  801fb1:	83 c4 10             	add    $0x10,%esp
  801fb4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801fb7:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801fbe:	07 00 00 

	return cnt;
  801fc1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801fc4:	c9                   	leave  
  801fc5:	c3                   	ret    

00801fc6 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801fc6:	55                   	push   %ebp
  801fc7:	89 e5                	mov    %esp,%ebp
  801fc9:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801fcc:	e8 60 16 00 00       	call   803631 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801fd1:	8d 45 0c             	lea    0xc(%ebp),%eax
  801fd4:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801fd7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fda:	83 ec 08             	sub    $0x8,%esp
  801fdd:	ff 75 f4             	pushl  -0xc(%ebp)
  801fe0:	50                   	push   %eax
  801fe1:	e8 ff fe ff ff       	call   801ee5 <vcprintf>
  801fe6:	83 c4 10             	add    $0x10,%esp
  801fe9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801fec:	e8 5a 16 00 00       	call   80364b <sys_unlock_cons>
	return cnt;
  801ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801ff4:	c9                   	leave  
  801ff5:	c3                   	ret    

00801ff6 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801ff6:	55                   	push   %ebp
  801ff7:	89 e5                	mov    %esp,%ebp
  801ff9:	53                   	push   %ebx
  801ffa:	83 ec 14             	sub    $0x14,%esp
  801ffd:	8b 45 10             	mov    0x10(%ebp),%eax
  802000:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802003:	8b 45 14             	mov    0x14(%ebp),%eax
  802006:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802009:	8b 45 18             	mov    0x18(%ebp),%eax
  80200c:	ba 00 00 00 00       	mov    $0x0,%edx
  802011:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802014:	77 55                	ja     80206b <printnum+0x75>
  802016:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802019:	72 05                	jb     802020 <printnum+0x2a>
  80201b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80201e:	77 4b                	ja     80206b <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  802020:	8b 45 1c             	mov    0x1c(%ebp),%eax
  802023:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802026:	8b 45 18             	mov    0x18(%ebp),%eax
  802029:	ba 00 00 00 00       	mov    $0x0,%edx
  80202e:	52                   	push   %edx
  80202f:	50                   	push   %eax
  802030:	ff 75 f4             	pushl  -0xc(%ebp)
  802033:	ff 75 f0             	pushl  -0x10(%ebp)
  802036:	e8 25 22 00 00       	call   804260 <__udivdi3>
  80203b:	83 c4 10             	add    $0x10,%esp
  80203e:	83 ec 04             	sub    $0x4,%esp
  802041:	ff 75 20             	pushl  0x20(%ebp)
  802044:	53                   	push   %ebx
  802045:	ff 75 18             	pushl  0x18(%ebp)
  802048:	52                   	push   %edx
  802049:	50                   	push   %eax
  80204a:	ff 75 0c             	pushl  0xc(%ebp)
  80204d:	ff 75 08             	pushl  0x8(%ebp)
  802050:	e8 a1 ff ff ff       	call   801ff6 <printnum>
  802055:	83 c4 20             	add    $0x20,%esp
  802058:	eb 1a                	jmp    802074 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  80205a:	83 ec 08             	sub    $0x8,%esp
  80205d:	ff 75 0c             	pushl  0xc(%ebp)
  802060:	ff 75 20             	pushl  0x20(%ebp)
  802063:	8b 45 08             	mov    0x8(%ebp),%eax
  802066:	ff d0                	call   *%eax
  802068:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80206b:	ff 4d 1c             	decl   0x1c(%ebp)
  80206e:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802072:	7f e6                	jg     80205a <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802074:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802077:	bb 00 00 00 00       	mov    $0x0,%ebx
  80207c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80207f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802082:	53                   	push   %ebx
  802083:	51                   	push   %ecx
  802084:	52                   	push   %edx
  802085:	50                   	push   %eax
  802086:	e8 e5 22 00 00       	call   804370 <__umoddi3>
  80208b:	83 c4 10             	add    $0x10,%esp
  80208e:	05 d4 55 80 00       	add    $0x8055d4,%eax
  802093:	8a 00                	mov    (%eax),%al
  802095:	0f be c0             	movsbl %al,%eax
  802098:	83 ec 08             	sub    $0x8,%esp
  80209b:	ff 75 0c             	pushl  0xc(%ebp)
  80209e:	50                   	push   %eax
  80209f:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a2:	ff d0                	call   *%eax
  8020a4:	83 c4 10             	add    $0x10,%esp
}
  8020a7:	90                   	nop
  8020a8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8020ab:	c9                   	leave  
  8020ac:	c3                   	ret    

008020ad <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8020ad:	55                   	push   %ebp
  8020ae:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8020b0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8020b4:	7e 1c                	jle    8020d2 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  8020b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020b9:	8b 00                	mov    (%eax),%eax
  8020bb:	8d 50 08             	lea    0x8(%eax),%edx
  8020be:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c1:	89 10                	mov    %edx,(%eax)
  8020c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020c6:	8b 00                	mov    (%eax),%eax
  8020c8:	83 e8 08             	sub    $0x8,%eax
  8020cb:	8b 50 04             	mov    0x4(%eax),%edx
  8020ce:	8b 00                	mov    (%eax),%eax
  8020d0:	eb 40                	jmp    802112 <getuint+0x65>
	else if (lflag)
  8020d2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8020d6:	74 1e                	je     8020f6 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  8020d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8020db:	8b 00                	mov    (%eax),%eax
  8020dd:	8d 50 04             	lea    0x4(%eax),%edx
  8020e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e3:	89 10                	mov    %edx,(%eax)
  8020e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8020e8:	8b 00                	mov    (%eax),%eax
  8020ea:	83 e8 04             	sub    $0x4,%eax
  8020ed:	8b 00                	mov    (%eax),%eax
  8020ef:	ba 00 00 00 00       	mov    $0x0,%edx
  8020f4:	eb 1c                	jmp    802112 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  8020f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8020f9:	8b 00                	mov    (%eax),%eax
  8020fb:	8d 50 04             	lea    0x4(%eax),%edx
  8020fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802101:	89 10                	mov    %edx,(%eax)
  802103:	8b 45 08             	mov    0x8(%ebp),%eax
  802106:	8b 00                	mov    (%eax),%eax
  802108:	83 e8 04             	sub    $0x4,%eax
  80210b:	8b 00                	mov    (%eax),%eax
  80210d:	ba 00 00 00 00       	mov    $0x0,%edx
}
  802112:	5d                   	pop    %ebp
  802113:	c3                   	ret    

00802114 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  802114:	55                   	push   %ebp
  802115:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802117:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  80211b:	7e 1c                	jle    802139 <getint+0x25>
		return va_arg(*ap, long long);
  80211d:	8b 45 08             	mov    0x8(%ebp),%eax
  802120:	8b 00                	mov    (%eax),%eax
  802122:	8d 50 08             	lea    0x8(%eax),%edx
  802125:	8b 45 08             	mov    0x8(%ebp),%eax
  802128:	89 10                	mov    %edx,(%eax)
  80212a:	8b 45 08             	mov    0x8(%ebp),%eax
  80212d:	8b 00                	mov    (%eax),%eax
  80212f:	83 e8 08             	sub    $0x8,%eax
  802132:	8b 50 04             	mov    0x4(%eax),%edx
  802135:	8b 00                	mov    (%eax),%eax
  802137:	eb 38                	jmp    802171 <getint+0x5d>
	else if (lflag)
  802139:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80213d:	74 1a                	je     802159 <getint+0x45>
		return va_arg(*ap, long);
  80213f:	8b 45 08             	mov    0x8(%ebp),%eax
  802142:	8b 00                	mov    (%eax),%eax
  802144:	8d 50 04             	lea    0x4(%eax),%edx
  802147:	8b 45 08             	mov    0x8(%ebp),%eax
  80214a:	89 10                	mov    %edx,(%eax)
  80214c:	8b 45 08             	mov    0x8(%ebp),%eax
  80214f:	8b 00                	mov    (%eax),%eax
  802151:	83 e8 04             	sub    $0x4,%eax
  802154:	8b 00                	mov    (%eax),%eax
  802156:	99                   	cltd   
  802157:	eb 18                	jmp    802171 <getint+0x5d>
	else
		return va_arg(*ap, int);
  802159:	8b 45 08             	mov    0x8(%ebp),%eax
  80215c:	8b 00                	mov    (%eax),%eax
  80215e:	8d 50 04             	lea    0x4(%eax),%edx
  802161:	8b 45 08             	mov    0x8(%ebp),%eax
  802164:	89 10                	mov    %edx,(%eax)
  802166:	8b 45 08             	mov    0x8(%ebp),%eax
  802169:	8b 00                	mov    (%eax),%eax
  80216b:	83 e8 04             	sub    $0x4,%eax
  80216e:	8b 00                	mov    (%eax),%eax
  802170:	99                   	cltd   
}
  802171:	5d                   	pop    %ebp
  802172:	c3                   	ret    

00802173 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802173:	55                   	push   %ebp
  802174:	89 e5                	mov    %esp,%ebp
  802176:	56                   	push   %esi
  802177:	53                   	push   %ebx
  802178:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80217b:	eb 17                	jmp    802194 <vprintfmt+0x21>
			if (ch == '\0')
  80217d:	85 db                	test   %ebx,%ebx
  80217f:	0f 84 c1 03 00 00    	je     802546 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802185:	83 ec 08             	sub    $0x8,%esp
  802188:	ff 75 0c             	pushl  0xc(%ebp)
  80218b:	53                   	push   %ebx
  80218c:	8b 45 08             	mov    0x8(%ebp),%eax
  80218f:	ff d0                	call   *%eax
  802191:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802194:	8b 45 10             	mov    0x10(%ebp),%eax
  802197:	8d 50 01             	lea    0x1(%eax),%edx
  80219a:	89 55 10             	mov    %edx,0x10(%ebp)
  80219d:	8a 00                	mov    (%eax),%al
  80219f:	0f b6 d8             	movzbl %al,%ebx
  8021a2:	83 fb 25             	cmp    $0x25,%ebx
  8021a5:	75 d6                	jne    80217d <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8021a7:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8021ab:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8021b2:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  8021b9:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  8021c0:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  8021c7:	8b 45 10             	mov    0x10(%ebp),%eax
  8021ca:	8d 50 01             	lea    0x1(%eax),%edx
  8021cd:	89 55 10             	mov    %edx,0x10(%ebp)
  8021d0:	8a 00                	mov    (%eax),%al
  8021d2:	0f b6 d8             	movzbl %al,%ebx
  8021d5:	8d 43 dd             	lea    -0x23(%ebx),%eax
  8021d8:	83 f8 5b             	cmp    $0x5b,%eax
  8021db:	0f 87 3d 03 00 00    	ja     80251e <vprintfmt+0x3ab>
  8021e1:	8b 04 85 f8 55 80 00 	mov    0x8055f8(,%eax,4),%eax
  8021e8:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  8021ea:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  8021ee:	eb d7                	jmp    8021c7 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  8021f0:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  8021f4:	eb d1                	jmp    8021c7 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8021f6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  8021fd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802200:	89 d0                	mov    %edx,%eax
  802202:	c1 e0 02             	shl    $0x2,%eax
  802205:	01 d0                	add    %edx,%eax
  802207:	01 c0                	add    %eax,%eax
  802209:	01 d8                	add    %ebx,%eax
  80220b:	83 e8 30             	sub    $0x30,%eax
  80220e:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802211:	8b 45 10             	mov    0x10(%ebp),%eax
  802214:	8a 00                	mov    (%eax),%al
  802216:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802219:	83 fb 2f             	cmp    $0x2f,%ebx
  80221c:	7e 3e                	jle    80225c <vprintfmt+0xe9>
  80221e:	83 fb 39             	cmp    $0x39,%ebx
  802221:	7f 39                	jg     80225c <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802223:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802226:	eb d5                	jmp    8021fd <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802228:	8b 45 14             	mov    0x14(%ebp),%eax
  80222b:	83 c0 04             	add    $0x4,%eax
  80222e:	89 45 14             	mov    %eax,0x14(%ebp)
  802231:	8b 45 14             	mov    0x14(%ebp),%eax
  802234:	83 e8 04             	sub    $0x4,%eax
  802237:	8b 00                	mov    (%eax),%eax
  802239:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  80223c:	eb 1f                	jmp    80225d <vprintfmt+0xea>

		case '.':
			if (width < 0)
  80223e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802242:	79 83                	jns    8021c7 <vprintfmt+0x54>
				width = 0;
  802244:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  80224b:	e9 77 ff ff ff       	jmp    8021c7 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  802250:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  802257:	e9 6b ff ff ff       	jmp    8021c7 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80225c:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80225d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802261:	0f 89 60 ff ff ff    	jns    8021c7 <vprintfmt+0x54>
				width = precision, precision = -1;
  802267:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80226a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80226d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802274:	e9 4e ff ff ff       	jmp    8021c7 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  802279:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80227c:	e9 46 ff ff ff       	jmp    8021c7 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802281:	8b 45 14             	mov    0x14(%ebp),%eax
  802284:	83 c0 04             	add    $0x4,%eax
  802287:	89 45 14             	mov    %eax,0x14(%ebp)
  80228a:	8b 45 14             	mov    0x14(%ebp),%eax
  80228d:	83 e8 04             	sub    $0x4,%eax
  802290:	8b 00                	mov    (%eax),%eax
  802292:	83 ec 08             	sub    $0x8,%esp
  802295:	ff 75 0c             	pushl  0xc(%ebp)
  802298:	50                   	push   %eax
  802299:	8b 45 08             	mov    0x8(%ebp),%eax
  80229c:	ff d0                	call   *%eax
  80229e:	83 c4 10             	add    $0x10,%esp
			break;
  8022a1:	e9 9b 02 00 00       	jmp    802541 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8022a6:	8b 45 14             	mov    0x14(%ebp),%eax
  8022a9:	83 c0 04             	add    $0x4,%eax
  8022ac:	89 45 14             	mov    %eax,0x14(%ebp)
  8022af:	8b 45 14             	mov    0x14(%ebp),%eax
  8022b2:	83 e8 04             	sub    $0x4,%eax
  8022b5:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  8022b7:	85 db                	test   %ebx,%ebx
  8022b9:	79 02                	jns    8022bd <vprintfmt+0x14a>
				err = -err;
  8022bb:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  8022bd:	83 fb 64             	cmp    $0x64,%ebx
  8022c0:	7f 0b                	jg     8022cd <vprintfmt+0x15a>
  8022c2:	8b 34 9d 40 54 80 00 	mov    0x805440(,%ebx,4),%esi
  8022c9:	85 f6                	test   %esi,%esi
  8022cb:	75 19                	jne    8022e6 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8022cd:	53                   	push   %ebx
  8022ce:	68 e5 55 80 00       	push   $0x8055e5
  8022d3:	ff 75 0c             	pushl  0xc(%ebp)
  8022d6:	ff 75 08             	pushl  0x8(%ebp)
  8022d9:	e8 70 02 00 00       	call   80254e <printfmt>
  8022de:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8022e1:	e9 5b 02 00 00       	jmp    802541 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8022e6:	56                   	push   %esi
  8022e7:	68 ee 55 80 00       	push   $0x8055ee
  8022ec:	ff 75 0c             	pushl  0xc(%ebp)
  8022ef:	ff 75 08             	pushl  0x8(%ebp)
  8022f2:	e8 57 02 00 00       	call   80254e <printfmt>
  8022f7:	83 c4 10             	add    $0x10,%esp
			break;
  8022fa:	e9 42 02 00 00       	jmp    802541 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8022ff:	8b 45 14             	mov    0x14(%ebp),%eax
  802302:	83 c0 04             	add    $0x4,%eax
  802305:	89 45 14             	mov    %eax,0x14(%ebp)
  802308:	8b 45 14             	mov    0x14(%ebp),%eax
  80230b:	83 e8 04             	sub    $0x4,%eax
  80230e:	8b 30                	mov    (%eax),%esi
  802310:	85 f6                	test   %esi,%esi
  802312:	75 05                	jne    802319 <vprintfmt+0x1a6>
				p = "(null)";
  802314:	be f1 55 80 00       	mov    $0x8055f1,%esi
			if (width > 0 && padc != '-')
  802319:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80231d:	7e 6d                	jle    80238c <vprintfmt+0x219>
  80231f:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  802323:	74 67                	je     80238c <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802325:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802328:	83 ec 08             	sub    $0x8,%esp
  80232b:	50                   	push   %eax
  80232c:	56                   	push   %esi
  80232d:	e8 1e 03 00 00       	call   802650 <strnlen>
  802332:	83 c4 10             	add    $0x10,%esp
  802335:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802338:	eb 16                	jmp    802350 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80233a:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80233e:	83 ec 08             	sub    $0x8,%esp
  802341:	ff 75 0c             	pushl  0xc(%ebp)
  802344:	50                   	push   %eax
  802345:	8b 45 08             	mov    0x8(%ebp),%eax
  802348:	ff d0                	call   *%eax
  80234a:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80234d:	ff 4d e4             	decl   -0x1c(%ebp)
  802350:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802354:	7f e4                	jg     80233a <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802356:	eb 34                	jmp    80238c <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  802358:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80235c:	74 1c                	je     80237a <vprintfmt+0x207>
  80235e:	83 fb 1f             	cmp    $0x1f,%ebx
  802361:	7e 05                	jle    802368 <vprintfmt+0x1f5>
  802363:	83 fb 7e             	cmp    $0x7e,%ebx
  802366:	7e 12                	jle    80237a <vprintfmt+0x207>
					putch('?', putdat);
  802368:	83 ec 08             	sub    $0x8,%esp
  80236b:	ff 75 0c             	pushl  0xc(%ebp)
  80236e:	6a 3f                	push   $0x3f
  802370:	8b 45 08             	mov    0x8(%ebp),%eax
  802373:	ff d0                	call   *%eax
  802375:	83 c4 10             	add    $0x10,%esp
  802378:	eb 0f                	jmp    802389 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80237a:	83 ec 08             	sub    $0x8,%esp
  80237d:	ff 75 0c             	pushl  0xc(%ebp)
  802380:	53                   	push   %ebx
  802381:	8b 45 08             	mov    0x8(%ebp),%eax
  802384:	ff d0                	call   *%eax
  802386:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802389:	ff 4d e4             	decl   -0x1c(%ebp)
  80238c:	89 f0                	mov    %esi,%eax
  80238e:	8d 70 01             	lea    0x1(%eax),%esi
  802391:	8a 00                	mov    (%eax),%al
  802393:	0f be d8             	movsbl %al,%ebx
  802396:	85 db                	test   %ebx,%ebx
  802398:	74 24                	je     8023be <vprintfmt+0x24b>
  80239a:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80239e:	78 b8                	js     802358 <vprintfmt+0x1e5>
  8023a0:	ff 4d e0             	decl   -0x20(%ebp)
  8023a3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8023a7:	79 af                	jns    802358 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8023a9:	eb 13                	jmp    8023be <vprintfmt+0x24b>
				putch(' ', putdat);
  8023ab:	83 ec 08             	sub    $0x8,%esp
  8023ae:	ff 75 0c             	pushl  0xc(%ebp)
  8023b1:	6a 20                	push   $0x20
  8023b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b6:	ff d0                	call   *%eax
  8023b8:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8023bb:	ff 4d e4             	decl   -0x1c(%ebp)
  8023be:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023c2:	7f e7                	jg     8023ab <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8023c4:	e9 78 01 00 00       	jmp    802541 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8023c9:	83 ec 08             	sub    $0x8,%esp
  8023cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8023cf:	8d 45 14             	lea    0x14(%ebp),%eax
  8023d2:	50                   	push   %eax
  8023d3:	e8 3c fd ff ff       	call   802114 <getint>
  8023d8:	83 c4 10             	add    $0x10,%esp
  8023db:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8023de:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8023e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023e4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023e7:	85 d2                	test   %edx,%edx
  8023e9:	79 23                	jns    80240e <vprintfmt+0x29b>
				putch('-', putdat);
  8023eb:	83 ec 08             	sub    $0x8,%esp
  8023ee:	ff 75 0c             	pushl  0xc(%ebp)
  8023f1:	6a 2d                	push   $0x2d
  8023f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f6:	ff d0                	call   *%eax
  8023f8:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8023fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802401:	f7 d8                	neg    %eax
  802403:	83 d2 00             	adc    $0x0,%edx
  802406:	f7 da                	neg    %edx
  802408:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80240b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80240e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802415:	e9 bc 00 00 00       	jmp    8024d6 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80241a:	83 ec 08             	sub    $0x8,%esp
  80241d:	ff 75 e8             	pushl  -0x18(%ebp)
  802420:	8d 45 14             	lea    0x14(%ebp),%eax
  802423:	50                   	push   %eax
  802424:	e8 84 fc ff ff       	call   8020ad <getuint>
  802429:	83 c4 10             	add    $0x10,%esp
  80242c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80242f:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  802432:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802439:	e9 98 00 00 00       	jmp    8024d6 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80243e:	83 ec 08             	sub    $0x8,%esp
  802441:	ff 75 0c             	pushl  0xc(%ebp)
  802444:	6a 58                	push   $0x58
  802446:	8b 45 08             	mov    0x8(%ebp),%eax
  802449:	ff d0                	call   *%eax
  80244b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80244e:	83 ec 08             	sub    $0x8,%esp
  802451:	ff 75 0c             	pushl  0xc(%ebp)
  802454:	6a 58                	push   $0x58
  802456:	8b 45 08             	mov    0x8(%ebp),%eax
  802459:	ff d0                	call   *%eax
  80245b:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80245e:	83 ec 08             	sub    $0x8,%esp
  802461:	ff 75 0c             	pushl  0xc(%ebp)
  802464:	6a 58                	push   $0x58
  802466:	8b 45 08             	mov    0x8(%ebp),%eax
  802469:	ff d0                	call   *%eax
  80246b:	83 c4 10             	add    $0x10,%esp
			break;
  80246e:	e9 ce 00 00 00       	jmp    802541 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802473:	83 ec 08             	sub    $0x8,%esp
  802476:	ff 75 0c             	pushl  0xc(%ebp)
  802479:	6a 30                	push   $0x30
  80247b:	8b 45 08             	mov    0x8(%ebp),%eax
  80247e:	ff d0                	call   *%eax
  802480:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802483:	83 ec 08             	sub    $0x8,%esp
  802486:	ff 75 0c             	pushl  0xc(%ebp)
  802489:	6a 78                	push   $0x78
  80248b:	8b 45 08             	mov    0x8(%ebp),%eax
  80248e:	ff d0                	call   *%eax
  802490:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802493:	8b 45 14             	mov    0x14(%ebp),%eax
  802496:	83 c0 04             	add    $0x4,%eax
  802499:	89 45 14             	mov    %eax,0x14(%ebp)
  80249c:	8b 45 14             	mov    0x14(%ebp),%eax
  80249f:	83 e8 04             	sub    $0x4,%eax
  8024a2:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8024a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024a7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8024ae:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8024b5:	eb 1f                	jmp    8024d6 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8024b7:	83 ec 08             	sub    $0x8,%esp
  8024ba:	ff 75 e8             	pushl  -0x18(%ebp)
  8024bd:	8d 45 14             	lea    0x14(%ebp),%eax
  8024c0:	50                   	push   %eax
  8024c1:	e8 e7 fb ff ff       	call   8020ad <getuint>
  8024c6:	83 c4 10             	add    $0x10,%esp
  8024c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024cc:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8024cf:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8024d6:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8024da:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8024dd:	83 ec 04             	sub    $0x4,%esp
  8024e0:	52                   	push   %edx
  8024e1:	ff 75 e4             	pushl  -0x1c(%ebp)
  8024e4:	50                   	push   %eax
  8024e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8024e8:	ff 75 f0             	pushl  -0x10(%ebp)
  8024eb:	ff 75 0c             	pushl  0xc(%ebp)
  8024ee:	ff 75 08             	pushl  0x8(%ebp)
  8024f1:	e8 00 fb ff ff       	call   801ff6 <printnum>
  8024f6:	83 c4 20             	add    $0x20,%esp
			break;
  8024f9:	eb 46                	jmp    802541 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8024fb:	83 ec 08             	sub    $0x8,%esp
  8024fe:	ff 75 0c             	pushl  0xc(%ebp)
  802501:	53                   	push   %ebx
  802502:	8b 45 08             	mov    0x8(%ebp),%eax
  802505:	ff d0                	call   *%eax
  802507:	83 c4 10             	add    $0x10,%esp
			break;
  80250a:	eb 35                	jmp    802541 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80250c:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802513:	eb 2c                	jmp    802541 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802515:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  80251c:	eb 23                	jmp    802541 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80251e:	83 ec 08             	sub    $0x8,%esp
  802521:	ff 75 0c             	pushl  0xc(%ebp)
  802524:	6a 25                	push   $0x25
  802526:	8b 45 08             	mov    0x8(%ebp),%eax
  802529:	ff d0                	call   *%eax
  80252b:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80252e:	ff 4d 10             	decl   0x10(%ebp)
  802531:	eb 03                	jmp    802536 <vprintfmt+0x3c3>
  802533:	ff 4d 10             	decl   0x10(%ebp)
  802536:	8b 45 10             	mov    0x10(%ebp),%eax
  802539:	48                   	dec    %eax
  80253a:	8a 00                	mov    (%eax),%al
  80253c:	3c 25                	cmp    $0x25,%al
  80253e:	75 f3                	jne    802533 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  802540:	90                   	nop
		}
	}
  802541:	e9 35 fc ff ff       	jmp    80217b <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802546:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802547:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80254a:	5b                   	pop    %ebx
  80254b:	5e                   	pop    %esi
  80254c:	5d                   	pop    %ebp
  80254d:	c3                   	ret    

0080254e <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80254e:	55                   	push   %ebp
  80254f:	89 e5                	mov    %esp,%ebp
  802551:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  802554:	8d 45 10             	lea    0x10(%ebp),%eax
  802557:	83 c0 04             	add    $0x4,%eax
  80255a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80255d:	8b 45 10             	mov    0x10(%ebp),%eax
  802560:	ff 75 f4             	pushl  -0xc(%ebp)
  802563:	50                   	push   %eax
  802564:	ff 75 0c             	pushl  0xc(%ebp)
  802567:	ff 75 08             	pushl  0x8(%ebp)
  80256a:	e8 04 fc ff ff       	call   802173 <vprintfmt>
  80256f:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802572:	90                   	nop
  802573:	c9                   	leave  
  802574:	c3                   	ret    

00802575 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802575:	55                   	push   %ebp
  802576:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  802578:	8b 45 0c             	mov    0xc(%ebp),%eax
  80257b:	8b 40 08             	mov    0x8(%eax),%eax
  80257e:	8d 50 01             	lea    0x1(%eax),%edx
  802581:	8b 45 0c             	mov    0xc(%ebp),%eax
  802584:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802587:	8b 45 0c             	mov    0xc(%ebp),%eax
  80258a:	8b 10                	mov    (%eax),%edx
  80258c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80258f:	8b 40 04             	mov    0x4(%eax),%eax
  802592:	39 c2                	cmp    %eax,%edx
  802594:	73 12                	jae    8025a8 <sprintputch+0x33>
		*b->buf++ = ch;
  802596:	8b 45 0c             	mov    0xc(%ebp),%eax
  802599:	8b 00                	mov    (%eax),%eax
  80259b:	8d 48 01             	lea    0x1(%eax),%ecx
  80259e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025a1:	89 0a                	mov    %ecx,(%edx)
  8025a3:	8b 55 08             	mov    0x8(%ebp),%edx
  8025a6:	88 10                	mov    %dl,(%eax)
}
  8025a8:	90                   	nop
  8025a9:	5d                   	pop    %ebp
  8025aa:	c3                   	ret    

008025ab <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8025ab:	55                   	push   %ebp
  8025ac:	89 e5                	mov    %esp,%ebp
  8025ae:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8025b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b4:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025ba:	8d 50 ff             	lea    -0x1(%eax),%edx
  8025bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c0:	01 d0                	add    %edx,%eax
  8025c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8025c5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8025cc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8025d0:	74 06                	je     8025d8 <vsnprintf+0x2d>
  8025d2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8025d6:	7f 07                	jg     8025df <vsnprintf+0x34>
		return -E_INVAL;
  8025d8:	b8 03 00 00 00       	mov    $0x3,%eax
  8025dd:	eb 20                	jmp    8025ff <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8025df:	ff 75 14             	pushl  0x14(%ebp)
  8025e2:	ff 75 10             	pushl  0x10(%ebp)
  8025e5:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8025e8:	50                   	push   %eax
  8025e9:	68 75 25 80 00       	push   $0x802575
  8025ee:	e8 80 fb ff ff       	call   802173 <vprintfmt>
  8025f3:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8025f6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025f9:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8025fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8025ff:	c9                   	leave  
  802600:	c3                   	ret    

00802601 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802601:	55                   	push   %ebp
  802602:	89 e5                	mov    %esp,%ebp
  802604:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802607:	8d 45 10             	lea    0x10(%ebp),%eax
  80260a:	83 c0 04             	add    $0x4,%eax
  80260d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802610:	8b 45 10             	mov    0x10(%ebp),%eax
  802613:	ff 75 f4             	pushl  -0xc(%ebp)
  802616:	50                   	push   %eax
  802617:	ff 75 0c             	pushl  0xc(%ebp)
  80261a:	ff 75 08             	pushl  0x8(%ebp)
  80261d:	e8 89 ff ff ff       	call   8025ab <vsnprintf>
  802622:	83 c4 10             	add    $0x10,%esp
  802625:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802628:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80262b:	c9                   	leave  
  80262c:	c3                   	ret    

0080262d <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80262d:	55                   	push   %ebp
  80262e:	89 e5                	mov    %esp,%ebp
  802630:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  802633:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80263a:	eb 06                	jmp    802642 <strlen+0x15>
		n++;
  80263c:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80263f:	ff 45 08             	incl   0x8(%ebp)
  802642:	8b 45 08             	mov    0x8(%ebp),%eax
  802645:	8a 00                	mov    (%eax),%al
  802647:	84 c0                	test   %al,%al
  802649:	75 f1                	jne    80263c <strlen+0xf>
		n++;
	return n;
  80264b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80264e:	c9                   	leave  
  80264f:	c3                   	ret    

00802650 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  802650:	55                   	push   %ebp
  802651:	89 e5                	mov    %esp,%ebp
  802653:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802656:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80265d:	eb 09                	jmp    802668 <strnlen+0x18>
		n++;
  80265f:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802662:	ff 45 08             	incl   0x8(%ebp)
  802665:	ff 4d 0c             	decl   0xc(%ebp)
  802668:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80266c:	74 09                	je     802677 <strnlen+0x27>
  80266e:	8b 45 08             	mov    0x8(%ebp),%eax
  802671:	8a 00                	mov    (%eax),%al
  802673:	84 c0                	test   %al,%al
  802675:	75 e8                	jne    80265f <strnlen+0xf>
		n++;
	return n;
  802677:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80267a:	c9                   	leave  
  80267b:	c3                   	ret    

0080267c <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80267c:	55                   	push   %ebp
  80267d:	89 e5                	mov    %esp,%ebp
  80267f:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802682:	8b 45 08             	mov    0x8(%ebp),%eax
  802685:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802688:	90                   	nop
  802689:	8b 45 08             	mov    0x8(%ebp),%eax
  80268c:	8d 50 01             	lea    0x1(%eax),%edx
  80268f:	89 55 08             	mov    %edx,0x8(%ebp)
  802692:	8b 55 0c             	mov    0xc(%ebp),%edx
  802695:	8d 4a 01             	lea    0x1(%edx),%ecx
  802698:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80269b:	8a 12                	mov    (%edx),%dl
  80269d:	88 10                	mov    %dl,(%eax)
  80269f:	8a 00                	mov    (%eax),%al
  8026a1:	84 c0                	test   %al,%al
  8026a3:	75 e4                	jne    802689 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8026a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8026a8:	c9                   	leave  
  8026a9:	c3                   	ret    

008026aa <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8026aa:	55                   	push   %ebp
  8026ab:	89 e5                	mov    %esp,%ebp
  8026ad:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8026b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8026b6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8026bd:	eb 1f                	jmp    8026de <strncpy+0x34>
		*dst++ = *src;
  8026bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c2:	8d 50 01             	lea    0x1(%eax),%edx
  8026c5:	89 55 08             	mov    %edx,0x8(%ebp)
  8026c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026cb:	8a 12                	mov    (%edx),%dl
  8026cd:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8026cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026d2:	8a 00                	mov    (%eax),%al
  8026d4:	84 c0                	test   %al,%al
  8026d6:	74 03                	je     8026db <strncpy+0x31>
			src++;
  8026d8:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8026db:	ff 45 fc             	incl   -0x4(%ebp)
  8026de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8026e1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8026e4:	72 d9                	jb     8026bf <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8026e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8026e9:	c9                   	leave  
  8026ea:	c3                   	ret    

008026eb <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8026eb:	55                   	push   %ebp
  8026ec:	89 e5                	mov    %esp,%ebp
  8026ee:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8026f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8026f7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8026fb:	74 30                	je     80272d <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8026fd:	eb 16                	jmp    802715 <strlcpy+0x2a>
			*dst++ = *src++;
  8026ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802702:	8d 50 01             	lea    0x1(%eax),%edx
  802705:	89 55 08             	mov    %edx,0x8(%ebp)
  802708:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80270e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802711:	8a 12                	mov    (%edx),%dl
  802713:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802715:	ff 4d 10             	decl   0x10(%ebp)
  802718:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80271c:	74 09                	je     802727 <strlcpy+0x3c>
  80271e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802721:	8a 00                	mov    (%eax),%al
  802723:	84 c0                	test   %al,%al
  802725:	75 d8                	jne    8026ff <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802727:	8b 45 08             	mov    0x8(%ebp),%eax
  80272a:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80272d:	8b 55 08             	mov    0x8(%ebp),%edx
  802730:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802733:	29 c2                	sub    %eax,%edx
  802735:	89 d0                	mov    %edx,%eax
}
  802737:	c9                   	leave  
  802738:	c3                   	ret    

00802739 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802739:	55                   	push   %ebp
  80273a:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80273c:	eb 06                	jmp    802744 <strcmp+0xb>
		p++, q++;
  80273e:	ff 45 08             	incl   0x8(%ebp)
  802741:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802744:	8b 45 08             	mov    0x8(%ebp),%eax
  802747:	8a 00                	mov    (%eax),%al
  802749:	84 c0                	test   %al,%al
  80274b:	74 0e                	je     80275b <strcmp+0x22>
  80274d:	8b 45 08             	mov    0x8(%ebp),%eax
  802750:	8a 10                	mov    (%eax),%dl
  802752:	8b 45 0c             	mov    0xc(%ebp),%eax
  802755:	8a 00                	mov    (%eax),%al
  802757:	38 c2                	cmp    %al,%dl
  802759:	74 e3                	je     80273e <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80275b:	8b 45 08             	mov    0x8(%ebp),%eax
  80275e:	8a 00                	mov    (%eax),%al
  802760:	0f b6 d0             	movzbl %al,%edx
  802763:	8b 45 0c             	mov    0xc(%ebp),%eax
  802766:	8a 00                	mov    (%eax),%al
  802768:	0f b6 c0             	movzbl %al,%eax
  80276b:	29 c2                	sub    %eax,%edx
  80276d:	89 d0                	mov    %edx,%eax
}
  80276f:	5d                   	pop    %ebp
  802770:	c3                   	ret    

00802771 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802771:	55                   	push   %ebp
  802772:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802774:	eb 09                	jmp    80277f <strncmp+0xe>
		n--, p++, q++;
  802776:	ff 4d 10             	decl   0x10(%ebp)
  802779:	ff 45 08             	incl   0x8(%ebp)
  80277c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80277f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802783:	74 17                	je     80279c <strncmp+0x2b>
  802785:	8b 45 08             	mov    0x8(%ebp),%eax
  802788:	8a 00                	mov    (%eax),%al
  80278a:	84 c0                	test   %al,%al
  80278c:	74 0e                	je     80279c <strncmp+0x2b>
  80278e:	8b 45 08             	mov    0x8(%ebp),%eax
  802791:	8a 10                	mov    (%eax),%dl
  802793:	8b 45 0c             	mov    0xc(%ebp),%eax
  802796:	8a 00                	mov    (%eax),%al
  802798:	38 c2                	cmp    %al,%dl
  80279a:	74 da                	je     802776 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80279c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8027a0:	75 07                	jne    8027a9 <strncmp+0x38>
		return 0;
  8027a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8027a7:	eb 14                	jmp    8027bd <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8027a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027ac:	8a 00                	mov    (%eax),%al
  8027ae:	0f b6 d0             	movzbl %al,%edx
  8027b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027b4:	8a 00                	mov    (%eax),%al
  8027b6:	0f b6 c0             	movzbl %al,%eax
  8027b9:	29 c2                	sub    %eax,%edx
  8027bb:	89 d0                	mov    %edx,%eax
}
  8027bd:	5d                   	pop    %ebp
  8027be:	c3                   	ret    

008027bf <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8027bf:	55                   	push   %ebp
  8027c0:	89 e5                	mov    %esp,%ebp
  8027c2:	83 ec 04             	sub    $0x4,%esp
  8027c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027c8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027cb:	eb 12                	jmp    8027df <strchr+0x20>
		if (*s == c)
  8027cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d0:	8a 00                	mov    (%eax),%al
  8027d2:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8027d5:	75 05                	jne    8027dc <strchr+0x1d>
			return (char *) s;
  8027d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8027da:	eb 11                	jmp    8027ed <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8027dc:	ff 45 08             	incl   0x8(%ebp)
  8027df:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e2:	8a 00                	mov    (%eax),%al
  8027e4:	84 c0                	test   %al,%al
  8027e6:	75 e5                	jne    8027cd <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8027e8:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8027ed:	c9                   	leave  
  8027ee:	c3                   	ret    

008027ef <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8027ef:	55                   	push   %ebp
  8027f0:	89 e5                	mov    %esp,%ebp
  8027f2:	83 ec 04             	sub    $0x4,%esp
  8027f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027f8:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8027fb:	eb 0d                	jmp    80280a <strfind+0x1b>
		if (*s == c)
  8027fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802800:	8a 00                	mov    (%eax),%al
  802802:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802805:	74 0e                	je     802815 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802807:	ff 45 08             	incl   0x8(%ebp)
  80280a:	8b 45 08             	mov    0x8(%ebp),%eax
  80280d:	8a 00                	mov    (%eax),%al
  80280f:	84 c0                	test   %al,%al
  802811:	75 ea                	jne    8027fd <strfind+0xe>
  802813:	eb 01                	jmp    802816 <strfind+0x27>
		if (*s == c)
			break;
  802815:	90                   	nop
	return (char *) s;
  802816:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802819:	c9                   	leave  
  80281a:	c3                   	ret    

0080281b <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80281b:	55                   	push   %ebp
  80281c:	89 e5                	mov    %esp,%ebp
  80281e:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802821:	8b 45 08             	mov    0x8(%ebp),%eax
  802824:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802827:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80282b:	76 63                	jbe    802890 <memset+0x75>
		uint64 data_block = c;
  80282d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802830:	99                   	cltd   
  802831:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802834:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802837:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80283a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80283d:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802841:	c1 e0 08             	shl    $0x8,%eax
  802844:	09 45 f0             	or     %eax,-0x10(%ebp)
  802847:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80284a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80284d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802850:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802854:	c1 e0 10             	shl    $0x10,%eax
  802857:	09 45 f0             	or     %eax,-0x10(%ebp)
  80285a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80285d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802860:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802863:	89 c2                	mov    %eax,%edx
  802865:	b8 00 00 00 00       	mov    $0x0,%eax
  80286a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80286d:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802870:	eb 18                	jmp    80288a <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802872:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802875:	8d 41 08             	lea    0x8(%ecx),%eax
  802878:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80287b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80287e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802881:	89 01                	mov    %eax,(%ecx)
  802883:	89 51 04             	mov    %edx,0x4(%ecx)
  802886:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80288a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80288e:	77 e2                	ja     802872 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802890:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802894:	74 23                	je     8028b9 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802896:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802899:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80289c:	eb 0e                	jmp    8028ac <memset+0x91>
			*p8++ = (uint8)c;
  80289e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8028a1:	8d 50 01             	lea    0x1(%eax),%edx
  8028a4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8028a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028aa:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8028ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8028af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8028b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8028b5:	85 c0                	test   %eax,%eax
  8028b7:	75 e5                	jne    80289e <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8028b9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028bc:	c9                   	leave  
  8028bd:	c3                   	ret    

008028be <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8028be:	55                   	push   %ebp
  8028bf:	89 e5                	mov    %esp,%ebp
  8028c1:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8028c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8028ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8028d0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028d4:	76 24                	jbe    8028fa <memcpy+0x3c>
		while(n >= 8){
  8028d6:	eb 1c                	jmp    8028f4 <memcpy+0x36>
			*d64 = *s64;
  8028d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028db:	8b 50 04             	mov    0x4(%eax),%edx
  8028de:	8b 00                	mov    (%eax),%eax
  8028e0:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8028e3:	89 01                	mov    %eax,(%ecx)
  8028e5:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8028e8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8028ec:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8028f0:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8028f4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8028f8:	77 de                	ja     8028d8 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8028fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8028fe:	74 31                	je     802931 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802900:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802903:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802906:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802909:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80290c:	eb 16                	jmp    802924 <memcpy+0x66>
			*d8++ = *s8++;
  80290e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802911:	8d 50 01             	lea    0x1(%eax),%edx
  802914:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802917:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80291a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80291d:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802920:	8a 12                	mov    (%edx),%dl
  802922:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802924:	8b 45 10             	mov    0x10(%ebp),%eax
  802927:	8d 50 ff             	lea    -0x1(%eax),%edx
  80292a:	89 55 10             	mov    %edx,0x10(%ebp)
  80292d:	85 c0                	test   %eax,%eax
  80292f:	75 dd                	jne    80290e <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802931:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802934:	c9                   	leave  
  802935:	c3                   	ret    

00802936 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802936:	55                   	push   %ebp
  802937:	89 e5                	mov    %esp,%ebp
  802939:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80293c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80293f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802942:	8b 45 08             	mov    0x8(%ebp),%eax
  802945:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802948:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80294b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80294e:	73 50                	jae    8029a0 <memmove+0x6a>
  802950:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802953:	8b 45 10             	mov    0x10(%ebp),%eax
  802956:	01 d0                	add    %edx,%eax
  802958:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80295b:	76 43                	jbe    8029a0 <memmove+0x6a>
		s += n;
  80295d:	8b 45 10             	mov    0x10(%ebp),%eax
  802960:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802963:	8b 45 10             	mov    0x10(%ebp),%eax
  802966:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802969:	eb 10                	jmp    80297b <memmove+0x45>
			*--d = *--s;
  80296b:	ff 4d f8             	decl   -0x8(%ebp)
  80296e:	ff 4d fc             	decl   -0x4(%ebp)
  802971:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802974:	8a 10                	mov    (%eax),%dl
  802976:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802979:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80297b:	8b 45 10             	mov    0x10(%ebp),%eax
  80297e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802981:	89 55 10             	mov    %edx,0x10(%ebp)
  802984:	85 c0                	test   %eax,%eax
  802986:	75 e3                	jne    80296b <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802988:	eb 23                	jmp    8029ad <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80298a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80298d:	8d 50 01             	lea    0x1(%eax),%edx
  802990:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802993:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802996:	8d 4a 01             	lea    0x1(%edx),%ecx
  802999:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80299c:	8a 12                	mov    (%edx),%dl
  80299e:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8029a0:	8b 45 10             	mov    0x10(%ebp),%eax
  8029a3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029a6:	89 55 10             	mov    %edx,0x10(%ebp)
  8029a9:	85 c0                	test   %eax,%eax
  8029ab:	75 dd                	jne    80298a <memmove+0x54>
			*d++ = *s++;

	return dst;
  8029ad:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8029b0:	c9                   	leave  
  8029b1:	c3                   	ret    

008029b2 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8029b2:	55                   	push   %ebp
  8029b3:	89 e5                	mov    %esp,%ebp
  8029b5:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8029b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8029be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c1:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8029c4:	eb 2a                	jmp    8029f0 <memcmp+0x3e>
		if (*s1 != *s2)
  8029c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029c9:	8a 10                	mov    (%eax),%dl
  8029cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029ce:	8a 00                	mov    (%eax),%al
  8029d0:	38 c2                	cmp    %al,%dl
  8029d2:	74 16                	je     8029ea <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8029d4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d7:	8a 00                	mov    (%eax),%al
  8029d9:	0f b6 d0             	movzbl %al,%edx
  8029dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029df:	8a 00                	mov    (%eax),%al
  8029e1:	0f b6 c0             	movzbl %al,%eax
  8029e4:	29 c2                	sub    %eax,%edx
  8029e6:	89 d0                	mov    %edx,%eax
  8029e8:	eb 18                	jmp    802a02 <memcmp+0x50>
		s1++, s2++;
  8029ea:	ff 45 fc             	incl   -0x4(%ebp)
  8029ed:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8029f0:	8b 45 10             	mov    0x10(%ebp),%eax
  8029f3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8029f6:	89 55 10             	mov    %edx,0x10(%ebp)
  8029f9:	85 c0                	test   %eax,%eax
  8029fb:	75 c9                	jne    8029c6 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8029fd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a02:	c9                   	leave  
  802a03:	c3                   	ret    

00802a04 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802a04:	55                   	push   %ebp
  802a05:	89 e5                	mov    %esp,%ebp
  802a07:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802a0a:	8b 55 08             	mov    0x8(%ebp),%edx
  802a0d:	8b 45 10             	mov    0x10(%ebp),%eax
  802a10:	01 d0                	add    %edx,%eax
  802a12:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802a15:	eb 15                	jmp    802a2c <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802a17:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1a:	8a 00                	mov    (%eax),%al
  802a1c:	0f b6 d0             	movzbl %al,%edx
  802a1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a22:	0f b6 c0             	movzbl %al,%eax
  802a25:	39 c2                	cmp    %eax,%edx
  802a27:	74 0d                	je     802a36 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802a29:	ff 45 08             	incl   0x8(%ebp)
  802a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802a32:	72 e3                	jb     802a17 <memfind+0x13>
  802a34:	eb 01                	jmp    802a37 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802a36:	90                   	nop
	return (void *) s;
  802a37:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802a3a:	c9                   	leave  
  802a3b:	c3                   	ret    

00802a3c <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802a3c:	55                   	push   %ebp
  802a3d:	89 e5                	mov    %esp,%ebp
  802a3f:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802a42:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802a49:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a50:	eb 03                	jmp    802a55 <strtol+0x19>
		s++;
  802a52:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802a55:	8b 45 08             	mov    0x8(%ebp),%eax
  802a58:	8a 00                	mov    (%eax),%al
  802a5a:	3c 20                	cmp    $0x20,%al
  802a5c:	74 f4                	je     802a52 <strtol+0x16>
  802a5e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a61:	8a 00                	mov    (%eax),%al
  802a63:	3c 09                	cmp    $0x9,%al
  802a65:	74 eb                	je     802a52 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802a67:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6a:	8a 00                	mov    (%eax),%al
  802a6c:	3c 2b                	cmp    $0x2b,%al
  802a6e:	75 05                	jne    802a75 <strtol+0x39>
		s++;
  802a70:	ff 45 08             	incl   0x8(%ebp)
  802a73:	eb 13                	jmp    802a88 <strtol+0x4c>
	else if (*s == '-')
  802a75:	8b 45 08             	mov    0x8(%ebp),%eax
  802a78:	8a 00                	mov    (%eax),%al
  802a7a:	3c 2d                	cmp    $0x2d,%al
  802a7c:	75 0a                	jne    802a88 <strtol+0x4c>
		s++, neg = 1;
  802a7e:	ff 45 08             	incl   0x8(%ebp)
  802a81:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802a88:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a8c:	74 06                	je     802a94 <strtol+0x58>
  802a8e:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802a92:	75 20                	jne    802ab4 <strtol+0x78>
  802a94:	8b 45 08             	mov    0x8(%ebp),%eax
  802a97:	8a 00                	mov    (%eax),%al
  802a99:	3c 30                	cmp    $0x30,%al
  802a9b:	75 17                	jne    802ab4 <strtol+0x78>
  802a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa0:	40                   	inc    %eax
  802aa1:	8a 00                	mov    (%eax),%al
  802aa3:	3c 78                	cmp    $0x78,%al
  802aa5:	75 0d                	jne    802ab4 <strtol+0x78>
		s += 2, base = 16;
  802aa7:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802aab:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802ab2:	eb 28                	jmp    802adc <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802ab4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ab8:	75 15                	jne    802acf <strtol+0x93>
  802aba:	8b 45 08             	mov    0x8(%ebp),%eax
  802abd:	8a 00                	mov    (%eax),%al
  802abf:	3c 30                	cmp    $0x30,%al
  802ac1:	75 0c                	jne    802acf <strtol+0x93>
		s++, base = 8;
  802ac3:	ff 45 08             	incl   0x8(%ebp)
  802ac6:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802acd:	eb 0d                	jmp    802adc <strtol+0xa0>
	else if (base == 0)
  802acf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ad3:	75 07                	jne    802adc <strtol+0xa0>
		base = 10;
  802ad5:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802adc:	8b 45 08             	mov    0x8(%ebp),%eax
  802adf:	8a 00                	mov    (%eax),%al
  802ae1:	3c 2f                	cmp    $0x2f,%al
  802ae3:	7e 19                	jle    802afe <strtol+0xc2>
  802ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae8:	8a 00                	mov    (%eax),%al
  802aea:	3c 39                	cmp    $0x39,%al
  802aec:	7f 10                	jg     802afe <strtol+0xc2>
			dig = *s - '0';
  802aee:	8b 45 08             	mov    0x8(%ebp),%eax
  802af1:	8a 00                	mov    (%eax),%al
  802af3:	0f be c0             	movsbl %al,%eax
  802af6:	83 e8 30             	sub    $0x30,%eax
  802af9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802afc:	eb 42                	jmp    802b40 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802afe:	8b 45 08             	mov    0x8(%ebp),%eax
  802b01:	8a 00                	mov    (%eax),%al
  802b03:	3c 60                	cmp    $0x60,%al
  802b05:	7e 19                	jle    802b20 <strtol+0xe4>
  802b07:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0a:	8a 00                	mov    (%eax),%al
  802b0c:	3c 7a                	cmp    $0x7a,%al
  802b0e:	7f 10                	jg     802b20 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802b10:	8b 45 08             	mov    0x8(%ebp),%eax
  802b13:	8a 00                	mov    (%eax),%al
  802b15:	0f be c0             	movsbl %al,%eax
  802b18:	83 e8 57             	sub    $0x57,%eax
  802b1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802b1e:	eb 20                	jmp    802b40 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802b20:	8b 45 08             	mov    0x8(%ebp),%eax
  802b23:	8a 00                	mov    (%eax),%al
  802b25:	3c 40                	cmp    $0x40,%al
  802b27:	7e 39                	jle    802b62 <strtol+0x126>
  802b29:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2c:	8a 00                	mov    (%eax),%al
  802b2e:	3c 5a                	cmp    $0x5a,%al
  802b30:	7f 30                	jg     802b62 <strtol+0x126>
			dig = *s - 'A' + 10;
  802b32:	8b 45 08             	mov    0x8(%ebp),%eax
  802b35:	8a 00                	mov    (%eax),%al
  802b37:	0f be c0             	movsbl %al,%eax
  802b3a:	83 e8 37             	sub    $0x37,%eax
  802b3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802b40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b43:	3b 45 10             	cmp    0x10(%ebp),%eax
  802b46:	7d 19                	jge    802b61 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802b48:	ff 45 08             	incl   0x8(%ebp)
  802b4b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b4e:	0f af 45 10          	imul   0x10(%ebp),%eax
  802b52:	89 c2                	mov    %eax,%edx
  802b54:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b57:	01 d0                	add    %edx,%eax
  802b59:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802b5c:	e9 7b ff ff ff       	jmp    802adc <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802b61:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802b62:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802b66:	74 08                	je     802b70 <strtol+0x134>
		*endptr = (char *) s;
  802b68:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b6b:	8b 55 08             	mov    0x8(%ebp),%edx
  802b6e:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802b70:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802b74:	74 07                	je     802b7d <strtol+0x141>
  802b76:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b79:	f7 d8                	neg    %eax
  802b7b:	eb 03                	jmp    802b80 <strtol+0x144>
  802b7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802b80:	c9                   	leave  
  802b81:	c3                   	ret    

00802b82 <ltostr>:

void
ltostr(long value, char *str)
{
  802b82:	55                   	push   %ebp
  802b83:	89 e5                	mov    %esp,%ebp
  802b85:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802b88:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802b8f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802b96:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b9a:	79 13                	jns    802baf <ltostr+0x2d>
	{
		neg = 1;
  802b9c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802ba3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ba6:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ba9:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802bac:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802baf:	8b 45 08             	mov    0x8(%ebp),%eax
  802bb2:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802bb7:	99                   	cltd   
  802bb8:	f7 f9                	idiv   %ecx
  802bba:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802bbd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bc0:	8d 50 01             	lea    0x1(%eax),%edx
  802bc3:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bc6:	89 c2                	mov    %eax,%edx
  802bc8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802bcb:	01 d0                	add    %edx,%eax
  802bcd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bd0:	83 c2 30             	add    $0x30,%edx
  802bd3:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802bd5:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802bd8:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802bdd:	f7 e9                	imul   %ecx
  802bdf:	c1 fa 02             	sar    $0x2,%edx
  802be2:	89 c8                	mov    %ecx,%eax
  802be4:	c1 f8 1f             	sar    $0x1f,%eax
  802be7:	29 c2                	sub    %eax,%edx
  802be9:	89 d0                	mov    %edx,%eax
  802beb:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802bee:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802bf2:	75 bb                	jne    802baf <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802bf4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802bfb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bfe:	48                   	dec    %eax
  802bff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802c02:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802c06:	74 3d                	je     802c45 <ltostr+0xc3>
		start = 1 ;
  802c08:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802c0f:	eb 34                	jmp    802c45 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802c11:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c14:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c17:	01 d0                	add    %edx,%eax
  802c19:	8a 00                	mov    (%eax),%al
  802c1b:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802c1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c21:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c24:	01 c2                	add    %eax,%edx
  802c26:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802c29:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c2c:	01 c8                	add    %ecx,%eax
  802c2e:	8a 00                	mov    (%eax),%al
  802c30:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802c32:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802c35:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c38:	01 c2                	add    %eax,%edx
  802c3a:	8a 45 eb             	mov    -0x15(%ebp),%al
  802c3d:	88 02                	mov    %al,(%edx)
		start++ ;
  802c3f:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802c42:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802c45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c48:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802c4b:	7c c4                	jl     802c11 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802c4d:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802c50:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c53:	01 d0                	add    %edx,%eax
  802c55:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802c58:	90                   	nop
  802c59:	c9                   	leave  
  802c5a:	c3                   	ret    

00802c5b <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802c5b:	55                   	push   %ebp
  802c5c:	89 e5                	mov    %esp,%ebp
  802c5e:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802c61:	ff 75 08             	pushl  0x8(%ebp)
  802c64:	e8 c4 f9 ff ff       	call   80262d <strlen>
  802c69:	83 c4 04             	add    $0x4,%esp
  802c6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802c6f:	ff 75 0c             	pushl  0xc(%ebp)
  802c72:	e8 b6 f9 ff ff       	call   80262d <strlen>
  802c77:	83 c4 04             	add    $0x4,%esp
  802c7a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802c7d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802c84:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c8b:	eb 17                	jmp    802ca4 <strcconcat+0x49>
		final[s] = str1[s] ;
  802c8d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c90:	8b 45 10             	mov    0x10(%ebp),%eax
  802c93:	01 c2                	add    %eax,%edx
  802c95:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c98:	8b 45 08             	mov    0x8(%ebp),%eax
  802c9b:	01 c8                	add    %ecx,%eax
  802c9d:	8a 00                	mov    (%eax),%al
  802c9f:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802ca1:	ff 45 fc             	incl   -0x4(%ebp)
  802ca4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ca7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802caa:	7c e1                	jl     802c8d <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802cac:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802cb3:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802cba:	eb 1f                	jmp    802cdb <strcconcat+0x80>
		final[s++] = str2[i] ;
  802cbc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cbf:	8d 50 01             	lea    0x1(%eax),%edx
  802cc2:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802cc5:	89 c2                	mov    %eax,%edx
  802cc7:	8b 45 10             	mov    0x10(%ebp),%eax
  802cca:	01 c2                	add    %eax,%edx
  802ccc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802ccf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cd2:	01 c8                	add    %ecx,%eax
  802cd4:	8a 00                	mov    (%eax),%al
  802cd6:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802cd8:	ff 45 f8             	incl   -0x8(%ebp)
  802cdb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cde:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ce1:	7c d9                	jl     802cbc <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802ce3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ce6:	8b 45 10             	mov    0x10(%ebp),%eax
  802ce9:	01 d0                	add    %edx,%eax
  802ceb:	c6 00 00             	movb   $0x0,(%eax)
}
  802cee:	90                   	nop
  802cef:	c9                   	leave  
  802cf0:	c3                   	ret    

00802cf1 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802cf1:	55                   	push   %ebp
  802cf2:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802cf4:	8b 45 14             	mov    0x14(%ebp),%eax
  802cf7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802cfd:	8b 45 14             	mov    0x14(%ebp),%eax
  802d00:	8b 00                	mov    (%eax),%eax
  802d02:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d09:	8b 45 10             	mov    0x10(%ebp),%eax
  802d0c:	01 d0                	add    %edx,%eax
  802d0e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d14:	eb 0c                	jmp    802d22 <strsplit+0x31>
			*string++ = 0;
  802d16:	8b 45 08             	mov    0x8(%ebp),%eax
  802d19:	8d 50 01             	lea    0x1(%eax),%edx
  802d1c:	89 55 08             	mov    %edx,0x8(%ebp)
  802d1f:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802d22:	8b 45 08             	mov    0x8(%ebp),%eax
  802d25:	8a 00                	mov    (%eax),%al
  802d27:	84 c0                	test   %al,%al
  802d29:	74 18                	je     802d43 <strsplit+0x52>
  802d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  802d2e:	8a 00                	mov    (%eax),%al
  802d30:	0f be c0             	movsbl %al,%eax
  802d33:	50                   	push   %eax
  802d34:	ff 75 0c             	pushl  0xc(%ebp)
  802d37:	e8 83 fa ff ff       	call   8027bf <strchr>
  802d3c:	83 c4 08             	add    $0x8,%esp
  802d3f:	85 c0                	test   %eax,%eax
  802d41:	75 d3                	jne    802d16 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802d43:	8b 45 08             	mov    0x8(%ebp),%eax
  802d46:	8a 00                	mov    (%eax),%al
  802d48:	84 c0                	test   %al,%al
  802d4a:	74 5a                	je     802da6 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802d4c:	8b 45 14             	mov    0x14(%ebp),%eax
  802d4f:	8b 00                	mov    (%eax),%eax
  802d51:	83 f8 0f             	cmp    $0xf,%eax
  802d54:	75 07                	jne    802d5d <strsplit+0x6c>
		{
			return 0;
  802d56:	b8 00 00 00 00       	mov    $0x0,%eax
  802d5b:	eb 66                	jmp    802dc3 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802d5d:	8b 45 14             	mov    0x14(%ebp),%eax
  802d60:	8b 00                	mov    (%eax),%eax
  802d62:	8d 48 01             	lea    0x1(%eax),%ecx
  802d65:	8b 55 14             	mov    0x14(%ebp),%edx
  802d68:	89 0a                	mov    %ecx,(%edx)
  802d6a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802d71:	8b 45 10             	mov    0x10(%ebp),%eax
  802d74:	01 c2                	add    %eax,%edx
  802d76:	8b 45 08             	mov    0x8(%ebp),%eax
  802d79:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d7b:	eb 03                	jmp    802d80 <strsplit+0x8f>
			string++;
  802d7d:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802d80:	8b 45 08             	mov    0x8(%ebp),%eax
  802d83:	8a 00                	mov    (%eax),%al
  802d85:	84 c0                	test   %al,%al
  802d87:	74 8b                	je     802d14 <strsplit+0x23>
  802d89:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8c:	8a 00                	mov    (%eax),%al
  802d8e:	0f be c0             	movsbl %al,%eax
  802d91:	50                   	push   %eax
  802d92:	ff 75 0c             	pushl  0xc(%ebp)
  802d95:	e8 25 fa ff ff       	call   8027bf <strchr>
  802d9a:	83 c4 08             	add    $0x8,%esp
  802d9d:	85 c0                	test   %eax,%eax
  802d9f:	74 dc                	je     802d7d <strsplit+0x8c>
			string++;
	}
  802da1:	e9 6e ff ff ff       	jmp    802d14 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802da6:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802da7:	8b 45 14             	mov    0x14(%ebp),%eax
  802daa:	8b 00                	mov    (%eax),%eax
  802dac:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802db3:	8b 45 10             	mov    0x10(%ebp),%eax
  802db6:	01 d0                	add    %edx,%eax
  802db8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802dbe:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802dc3:	c9                   	leave  
  802dc4:	c3                   	ret    

00802dc5 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802dc5:	55                   	push   %ebp
  802dc6:	89 e5                	mov    %esp,%ebp
  802dc8:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802dd1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802dd8:	eb 4a                	jmp    802e24 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802dda:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ddd:	8b 45 08             	mov    0x8(%ebp),%eax
  802de0:	01 c2                	add    %eax,%edx
  802de2:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802de5:	8b 45 0c             	mov    0xc(%ebp),%eax
  802de8:	01 c8                	add    %ecx,%eax
  802dea:	8a 00                	mov    (%eax),%al
  802dec:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802dee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802df1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802df4:	01 d0                	add    %edx,%eax
  802df6:	8a 00                	mov    (%eax),%al
  802df8:	3c 40                	cmp    $0x40,%al
  802dfa:	7e 25                	jle    802e21 <str2lower+0x5c>
  802dfc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802dff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e02:	01 d0                	add    %edx,%eax
  802e04:	8a 00                	mov    (%eax),%al
  802e06:	3c 5a                	cmp    $0x5a,%al
  802e08:	7f 17                	jg     802e21 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802e0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e10:	01 d0                	add    %edx,%eax
  802e12:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802e15:	8b 55 08             	mov    0x8(%ebp),%edx
  802e18:	01 ca                	add    %ecx,%edx
  802e1a:	8a 12                	mov    (%edx),%dl
  802e1c:	83 c2 20             	add    $0x20,%edx
  802e1f:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802e21:	ff 45 fc             	incl   -0x4(%ebp)
  802e24:	ff 75 0c             	pushl  0xc(%ebp)
  802e27:	e8 01 f8 ff ff       	call   80262d <strlen>
  802e2c:	83 c4 04             	add    $0x4,%esp
  802e2f:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802e32:	7f a6                	jg     802dda <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802e34:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e37:	c9                   	leave  
  802e38:	c3                   	ret    

00802e39 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802e39:	55                   	push   %ebp
  802e3a:	89 e5                	mov    %esp,%ebp
  802e3c:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802e3f:	a1 08 60 80 00       	mov    0x806008,%eax
  802e44:	85 c0                	test   %eax,%eax
  802e46:	74 2d                	je     802e75 <uheap_init+0x3c>
	{
		buddy_init();
  802e48:	e8 e8 0c 00 00       	call   803b35 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802e4d:	e8 92 0b 00 00       	call   8039e4 <sys_get_uheap_strategy>
  802e52:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802e57:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802e5e:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802e61:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802e68:	00 00 80 
		__firstTimeFlag = 0;
  802e6b:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  802e72:	00 00 00 
	}
}
  802e75:	90                   	nop
  802e76:	c9                   	leave  
  802e77:	c3                   	ret    

00802e78 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802e78:	55                   	push   %ebp
  802e79:	89 e5                	mov    %esp,%ebp
  802e7b:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  802e7e:	83 ec 0c             	sub    $0xc,%esp
  802e81:	68 00 10 00 00       	push   $0x1000
  802e86:	e8 52 01 00 00       	call   802fdd <malloc>
  802e8b:	83 c4 10             	add    $0x10,%esp
  802e8e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  802e91:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802e95:	75 0a                	jne    802ea1 <create_buddy_space+0x29>
			return NULL;
  802e97:	b8 00 00 00 00       	mov    $0x0,%eax
  802e9c:	e9 9f 00 00 00       	jmp    802f40 <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  802ea1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea4:	a1 20 63 94 00       	mov    0x946320,%eax
  802ea9:	29 c2                	sub    %eax,%edx
  802eab:	89 d0                	mov    %edx,%eax
  802ead:	c1 e8 0c             	shr    $0xc,%eax
  802eb0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  802eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb6:	01 c0                	add    %eax,%eax
  802eb8:	c7 04 85 40 63 94 00 	movl   $0x20000001,0x946340(,%eax,4)
  802ebf:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802ec3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec6:	05 00 08 00 00       	add    $0x800,%eax
  802ecb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  802ece:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed1:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  802ed4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  802edb:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802edf:	75 14                	jne    802ef5 <create_buddy_space+0x7d>
  802ee1:	83 ec 04             	sub    $0x4,%esp
  802ee4:	68 68 57 80 00       	push   $0x805768
  802ee9:	6a 2f                	push   $0x2f
  802eeb:	68 8b 57 80 00       	push   $0x80578b
  802ef0:	e8 91 ed ff ff       	call   801c86 <_panic>
  802ef5:	8b 15 10 63 94 00    	mov    0x946310,%edx
  802efb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802efe:	89 50 02             	mov    %edx,0x2(%eax)
  802f01:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f04:	8b 40 02             	mov    0x2(%eax),%eax
  802f07:	85 c0                	test   %eax,%eax
  802f09:	74 0d                	je     802f18 <create_buddy_space+0xa0>
  802f0b:	a1 10 63 94 00       	mov    0x946310,%eax
  802f10:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f13:	89 50 06             	mov    %edx,0x6(%eax)
  802f16:	eb 08                	jmp    802f20 <create_buddy_space+0xa8>
  802f18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1b:	a3 14 63 94 00       	mov    %eax,0x946314
  802f20:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f23:	a3 10 63 94 00       	mov    %eax,0x946310
  802f28:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f32:	a1 1c 63 94 00       	mov    0x94631c,%eax
  802f37:	40                   	inc    %eax
  802f38:	a3 1c 63 94 00       	mov    %eax,0x94631c
		return p;
  802f3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802f40:	c9                   	leave  
  802f41:	c3                   	ret    

00802f42 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802f42:	55                   	push   %ebp
  802f43:	89 e5                	mov    %esp,%ebp
  802f45:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  802f48:	8b 45 08             	mov    0x8(%ebp),%eax
  802f4b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  802f4e:	a1 20 63 94 00       	mov    0x946320,%eax
  802f53:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802f56:	72 16                	jb     802f6e <delete_buddy_space+0x2c>
  802f58:	a1 54 62 94 00       	mov    0x946254,%eax
  802f5d:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802f60:	73 0c                	jae    802f6e <delete_buddy_space+0x2c>
  802f62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f65:	25 ff 0f 00 00       	and    $0xfff,%eax
  802f6a:	85 c0                	test   %eax,%eax
  802f6c:	74 14                	je     802f82 <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  802f6e:	ff 75 f4             	pushl  -0xc(%ebp)
  802f71:	68 98 57 80 00       	push   $0x805798
  802f76:	6a 3e                	push   $0x3e
  802f78:	68 8b 57 80 00       	push   $0x80578b
  802f7d:	e8 04 ed ff ff       	call   801c86 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  802f82:	a1 20 63 94 00       	mov    0x946320,%eax
  802f87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f8a:	29 c2                	sub    %eax,%edx
  802f8c:	89 d0                	mov    %edx,%eax
  802f8e:	c1 e8 0c             	shr    $0xc,%eax
  802f91:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  802f94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f97:	01 c0                	add    %eax,%eax
  802f99:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802fa0:	c1 e8 1c             	shr    $0x1c,%eax
  802fa3:	83 f8 02             	cmp    $0x2,%eax
  802fa6:	74 14                	je     802fbc <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  802fa8:	ff 75 f4             	pushl  -0xc(%ebp)
  802fab:	68 c4 57 80 00       	push   $0x8057c4
  802fb0:	6a 41                	push   $0x41
  802fb2:	68 8b 57 80 00       	push   $0x80578b
  802fb7:	e8 ca ec ff ff       	call   801c86 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  802fbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fbf:	01 c0                	add    %eax,%eax
  802fc1:	c7 04 85 40 63 94 00 	movl   $0x10000001,0x946340(,%eax,4)
  802fc8:	01 00 00 10 
		free(va);
  802fcc:	83 ec 0c             	sub    $0xc,%esp
  802fcf:	ff 75 08             	pushl  0x8(%ebp)
  802fd2:	e8 8e 02 00 00       	call   803265 <free>
  802fd7:	83 c4 10             	add    $0x10,%esp
}
  802fda:	90                   	nop
  802fdb:	c9                   	leave  
  802fdc:	c3                   	ret    

00802fdd <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802fdd:	55                   	push   %ebp
  802fde:	89 e5                	mov    %esp,%ebp
  802fe0:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802fe3:	e8 51 fe ff ff       	call   802e39 <uheap_init>
	if (size == 0) return NULL ;
  802fe8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802fec:	75 0a                	jne    802ff8 <malloc+0x1b>
  802fee:	b8 00 00 00 00       	mov    $0x0,%eax
  802ff3:	e9 6b 02 00 00       	jmp    803263 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  802ff8:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802fff:	77 13                	ja     803014 <malloc+0x37>
			return alloc_block(size);
  803001:	83 ec 0c             	sub    $0xc,%esp
  803004:	ff 75 08             	pushl  0x8(%ebp)
  803007:	e8 e4 0b 00 00       	call   803bf0 <alloc_block>
  80300c:	83 c4 10             	add    $0x10,%esp
  80300f:	e9 4f 02 00 00       	jmp    803263 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  803014:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80301b:	76 0a                	jbe    803027 <malloc+0x4a>
			return NULL;
  80301d:	b8 00 00 00 00       	mov    $0x0,%eax
  803022:	e9 3c 02 00 00       	jmp    803263 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  803027:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  80302e:	8b 55 08             	mov    0x8(%ebp),%edx
  803031:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803034:	01 d0                	add    %edx,%eax
  803036:	48                   	dec    %eax
  803037:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80303a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80303d:	ba 00 00 00 00       	mov    $0x0,%edx
  803042:	f7 75 d4             	divl   -0x2c(%ebp)
  803045:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803048:	29 d0                	sub    %edx,%eax
  80304a:	c1 e8 0c             	shr    $0xc,%eax
  80304d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  803050:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  803057:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80305a:	01 c0                	add    %eax,%eax
  80305c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  80305f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803062:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803069:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80306c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  803073:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  80307a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  803081:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  803088:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  80308f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  803096:	eb 64                	jmp    8030fc <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  803098:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80309b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8030a0:	01 c0                	add    %eax,%eax
  8030a2:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8030a9:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8030ae:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8030b1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8030b4:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8030b7:	75 0e                	jne    8030c7 <malloc+0xea>
			{
				exLink = cur;
  8030b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030bc:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  8030bf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c2:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  8030c5:	eb 3b                	jmp    803102 <malloc+0x125>
			}
			if (len > wLen)
  8030c7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8030ca:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8030cd:	76 12                	jbe    8030e1 <malloc+0x104>
			{
				wLen = len;
  8030cf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8030d2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  8030d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  8030db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030de:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  8030e1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030e4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8030e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ea:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8030ef:	01 c0                	add    %eax,%eax
  8030f1:	40                   	inc    %eax
  8030f2:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8030f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  8030fc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803100:	75 96                	jne    803098 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  803102:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803106:	74 4f                	je     803157 <malloc+0x17a>
		{
			idx = exLink - 1;
  803108:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80310b:	48                   	dec    %eax
  80310c:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80310f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803113:	75 1c                	jne    803131 <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  803115:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803118:	01 c0                	add    %eax,%eax
  80311a:	40                   	inc    %eax
  80311b:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  803122:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803125:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  80312c:	e9 e2 00 00 00       	jmp    803213 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  803131:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803134:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803139:	01 c0                	add    %eax,%eax
  80313b:	8d 50 01             	lea    0x1(%eax),%edx
  80313e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803141:	01 c0                	add    %eax,%eax
  803143:	40                   	inc    %eax
  803144:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80314b:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
  803152:	e9 bc 00 00 00       	jmp    803213 <malloc+0x236>
		}
		else if (wLen > need)
  803157:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80315a:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80315d:	76 77                	jbe    8031d6 <malloc+0x1f9>
		{
			idx = wLink - 1;
  80315f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803162:	48                   	dec    %eax
  803163:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  803166:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803169:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80316c:	01 d0                	add    %edx,%eax
  80316e:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  803171:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803174:	01 c0                	add    %eax,%eax
  803176:	89 c2                	mov    %eax,%edx
  803178:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80317b:	2b 45 cc             	sub    -0x34(%ebp),%eax
  80317e:	0d 00 00 00 30       	or     $0x30000000,%eax
  803183:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  80318a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80318d:	01 c0                	add    %eax,%eax
  80318f:	8d 50 01             	lea    0x1(%eax),%edx
  803192:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803195:	01 c0                	add    %eax,%eax
  803197:	40                   	inc    %eax
  803198:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80319f:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			if (wPrv == 0)
  8031a6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8031aa:	75 12                	jne    8031be <malloc+0x1e1>
				__uhm[head] = r + 1;
  8031ac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031af:	8d 50 01             	lea    0x1(%eax),%edx
  8031b2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8031b5:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  8031bc:	eb 55                	jmp    803213 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  8031be:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8031c6:	01 c0                	add    %eax,%eax
  8031c8:	40                   	inc    %eax
  8031c9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8031cc:	42                   	inc    %edx
  8031cd:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  8031d4:	eb 3d                	jmp    803213 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8031d6:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8031dc:	a1 20 63 94 00       	mov    0x946320,%eax
  8031e1:	29 c2                	sub    %eax,%edx
  8031e3:	89 d0                	mov    %edx,%eax
  8031e5:	c1 e8 0c             	shr    $0xc,%eax
  8031e8:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  8031eb:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8031ee:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031f1:	01 d0                	add    %edx,%eax
  8031f3:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8031f6:	76 07                	jbe    8031ff <malloc+0x222>
				return NULL;
  8031f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8031fd:	eb 64                	jmp    803263 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  8031ff:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803202:	c1 e0 0c             	shl    $0xc,%eax
  803205:	89 c2                	mov    %eax,%edx
  803207:	a1 54 62 94 00       	mov    0x946254,%eax
  80320c:	01 d0                	add    %edx,%eax
  80320e:	a3 54 62 94 00       	mov    %eax,0x946254
		}

		__uhm[2 * idx] = need | (1u << 28);
  803213:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803216:	01 c0                	add    %eax,%eax
  803218:	8b 55 cc             	mov    -0x34(%ebp),%edx
  80321b:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  803221:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  803228:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80322b:	01 c0                	add    %eax,%eax
  80322d:	40                   	inc    %eax
  80322e:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803235:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  803239:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80323c:	c1 e0 0c             	shl    $0xc,%eax
  80323f:	89 c2                	mov    %eax,%edx
  803241:	a1 20 63 94 00       	mov    0x946320,%eax
  803246:	01 d0                	add    %edx,%eax
  803248:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  80324b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80324e:	c1 e0 0c             	shl    $0xc,%eax
  803251:	83 ec 08             	sub    $0x8,%esp
  803254:	50                   	push   %eax
  803255:	ff 75 b8             	pushl  -0x48(%ebp)
  803258:	e8 bc 08 00 00       	call   803b19 <sys_allocate_user_mem>
  80325d:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  803260:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803263:	c9                   	leave  
  803264:	c3                   	ret    

00803265 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803265:	55                   	push   %ebp
  803266:	89 e5                	mov    %esp,%ebp
  803268:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  80326b:	8b 45 08             	mov    0x8(%ebp),%eax
  80326e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  803271:	a1 20 63 94 00       	mov    0x946320,%eax
  803276:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  803279:	72 0a                	jb     803285 <free+0x20>
  80327b:	a1 54 62 94 00       	mov    0x946254,%eax
  803280:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  803283:	72 17                	jb     80329c <free+0x37>
			panic("free(): invalid virtual address %x", va);
  803285:	ff 75 d4             	pushl  -0x2c(%ebp)
  803288:	68 f8 57 80 00       	push   $0x8057f8
  80328d:	68 a8 00 00 00       	push   $0xa8
  803292:	68 8b 57 80 00       	push   $0x80578b
  803297:	e8 ea e9 ff ff       	call   801c86 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  80329c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80329f:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8032a2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032a5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8032aa:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8032ad:	a1 20 63 94 00       	mov    0x946320,%eax
  8032b2:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8032b5:	29 c2                	sub    %eax,%edx
  8032b7:	89 d0                	mov    %edx,%eax
  8032b9:	c1 e8 0c             	shr    $0xc,%eax
  8032bc:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  8032bf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032c2:	01 c0                	add    %eax,%eax
  8032c4:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032cb:	c1 e8 1c             	shr    $0x1c,%eax
  8032ce:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  8032d1:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  8032d5:	75 1b                	jne    8032f2 <free+0x8d>
  8032d7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032da:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8032dd:	74 13                	je     8032f2 <free+0x8d>
		{
			free_block(virtual_address);
  8032df:	83 ec 0c             	sub    $0xc,%esp
  8032e2:	ff 75 08             	pushl  0x8(%ebp)
  8032e5:	e8 d5 0b 00 00       	call   803ebf <free_block>
  8032ea:	83 c4 10             	add    $0x10,%esp
			return;
  8032ed:	e9 58 02 00 00       	jmp    80354a <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  8032f2:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  8032f6:	75 08                	jne    803300 <free+0x9b>
  8032f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032fb:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8032fe:	74 17                	je     803317 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  803300:	ff 75 d4             	pushl  -0x2c(%ebp)
  803303:	68 f8 57 80 00       	push   $0x8057f8
  803308:	68 b4 00 00 00       	push   $0xb4
  80330d:	68 8b 57 80 00       	push   $0x80578b
  803312:	e8 6f e9 ff ff       	call   801c86 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  803317:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80331a:	01 c0                	add    %eax,%eax
  80331c:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803323:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803328:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  80332b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80332e:	c1 e0 0c             	shl    $0xc,%eax
  803331:	83 ec 08             	sub    $0x8,%esp
  803334:	50                   	push   %eax
  803335:	ff 75 d4             	pushl  -0x2c(%ebp)
  803338:	e8 c0 07 00 00       	call   803afd <sys_free_user_mem>
  80333d:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  803340:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  803347:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80334a:	01 c0                	add    %eax,%eax
  80334c:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80334f:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803355:	a1 20 63 94 00       	mov    0x946320,%eax
  80335a:	29 c2                	sub    %eax,%edx
  80335c:	89 d0                	mov    %edx,%eax
  80335e:	c1 e8 0c             	shr    $0xc,%eax
  803361:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  803364:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80336b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  803372:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803375:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80337c:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  80337f:	eb 21                	jmp    8033a2 <free+0x13d>
		{
			pp = prv;
  803381:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803384:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  803387:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80338a:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80338d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803390:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803395:	01 c0                	add    %eax,%eax
  803397:	40                   	inc    %eax
  803398:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80339f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8033a2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8033a6:	74 09                	je     8033b1 <free+0x14c>
  8033a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033ab:	48                   	dec    %eax
  8033ac:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8033af:	72 d0                	jb     803381 <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8033b1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033b4:	01 c0                	add    %eax,%eax
  8033b6:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8033bd:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  8033c1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033c4:	01 c0                	add    %eax,%eax
  8033c6:	40                   	inc    %eax
  8033c7:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8033ce:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  8033d2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033d5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8033d8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8033de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
  8033e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8033e7:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  8033ea:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8033ee:	74 6b                	je     80345b <free+0x1f6>
  8033f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033f3:	8d 48 ff             	lea    -0x1(%eax),%ecx
  8033f6:	8b 55 c8             	mov    -0x38(%ebp),%edx
  8033f9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033fc:	01 d0                	add    %edx,%eax
  8033fe:	39 c1                	cmp    %eax,%ecx
  803400:	75 59                	jne    80345b <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  803402:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803405:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80340a:	01 c0                	add    %eax,%eax
  80340c:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803413:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803418:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  80341b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80341e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803423:	01 c0                	add    %eax,%eax
  803425:	40                   	inc    %eax
  803426:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80342d:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  803430:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803433:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803438:	01 c0                	add    %eax,%eax
  80343a:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803441:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  803445:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803448:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80344d:	01 c0                	add    %eax,%eax
  80344f:	40                   	inc    %eax
  803450:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803457:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  80345b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80345f:	74 44                	je     8034a5 <free+0x240>
  803461:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803464:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803469:	01 c0                	add    %eax,%eax
  80346b:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803472:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803477:	89 c2                	mov    %eax,%edx
  803479:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80347c:	01 d0                	add    %edx,%eax
  80347e:	48                   	dec    %eax
  80347f:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803482:	75 21                	jne    8034a5 <free+0x240>
		{
			start = prv - 1;
  803484:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803487:	48                   	dec    %eax
  803488:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  80348b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80348e:	01 c0                	add    %eax,%eax
  803490:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803497:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  80349c:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  80349f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8034a2:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8034a5:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8034a8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034ab:	01 d0                	add    %edx,%eax
  8034ad:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8034b0:	75 3e                	jne    8034f0 <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8034b2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034b5:	01 c0                	add    %eax,%eax
  8034b7:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8034be:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  8034c2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034c5:	01 c0                	add    %eax,%eax
  8034c7:	40                   	inc    %eax
  8034c8:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8034cf:	00 00 00 00 
			link = 0;
  8034d3:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  8034da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034dd:	c1 e0 0c             	shl    $0xc,%eax
  8034e0:	89 c2                	mov    %eax,%edx
  8034e2:	a1 20 63 94 00       	mov    0x946320,%eax
  8034e7:	01 d0                	add    %edx,%eax
  8034e9:	a3 54 62 94 00       	mov    %eax,0x946254
  8034ee:	eb 2e                	jmp    80351e <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  8034f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034f3:	01 c0                	add    %eax,%eax
  8034f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8034f8:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  8034fe:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  803505:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803508:	01 c0                	add    %eax,%eax
  80350a:	8d 50 01             	lea    0x1(%eax),%edx
  80350d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803510:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			link = start + 1;
  803517:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80351a:	40                   	inc    %eax
  80351b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  80351e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  803522:	75 0f                	jne    803533 <free+0x2ce>
			__uhm[head] = link;
  803524:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803527:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80352a:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803531:	eb 17                	jmp    80354a <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  803533:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803536:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80353b:	01 c0                	add    %eax,%eax
  80353d:	8d 50 01             	lea    0x1(%eax),%edx
  803540:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803543:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
}
  80354a:	c9                   	leave  
  80354b:	c3                   	ret    

0080354c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80354c:	55                   	push   %ebp
  80354d:	89 e5                	mov    %esp,%ebp
  80354f:	83 ec 18             	sub    $0x18,%esp
  803552:	8b 45 10             	mov    0x10(%ebp),%eax
  803555:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803558:	e8 dc f8 ff ff       	call   802e39 <uheap_init>
	if (size == 0) return NULL ;
  80355d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803561:	75 07                	jne    80356a <smalloc+0x1e>
  803563:	b8 00 00 00 00       	mov    $0x0,%eax
  803568:	eb 17                	jmp    803581 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  80356a:	83 ec 04             	sub    $0x4,%esp
  80356d:	68 1c 58 80 00       	push   $0x80581c
  803572:	68 fa 00 00 00       	push   $0xfa
  803577:	68 8b 57 80 00       	push   $0x80578b
  80357c:	e8 05 e7 ff ff       	call   801c86 <_panic>
}
  803581:	c9                   	leave  
  803582:	c3                   	ret    

00803583 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803583:	55                   	push   %ebp
  803584:	89 e5                	mov    %esp,%ebp
  803586:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803589:	e8 ab f8 ff ff       	call   802e39 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80358e:	83 ec 04             	sub    $0x4,%esp
  803591:	68 44 58 80 00       	push   $0x805844
  803596:	68 0a 01 00 00       	push   $0x10a
  80359b:	68 8b 57 80 00       	push   $0x80578b
  8035a0:	e8 e1 e6 ff ff       	call   801c86 <_panic>

008035a5 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8035a5:	55                   	push   %ebp
  8035a6:	89 e5                	mov    %esp,%ebp
  8035a8:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8035ab:	83 ec 04             	sub    $0x4,%esp
  8035ae:	68 68 58 80 00       	push   $0x805868
  8035b3:	68 19 01 00 00       	push   $0x119
  8035b8:	68 8b 57 80 00       	push   $0x80578b
  8035bd:	e8 c4 e6 ff ff       	call   801c86 <_panic>

008035c2 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8035c2:	55                   	push   %ebp
  8035c3:	89 e5                	mov    %esp,%ebp
  8035c5:	57                   	push   %edi
  8035c6:	56                   	push   %esi
  8035c7:	53                   	push   %ebx
  8035c8:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8035cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8035d1:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8035d4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8035d7:	8b 7d 18             	mov    0x18(%ebp),%edi
  8035da:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8035dd:	cd 30                	int    $0x30
  8035df:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8035e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8035e5:	83 c4 10             	add    $0x10,%esp
  8035e8:	5b                   	pop    %ebx
  8035e9:	5e                   	pop    %esi
  8035ea:	5f                   	pop    %edi
  8035eb:	5d                   	pop    %ebp
  8035ec:	c3                   	ret    

008035ed <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8035ed:	55                   	push   %ebp
  8035ee:	89 e5                	mov    %esp,%ebp
  8035f0:	83 ec 04             	sub    $0x4,%esp
  8035f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8035f6:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8035f9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8035fc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803600:	8b 45 08             	mov    0x8(%ebp),%eax
  803603:	6a 00                	push   $0x0
  803605:	51                   	push   %ecx
  803606:	52                   	push   %edx
  803607:	ff 75 0c             	pushl  0xc(%ebp)
  80360a:	50                   	push   %eax
  80360b:	6a 00                	push   $0x0
  80360d:	e8 b0 ff ff ff       	call   8035c2 <syscall>
  803612:	83 c4 18             	add    $0x18,%esp
}
  803615:	90                   	nop
  803616:	c9                   	leave  
  803617:	c3                   	ret    

00803618 <sys_cgetc>:

int
sys_cgetc(void)
{
  803618:	55                   	push   %ebp
  803619:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80361b:	6a 00                	push   $0x0
  80361d:	6a 00                	push   $0x0
  80361f:	6a 00                	push   $0x0
  803621:	6a 00                	push   $0x0
  803623:	6a 00                	push   $0x0
  803625:	6a 02                	push   $0x2
  803627:	e8 96 ff ff ff       	call   8035c2 <syscall>
  80362c:	83 c4 18             	add    $0x18,%esp
}
  80362f:	c9                   	leave  
  803630:	c3                   	ret    

00803631 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803631:	55                   	push   %ebp
  803632:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803634:	6a 00                	push   $0x0
  803636:	6a 00                	push   $0x0
  803638:	6a 00                	push   $0x0
  80363a:	6a 00                	push   $0x0
  80363c:	6a 00                	push   $0x0
  80363e:	6a 03                	push   $0x3
  803640:	e8 7d ff ff ff       	call   8035c2 <syscall>
  803645:	83 c4 18             	add    $0x18,%esp
}
  803648:	90                   	nop
  803649:	c9                   	leave  
  80364a:	c3                   	ret    

0080364b <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80364b:	55                   	push   %ebp
  80364c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80364e:	6a 00                	push   $0x0
  803650:	6a 00                	push   $0x0
  803652:	6a 00                	push   $0x0
  803654:	6a 00                	push   $0x0
  803656:	6a 00                	push   $0x0
  803658:	6a 04                	push   $0x4
  80365a:	e8 63 ff ff ff       	call   8035c2 <syscall>
  80365f:	83 c4 18             	add    $0x18,%esp
}
  803662:	90                   	nop
  803663:	c9                   	leave  
  803664:	c3                   	ret    

00803665 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  803665:	55                   	push   %ebp
  803666:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803668:	8b 55 0c             	mov    0xc(%ebp),%edx
  80366b:	8b 45 08             	mov    0x8(%ebp),%eax
  80366e:	6a 00                	push   $0x0
  803670:	6a 00                	push   $0x0
  803672:	6a 00                	push   $0x0
  803674:	52                   	push   %edx
  803675:	50                   	push   %eax
  803676:	6a 08                	push   $0x8
  803678:	e8 45 ff ff ff       	call   8035c2 <syscall>
  80367d:	83 c4 18             	add    $0x18,%esp
}
  803680:	c9                   	leave  
  803681:	c3                   	ret    

00803682 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  803682:	55                   	push   %ebp
  803683:	89 e5                	mov    %esp,%ebp
  803685:	56                   	push   %esi
  803686:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803687:	8b 75 18             	mov    0x18(%ebp),%esi
  80368a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80368d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803690:	8b 55 0c             	mov    0xc(%ebp),%edx
  803693:	8b 45 08             	mov    0x8(%ebp),%eax
  803696:	56                   	push   %esi
  803697:	53                   	push   %ebx
  803698:	51                   	push   %ecx
  803699:	52                   	push   %edx
  80369a:	50                   	push   %eax
  80369b:	6a 09                	push   $0x9
  80369d:	e8 20 ff ff ff       	call   8035c2 <syscall>
  8036a2:	83 c4 18             	add    $0x18,%esp
}
  8036a5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8036a8:	5b                   	pop    %ebx
  8036a9:	5e                   	pop    %esi
  8036aa:	5d                   	pop    %ebp
  8036ab:	c3                   	ret    

008036ac <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8036ac:	55                   	push   %ebp
  8036ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8036af:	6a 00                	push   $0x0
  8036b1:	6a 00                	push   $0x0
  8036b3:	6a 00                	push   $0x0
  8036b5:	6a 00                	push   $0x0
  8036b7:	ff 75 08             	pushl  0x8(%ebp)
  8036ba:	6a 0a                	push   $0xa
  8036bc:	e8 01 ff ff ff       	call   8035c2 <syscall>
  8036c1:	83 c4 18             	add    $0x18,%esp
}
  8036c4:	c9                   	leave  
  8036c5:	c3                   	ret    

008036c6 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8036c6:	55                   	push   %ebp
  8036c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8036c9:	6a 00                	push   $0x0
  8036cb:	6a 00                	push   $0x0
  8036cd:	6a 00                	push   $0x0
  8036cf:	ff 75 0c             	pushl  0xc(%ebp)
  8036d2:	ff 75 08             	pushl  0x8(%ebp)
  8036d5:	6a 0b                	push   $0xb
  8036d7:	e8 e6 fe ff ff       	call   8035c2 <syscall>
  8036dc:	83 c4 18             	add    $0x18,%esp
}
  8036df:	c9                   	leave  
  8036e0:	c3                   	ret    

008036e1 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8036e1:	55                   	push   %ebp
  8036e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8036e4:	6a 00                	push   $0x0
  8036e6:	6a 00                	push   $0x0
  8036e8:	6a 00                	push   $0x0
  8036ea:	6a 00                	push   $0x0
  8036ec:	6a 00                	push   $0x0
  8036ee:	6a 0c                	push   $0xc
  8036f0:	e8 cd fe ff ff       	call   8035c2 <syscall>
  8036f5:	83 c4 18             	add    $0x18,%esp
}
  8036f8:	c9                   	leave  
  8036f9:	c3                   	ret    

008036fa <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8036fa:	55                   	push   %ebp
  8036fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8036fd:	6a 00                	push   $0x0
  8036ff:	6a 00                	push   $0x0
  803701:	6a 00                	push   $0x0
  803703:	6a 00                	push   $0x0
  803705:	6a 00                	push   $0x0
  803707:	6a 0d                	push   $0xd
  803709:	e8 b4 fe ff ff       	call   8035c2 <syscall>
  80370e:	83 c4 18             	add    $0x18,%esp
}
  803711:	c9                   	leave  
  803712:	c3                   	ret    

00803713 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803713:	55                   	push   %ebp
  803714:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803716:	6a 00                	push   $0x0
  803718:	6a 00                	push   $0x0
  80371a:	6a 00                	push   $0x0
  80371c:	6a 00                	push   $0x0
  80371e:	6a 00                	push   $0x0
  803720:	6a 0e                	push   $0xe
  803722:	e8 9b fe ff ff       	call   8035c2 <syscall>
  803727:	83 c4 18             	add    $0x18,%esp
}
  80372a:	c9                   	leave  
  80372b:	c3                   	ret    

0080372c <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80372c:	55                   	push   %ebp
  80372d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80372f:	6a 00                	push   $0x0
  803731:	6a 00                	push   $0x0
  803733:	6a 00                	push   $0x0
  803735:	6a 00                	push   $0x0
  803737:	6a 00                	push   $0x0
  803739:	6a 0f                	push   $0xf
  80373b:	e8 82 fe ff ff       	call   8035c2 <syscall>
  803740:	83 c4 18             	add    $0x18,%esp
}
  803743:	c9                   	leave  
  803744:	c3                   	ret    

00803745 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803745:	55                   	push   %ebp
  803746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803748:	6a 00                	push   $0x0
  80374a:	6a 00                	push   $0x0
  80374c:	6a 00                	push   $0x0
  80374e:	6a 00                	push   $0x0
  803750:	ff 75 08             	pushl  0x8(%ebp)
  803753:	6a 10                	push   $0x10
  803755:	e8 68 fe ff ff       	call   8035c2 <syscall>
  80375a:	83 c4 18             	add    $0x18,%esp
}
  80375d:	c9                   	leave  
  80375e:	c3                   	ret    

0080375f <sys_scarce_memory>:

void sys_scarce_memory()
{
  80375f:	55                   	push   %ebp
  803760:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803762:	6a 00                	push   $0x0
  803764:	6a 00                	push   $0x0
  803766:	6a 00                	push   $0x0
  803768:	6a 00                	push   $0x0
  80376a:	6a 00                	push   $0x0
  80376c:	6a 11                	push   $0x11
  80376e:	e8 4f fe ff ff       	call   8035c2 <syscall>
  803773:	83 c4 18             	add    $0x18,%esp
}
  803776:	90                   	nop
  803777:	c9                   	leave  
  803778:	c3                   	ret    

00803779 <sys_cputc>:

void
sys_cputc(const char c)
{
  803779:	55                   	push   %ebp
  80377a:	89 e5                	mov    %esp,%ebp
  80377c:	83 ec 04             	sub    $0x4,%esp
  80377f:	8b 45 08             	mov    0x8(%ebp),%eax
  803782:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803785:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803789:	6a 00                	push   $0x0
  80378b:	6a 00                	push   $0x0
  80378d:	6a 00                	push   $0x0
  80378f:	6a 00                	push   $0x0
  803791:	50                   	push   %eax
  803792:	6a 01                	push   $0x1
  803794:	e8 29 fe ff ff       	call   8035c2 <syscall>
  803799:	83 c4 18             	add    $0x18,%esp
}
  80379c:	90                   	nop
  80379d:	c9                   	leave  
  80379e:	c3                   	ret    

0080379f <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80379f:	55                   	push   %ebp
  8037a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8037a2:	6a 00                	push   $0x0
  8037a4:	6a 00                	push   $0x0
  8037a6:	6a 00                	push   $0x0
  8037a8:	6a 00                	push   $0x0
  8037aa:	6a 00                	push   $0x0
  8037ac:	6a 14                	push   $0x14
  8037ae:	e8 0f fe ff ff       	call   8035c2 <syscall>
  8037b3:	83 c4 18             	add    $0x18,%esp
}
  8037b6:	90                   	nop
  8037b7:	c9                   	leave  
  8037b8:	c3                   	ret    

008037b9 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8037b9:	55                   	push   %ebp
  8037ba:	89 e5                	mov    %esp,%ebp
  8037bc:	83 ec 04             	sub    $0x4,%esp
  8037bf:	8b 45 10             	mov    0x10(%ebp),%eax
  8037c2:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8037c5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8037c8:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8037cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8037cf:	6a 00                	push   $0x0
  8037d1:	51                   	push   %ecx
  8037d2:	52                   	push   %edx
  8037d3:	ff 75 0c             	pushl  0xc(%ebp)
  8037d6:	50                   	push   %eax
  8037d7:	6a 15                	push   $0x15
  8037d9:	e8 e4 fd ff ff       	call   8035c2 <syscall>
  8037de:	83 c4 18             	add    $0x18,%esp
}
  8037e1:	c9                   	leave  
  8037e2:	c3                   	ret    

008037e3 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8037e3:	55                   	push   %ebp
  8037e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8037e6:	8b 55 10             	mov    0x10(%ebp),%edx
  8037e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	52                   	push   %edx
  8037f1:	50                   	push   %eax
  8037f2:	ff 75 08             	pushl  0x8(%ebp)
  8037f5:	6a 16                	push   $0x16
  8037f7:	e8 c6 fd ff ff       	call   8035c2 <syscall>
  8037fc:	83 c4 18             	add    $0x18,%esp
}
  8037ff:	c9                   	leave  
  803800:	c3                   	ret    

00803801 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803801:	55                   	push   %ebp
  803802:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803804:	8b 55 0c             	mov    0xc(%ebp),%edx
  803807:	8b 45 08             	mov    0x8(%ebp),%eax
  80380a:	6a 00                	push   $0x0
  80380c:	6a 00                	push   $0x0
  80380e:	6a 00                	push   $0x0
  803810:	52                   	push   %edx
  803811:	50                   	push   %eax
  803812:	6a 17                	push   $0x17
  803814:	e8 a9 fd ff ff       	call   8035c2 <syscall>
  803819:	83 c4 18             	add    $0x18,%esp
}
  80381c:	c9                   	leave  
  80381d:	c3                   	ret    

0080381e <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80381e:	55                   	push   %ebp
  80381f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803821:	8b 55 0c             	mov    0xc(%ebp),%edx
  803824:	8b 45 08             	mov    0x8(%ebp),%eax
  803827:	6a 00                	push   $0x0
  803829:	6a 00                	push   $0x0
  80382b:	6a 00                	push   $0x0
  80382d:	52                   	push   %edx
  80382e:	50                   	push   %eax
  80382f:	6a 18                	push   $0x18
  803831:	e8 8c fd ff ff       	call   8035c2 <syscall>
  803836:	83 c4 18             	add    $0x18,%esp
}
  803839:	c9                   	leave  
  80383a:	c3                   	ret    

0080383b <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80383b:	55                   	push   %ebp
  80383c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80383e:	8b 45 08             	mov    0x8(%ebp),%eax
  803841:	6a 00                	push   $0x0
  803843:	ff 75 14             	pushl  0x14(%ebp)
  803846:	ff 75 10             	pushl  0x10(%ebp)
  803849:	ff 75 0c             	pushl  0xc(%ebp)
  80384c:	50                   	push   %eax
  80384d:	6a 19                	push   $0x19
  80384f:	e8 6e fd ff ff       	call   8035c2 <syscall>
  803854:	83 c4 18             	add    $0x18,%esp
}
  803857:	c9                   	leave  
  803858:	c3                   	ret    

00803859 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803859:	55                   	push   %ebp
  80385a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80385c:	8b 45 08             	mov    0x8(%ebp),%eax
  80385f:	6a 00                	push   $0x0
  803861:	6a 00                	push   $0x0
  803863:	6a 00                	push   $0x0
  803865:	6a 00                	push   $0x0
  803867:	50                   	push   %eax
  803868:	6a 1a                	push   $0x1a
  80386a:	e8 53 fd ff ff       	call   8035c2 <syscall>
  80386f:	83 c4 18             	add    $0x18,%esp
}
  803872:	90                   	nop
  803873:	c9                   	leave  
  803874:	c3                   	ret    

00803875 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803875:	55                   	push   %ebp
  803876:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803878:	8b 45 08             	mov    0x8(%ebp),%eax
  80387b:	6a 00                	push   $0x0
  80387d:	6a 00                	push   $0x0
  80387f:	6a 00                	push   $0x0
  803881:	6a 00                	push   $0x0
  803883:	50                   	push   %eax
  803884:	6a 1b                	push   $0x1b
  803886:	e8 37 fd ff ff       	call   8035c2 <syscall>
  80388b:	83 c4 18             	add    $0x18,%esp
}
  80388e:	c9                   	leave  
  80388f:	c3                   	ret    

00803890 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803890:	55                   	push   %ebp
  803891:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803893:	6a 00                	push   $0x0
  803895:	6a 00                	push   $0x0
  803897:	6a 00                	push   $0x0
  803899:	6a 00                	push   $0x0
  80389b:	6a 00                	push   $0x0
  80389d:	6a 05                	push   $0x5
  80389f:	e8 1e fd ff ff       	call   8035c2 <syscall>
  8038a4:	83 c4 18             	add    $0x18,%esp
}
  8038a7:	c9                   	leave  
  8038a8:	c3                   	ret    

008038a9 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8038a9:	55                   	push   %ebp
  8038aa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8038ac:	6a 00                	push   $0x0
  8038ae:	6a 00                	push   $0x0
  8038b0:	6a 00                	push   $0x0
  8038b2:	6a 00                	push   $0x0
  8038b4:	6a 00                	push   $0x0
  8038b6:	6a 06                	push   $0x6
  8038b8:	e8 05 fd ff ff       	call   8035c2 <syscall>
  8038bd:	83 c4 18             	add    $0x18,%esp
}
  8038c0:	c9                   	leave  
  8038c1:	c3                   	ret    

008038c2 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8038c2:	55                   	push   %ebp
  8038c3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8038c5:	6a 00                	push   $0x0
  8038c7:	6a 00                	push   $0x0
  8038c9:	6a 00                	push   $0x0
  8038cb:	6a 00                	push   $0x0
  8038cd:	6a 00                	push   $0x0
  8038cf:	6a 07                	push   $0x7
  8038d1:	e8 ec fc ff ff       	call   8035c2 <syscall>
  8038d6:	83 c4 18             	add    $0x18,%esp
}
  8038d9:	c9                   	leave  
  8038da:	c3                   	ret    

008038db <sys_exit_env>:


void sys_exit_env(void)
{
  8038db:	55                   	push   %ebp
  8038dc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8038de:	6a 00                	push   $0x0
  8038e0:	6a 00                	push   $0x0
  8038e2:	6a 00                	push   $0x0
  8038e4:	6a 00                	push   $0x0
  8038e6:	6a 00                	push   $0x0
  8038e8:	6a 1c                	push   $0x1c
  8038ea:	e8 d3 fc ff ff       	call   8035c2 <syscall>
  8038ef:	83 c4 18             	add    $0x18,%esp
}
  8038f2:	90                   	nop
  8038f3:	c9                   	leave  
  8038f4:	c3                   	ret    

008038f5 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8038f5:	55                   	push   %ebp
  8038f6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8038f8:	6a 00                	push   $0x0
  8038fa:	6a 00                	push   $0x0
  8038fc:	ff 75 10             	pushl  0x10(%ebp)
  8038ff:	ff 75 0c             	pushl  0xc(%ebp)
  803902:	ff 75 08             	pushl  0x8(%ebp)
  803905:	6a 13                	push   $0x13
  803907:	e8 b6 fc ff ff       	call   8035c2 <syscall>
  80390c:	83 c4 18             	add    $0x18,%esp
	return ;
  80390f:	90                   	nop
}
  803910:	c9                   	leave  
  803911:	c3                   	ret    

00803912 <sys_rcr2>:
uint32 sys_rcr2()
{
  803912:	55                   	push   %ebp
  803913:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803915:	6a 00                	push   $0x0
  803917:	6a 00                	push   $0x0
  803919:	6a 00                	push   $0x0
  80391b:	6a 00                	push   $0x0
  80391d:	6a 00                	push   $0x0
  80391f:	6a 1e                	push   $0x1e
  803921:	e8 9c fc ff ff       	call   8035c2 <syscall>
  803926:	83 c4 18             	add    $0x18,%esp
}
  803929:	c9                   	leave  
  80392a:	c3                   	ret    

0080392b <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80392b:	55                   	push   %ebp
  80392c:	89 e5                	mov    %esp,%ebp
  80392e:	83 ec 04             	sub    $0x4,%esp
  803931:	8b 45 08             	mov    0x8(%ebp),%eax
  803934:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803937:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80393b:	6a 00                	push   $0x0
  80393d:	6a 00                	push   $0x0
  80393f:	6a 00                	push   $0x0
  803941:	6a 00                	push   $0x0
  803943:	50                   	push   %eax
  803944:	6a 1f                	push   $0x1f
  803946:	e8 77 fc ff ff       	call   8035c2 <syscall>
  80394b:	83 c4 18             	add    $0x18,%esp
	return ;
  80394e:	90                   	nop
}
  80394f:	c9                   	leave  
  803950:	c3                   	ret    

00803951 <rsttst>:
void rsttst()
{
  803951:	55                   	push   %ebp
  803952:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803954:	6a 00                	push   $0x0
  803956:	6a 00                	push   $0x0
  803958:	6a 00                	push   $0x0
  80395a:	6a 00                	push   $0x0
  80395c:	6a 00                	push   $0x0
  80395e:	6a 21                	push   $0x21
  803960:	e8 5d fc ff ff       	call   8035c2 <syscall>
  803965:	83 c4 18             	add    $0x18,%esp
	return ;
  803968:	90                   	nop
}
  803969:	c9                   	leave  
  80396a:	c3                   	ret    

0080396b <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80396b:	55                   	push   %ebp
  80396c:	89 e5                	mov    %esp,%ebp
  80396e:	83 ec 04             	sub    $0x4,%esp
  803971:	8b 45 14             	mov    0x14(%ebp),%eax
  803974:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803977:	8b 55 18             	mov    0x18(%ebp),%edx
  80397a:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80397e:	52                   	push   %edx
  80397f:	50                   	push   %eax
  803980:	ff 75 10             	pushl  0x10(%ebp)
  803983:	ff 75 0c             	pushl  0xc(%ebp)
  803986:	ff 75 08             	pushl  0x8(%ebp)
  803989:	6a 20                	push   $0x20
  80398b:	e8 32 fc ff ff       	call   8035c2 <syscall>
  803990:	83 c4 18             	add    $0x18,%esp
	return ;
  803993:	90                   	nop
}
  803994:	c9                   	leave  
  803995:	c3                   	ret    

00803996 <chktst>:
void chktst(uint32 n)
{
  803996:	55                   	push   %ebp
  803997:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803999:	6a 00                	push   $0x0
  80399b:	6a 00                	push   $0x0
  80399d:	6a 00                	push   $0x0
  80399f:	6a 00                	push   $0x0
  8039a1:	ff 75 08             	pushl  0x8(%ebp)
  8039a4:	6a 22                	push   $0x22
  8039a6:	e8 17 fc ff ff       	call   8035c2 <syscall>
  8039ab:	83 c4 18             	add    $0x18,%esp
	return ;
  8039ae:	90                   	nop
}
  8039af:	c9                   	leave  
  8039b0:	c3                   	ret    

008039b1 <inctst>:

void inctst()
{
  8039b1:	55                   	push   %ebp
  8039b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8039b4:	6a 00                	push   $0x0
  8039b6:	6a 00                	push   $0x0
  8039b8:	6a 00                	push   $0x0
  8039ba:	6a 00                	push   $0x0
  8039bc:	6a 00                	push   $0x0
  8039be:	6a 23                	push   $0x23
  8039c0:	e8 fd fb ff ff       	call   8035c2 <syscall>
  8039c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8039c8:	90                   	nop
}
  8039c9:	c9                   	leave  
  8039ca:	c3                   	ret    

008039cb <gettst>:
uint32 gettst()
{
  8039cb:	55                   	push   %ebp
  8039cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8039ce:	6a 00                	push   $0x0
  8039d0:	6a 00                	push   $0x0
  8039d2:	6a 00                	push   $0x0
  8039d4:	6a 00                	push   $0x0
  8039d6:	6a 00                	push   $0x0
  8039d8:	6a 24                	push   $0x24
  8039da:	e8 e3 fb ff ff       	call   8035c2 <syscall>
  8039df:	83 c4 18             	add    $0x18,%esp
}
  8039e2:	c9                   	leave  
  8039e3:	c3                   	ret    

008039e4 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8039e4:	55                   	push   %ebp
  8039e5:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8039e7:	6a 00                	push   $0x0
  8039e9:	6a 00                	push   $0x0
  8039eb:	6a 00                	push   $0x0
  8039ed:	6a 00                	push   $0x0
  8039ef:	6a 00                	push   $0x0
  8039f1:	6a 25                	push   $0x25
  8039f3:	e8 ca fb ff ff       	call   8035c2 <syscall>
  8039f8:	83 c4 18             	add    $0x18,%esp
  8039fb:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803a00:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803a05:	c9                   	leave  
  803a06:	c3                   	ret    

00803a07 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803a07:	55                   	push   %ebp
  803a08:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  803a0d:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803a12:	6a 00                	push   $0x0
  803a14:	6a 00                	push   $0x0
  803a16:	6a 00                	push   $0x0
  803a18:	6a 00                	push   $0x0
  803a1a:	ff 75 08             	pushl  0x8(%ebp)
  803a1d:	6a 26                	push   $0x26
  803a1f:	e8 9e fb ff ff       	call   8035c2 <syscall>
  803a24:	83 c4 18             	add    $0x18,%esp
	return ;
  803a27:	90                   	nop
}
  803a28:	c9                   	leave  
  803a29:	c3                   	ret    

00803a2a <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803a2a:	55                   	push   %ebp
  803a2b:	89 e5                	mov    %esp,%ebp
  803a2d:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803a2e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803a31:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803a34:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a37:	8b 45 08             	mov    0x8(%ebp),%eax
  803a3a:	6a 00                	push   $0x0
  803a3c:	53                   	push   %ebx
  803a3d:	51                   	push   %ecx
  803a3e:	52                   	push   %edx
  803a3f:	50                   	push   %eax
  803a40:	6a 27                	push   $0x27
  803a42:	e8 7b fb ff ff       	call   8035c2 <syscall>
  803a47:	83 c4 18             	add    $0x18,%esp
}
  803a4a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803a4d:	c9                   	leave  
  803a4e:	c3                   	ret    

00803a4f <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803a4f:	55                   	push   %ebp
  803a50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803a52:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a55:	8b 45 08             	mov    0x8(%ebp),%eax
  803a58:	6a 00                	push   $0x0
  803a5a:	6a 00                	push   $0x0
  803a5c:	6a 00                	push   $0x0
  803a5e:	52                   	push   %edx
  803a5f:	50                   	push   %eax
  803a60:	6a 28                	push   $0x28
  803a62:	e8 5b fb ff ff       	call   8035c2 <syscall>
  803a67:	83 c4 18             	add    $0x18,%esp
}
  803a6a:	c9                   	leave  
  803a6b:	c3                   	ret    

00803a6c <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803a6c:	55                   	push   %ebp
  803a6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803a6f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803a72:	8b 55 0c             	mov    0xc(%ebp),%edx
  803a75:	8b 45 08             	mov    0x8(%ebp),%eax
  803a78:	6a 00                	push   $0x0
  803a7a:	51                   	push   %ecx
  803a7b:	ff 75 10             	pushl  0x10(%ebp)
  803a7e:	52                   	push   %edx
  803a7f:	50                   	push   %eax
  803a80:	6a 29                	push   $0x29
  803a82:	e8 3b fb ff ff       	call   8035c2 <syscall>
  803a87:	83 c4 18             	add    $0x18,%esp
}
  803a8a:	c9                   	leave  
  803a8b:	c3                   	ret    

00803a8c <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803a8c:	55                   	push   %ebp
  803a8d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803a8f:	6a 00                	push   $0x0
  803a91:	6a 00                	push   $0x0
  803a93:	ff 75 10             	pushl  0x10(%ebp)
  803a96:	ff 75 0c             	pushl  0xc(%ebp)
  803a99:	ff 75 08             	pushl  0x8(%ebp)
  803a9c:	6a 12                	push   $0x12
  803a9e:	e8 1f fb ff ff       	call   8035c2 <syscall>
  803aa3:	83 c4 18             	add    $0x18,%esp
	return ;
  803aa6:	90                   	nop
}
  803aa7:	c9                   	leave  
  803aa8:	c3                   	ret    

00803aa9 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803aa9:	55                   	push   %ebp
  803aaa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803aac:	8b 55 0c             	mov    0xc(%ebp),%edx
  803aaf:	8b 45 08             	mov    0x8(%ebp),%eax
  803ab2:	6a 00                	push   $0x0
  803ab4:	6a 00                	push   $0x0
  803ab6:	6a 00                	push   $0x0
  803ab8:	52                   	push   %edx
  803ab9:	50                   	push   %eax
  803aba:	6a 2a                	push   $0x2a
  803abc:	e8 01 fb ff ff       	call   8035c2 <syscall>
  803ac1:	83 c4 18             	add    $0x18,%esp
	return;
  803ac4:	90                   	nop
}
  803ac5:	c9                   	leave  
  803ac6:	c3                   	ret    

00803ac7 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803ac7:	55                   	push   %ebp
  803ac8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803aca:	6a 00                	push   $0x0
  803acc:	6a 00                	push   $0x0
  803ace:	6a 00                	push   $0x0
  803ad0:	6a 00                	push   $0x0
  803ad2:	6a 00                	push   $0x0
  803ad4:	6a 2b                	push   $0x2b
  803ad6:	e8 e7 fa ff ff       	call   8035c2 <syscall>
  803adb:	83 c4 18             	add    $0x18,%esp
}
  803ade:	c9                   	leave  
  803adf:	c3                   	ret    

00803ae0 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803ae0:	55                   	push   %ebp
  803ae1:	89 e5                	mov    %esp,%ebp
  803ae3:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803ae6:	83 ec 04             	sub    $0x4,%esp
  803ae9:	68 8c 58 80 00       	push   $0x80588c
  803aee:	68 0a 01 00 00       	push   $0x10a
  803af3:	68 9c 58 80 00       	push   $0x80589c
  803af8:	e8 89 e1 ff ff       	call   801c86 <_panic>

00803afd <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803afd:	55                   	push   %ebp
  803afe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803b00:	6a 00                	push   $0x0
  803b02:	6a 00                	push   $0x0
  803b04:	6a 00                	push   $0x0
  803b06:	ff 75 0c             	pushl  0xc(%ebp)
  803b09:	ff 75 08             	pushl  0x8(%ebp)
  803b0c:	6a 33                	push   $0x33
  803b0e:	e8 af fa ff ff       	call   8035c2 <syscall>
  803b13:	83 c4 18             	add    $0x18,%esp
	return;
  803b16:	90                   	nop
}
  803b17:	c9                   	leave  
  803b18:	c3                   	ret    

00803b19 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803b19:	55                   	push   %ebp
  803b1a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803b1c:	6a 00                	push   $0x0
  803b1e:	6a 00                	push   $0x0
  803b20:	6a 00                	push   $0x0
  803b22:	ff 75 0c             	pushl  0xc(%ebp)
  803b25:	ff 75 08             	pushl  0x8(%ebp)
  803b28:	6a 34                	push   $0x34
  803b2a:	e8 93 fa ff ff       	call   8035c2 <syscall>
  803b2f:	83 c4 18             	add    $0x18,%esp
	return ;
  803b32:	90                   	nop
}
  803b33:	c9                   	leave  
  803b34:	c3                   	ret    

00803b35 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803b35:	55                   	push   %ebp
  803b36:	89 e5                	mov    %esp,%ebp
  803b38:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803b3b:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803b42:	eb 36                	jmp    803b7a <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803b44:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b47:	c1 e0 04             	shl    $0x4,%eax
  803b4a:	05 60 62 94 00       	add    $0x946260,%eax
  803b4f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b55:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b58:	c1 e0 04             	shl    $0x4,%eax
  803b5b:	05 64 62 94 00       	add    $0x946264,%eax
  803b60:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803b66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803b69:	c1 e0 04             	shl    $0x4,%eax
  803b6c:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b71:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803b77:	ff 45 fc             	incl   -0x4(%ebp)
  803b7a:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803b7e:	7e c4                	jle    803b44 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803b80:	90                   	nop
  803b81:	c9                   	leave  
  803b82:	c3                   	ret    

00803b83 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803b83:	55                   	push   %ebp
  803b84:	89 e5                	mov    %esp,%ebp
  803b86:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803b89:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803b90:	eb 24                	jmp    803bb6 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803b92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b95:	c1 e0 04             	shl    $0x4,%eax
  803b98:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b9d:	8b 00                	mov    (%eax),%eax
  803b9f:	83 ec 04             	sub    $0x4,%esp
  803ba2:	50                   	push   %eax
  803ba3:	ff 75 f4             	pushl  -0xc(%ebp)
  803ba6:	68 ac 58 80 00       	push   $0x8058ac
  803bab:	e8 a4 e3 ff ff       	call   801f54 <cprintf>
  803bb0:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803bb3:	ff 45 f4             	incl   -0xc(%ebp)
  803bb6:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803bba:	7e d6                	jle    803b92 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803bbc:	90                   	nop
  803bbd:	c9                   	leave  
  803bbe:	c3                   	ret    

00803bbf <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803bbf:	55                   	push   %ebp
  803bc0:	89 e5                	mov    %esp,%ebp
  803bc2:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803bc5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803bc9:	75 07                	jne    803bd2 <get_block_size+0x13>
			return 0;
  803bcb:	b8 00 00 00 00       	mov    $0x0,%eax
  803bd0:	eb 1c                	jmp    803bee <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  803bd5:	83 e8 0a             	sub    $0xa,%eax
  803bd8:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  803bdb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803bde:	8a 00                	mov    (%eax),%al
  803be0:	0f b6 c0             	movzbl %al,%eax
  803be3:	ba 01 00 00 00       	mov    $0x1,%edx
  803be8:	88 c1                	mov    %al,%cl
  803bea:	d3 e2                	shl    %cl,%edx
  803bec:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  803bee:	c9                   	leave  
  803bef:	c3                   	ret    

00803bf0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803bf0:	55                   	push   %ebp
  803bf1:	89 e5                	mov    %esp,%ebp
  803bf3:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  803bf6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803bfa:	75 0a                	jne    803c06 <alloc_block+0x16>
			return NULL;
  803bfc:	b8 00 00 00 00       	mov    $0x0,%eax
  803c01:	e9 b7 02 00 00       	jmp    803ebd <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  803c06:	8b 45 08             	mov    0x8(%ebp),%eax
  803c09:	83 c0 0a             	add    $0xa,%eax
  803c0c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803c0f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803c16:	eb 03                	jmp    803c1b <alloc_block+0x2b>
		{
			target_level++;
  803c18:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803c1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c1e:	ba 01 00 00 00       	mov    $0x1,%edx
  803c23:	88 c1                	mov    %al,%cl
  803c25:	d3 e2                	shl    %cl,%edx
  803c27:	89 d0                	mov    %edx,%eax
  803c29:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803c2c:	72 ea                	jb     803c18 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803c2e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803c32:	7e 0a                	jle    803c3e <alloc_block+0x4e>
			return NULL;
  803c34:	b8 00 00 00 00       	mov    $0x0,%eax
  803c39:	e9 7f 02 00 00       	jmp    803ebd <alloc_block+0x2cd>

		int current_level = target_level;
  803c3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c41:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803c44:	eb 03                	jmp    803c49 <alloc_block+0x59>
		{
			current_level++;
  803c46:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803c49:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803c4d:	7f 11                	jg     803c60 <alloc_block+0x70>
  803c4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c52:	c1 e0 04             	shl    $0x4,%eax
  803c55:	05 60 62 94 00       	add    $0x946260,%eax
  803c5a:	8b 00                	mov    (%eax),%eax
  803c5c:	85 c0                	test   %eax,%eax
  803c5e:	74 e6                	je     803c46 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803c60:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803c64:	0f 8e 94 00 00 00    	jle    803cfe <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803c6a:	e8 09 f2 ff ff       	call   802e78 <create_buddy_space>
  803c6f:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803c72:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803c76:	75 0a                	jne    803c82 <alloc_block+0x92>
				return NULL;
  803c78:	b8 00 00 00 00       	mov    $0x0,%eax
  803c7d:	e9 3b 02 00 00       	jmp    803ebd <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803c82:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803c85:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  803c88:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c8b:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803c8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c91:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  803c95:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803c99:	75 14                	jne    803caf <alloc_block+0xbf>
  803c9b:	83 ec 04             	sub    $0x4,%esp
  803c9e:	68 bc 58 80 00       	push   $0x8058bc
  803ca3:	6a 5b                	push   $0x5b
  803ca5:	68 df 58 80 00       	push   $0x8058df
  803caa:	e8 d7 df ff ff       	call   801c86 <_panic>
  803caf:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803cb5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803cb8:	89 50 02             	mov    %edx,0x2(%eax)
  803cbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803cbe:	8b 40 02             	mov    0x2(%eax),%eax
  803cc1:	85 c0                	test   %eax,%eax
  803cc3:	74 0d                	je     803cd2 <alloc_block+0xe2>
  803cc5:	a1 10 63 94 00       	mov    0x946310,%eax
  803cca:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803ccd:	89 50 06             	mov    %edx,0x6(%eax)
  803cd0:	eb 08                	jmp    803cda <alloc_block+0xea>
  803cd2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803cd5:	a3 14 63 94 00       	mov    %eax,0x946314
  803cda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803cdd:	a3 10 63 94 00       	mov    %eax,0x946310
  803ce2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803ce5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803cec:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803cf1:	40                   	inc    %eax
  803cf2:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  803cf7:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  803cfe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d01:	c1 e0 04             	shl    $0x4,%eax
  803d04:	05 60 62 94 00       	add    $0x946260,%eax
  803d09:	8b 00                	mov    (%eax),%eax
  803d0b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  803d0e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803d12:	75 14                	jne    803d28 <alloc_block+0x138>
  803d14:	83 ec 04             	sub    $0x4,%esp
  803d17:	68 f7 58 80 00       	push   $0x8058f7
  803d1c:	6a 60                	push   $0x60
  803d1e:	68 df 58 80 00       	push   $0x8058df
  803d23:	e8 5e df ff ff       	call   801c86 <_panic>
  803d28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d2b:	8b 40 02             	mov    0x2(%eax),%eax
  803d2e:	85 c0                	test   %eax,%eax
  803d30:	74 11                	je     803d43 <alloc_block+0x153>
  803d32:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d35:	8b 40 02             	mov    0x2(%eax),%eax
  803d38:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803d3b:	8b 52 06             	mov    0x6(%edx),%edx
  803d3e:	89 50 06             	mov    %edx,0x6(%eax)
  803d41:	eb 14                	jmp    803d57 <alloc_block+0x167>
  803d43:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d46:	8b 40 06             	mov    0x6(%eax),%eax
  803d49:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803d4c:	c1 e2 04             	shl    $0x4,%edx
  803d4f:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803d55:	89 02                	mov    %eax,(%edx)
  803d57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d5a:	8b 40 06             	mov    0x6(%eax),%eax
  803d5d:	85 c0                	test   %eax,%eax
  803d5f:	74 11                	je     803d72 <alloc_block+0x182>
  803d61:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d64:	8b 40 06             	mov    0x6(%eax),%eax
  803d67:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803d6a:	8b 52 02             	mov    0x2(%edx),%edx
  803d6d:	89 50 02             	mov    %edx,0x2(%eax)
  803d70:	eb 14                	jmp    803d86 <alloc_block+0x196>
  803d72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d75:	8b 40 02             	mov    0x2(%eax),%eax
  803d78:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803d7b:	c1 e2 04             	shl    $0x4,%edx
  803d7e:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803d84:	89 02                	mov    %eax,(%edx)
  803d86:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d89:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803d90:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d93:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d9d:	c1 e0 04             	shl    $0x4,%eax
  803da0:	05 6c 62 94 00       	add    $0x94626c,%eax
  803da5:	8b 00                	mov    (%eax),%eax
  803da7:	8d 50 ff             	lea    -0x1(%eax),%edx
  803daa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dad:	c1 e0 04             	shl    $0x4,%eax
  803db0:	05 6c 62 94 00       	add    $0x94626c,%eax
  803db5:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  803db7:	e9 de 00 00 00       	jmp    803e9a <alloc_block+0x2aa>
		{
			current_level--;
  803dbc:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  803dbf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803dc2:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  803dc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803dc8:	ba 01 00 00 00       	mov    $0x1,%edx
  803dcd:	88 c1                	mov    %al,%cl
  803dcf:	d3 e2                	shl    %cl,%edx
  803dd1:	89 d0                	mov    %edx,%eax
  803dd3:	89 c2                	mov    %eax,%edx
  803dd5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803dd8:	01 d0                	add    %edx,%eax
  803dda:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803ddd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803de0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  803de3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803de6:	88 c2                	mov    %al,%dl
  803de8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803deb:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803ded:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803df0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  803df4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803df7:	88 c2                	mov    %al,%dl
  803df9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dfc:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803dfe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e01:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  803e05:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803e09:	75 14                	jne    803e1f <alloc_block+0x22f>
  803e0b:	83 ec 04             	sub    $0x4,%esp
  803e0e:	68 bc 58 80 00       	push   $0x8058bc
  803e13:	6a 70                	push   $0x70
  803e15:	68 df 58 80 00       	push   $0x8058df
  803e1a:	e8 67 de ff ff       	call   801c86 <_panic>
  803e1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e22:	c1 e0 04             	shl    $0x4,%eax
  803e25:	05 60 62 94 00       	add    $0x946260,%eax
  803e2a:	8b 10                	mov    (%eax),%edx
  803e2c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e2f:	89 50 02             	mov    %edx,0x2(%eax)
  803e32:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e35:	8b 40 02             	mov    0x2(%eax),%eax
  803e38:	85 c0                	test   %eax,%eax
  803e3a:	74 15                	je     803e51 <alloc_block+0x261>
  803e3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e3f:	c1 e0 04             	shl    $0x4,%eax
  803e42:	05 60 62 94 00       	add    $0x946260,%eax
  803e47:	8b 00                	mov    (%eax),%eax
  803e49:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e4c:	89 50 06             	mov    %edx,0x6(%eax)
  803e4f:	eb 11                	jmp    803e62 <alloc_block+0x272>
  803e51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e54:	c1 e0 04             	shl    $0x4,%eax
  803e57:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803e5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e60:	89 02                	mov    %eax,(%edx)
  803e62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e65:	c1 e0 04             	shl    $0x4,%eax
  803e68:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803e6e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e71:	89 02                	mov    %eax,(%edx)
  803e73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e76:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e80:	c1 e0 04             	shl    $0x4,%eax
  803e83:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e88:	8b 00                	mov    (%eax),%eax
  803e8a:	8d 50 01             	lea    0x1(%eax),%edx
  803e8d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e90:	c1 e0 04             	shl    $0x4,%eax
  803e93:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e98:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  803e9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e9d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803ea0:	0f 8f 16 ff ff ff    	jg     803dbc <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  803ea6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ea9:	88 c2                	mov    %al,%dl
  803eab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803eae:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  803eb0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803eb3:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  803eb7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803eba:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  803ebd:	c9                   	leave  
  803ebe:	c3                   	ret    

00803ebf <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803ebf:	55                   	push   %ebp
  803ec0:	89 e5                	mov    %esp,%ebp
  803ec2:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803ec5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803ec9:	0f 84 6e 03 00 00    	je     80423d <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803ecf:	8b 45 08             	mov    0x8(%ebp),%eax
  803ed2:	83 e8 0a             	sub    $0xa,%eax
  803ed5:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  803ed8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803edb:	8a 40 01             	mov    0x1(%eax),%al
  803ede:	84 c0                	test   %al,%al
  803ee0:	0f 85 5a 03 00 00    	jne    804240 <free_block+0x381>
			return;

		int current_level = block->level;
  803ee6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ee9:	8a 00                	mov    (%eax),%al
  803eeb:	0f b6 c0             	movzbl %al,%eax
  803eee:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  803ef1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ef4:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  803ef8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803efb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  803efe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f01:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803f04:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803f07:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803f0c:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  803f0f:	e9 34 01 00 00       	jmp    804048 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  803f14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803f17:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803f1a:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803f1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f20:	ba 01 00 00 00       	mov    $0x1,%edx
  803f25:	88 c1                	mov    %al,%cl
  803f27:	d3 e2                	shl    %cl,%edx
  803f29:	89 d0                	mov    %edx,%eax
  803f2b:	33 45 e0             	xor    -0x20(%ebp),%eax
  803f2e:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803f31:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803f34:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803f37:	01 d0                	add    %edx,%eax
  803f39:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803f3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803f3f:	05 00 10 00 00       	add    $0x1000,%eax
  803f44:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803f47:	0f 86 07 01 00 00    	jbe    804054 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803f4d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803f50:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  803f53:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f56:	8a 40 01             	mov    0x1(%eax),%al
  803f59:	84 c0                	test   %al,%al
  803f5b:	0f 84 f4 00 00 00    	je     804055 <free_block+0x196>
  803f61:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f64:	8a 00                	mov    (%eax),%al
  803f66:	0f b6 c0             	movzbl %al,%eax
  803f69:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803f6c:	0f 85 e3 00 00 00    	jne    804055 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803f72:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803f76:	75 17                	jne    803f8f <free_block+0xd0>
  803f78:	83 ec 04             	sub    $0x4,%esp
  803f7b:	68 f7 58 80 00       	push   $0x8058f7
  803f80:	68 9f 00 00 00       	push   $0x9f
  803f85:	68 df 58 80 00       	push   $0x8058df
  803f8a:	e8 f7 dc ff ff       	call   801c86 <_panic>
  803f8f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f92:	8b 40 02             	mov    0x2(%eax),%eax
  803f95:	85 c0                	test   %eax,%eax
  803f97:	74 11                	je     803faa <free_block+0xeb>
  803f99:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803f9c:	8b 40 02             	mov    0x2(%eax),%eax
  803f9f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803fa2:	8b 52 06             	mov    0x6(%edx),%edx
  803fa5:	89 50 06             	mov    %edx,0x6(%eax)
  803fa8:	eb 14                	jmp    803fbe <free_block+0xff>
  803faa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fad:	8b 40 06             	mov    0x6(%eax),%eax
  803fb0:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803fb3:	c1 e2 04             	shl    $0x4,%edx
  803fb6:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803fbc:	89 02                	mov    %eax,(%edx)
  803fbe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fc1:	8b 40 06             	mov    0x6(%eax),%eax
  803fc4:	85 c0                	test   %eax,%eax
  803fc6:	74 11                	je     803fd9 <free_block+0x11a>
  803fc8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fcb:	8b 40 06             	mov    0x6(%eax),%eax
  803fce:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803fd1:	8b 52 02             	mov    0x2(%edx),%edx
  803fd4:	89 50 02             	mov    %edx,0x2(%eax)
  803fd7:	eb 14                	jmp    803fed <free_block+0x12e>
  803fd9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803fdc:	8b 40 02             	mov    0x2(%eax),%eax
  803fdf:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803fe2:	c1 e2 04             	shl    $0x4,%edx
  803fe5:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803feb:	89 02                	mov    %eax,(%edx)
  803fed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ff0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803ff7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ffa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804001:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804004:	c1 e0 04             	shl    $0x4,%eax
  804007:	05 6c 62 94 00       	add    $0x94626c,%eax
  80400c:	8b 00                	mov    (%eax),%eax
  80400e:	8d 50 ff             	lea    -0x1(%eax),%edx
  804011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804014:	c1 e0 04             	shl    $0x4,%eax
  804017:	05 6c 62 94 00       	add    $0x94626c,%eax
  80401c:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  80401e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804021:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804024:	39 c2                	cmp    %eax,%edx
  804026:	73 06                	jae    80402e <free_block+0x16f>
				{
					block = buddy;
  804028:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80402b:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  80402e:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  804031:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804034:	88 c2                	mov    %al,%dl
  804036:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804039:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  80403b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80403e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  804042:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804045:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  804048:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  80404c:	0f 8e c2 fe ff ff    	jle    803f14 <free_block+0x55>
  804052:	eb 01                	jmp    804055 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  804054:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  804055:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  804059:	0f 85 44 01 00 00    	jne    8041a3 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  80405f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804062:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  804065:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  804068:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80406b:	80 f4 08             	xor    $0x8,%ah
  80406e:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  804071:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804074:	8b 45 cc             	mov    -0x34(%ebp),%eax
  804077:	01 d0                	add    %edx,%eax
  804079:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  80407c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80407f:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  804082:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804085:	8a 40 01             	mov    0x1(%eax),%al
  804088:	84 c0                	test   %al,%al
  80408a:	0f 84 a9 00 00 00    	je     804139 <free_block+0x27a>
  804090:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804093:	8a 00                	mov    (%eax),%al
  804095:	3c 0b                	cmp    $0xb,%al
  804097:	0f 85 9c 00 00 00    	jne    804139 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  80409d:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8040a1:	75 17                	jne    8040ba <free_block+0x1fb>
  8040a3:	83 ec 04             	sub    $0x4,%esp
  8040a6:	68 f7 58 80 00       	push   $0x8058f7
  8040ab:	68 bb 00 00 00       	push   $0xbb
  8040b0:	68 df 58 80 00       	push   $0x8058df
  8040b5:	e8 cc db ff ff       	call   801c86 <_panic>
  8040ba:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040bd:	8b 40 02             	mov    0x2(%eax),%eax
  8040c0:	85 c0                	test   %eax,%eax
  8040c2:	74 11                	je     8040d5 <free_block+0x216>
  8040c4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040c7:	8b 40 02             	mov    0x2(%eax),%eax
  8040ca:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8040cd:	8b 52 06             	mov    0x6(%edx),%edx
  8040d0:	89 50 06             	mov    %edx,0x6(%eax)
  8040d3:	eb 0b                	jmp    8040e0 <free_block+0x221>
  8040d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040d8:	8b 40 06             	mov    0x6(%eax),%eax
  8040db:	a3 14 63 94 00       	mov    %eax,0x946314
  8040e0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040e3:	8b 40 06             	mov    0x6(%eax),%eax
  8040e6:	85 c0                	test   %eax,%eax
  8040e8:	74 11                	je     8040fb <free_block+0x23c>
  8040ea:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040ed:	8b 40 06             	mov    0x6(%eax),%eax
  8040f0:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8040f3:	8b 52 02             	mov    0x2(%edx),%edx
  8040f6:	89 50 02             	mov    %edx,0x2(%eax)
  8040f9:	eb 0b                	jmp    804106 <free_block+0x247>
  8040fb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8040fe:	8b 40 02             	mov    0x2(%eax),%eax
  804101:	a3 10 63 94 00       	mov    %eax,0x946310
  804106:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804109:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804110:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804113:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80411a:	a1 1c 63 94 00       	mov    0x94631c,%eax
  80411f:	48                   	dec    %eax
  804120:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  804125:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804128:	83 ec 0c             	sub    $0xc,%esp
  80412b:	50                   	push   %eax
  80412c:	e8 11 ee ff ff       	call   802f42 <delete_buddy_space>
  804131:	83 c4 10             	add    $0x10,%esp
  804134:	e9 08 01 00 00       	jmp    804241 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  804139:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80413d:	75 17                	jne    804156 <free_block+0x297>
  80413f:	83 ec 04             	sub    $0x4,%esp
  804142:	68 18 59 80 00       	push   $0x805918
  804147:	68 c0 00 00 00       	push   $0xc0
  80414c:	68 df 58 80 00       	push   $0x8058df
  804151:	e8 30 db ff ff       	call   801c86 <_panic>
  804156:	8b 15 14 63 94 00    	mov    0x946314,%edx
  80415c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80415f:	89 50 06             	mov    %edx,0x6(%eax)
  804162:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804165:	8b 40 06             	mov    0x6(%eax),%eax
  804168:	85 c0                	test   %eax,%eax
  80416a:	74 0d                	je     804179 <free_block+0x2ba>
  80416c:	a1 14 63 94 00       	mov    0x946314,%eax
  804171:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804174:	89 50 02             	mov    %edx,0x2(%eax)
  804177:	eb 08                	jmp    804181 <free_block+0x2c2>
  804179:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80417c:	a3 10 63 94 00       	mov    %eax,0x946310
  804181:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804184:	a3 14 63 94 00       	mov    %eax,0x946314
  804189:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80418c:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804193:	a1 1c 63 94 00       	mov    0x94631c,%eax
  804198:	40                   	inc    %eax
  804199:	a3 1c 63 94 00       	mov    %eax,0x94631c
  80419e:	e9 9e 00 00 00       	jmp    804241 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8041a3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8041a7:	75 17                	jne    8041c0 <free_block+0x301>
  8041a9:	83 ec 04             	sub    $0x4,%esp
  8041ac:	68 18 59 80 00       	push   $0x805918
  8041b1:	68 c5 00 00 00       	push   $0xc5
  8041b6:	68 df 58 80 00       	push   $0x8058df
  8041bb:	e8 c6 da ff ff       	call   801c86 <_panic>
  8041c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041c3:	c1 e0 04             	shl    $0x4,%eax
  8041c6:	05 64 62 94 00       	add    $0x946264,%eax
  8041cb:	8b 10                	mov    (%eax),%edx
  8041cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041d0:	89 50 06             	mov    %edx,0x6(%eax)
  8041d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041d6:	8b 40 06             	mov    0x6(%eax),%eax
  8041d9:	85 c0                	test   %eax,%eax
  8041db:	74 15                	je     8041f2 <free_block+0x333>
  8041dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041e0:	c1 e0 04             	shl    $0x4,%eax
  8041e3:	05 64 62 94 00       	add    $0x946264,%eax
  8041e8:	8b 00                	mov    (%eax),%eax
  8041ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8041ed:	89 50 02             	mov    %edx,0x2(%eax)
  8041f0:	eb 11                	jmp    804203 <free_block+0x344>
  8041f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041f5:	c1 e0 04             	shl    $0x4,%eax
  8041f8:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8041fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804201:	89 02                	mov    %eax,(%edx)
  804203:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804206:	c1 e0 04             	shl    $0x4,%eax
  804209:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80420f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804212:	89 02                	mov    %eax,(%edx)
  804214:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804217:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80421e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804221:	c1 e0 04             	shl    $0x4,%eax
  804224:	05 6c 62 94 00       	add    $0x94626c,%eax
  804229:	8b 00                	mov    (%eax),%eax
  80422b:	8d 50 01             	lea    0x1(%eax),%edx
  80422e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804231:	c1 e0 04             	shl    $0x4,%eax
  804234:	05 6c 62 94 00       	add    $0x94626c,%eax
  804239:	89 10                	mov    %edx,(%eax)
  80423b:	eb 04                	jmp    804241 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  80423d:	90                   	nop
  80423e:	eb 01                	jmp    804241 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  804240:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  804241:	c9                   	leave  
  804242:	c3                   	ret    

00804243 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  804243:	55                   	push   %ebp
  804244:	89 e5                	mov    %esp,%ebp
  804246:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804249:	83 ec 04             	sub    $0x4,%esp
  80424c:	68 3c 59 80 00       	push   $0x80593c
  804251:	68 d6 00 00 00       	push   $0xd6
  804256:	68 df 58 80 00       	push   $0x8058df
  80425b:	e8 26 da ff ff       	call   801c86 <_panic>

00804260 <__udivdi3>:
  804260:	55                   	push   %ebp
  804261:	57                   	push   %edi
  804262:	56                   	push   %esi
  804263:	53                   	push   %ebx
  804264:	83 ec 1c             	sub    $0x1c,%esp
  804267:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80426b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80426f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804273:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  804277:	89 ca                	mov    %ecx,%edx
  804279:	89 f8                	mov    %edi,%eax
  80427b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80427f:	85 f6                	test   %esi,%esi
  804281:	75 2d                	jne    8042b0 <__udivdi3+0x50>
  804283:	39 cf                	cmp    %ecx,%edi
  804285:	77 65                	ja     8042ec <__udivdi3+0x8c>
  804287:	89 fd                	mov    %edi,%ebp
  804289:	85 ff                	test   %edi,%edi
  80428b:	75 0b                	jne    804298 <__udivdi3+0x38>
  80428d:	b8 01 00 00 00       	mov    $0x1,%eax
  804292:	31 d2                	xor    %edx,%edx
  804294:	f7 f7                	div    %edi
  804296:	89 c5                	mov    %eax,%ebp
  804298:	31 d2                	xor    %edx,%edx
  80429a:	89 c8                	mov    %ecx,%eax
  80429c:	f7 f5                	div    %ebp
  80429e:	89 c1                	mov    %eax,%ecx
  8042a0:	89 d8                	mov    %ebx,%eax
  8042a2:	f7 f5                	div    %ebp
  8042a4:	89 cf                	mov    %ecx,%edi
  8042a6:	89 fa                	mov    %edi,%edx
  8042a8:	83 c4 1c             	add    $0x1c,%esp
  8042ab:	5b                   	pop    %ebx
  8042ac:	5e                   	pop    %esi
  8042ad:	5f                   	pop    %edi
  8042ae:	5d                   	pop    %ebp
  8042af:	c3                   	ret    
  8042b0:	39 ce                	cmp    %ecx,%esi
  8042b2:	77 28                	ja     8042dc <__udivdi3+0x7c>
  8042b4:	0f bd fe             	bsr    %esi,%edi
  8042b7:	83 f7 1f             	xor    $0x1f,%edi
  8042ba:	75 40                	jne    8042fc <__udivdi3+0x9c>
  8042bc:	39 ce                	cmp    %ecx,%esi
  8042be:	72 0a                	jb     8042ca <__udivdi3+0x6a>
  8042c0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8042c4:	0f 87 9e 00 00 00    	ja     804368 <__udivdi3+0x108>
  8042ca:	b8 01 00 00 00       	mov    $0x1,%eax
  8042cf:	89 fa                	mov    %edi,%edx
  8042d1:	83 c4 1c             	add    $0x1c,%esp
  8042d4:	5b                   	pop    %ebx
  8042d5:	5e                   	pop    %esi
  8042d6:	5f                   	pop    %edi
  8042d7:	5d                   	pop    %ebp
  8042d8:	c3                   	ret    
  8042d9:	8d 76 00             	lea    0x0(%esi),%esi
  8042dc:	31 ff                	xor    %edi,%edi
  8042de:	31 c0                	xor    %eax,%eax
  8042e0:	89 fa                	mov    %edi,%edx
  8042e2:	83 c4 1c             	add    $0x1c,%esp
  8042e5:	5b                   	pop    %ebx
  8042e6:	5e                   	pop    %esi
  8042e7:	5f                   	pop    %edi
  8042e8:	5d                   	pop    %ebp
  8042e9:	c3                   	ret    
  8042ea:	66 90                	xchg   %ax,%ax
  8042ec:	89 d8                	mov    %ebx,%eax
  8042ee:	f7 f7                	div    %edi
  8042f0:	31 ff                	xor    %edi,%edi
  8042f2:	89 fa                	mov    %edi,%edx
  8042f4:	83 c4 1c             	add    $0x1c,%esp
  8042f7:	5b                   	pop    %ebx
  8042f8:	5e                   	pop    %esi
  8042f9:	5f                   	pop    %edi
  8042fa:	5d                   	pop    %ebp
  8042fb:	c3                   	ret    
  8042fc:	bd 20 00 00 00       	mov    $0x20,%ebp
  804301:	89 eb                	mov    %ebp,%ebx
  804303:	29 fb                	sub    %edi,%ebx
  804305:	89 f9                	mov    %edi,%ecx
  804307:	d3 e6                	shl    %cl,%esi
  804309:	89 c5                	mov    %eax,%ebp
  80430b:	88 d9                	mov    %bl,%cl
  80430d:	d3 ed                	shr    %cl,%ebp
  80430f:	89 e9                	mov    %ebp,%ecx
  804311:	09 f1                	or     %esi,%ecx
  804313:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804317:	89 f9                	mov    %edi,%ecx
  804319:	d3 e0                	shl    %cl,%eax
  80431b:	89 c5                	mov    %eax,%ebp
  80431d:	89 d6                	mov    %edx,%esi
  80431f:	88 d9                	mov    %bl,%cl
  804321:	d3 ee                	shr    %cl,%esi
  804323:	89 f9                	mov    %edi,%ecx
  804325:	d3 e2                	shl    %cl,%edx
  804327:	8b 44 24 08          	mov    0x8(%esp),%eax
  80432b:	88 d9                	mov    %bl,%cl
  80432d:	d3 e8                	shr    %cl,%eax
  80432f:	09 c2                	or     %eax,%edx
  804331:	89 d0                	mov    %edx,%eax
  804333:	89 f2                	mov    %esi,%edx
  804335:	f7 74 24 0c          	divl   0xc(%esp)
  804339:	89 d6                	mov    %edx,%esi
  80433b:	89 c3                	mov    %eax,%ebx
  80433d:	f7 e5                	mul    %ebp
  80433f:	39 d6                	cmp    %edx,%esi
  804341:	72 19                	jb     80435c <__udivdi3+0xfc>
  804343:	74 0b                	je     804350 <__udivdi3+0xf0>
  804345:	89 d8                	mov    %ebx,%eax
  804347:	31 ff                	xor    %edi,%edi
  804349:	e9 58 ff ff ff       	jmp    8042a6 <__udivdi3+0x46>
  80434e:	66 90                	xchg   %ax,%ax
  804350:	8b 54 24 08          	mov    0x8(%esp),%edx
  804354:	89 f9                	mov    %edi,%ecx
  804356:	d3 e2                	shl    %cl,%edx
  804358:	39 c2                	cmp    %eax,%edx
  80435a:	73 e9                	jae    804345 <__udivdi3+0xe5>
  80435c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80435f:	31 ff                	xor    %edi,%edi
  804361:	e9 40 ff ff ff       	jmp    8042a6 <__udivdi3+0x46>
  804366:	66 90                	xchg   %ax,%ax
  804368:	31 c0                	xor    %eax,%eax
  80436a:	e9 37 ff ff ff       	jmp    8042a6 <__udivdi3+0x46>
  80436f:	90                   	nop

00804370 <__umoddi3>:
  804370:	55                   	push   %ebp
  804371:	57                   	push   %edi
  804372:	56                   	push   %esi
  804373:	53                   	push   %ebx
  804374:	83 ec 1c             	sub    $0x1c,%esp
  804377:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80437b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80437f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804383:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804387:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80438b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80438f:	89 f3                	mov    %esi,%ebx
  804391:	89 fa                	mov    %edi,%edx
  804393:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804397:	89 34 24             	mov    %esi,(%esp)
  80439a:	85 c0                	test   %eax,%eax
  80439c:	75 1a                	jne    8043b8 <__umoddi3+0x48>
  80439e:	39 f7                	cmp    %esi,%edi
  8043a0:	0f 86 a2 00 00 00    	jbe    804448 <__umoddi3+0xd8>
  8043a6:	89 c8                	mov    %ecx,%eax
  8043a8:	89 f2                	mov    %esi,%edx
  8043aa:	f7 f7                	div    %edi
  8043ac:	89 d0                	mov    %edx,%eax
  8043ae:	31 d2                	xor    %edx,%edx
  8043b0:	83 c4 1c             	add    $0x1c,%esp
  8043b3:	5b                   	pop    %ebx
  8043b4:	5e                   	pop    %esi
  8043b5:	5f                   	pop    %edi
  8043b6:	5d                   	pop    %ebp
  8043b7:	c3                   	ret    
  8043b8:	39 f0                	cmp    %esi,%eax
  8043ba:	0f 87 ac 00 00 00    	ja     80446c <__umoddi3+0xfc>
  8043c0:	0f bd e8             	bsr    %eax,%ebp
  8043c3:	83 f5 1f             	xor    $0x1f,%ebp
  8043c6:	0f 84 ac 00 00 00    	je     804478 <__umoddi3+0x108>
  8043cc:	bf 20 00 00 00       	mov    $0x20,%edi
  8043d1:	29 ef                	sub    %ebp,%edi
  8043d3:	89 fe                	mov    %edi,%esi
  8043d5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8043d9:	89 e9                	mov    %ebp,%ecx
  8043db:	d3 e0                	shl    %cl,%eax
  8043dd:	89 d7                	mov    %edx,%edi
  8043df:	89 f1                	mov    %esi,%ecx
  8043e1:	d3 ef                	shr    %cl,%edi
  8043e3:	09 c7                	or     %eax,%edi
  8043e5:	89 e9                	mov    %ebp,%ecx
  8043e7:	d3 e2                	shl    %cl,%edx
  8043e9:	89 14 24             	mov    %edx,(%esp)
  8043ec:	89 d8                	mov    %ebx,%eax
  8043ee:	d3 e0                	shl    %cl,%eax
  8043f0:	89 c2                	mov    %eax,%edx
  8043f2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8043f6:	d3 e0                	shl    %cl,%eax
  8043f8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8043fc:	8b 44 24 08          	mov    0x8(%esp),%eax
  804400:	89 f1                	mov    %esi,%ecx
  804402:	d3 e8                	shr    %cl,%eax
  804404:	09 d0                	or     %edx,%eax
  804406:	d3 eb                	shr    %cl,%ebx
  804408:	89 da                	mov    %ebx,%edx
  80440a:	f7 f7                	div    %edi
  80440c:	89 d3                	mov    %edx,%ebx
  80440e:	f7 24 24             	mull   (%esp)
  804411:	89 c6                	mov    %eax,%esi
  804413:	89 d1                	mov    %edx,%ecx
  804415:	39 d3                	cmp    %edx,%ebx
  804417:	0f 82 87 00 00 00    	jb     8044a4 <__umoddi3+0x134>
  80441d:	0f 84 91 00 00 00    	je     8044b4 <__umoddi3+0x144>
  804423:	8b 54 24 04          	mov    0x4(%esp),%edx
  804427:	29 f2                	sub    %esi,%edx
  804429:	19 cb                	sbb    %ecx,%ebx
  80442b:	89 d8                	mov    %ebx,%eax
  80442d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804431:	d3 e0                	shl    %cl,%eax
  804433:	89 e9                	mov    %ebp,%ecx
  804435:	d3 ea                	shr    %cl,%edx
  804437:	09 d0                	or     %edx,%eax
  804439:	89 e9                	mov    %ebp,%ecx
  80443b:	d3 eb                	shr    %cl,%ebx
  80443d:	89 da                	mov    %ebx,%edx
  80443f:	83 c4 1c             	add    $0x1c,%esp
  804442:	5b                   	pop    %ebx
  804443:	5e                   	pop    %esi
  804444:	5f                   	pop    %edi
  804445:	5d                   	pop    %ebp
  804446:	c3                   	ret    
  804447:	90                   	nop
  804448:	89 fd                	mov    %edi,%ebp
  80444a:	85 ff                	test   %edi,%edi
  80444c:	75 0b                	jne    804459 <__umoddi3+0xe9>
  80444e:	b8 01 00 00 00       	mov    $0x1,%eax
  804453:	31 d2                	xor    %edx,%edx
  804455:	f7 f7                	div    %edi
  804457:	89 c5                	mov    %eax,%ebp
  804459:	89 f0                	mov    %esi,%eax
  80445b:	31 d2                	xor    %edx,%edx
  80445d:	f7 f5                	div    %ebp
  80445f:	89 c8                	mov    %ecx,%eax
  804461:	f7 f5                	div    %ebp
  804463:	89 d0                	mov    %edx,%eax
  804465:	e9 44 ff ff ff       	jmp    8043ae <__umoddi3+0x3e>
  80446a:	66 90                	xchg   %ax,%ax
  80446c:	89 c8                	mov    %ecx,%eax
  80446e:	89 f2                	mov    %esi,%edx
  804470:	83 c4 1c             	add    $0x1c,%esp
  804473:	5b                   	pop    %ebx
  804474:	5e                   	pop    %esi
  804475:	5f                   	pop    %edi
  804476:	5d                   	pop    %ebp
  804477:	c3                   	ret    
  804478:	3b 04 24             	cmp    (%esp),%eax
  80447b:	72 06                	jb     804483 <__umoddi3+0x113>
  80447d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804481:	77 0f                	ja     804492 <__umoddi3+0x122>
  804483:	89 f2                	mov    %esi,%edx
  804485:	29 f9                	sub    %edi,%ecx
  804487:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80448b:	89 14 24             	mov    %edx,(%esp)
  80448e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804492:	8b 44 24 04          	mov    0x4(%esp),%eax
  804496:	8b 14 24             	mov    (%esp),%edx
  804499:	83 c4 1c             	add    $0x1c,%esp
  80449c:	5b                   	pop    %ebx
  80449d:	5e                   	pop    %esi
  80449e:	5f                   	pop    %edi
  80449f:	5d                   	pop    %ebp
  8044a0:	c3                   	ret    
  8044a1:	8d 76 00             	lea    0x0(%esi),%esi
  8044a4:	2b 04 24             	sub    (%esp),%eax
  8044a7:	19 fa                	sbb    %edi,%edx
  8044a9:	89 d1                	mov    %edx,%ecx
  8044ab:	89 c6                	mov    %eax,%esi
  8044ad:	e9 71 ff ff ff       	jmp    804423 <__umoddi3+0xb3>
  8044b2:	66 90                	xchg   %ax,%ax
  8044b4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8044b8:	72 ea                	jb     8044a4 <__umoddi3+0x134>
  8044ba:	89 d9                	mov    %ebx,%ecx
  8044bc:	e9 62 ff ff ff       	jmp    804423 <__umoddi3+0xb3>
