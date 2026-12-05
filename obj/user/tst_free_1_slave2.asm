
obj/user/tst_free_1_slave2:     file format elf32-i386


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
  800031:	e8 4c 18 00 00       	call   801882 <libmain>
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
  800067:	e8 8c 2e 00 00       	call   802ef8 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 cf 2e 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  800074:	89 45 e8             	mov    %eax,-0x18(%ebp)
	char *byteArr;

	//Allocate the required size
	requestedSizes[index] = size ;
  800077:	8b 45 08             	mov    0x8(%ebp),%eax
  80007a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80007d:	89 14 85 60 51 80 00 	mov    %edx,0x805160(,%eax,4)
	uint32 expectedNumOfFrames = ROUNDUP(requestedSizes[index], PAGE_SIZE) / PAGE_SIZE ;
  800084:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80008b:	8b 45 08             	mov    0x8(%ebp),%eax
  80008e:	8b 14 85 60 51 80 00 	mov    0x805160(,%eax,4),%edx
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
  8000b7:	8b 04 85 60 51 80 00 	mov    0x805160(,%eax,4),%eax
  8000be:	83 ec 0c             	sub    $0xc,%esp
  8000c1:	50                   	push   %eax
  8000c2:	e8 5d 2c 00 00       	call   802d24 <malloc>
  8000c7:	83 c4 10             	add    $0x10,%esp
  8000ca:	89 c2                	mov    %eax,%edx
  8000cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8000cf:	89 14 85 20 50 80 00 	mov    %edx,0x805020(,%eax,4)
	}

	//Check allocation in RAM & Page File
	expectedNumOfFrames = expectedNumOfTables ;
  8000d6:	8b 45 14             	mov    0x14(%ebp),%eax
  8000d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 actualNumOfFrames = freeFrames - sys_calculate_free_frames();
  8000dc:	8b 5d ec             	mov    -0x14(%ebp),%ebx
  8000df:	e8 14 2e 00 00       	call   802ef8 <sys_calculate_free_frames>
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
  800125:	68 e0 3c 80 00       	push   $0x803ce0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 c8 1c 00 00       	call   801df9 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 0a 2e 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 5c 3d 80 00       	push   $0x803d5c
  800150:	6a 0c                	push   $0xc
  800152:	e8 a2 1c 00 00       	call   801df9 <cprintf_colored>
  800157:	83 c4 10             	add    $0x10,%esp

	lastIndices[index] = (size)/sizeof(char) - 1;
  80015a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80015d:	48                   	dec    %eax
  80015e:	89 c2                	mov    %eax,%edx
  800160:	8b 45 08             	mov    0x8(%ebp),%eax
  800163:	89 14 85 c0 50 80 00 	mov    %edx,0x8050c0(,%eax,4)
	if (writeData)
  80016a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80016e:	0f 84 25 01 00 00    	je     800299 <allocSpaceInPageAlloc+0x240>
	{
		//Write in first & last pages
		freeFrames = sys_calculate_free_frames() ;
  800174:	e8 7f 2d 00 00       	call   802ef8 <sys_calculate_free_frames>
  800179:	89 45 ec             	mov    %eax,-0x14(%ebp)
		byteArr = (char *) ptr_allocations[index];
  80017c:	8b 45 08             	mov    0x8(%ebp),%eax
  80017f:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800186:	89 45 d8             	mov    %eax,-0x28(%ebp)
		byteArr[0] = maxByte ;
  800189:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80018c:	c6 00 7f             	movb   $0x7f,(%eax)
		byteArr[lastIndices[index]] = maxByte ;
  80018f:	8b 45 08             	mov    0x8(%ebp),%eax
  800192:	8b 04 85 c0 50 80 00 	mov    0x8050c0(,%eax,4),%eax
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
  8001b9:	e8 3a 2d 00 00       	call   802ef8 <sys_calculate_free_frames>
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
  8001f8:	68 d4 3d 80 00       	push   $0x803dd4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 f5 1b 00 00       	call   801df9 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 37 2d 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 60 3e 80 00       	push   $0x803e60
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 c8 1b 00 00       	call   801df9 <cprintf_colored>
  800231:	83 c4 10             	add    $0x10,%esp

		//Check WS
		uint32 expectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800234:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800237:	89 45 d4             	mov    %eax,-0x2c(%ebp)
  80023a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80023d:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800242:	89 45 c8             	mov    %eax,-0x38(%ebp)
  800245:	8b 45 08             	mov    0x8(%ebp),%eax
  800248:	8b 04 85 c0 50 80 00 	mov    0x8050c0(,%eax,4),%eax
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
  800270:	e8 0e 30 00 00       	call   803283 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 d8 3e 80 00       	push   $0x803ed8
  80028f:	6a 0c                	push   $0xc
  800291:	e8 63 1b 00 00       	call   801df9 <cprintf_colored>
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
  8002ae:	e8 45 2c 00 00       	call   802ef8 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 88 2c 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 81 2a 00 00       	call   802d52 <free>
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
  8002eb:	8b 04 85 60 51 80 00 	mov    0x805160(,%eax,4),%eax
  8002f2:	3d 00 10 00 00       	cmp    $0x1000,%eax
  8002f7:	76 03                	jbe    8002fc <freeSpaceInPageAlloc+0x5b>
			expectedNumOfFrames++ ;
  8002f9:	ff 45 f0             	incl   -0x10(%ebp)
	}
	//Check allocation in RAM & Page File
	if ((usedDiskPages - sys_pf_calculate_allocated_pages()) != 0)
  8002fc:	e8 42 2c 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 10 3f 80 00       	push   $0x803f10
  800318:	6a 0c                	push   $0xc
  80031a:	e8 da 1a 00 00       	call   801df9 <cprintf_colored>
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
  80032f:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800336:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 notExpectedVAs[2] = { ROUNDDOWN((uint32)(&(byteArr[0])), PAGE_SIZE), ROUNDDOWN((uint32)(&(byteArr[lastIndices[index]])), PAGE_SIZE)} ;
  800339:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80033c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80033f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800342:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800347:	89 45 c8             	mov    %eax,-0x38(%ebp)
  80034a:	8b 45 08             	mov    0x8(%ebp),%eax
  80034d:	8b 04 85 c0 50 80 00 	mov    0x8050c0(,%eax,4),%eax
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
  8003b4:	68 5c 3f 80 00       	push   $0x803f5c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 39 1a 00 00       	call   801df9 <cprintf_colored>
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
  8003d8:	e8 a6 2e 00 00       	call   803283 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 98 3f 80 00       	push   $0x803f98
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 fb 19 00 00       	call   801df9 <cprintf_colored>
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
  800414:	68 d0 3f 80 00       	push   $0x803fd0
  800419:	6a 03                	push   $0x3
  80041b:	e8 d9 19 00 00       	call   801df9 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 f7 28 00 00       	call   802d24 <malloc>
  80042d:	83 c4 10             	add    $0x10,%esp
  800430:	89 45 ec             	mov    %eax,-0x14(%ebp)
		*dummy = 1;
  800433:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800436:	c7 00 01 00 00 00    	movl   $0x1,(%eax)
	}

	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START + PAGE_SIZE;
  80043c:	c7 45 e8 00 10 00 80 	movl   $0x80001000,-0x18(%ebp)
	totalRequestedSize = PAGE_SIZE;
  800443:	c7 05 48 52 94 00 00 	movl   $0x1000,0x945248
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
  800479:	68 1c 40 80 00       	push   $0x80401c
  80047e:	6a 03                	push   $0x3
  800480:	e8 74 19 00 00       	call   801df9 <cprintf_colored>
  800485:	83 c4 10             	add    $0x10,%esp
	{
		//4 MB - 4 KB
		allocIndex = 0;
  800488:	c7 05 50 52 94 00 00 	movl   $0x0,0x945250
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
  8004e4:	a1 48 52 94 00       	mov    0x945248,%eax
  8004e9:	01 d0                	add    %edx,%eax
  8004eb:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  8004f0:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8004f7:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8004fa:	a1 50 52 94 00       	mov    0x945250,%eax
  8004ff:	52                   	push   %edx
  800500:	6a 01                	push   $0x1
  800502:	ff 75 e4             	pushl  -0x1c(%ebp)
  800505:	50                   	push   %eax
  800506:	e8 4e fb ff ff       	call   800059 <allocSpaceInPageAlloc>
  80050b:	83 c4 10             	add    $0x10,%esp
  80050e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800511:	a1 50 52 94 00       	mov    0x945250,%eax
  800516:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  80051d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800520:	74 2f                	je     800551 <initial_page_allocations+0x14b>
  800522:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800529:	a1 50 52 94 00       	mov    0x945250,%eax
  80052e:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800535:	a1 50 52 94 00       	mov    0x945250,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	52                   	push   %edx
  80053e:	ff 75 e8             	pushl  -0x18(%ebp)
  800541:	50                   	push   %eax
  800542:	68 4c 40 80 00       	push   $0x80404c
  800547:	6a 0c                	push   $0xc
  800549:	e8 ab 18 00 00       	call   801df9 <cprintf_colored>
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
  800562:	c7 05 50 52 94 00 01 	movl   $0x1,0x945250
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
  8005be:	a1 48 52 94 00       	mov    0x945248,%eax
  8005c3:	01 d0                	add    %edx,%eax
  8005c5:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  8005ca:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8005d1:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8005d4:	a1 50 52 94 00       	mov    0x945250,%eax
  8005d9:	52                   	push   %edx
  8005da:	6a 01                	push   $0x1
  8005dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8005df:	50                   	push   %eax
  8005e0:	e8 74 fa ff ff       	call   800059 <allocSpaceInPageAlloc>
  8005e5:	83 c4 10             	add    $0x10,%esp
  8005e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8005eb:	a1 50 52 94 00       	mov    0x945250,%eax
  8005f0:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  8005f7:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005fa:	74 2f                	je     80062b <initial_page_allocations+0x225>
  8005fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800603:	a1 50 52 94 00       	mov    0x945250,%eax
  800608:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  80060f:	a1 50 52 94 00       	mov    0x945250,%eax
  800614:	83 ec 0c             	sub    $0xc,%esp
  800617:	52                   	push   %edx
  800618:	ff 75 e8             	pushl  -0x18(%ebp)
  80061b:	50                   	push   %eax
  80061c:	68 4c 40 80 00       	push   $0x80404c
  800621:	6a 0c                	push   $0xc
  800623:	e8 d1 17 00 00       	call   801df9 <cprintf_colored>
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
  80063c:	c7 05 50 52 94 00 02 	movl   $0x2,0x945250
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
  800698:	a1 48 52 94 00       	mov    0x945248,%eax
  80069d:	01 d0                	add    %edx,%eax
  80069f:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 1;
  8006a4:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8006ab:	8b 55 d0             	mov    -0x30(%ebp),%edx
  8006ae:	a1 50 52 94 00       	mov    0x945250,%eax
  8006b3:	52                   	push   %edx
  8006b4:	6a 01                	push   $0x1
  8006b6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8006b9:	50                   	push   %eax
  8006ba:	e8 9a f9 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8006bf:	83 c4 10             	add    $0x10,%esp
  8006c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8006c5:	a1 50 52 94 00       	mov    0x945250,%eax
  8006ca:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  8006d1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8006d4:	74 2f                	je     800705 <initial_page_allocations+0x2ff>
  8006d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8006dd:	a1 50 52 94 00       	mov    0x945250,%eax
  8006e2:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  8006e9:	a1 50 52 94 00       	mov    0x945250,%eax
  8006ee:	83 ec 0c             	sub    $0xc,%esp
  8006f1:	52                   	push   %edx
  8006f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8006f5:	50                   	push   %eax
  8006f6:	68 4c 40 80 00       	push   $0x80404c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 f7 16 00 00       	call   801df9 <cprintf_colored>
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
  800716:	c7 05 50 52 94 00 03 	movl   $0x3,0x945250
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
  800772:	a1 48 52 94 00       	mov    0x945248,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 1;
  80077e:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800785:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800788:	a1 50 52 94 00       	mov    0x945250,%eax
  80078d:	52                   	push   %edx
  80078e:	6a 01                	push   $0x1
  800790:	ff 75 e4             	pushl  -0x1c(%ebp)
  800793:	50                   	push   %eax
  800794:	e8 c0 f8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800799:	83 c4 10             	add    $0x10,%esp
  80079c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  80079f:	a1 50 52 94 00       	mov    0x945250,%eax
  8007a4:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  8007ab:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8007ae:	74 2f                	je     8007df <initial_page_allocations+0x3d9>
  8007b0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8007b7:	a1 50 52 94 00       	mov    0x945250,%eax
  8007bc:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  8007c3:	a1 50 52 94 00       	mov    0x945250,%eax
  8007c8:	83 ec 0c             	sub    $0xc,%esp
  8007cb:	52                   	push   %edx
  8007cc:	ff 75 e8             	pushl  -0x18(%ebp)
  8007cf:	50                   	push   %eax
  8007d0:	68 4c 40 80 00       	push   $0x80404c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 1d 16 00 00       	call   801df9 <cprintf_colored>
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
  8007f0:	c7 05 50 52 94 00 04 	movl   $0x4,0x945250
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
  80084c:	a1 48 52 94 00       	mov    0x945248,%eax
  800851:	01 d0                	add    %edx,%eax
  800853:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  800858:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  80085f:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800862:	a1 50 52 94 00       	mov    0x945250,%eax
  800867:	52                   	push   %edx
  800868:	6a 01                	push   $0x1
  80086a:	ff 75 e4             	pushl  -0x1c(%ebp)
  80086d:	50                   	push   %eax
  80086e:	e8 e6 f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800873:	83 c4 10             	add    $0x10,%esp
  800876:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800879:	a1 50 52 94 00       	mov    0x945250,%eax
  80087e:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800885:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800888:	74 2f                	je     8008b9 <initial_page_allocations+0x4b3>
  80088a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800891:	a1 50 52 94 00       	mov    0x945250,%eax
  800896:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  80089d:	a1 50 52 94 00       	mov    0x945250,%eax
  8008a2:	83 ec 0c             	sub    $0xc,%esp
  8008a5:	52                   	push   %edx
  8008a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8008a9:	50                   	push   %eax
  8008aa:	68 4c 40 80 00       	push   $0x80404c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 43 15 00 00       	call   801df9 <cprintf_colored>
  8008b6:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  8008b9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8008bd:	74 04                	je     8008c3 <initial_page_allocations+0x4bd>
  8008bf:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  8008c3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 5;
  8008ca:	c7 05 50 52 94 00 05 	movl   $0x5,0x945250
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
  800926:	a1 48 52 94 00       	mov    0x945248,%eax
  80092b:	01 d0                	add    %edx,%eax
  80092d:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  800932:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800939:	8b 55 d0             	mov    -0x30(%ebp),%edx
  80093c:	a1 50 52 94 00       	mov    0x945250,%eax
  800941:	52                   	push   %edx
  800942:	6a 01                	push   $0x1
  800944:	ff 75 e4             	pushl  -0x1c(%ebp)
  800947:	50                   	push   %eax
  800948:	e8 0c f7 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80094d:	83 c4 10             	add    $0x10,%esp
  800950:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800953:	a1 50 52 94 00       	mov    0x945250,%eax
  800958:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  80095f:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800962:	74 2f                	je     800993 <initial_page_allocations+0x58d>
  800964:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80096b:	a1 50 52 94 00       	mov    0x945250,%eax
  800970:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800977:	a1 50 52 94 00       	mov    0x945250,%eax
  80097c:	83 ec 0c             	sub    $0xc,%esp
  80097f:	52                   	push   %edx
  800980:	ff 75 e8             	pushl  -0x18(%ebp)
  800983:	50                   	push   %eax
  800984:	68 4c 40 80 00       	push   $0x80404c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 69 14 00 00       	call   801df9 <cprintf_colored>
  800990:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800993:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800997:	74 04                	je     80099d <initial_page_allocations+0x597>
  800999:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  80099d:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//1 MB
		allocIndex = 6;
  8009a4:	c7 05 50 52 94 00 06 	movl   $0x6,0x945250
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
  800a24:	a1 48 52 94 00       	mov    0x945248,%eax
  800a29:	01 d0                	add    %edx,%eax
  800a2b:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  800a30:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800a37:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800a3a:	a1 50 52 94 00       	mov    0x945250,%eax
  800a3f:	52                   	push   %edx
  800a40:	6a 01                	push   $0x1
  800a42:	ff 75 e4             	pushl  -0x1c(%ebp)
  800a45:	50                   	push   %eax
  800a46:	e8 0e f6 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800a4b:	83 c4 10             	add    $0x10,%esp
  800a4e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800a51:	a1 50 52 94 00       	mov    0x945250,%eax
  800a56:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800a5d:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800a60:	74 2f                	je     800a91 <initial_page_allocations+0x68b>
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	a1 50 52 94 00       	mov    0x945250,%eax
  800a6e:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800a75:	a1 50 52 94 00       	mov    0x945250,%eax
  800a7a:	83 ec 0c             	sub    $0xc,%esp
  800a7d:	52                   	push   %edx
  800a7e:	ff 75 e8             	pushl  -0x18(%ebp)
  800a81:	50                   	push   %eax
  800a82:	68 4c 40 80 00       	push   $0x80404c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 6b 13 00 00       	call   801df9 <cprintf_colored>
  800a8e:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 5;
  800a91:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800a95:	74 04                	je     800a9b <initial_page_allocations+0x695>
  800a97:	83 45 f4 05          	addl   $0x5,-0xc(%ebp)
		correct = 1;
  800a9b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 7;
  800aa2:	c7 05 50 52 94 00 07 	movl   $0x7,0x945250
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
  800b22:	a1 48 52 94 00       	mov    0x945248,%eax
  800b27:	01 d0                	add    %edx,%eax
  800b29:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  800b2e:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800b35:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800b38:	a1 50 52 94 00       	mov    0x945250,%eax
  800b3d:	52                   	push   %edx
  800b3e:	6a 01                	push   $0x1
  800b40:	ff 75 e4             	pushl  -0x1c(%ebp)
  800b43:	50                   	push   %eax
  800b44:	e8 10 f5 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800b49:	83 c4 10             	add    $0x10,%esp
  800b4c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800b4f:	a1 50 52 94 00       	mov    0x945250,%eax
  800b54:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800b5b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800b5e:	74 2f                	je     800b8f <initial_page_allocations+0x789>
  800b60:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b67:	a1 50 52 94 00       	mov    0x945250,%eax
  800b6c:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800b73:	a1 50 52 94 00       	mov    0x945250,%eax
  800b78:	83 ec 0c             	sub    $0xc,%esp
  800b7b:	52                   	push   %edx
  800b7c:	ff 75 e8             	pushl  -0x18(%ebp)
  800b7f:	50                   	push   %eax
  800b80:	68 4c 40 80 00       	push   $0x80404c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 6d 12 00 00       	call   801df9 <cprintf_colored>
  800b8c:	83 c4 20             	add    $0x20,%esp
		if (correct) eval += 10;
  800b8f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  800b93:	74 04                	je     800b99 <initial_page_allocations+0x793>
  800b95:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
		correct = 1;
  800b99:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

		//2 MB
		allocIndex = 8;
  800ba0:	c7 05 50 52 94 00 08 	movl   $0x8,0x945250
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
  800c20:	a1 48 52 94 00       	mov    0x945248,%eax
  800c25:	01 d0                	add    %edx,%eax
  800c27:	a3 48 52 94 00       	mov    %eax,0x945248
		expectedNumOfTables = 0;
  800c2c:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
		correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800c33:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800c36:	a1 50 52 94 00       	mov    0x945250,%eax
  800c3b:	52                   	push   %edx
  800c3c:	6a 01                	push   $0x1
  800c3e:	ff 75 e4             	pushl  -0x1c(%ebp)
  800c41:	50                   	push   %eax
  800c42:	e8 12 f4 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800c47:	83 c4 10             	add    $0x10,%esp
  800c4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800c4d:	a1 50 52 94 00       	mov    0x945250,%eax
  800c52:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800c59:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800c5c:	74 2f                	je     800c8d <initial_page_allocations+0x887>
  800c5e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800c65:	a1 50 52 94 00       	mov    0x945250,%eax
  800c6a:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800c71:	a1 50 52 94 00       	mov    0x945250,%eax
  800c76:	83 ec 0c             	sub    $0xc,%esp
  800c79:	52                   	push   %edx
  800c7a:	ff 75 e8             	pushl  -0x18(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	68 4c 40 80 00       	push   $0x80404c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 6f 11 00 00       	call   801df9 <cprintf_colored>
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
  800c9e:	c7 05 50 52 94 00 09 	movl   $0x9,0x945250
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
  800d1e:	a1 48 52 94 00       	mov    0x945248,%eax
  800d23:	01 d0                	add    %edx,%eax
  800d25:	a3 48 52 94 00       	mov    %eax,0x945248
			expectedNumOfTables = 0;
  800d2a:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800d31:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800d34:	a1 50 52 94 00       	mov    0x945250,%eax
  800d39:	52                   	push   %edx
  800d3a:	6a 01                	push   $0x1
  800d3c:	ff 75 e4             	pushl  -0x1c(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 14 f3 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800d4b:	a1 50 52 94 00       	mov    0x945250,%eax
  800d50:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800d57:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800d5a:	74 2f                	je     800d8b <initial_page_allocations+0x985>
  800d5c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800d63:	a1 50 52 94 00       	mov    0x945250,%eax
  800d68:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800d6f:	a1 50 52 94 00       	mov    0x945250,%eax
  800d74:	83 ec 0c             	sub    $0xc,%esp
  800d77:	52                   	push   %edx
  800d78:	ff 75 e8             	pushl  -0x18(%ebp)
  800d7b:	50                   	push   %eax
  800d7c:	68 4c 40 80 00       	push   $0x80404c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 71 10 00 00       	call   801df9 <cprintf_colored>
  800d88:	83 c4 20             	add    $0x20,%esp

			//5 KB
			allocIndex = 10;
  800d8b:	c7 05 50 52 94 00 0a 	movl   $0xa,0x945250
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
  800e0b:	a1 48 52 94 00       	mov    0x945248,%eax
  800e10:	01 d0                	add    %edx,%eax
  800e12:	a3 48 52 94 00       	mov    %eax,0x945248
			expectedNumOfTables = 0;
  800e17:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800e1e:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800e21:	a1 50 52 94 00       	mov    0x945250,%eax
  800e26:	52                   	push   %edx
  800e27:	6a 01                	push   $0x1
  800e29:	ff 75 e4             	pushl  -0x1c(%ebp)
  800e2c:	50                   	push   %eax
  800e2d:	e8 27 f2 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800e32:	83 c4 10             	add    $0x10,%esp
  800e35:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800e38:	a1 50 52 94 00       	mov    0x945250,%eax
  800e3d:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800e44:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800e47:	74 2f                	je     800e78 <initial_page_allocations+0xa72>
  800e49:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800e50:	a1 50 52 94 00       	mov    0x945250,%eax
  800e55:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800e5c:	a1 50 52 94 00       	mov    0x945250,%eax
  800e61:	83 ec 0c             	sub    $0xc,%esp
  800e64:	52                   	push   %edx
  800e65:	ff 75 e8             	pushl  -0x18(%ebp)
  800e68:	50                   	push   %eax
  800e69:	68 4c 40 80 00       	push   $0x80404c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 84 0f 00 00       	call   801df9 <cprintf_colored>
  800e75:	83 c4 20             	add    $0x20,%esp

			//3 KB
			allocIndex = 11;
  800e78:	c7 05 50 52 94 00 0b 	movl   $0xb,0x945250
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
  800ef8:	a1 48 52 94 00       	mov    0x945248,%eax
  800efd:	01 d0                	add    %edx,%eax
  800eff:	a3 48 52 94 00       	mov    %eax,0x945248
			expectedNumOfTables = 0;
  800f04:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800f0b:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800f0e:	a1 50 52 94 00       	mov    0x945250,%eax
  800f13:	52                   	push   %edx
  800f14:	6a 01                	push   $0x1
  800f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  800f19:	50                   	push   %eax
  800f1a:	e8 3a f1 ff ff       	call   800059 <allocSpaceInPageAlloc>
  800f1f:	83 c4 10             	add    $0x10,%esp
  800f22:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  800f25:	a1 50 52 94 00       	mov    0x945250,%eax
  800f2a:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  800f31:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  800f34:	74 2f                	je     800f65 <initial_page_allocations+0xb5f>
  800f36:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800f3d:	a1 50 52 94 00       	mov    0x945250,%eax
  800f42:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  800f49:	a1 50 52 94 00       	mov    0x945250,%eax
  800f4e:	83 ec 0c             	sub    $0xc,%esp
  800f51:	52                   	push   %edx
  800f52:	ff 75 e8             	pushl  -0x18(%ebp)
  800f55:	50                   	push   %eax
  800f56:	68 4c 40 80 00       	push   $0x80404c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 97 0e 00 00       	call   801df9 <cprintf_colored>
  800f62:	83 c4 20             	add    $0x20,%esp

			//9 KB
			allocIndex = 12;
  800f65:	c7 05 50 52 94 00 0c 	movl   $0xc,0x945250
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
  800fe5:	a1 48 52 94 00       	mov    0x945248,%eax
  800fea:	01 d0                	add    %edx,%eax
  800fec:	a3 48 52 94 00       	mov    %eax,0x945248
			expectedNumOfTables = 0;
  800ff1:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  800ff8:	8b 55 d0             	mov    -0x30(%ebp),%edx
  800ffb:	a1 50 52 94 00       	mov    0x945250,%eax
  801000:	52                   	push   %edx
  801001:	6a 01                	push   $0x1
  801003:	ff 75 e4             	pushl  -0x1c(%ebp)
  801006:	50                   	push   %eax
  801007:	e8 4d f0 ff ff       	call   800059 <allocSpaceInPageAlloc>
  80100c:	83 c4 10             	add    $0x10,%esp
  80100f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  801012:	a1 50 52 94 00       	mov    0x945250,%eax
  801017:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  80101e:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  801021:	74 2f                	je     801052 <initial_page_allocations+0xc4c>
  801023:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80102a:	a1 50 52 94 00       	mov    0x945250,%eax
  80102f:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  801036:	a1 50 52 94 00       	mov    0x945250,%eax
  80103b:	83 ec 0c             	sub    $0xc,%esp
  80103e:	52                   	push   %edx
  80103f:	ff 75 e8             	pushl  -0x18(%ebp)
  801042:	50                   	push   %eax
  801043:	68 4c 40 80 00       	push   $0x80404c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 aa 0d 00 00       	call   801df9 <cprintf_colored>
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
  801066:	68 9e 40 80 00       	push   $0x80409e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 87 0d 00 00       	call   801df9 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 52 94 00 0d 	movl   $0xd,0x945250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 6d 1e 00 00       	call   802ef8 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 ad 1e 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  801096:	89 85 08 ff ff ff    	mov    %eax,-0xf8(%ebp)
		uint32 restOfUHeap = (USER_HEAP_MAX - ACTUAL_PAGE_ALLOC_START) - (totalRequestedSize) ;
  80109c:	a1 48 52 94 00       	mov    0x945248,%eax
  8010a1:	ba 00 00 00 20       	mov    $0x20000000,%edx
  8010a6:	29 c2                	sub    %eax,%edx
  8010a8:	89 d0                	mov    %edx,%eax
  8010aa:	89 85 04 ff ff ff    	mov    %eax,-0xfc(%ebp)
		ptr_allocations[allocIndex] = malloc(restOfUHeap+1);
  8010b0:	8b 1d 50 52 94 00    	mov    0x945250,%ebx
  8010b6:	8b 85 04 ff ff ff    	mov    -0xfc(%ebp),%eax
  8010bc:	40                   	inc    %eax
  8010bd:	83 ec 0c             	sub    $0xc,%esp
  8010c0:	50                   	push   %eax
  8010c1:	e8 5e 1c 00 00       	call   802d24 <malloc>
  8010c6:	83 c4 10             	add    $0x10,%esp
  8010c9:	89 04 9d 20 50 80 00 	mov    %eax,0x805020(,%ebx,4)
		if (ptr_allocations[allocIndex] != NULL) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.1 Allocating insufficient space: should return NULL\n", allocIndex); }
  8010d0:	a1 50 52 94 00       	mov    0x945250,%eax
  8010d5:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  8010dc:	85 c0                	test   %eax,%eax
  8010de:	74 1f                	je     8010ff <initial_page_allocations+0xcf9>
  8010e0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8010e7:	a1 50 52 94 00       	mov    0x945250,%eax
  8010ec:	83 ec 04             	sub    $0x4,%esp
  8010ef:	50                   	push   %eax
  8010f0:	68 bc 40 80 00       	push   $0x8040bc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 fd 0c 00 00       	call   801df9 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 3f 1e 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 52 94 00       	mov    0x945250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 f8 40 80 00       	push   $0x8040f8
  801121:	6a 0c                	push   $0xc
  801123:	e8 d1 0c 00 00       	call   801df9 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 c8 1d 00 00       	call   802ef8 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 52 94 00       	mov    0x945250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 68 41 80 00       	push   $0x804168
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 a5 0c 00 00       	call   801df9 <cprintf_colored>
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
  80117e:	e8 a1 1b 00 00       	call   802d24 <malloc>
  801183:	83 c4 10             	add    $0x10,%esp
  801186:	89 45 ec             	mov    %eax,-0x14(%ebp)
		startBlockVAs[index] = va;
  801189:	8b 45 08             	mov    0x8(%ebp),%eax
  80118c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80118f:	89 14 85 00 52 80 00 	mov    %edx,0x805200(,%eax,4)
		levelOfEachAllocBlock[index] = level;
  801196:	8b 45 10             	mov    0x10(%ebp),%eax
  801199:	88 c2                	mov    %al,%dl
  80119b:	8b 45 08             	mov    0x8(%ebp),%eax
  80119e:	05 00 52 90 00       	add    $0x905200,%eax
  8011a3:	88 10                	mov    %dl,(%eax)
	}

	//fill the entire block
	for (int i = 0; i < size/2; ++i)
  8011a5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8011ac:	eb 1a                	jmp    8011c8 <allocSpaceInBlockAlloc+0x5d>
	{
		startBlockVAs[index][i] = index;
  8011ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b1:	8b 14 85 00 52 80 00 	mov    0x805200(,%eax,4),%edx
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
  8011d9:	8b 04 85 00 52 94 00 	mov    0x945200(,%eax,4),%eax
  8011e0:	8d 50 01             	lea    0x1(%eax),%edx
  8011e3:	8b 45 10             	mov    0x10(%ebp),%eax
  8011e6:	89 14 85 00 52 94 00 	mov    %edx,0x945200(,%eax,4)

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
  801225:	68 b0 41 80 00       	push   $0x8041b0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 c8 0b 00 00       	call   801df9 <cprintf_colored>
  801231:	83 c4 20             	add    $0x20,%esp
	}

	//Check WS
	uint32 expectedVAs[1] = { ROUNDDOWN((uint32)(&(startBlockVAs[index][0])), PAGE_SIZE)} ;
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	8b 04 85 00 52 80 00 	mov    0x805200(,%eax,4),%eax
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
  801256:	e8 28 20 00 00       	call   803283 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 10 42 80 00       	push   $0x804210
  801275:	6a 0c                	push   $0xc
  801277:	e8 7d 0b 00 00       	call   801df9 <cprintf_colored>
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
  801292:	68 00 52 94 00       	push   $0x945200
  801297:	e8 f7 13 00 00       	call   802693 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 52 94 00 00 	movl   $0x0,0x945230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 3c 1c 00 00       	call   802ef8 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 7f 1c 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 54 42 80 00       	push   $0x804254
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 07 0b 00 00       	call   801df9 <cprintf_colored>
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
  801339:	68 8c 42 80 00       	push   $0x80428c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 ab 42 80 00       	push   $0x8042ab
  801348:	e8 b1 07 00 00       	call   801afe <_panic>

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
  801391:	68 c8 42 80 00       	push   $0x8042c8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 ab 42 80 00       	push   $0x8042ab
  8013a0:	e8 59 07 00 00       	call   801afe <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 e8 42 80 00       	push   $0x8042e8
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 45 0a 00 00       	call   801df9 <cprintf_colored>
  8013b4:	83 c4 10             	add    $0x10,%esp
	uint32 numOfRemain32 = 0;
  8013b7:	c7 45 bc 00 00 00 00 	movl   $0x0,-0x44(%ebp)
	uint32 numOfRemain16 = 1;
  8013be:	c7 45 b8 01 00 00 00 	movl   $0x1,-0x48(%ebp)
	if (LIST_SIZE(&freeBlockLists[5]) != numOfRemain32 || LIST_SIZE(&freeBlockLists[4]) != numOfRemain16)
  8013c5:	a1 bc 52 94 00       	mov    0x9452bc,%eax
  8013ca:	3b 45 bc             	cmp    -0x44(%ebp),%eax
  8013cd:	75 0a                	jne    8013d9 <initial_block_allocations+0x155>
  8013cf:	a1 ac 52 94 00       	mov    0x9452ac,%eax
  8013d4:	3b 45 b8             	cmp    -0x48(%ebp),%eax
  8013d7:	74 19                	je     8013f2 <initial_block_allocations+0x16e>
	{
		is_correct = 0;
  8013d9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "initial allocation #1: unexpected list size! check boot-time allocation\n");
  8013e0:	83 ec 08             	sub    $0x8,%esp
  8013e3:	68 40 43 80 00       	push   $0x804340
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 0a 0a 00 00       	call   801df9 <cprintf_colored>
  8013ef:	83 c4 10             	add    $0x10,%esp
	}
	numOfAllocBlocksPerSize[4]++ ;
  8013f2:	a1 10 52 94 00       	mov    0x945210,%eax
  8013f7:	40                   	inc    %eax
  8013f8:	a3 10 52 94 00       	mov    %eax,0x945210
	numOfAllocBlocksPerSize[5]++ ;
  8013fd:	a1 14 52 94 00       	mov    0x945214,%eax
  801402:	40                   	inc    %eax
  801403:	a3 14 52 94 00       	mov    %eax,0x945214
	numOfAllocPages++;
  801408:	a1 30 52 94 00       	mov    0x945230,%eax
  80140d:	40                   	inc    %eax
  80140e:	a3 30 52 94 00       	mov    %eax,0x945230

	if (is_correct) eval += 10;
  801413:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801417:	74 04                	je     80141d <initial_block_allocations+0x199>
  801419:	83 45 f4 0a          	addl   $0xa,-0xc(%ebp)
	//====================================================================//
	/*2: Allocate all remaining blocks from the current page*/
	{
		cprintf_colored(TEXT_cyan, "%~\n	1.2: Allocate all remaining blocks from the current page\n\n") ;
  80141d:	83 ec 08             	sub    $0x8,%esp
  801420:	68 8c 43 80 00       	push   $0x80438c
  801425:	6a 03                	push   $0x3
  801427:	e8 cd 09 00 00       	call   801df9 <cprintf_colored>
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
  80149f:	68 cc 43 80 00       	push   $0x8043cc
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 4e 09 00 00       	call   801df9 <cprintf_colored>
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
  8014e4:	a1 30 52 94 00       	mov    0x945230,%eax
  8014e9:	40                   	inc    %eax
  8014ea:	a3 30 52 94 00       	mov    %eax,0x945230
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
  801552:	a3 34 52 94 00       	mov    %eax,0x945234
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
  801557:	83 ec 08             	sub    $0x8,%esp
  80155a:	68 24 44 80 00       	push   $0x804424
  80155f:	6a 03                	push   $0x3
  801561:	e8 93 08 00 00       	call   801df9 <cprintf_colored>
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
  801586:	05 00 52 90 00       	add    $0x905200,%eax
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
  8015ad:	8b 14 85 00 52 80 00 	mov    0x805200(,%eax,4),%edx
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
  8015fe:	68 4b 44 80 00       	push   $0x80444b
  801603:	6a 0c                	push   $0xc
  801605:	e8 ef 07 00 00       	call   801df9 <cprintf_colored>
  80160a:	83 c4 10             	add    $0x10,%esp
	/*4: Check content of each block */
	numOfAllocBlocks = idx;
	{
		cprintf_colored(TEXT_cyan, "%~	1.4: Check content of each block \n\n") ;
		is_correct = 1;
		for (int b = 0; b < numOfAllocBlocks; ++b)
  80160d:	ff 45 d8             	incl   -0x28(%ebp)
  801610:	a1 34 52 94 00       	mov    0x945234,%eax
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
  80162b:	68 60 44 80 00       	push   $0x804460
  801630:	6a 03                	push   $0x3
  801632:	e8 c2 07 00 00       	call   801df9 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 f6 18 00 00       	call   802f43 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 8c 44 80 00       	push   $0x80448c
  801667:	6a 0c                	push   $0xc
  801669:	e8 8b 07 00 00       	call   801df9 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 7f 18 00 00       	call   802ef8 <sys_calculate_free_frames>
  801679:	29 c3                	sub    %eax,%ebx
  80167b:	89 d8                	mov    %ebx,%eax
  80167d:	89 45 94             	mov    %eax,-0x6c(%ebp)
		int expected =(numOfAllocPages + expectedNumOfTables);
  801680:	a1 30 52 94 00       	mov    0x945230,%eax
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
  8016cd:	68 f8 44 80 00       	push   $0x8044f8
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 20 07 00 00       	call   801df9 <cprintf_colored>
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
#include <inc/lib.h>
#include <user/tst_malloc_helpers.h>


void _main(void)
{
  8016ee:	55                   	push   %ebp
  8016ef:	89 e5                	mov    %esp,%ebp
  8016f1:	57                   	push   %edi
  8016f2:	81 ec 84 00 00 00    	sub    $0x84,%esp
#if USE_KHEAP

	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f8:	a1 38 52 94 00       	mov    0x945238,%eax
  8016fd:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801703:	a1 38 52 94 00       	mov    0x945238,%eax
  801708:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170e:	39 c2                	cmp    %eax,%edx
  801710:	72 14                	jb     801726 <_main+0x38>
			panic("InitialWSError1: Please increase the WS size");
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	68 50 45 80 00       	push   $0x804550
  80171a:	6a 13                	push   $0x13
  80171c:	68 7d 45 80 00       	push   $0x80457d
  801721:	e8 d8 03 00 00       	call   801afe <_panic>
	}
	//	/*Dummy malloc to enforce the UHEAP initializations*/
	//	malloc(0);
	/*=================================================*/
#endif
	uint32 expectedVA = ACTUAL_PAGE_ALLOC_START;
  801726:	c7 45 f4 00 00 00 80 	movl   $0x80000000,-0xc(%ebp)

	//malloc some spaces
	int i, freeFrames, usedDiskPages, expectedNumOfTables ;
	uint32 size = 0;
  80172d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	char* ptr;
	int sums[20] = {0};
  801734:	8d 55 80             	lea    -0x80(%ebp),%edx
  801737:	b9 14 00 00 00       	mov    $0x14,%ecx
  80173c:	b8 00 00 00 00       	mov    $0x0,%eax
  801741:	89 d7                	mov    %edx,%edi
  801743:	f3 ab                	rep stos %eax,%es:(%edi)
	totalRequestedSize = 0;
  801745:	c7 05 48 52 94 00 00 	movl   $0x0,0x945248
  80174c:	00 00 00 

	int eval = 0;
  80174f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
	bool correct ;

	correct = 1;
  801756:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)

	//ALLOCATE ONE SPACE
	{
		//2 MB
		{
			allocIndex = 0;
  80175d:	c7 05 50 52 94 00 00 	movl   $0x0,0x945250
  801764:	00 00 00 
			expectedVA += ROUNDUP(size, PAGE_SIZE);
  801767:	c7 45 e4 00 10 00 00 	movl   $0x1000,-0x1c(%ebp)
  80176e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801771:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801774:	01 d0                	add    %edx,%eax
  801776:	48                   	dec    %eax
  801777:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80177a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80177d:	ba 00 00 00 00       	mov    $0x0,%edx
  801782:	f7 75 e4             	divl   -0x1c(%ebp)
  801785:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801788:	29 d0                	sub    %edx,%eax
  80178a:	01 45 f4             	add    %eax,-0xc(%ebp)
			size = 2*Mega - kilo;
  80178d:	c7 45 f0 00 fc 1f 00 	movl   $0x1ffc00,-0x10(%ebp)
			totalRequestedSize += ROUNDUP(size, PAGE_SIZE);
  801794:	c7 45 dc 00 10 00 00 	movl   $0x1000,-0x24(%ebp)
  80179b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80179e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017a1:	01 d0                	add    %edx,%eax
  8017a3:	48                   	dec    %eax
  8017a4:	89 45 d8             	mov    %eax,-0x28(%ebp)
  8017a7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017aa:	ba 00 00 00 00       	mov    $0x0,%edx
  8017af:	f7 75 dc             	divl   -0x24(%ebp)
  8017b2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8017b5:	29 d0                	sub    %edx,%eax
  8017b7:	89 c2                	mov    %eax,%edx
  8017b9:	a1 48 52 94 00       	mov    0x945248,%eax
  8017be:	01 d0                	add    %edx,%eax
  8017c0:	a3 48 52 94 00       	mov    %eax,0x945248
			expectedNumOfTables = 1;
  8017c5:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8017cc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8017cf:	a1 50 52 94 00       	mov    0x945250,%eax
  8017d4:	52                   	push   %edx
  8017d5:	6a 01                	push   $0x1
  8017d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8017da:	50                   	push   %eax
  8017db:	e8 79 e8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8017e0:	83 c4 10             	add    $0x10,%esp
  8017e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8017e6:	a1 50 52 94 00       	mov    0x945250,%eax
  8017eb:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  8017f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8017f5:	74 2f                	je     801826 <_main+0x138>
  8017f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017fe:	a1 50 52 94 00       	mov    0x945250,%eax
  801803:	8b 14 85 20 50 80 00 	mov    0x805020(,%eax,4),%edx
  80180a:	a1 50 52 94 00       	mov    0x945250,%eax
  80180f:	83 ec 0c             	sub    $0xc,%esp
  801812:	52                   	push   %edx
  801813:	ff 75 f4             	pushl  -0xc(%ebp)
  801816:	50                   	push   %eax
  801817:	68 4c 40 80 00       	push   $0x80404c
  80181c:	6a 0c                	push   $0xc
  80181e:	e8 d6 05 00 00       	call   801df9 <cprintf_colored>
  801823:	83 c4 20             	add    $0x20,%esp

	//FREE IT
	{
		//Free 2 MB
		{
			correct = freeSpaceInPageAlloc(0, 1);
  801826:	83 ec 08             	sub    $0x8,%esp
  801829:	6a 01                	push   $0x1
  80182b:	6a 00                	push   $0x0
  80182d:	e8 6f ea ff ff       	call   8002a1 <freeSpaceInPageAlloc>
  801832:	83 c4 10             	add    $0x10,%esp
  801835:	89 45 e8             	mov    %eax,-0x18(%ebp)
		}
	}
	if (!correct)
  801838:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80183c:	74 3e                	je     80187c <_main+0x18e>
	{
		return;
	}

	inctst(); //to ensure that it reached here
  80183e:	e8 85 19 00 00       	call   8031c8 <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 99 19 00 00       	call   8031e2 <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 50 52 94 00       	mov    0x945250,%eax
  801853:	8b 04 85 20 50 80 00 	mov    0x805020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[0] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801863:	e8 60 19 00 00       	call   8031c8 <inctst>
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
  801868:	83 ec 04             	sub    $0x4,%esp
  80186b:	68 98 45 80 00       	push   $0x804598
  801870:	6a 4c                	push   $0x4c
  801872:	68 7d 45 80 00       	push   $0x80457d
  801877:	e8 82 02 00 00       	call   801afe <_panic>
			correct = freeSpaceInPageAlloc(0, 1);
		}
	}
	if (!correct)
	{
		return;
  80187c:	90                   	nop
		inctst();
		panic("tst_free_1_slave2 failed: The env must be killed and shouldn't return here.");
	}

	return;
}
  80187d:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801880:	c9                   	leave  
  801881:	c3                   	ret    

00801882 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801882:	55                   	push   %ebp
  801883:	89 e5                	mov    %esp,%ebp
  801885:	57                   	push   %edi
  801886:	56                   	push   %esi
  801887:	53                   	push   %ebx
  801888:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80188e:	e8 2d 18 00 00       	call   8030c0 <sys_getenvindex>
  801893:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801896:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801899:	89 d0                	mov    %edx,%eax
  80189b:	c1 e0 03             	shl    $0x3,%eax
  80189e:	01 d0                	add    %edx,%eax
  8018a0:	c1 e0 06             	shl    $0x6,%eax
  8018a3:	01 d0                	add    %edx,%eax
  8018a5:	c1 e0 03             	shl    $0x3,%eax
  8018a8:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8018ad:	a3 38 52 94 00       	mov    %eax,0x945238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8018b2:	a1 38 52 94 00       	mov    0x945238,%eax
  8018b7:	8a 40 10             	mov    0x10(%eax),%al
  8018ba:	84 c0                	test   %al,%al
  8018bc:	74 0d                	je     8018cb <libmain+0x49>
		binaryname = myEnv->prog_name;
  8018be:	a1 38 52 94 00       	mov    0x945238,%eax
  8018c3:	83 c0 10             	add    $0x10,%eax
  8018c6:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8018cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cf:	7e 0a                	jle    8018db <libmain+0x59>
		binaryname = argv[0];
  8018d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d4:	8b 00                	mov    (%eax),%eax
  8018d6:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8018db:	83 ec 08             	sub    $0x8,%esp
  8018de:	ff 75 0c             	pushl  0xc(%ebp)
  8018e1:	ff 75 08             	pushl  0x8(%ebp)
  8018e4:	e8 05 fe ff ff       	call   8016ee <_main>
  8018e9:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8018ec:	a1 00 50 80 00       	mov    0x805000,%eax
  8018f1:	85 c0                	test   %eax,%eax
  8018f3:	0f 84 d3 01 00 00    	je     801acc <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018f9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8018ff:	bb 5f 47 80 00       	mov    $0x80475f,%ebx
  801904:	ba 0e 00 00 00       	mov    $0xe,%edx
  801909:	89 c7                	mov    %eax,%edi
  80190b:	89 de                	mov    %ebx,%esi
  80190d:	89 d1                	mov    %edx,%ecx
  80190f:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801911:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801917:	b9 56 00 00 00       	mov    $0x56,%ecx
  80191c:	b0 00                	mov    $0x0,%al
  80191e:	89 d7                	mov    %edx,%edi
  801920:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801922:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801929:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80192c:	83 ec 08             	sub    $0x8,%esp
  80192f:	50                   	push   %eax
  801930:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801936:	50                   	push   %eax
  801937:	e8 84 19 00 00       	call   8032c0 <sys_utilities>
  80193c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80193f:	e8 04 15 00 00       	call   802e48 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801944:	83 ec 0c             	sub    $0xc,%esp
  801947:	68 fc 45 80 00       	push   $0x8045fc
  80194c:	e8 7b 04 00 00       	call   801dcc <cprintf>
  801951:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801954:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801957:	85 c0                	test   %eax,%eax
  801959:	74 58                	je     8019b3 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80195b:	e8 7e 19 00 00       	call   8032de <sys_get_optimal_num_faults>
  801960:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801963:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801969:	bb c3 47 80 00       	mov    $0x8047c3,%ebx
  80196e:	ba 11 00 00 00       	mov    $0x11,%edx
  801973:	89 c7                	mov    %eax,%edi
  801975:	89 de                	mov    %ebx,%esi
  801977:	89 d1                	mov    %edx,%ecx
  801979:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80197b:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80197e:	b9 53 00 00 00       	mov    $0x53,%ecx
  801983:	b0 00                	mov    $0x0,%al
  801985:	89 d7                	mov    %edx,%edi
  801987:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801989:	83 ec 08             	sub    $0x8,%esp
  80198c:	ff 75 dc             	pushl  -0x24(%ebp)
  80198f:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801995:	50                   	push   %eax
  801996:	e8 25 19 00 00       	call   8032c0 <sys_utilities>
  80199b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80199e:	83 ec 08             	sub    $0x8,%esp
  8019a1:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a4:	68 24 46 80 00       	push   $0x804624
  8019a9:	e8 1e 04 00 00       	call   801dcc <cprintf>
  8019ae:	83 c4 10             	add    $0x10,%esp
  8019b1:	eb 59                	jmp    801a0c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b3:	a1 38 52 94 00       	mov    0x945238,%eax
  8019b8:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8019be:	a1 38 52 94 00       	mov    0x945238,%eax
  8019c3:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8019c9:	83 ec 04             	sub    $0x4,%esp
  8019cc:	52                   	push   %edx
  8019cd:	50                   	push   %eax
  8019ce:	68 48 46 80 00       	push   $0x804648
  8019d3:	e8 f4 03 00 00       	call   801dcc <cprintf>
  8019d8:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019db:	a1 38 52 94 00       	mov    0x945238,%eax
  8019e0:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8019e6:	a1 38 52 94 00       	mov    0x945238,%eax
  8019eb:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8019f1:	a1 38 52 94 00       	mov    0x945238,%eax
  8019f6:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8019fc:	51                   	push   %ecx
  8019fd:	52                   	push   %edx
  8019fe:	50                   	push   %eax
  8019ff:	68 74 46 80 00       	push   $0x804674
  801a04:	e8 c3 03 00 00       	call   801dcc <cprintf>
  801a09:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801a0c:	a1 38 52 94 00       	mov    0x945238,%eax
  801a11:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801a17:	83 ec 08             	sub    $0x8,%esp
  801a1a:	50                   	push   %eax
  801a1b:	68 d1 46 80 00       	push   $0x8046d1
  801a20:	e8 a7 03 00 00       	call   801dcc <cprintf>
  801a25:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801a28:	83 ec 0c             	sub    $0xc,%esp
  801a2b:	68 ea 46 80 00       	push   $0x8046ea
  801a30:	e8 97 03 00 00       	call   801dcc <cprintf>
  801a35:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a38:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801a3f:	eb 28                	jmp    801a69 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801a41:	a1 38 52 94 00       	mov    0x945238,%eax
  801a46:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a49:	81 c2 74 04 00 00    	add    $0x474,%edx
  801a4f:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801a52:	83 ec 04             	sub    $0x4,%esp
  801a55:	50                   	push   %eax
  801a56:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a59:	68 06 47 80 00       	push   $0x804706
  801a5e:	e8 69 03 00 00       	call   801dcc <cprintf>
  801a63:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a66:	ff 45 e4             	incl   -0x1c(%ebp)
  801a69:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801a6d:	7e d2                	jle    801a41 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a6f:	83 ec 0c             	sub    $0xc,%esp
  801a72:	68 15 47 80 00       	push   $0x804715
  801a77:	e8 50 03 00 00       	call   801dcc <cprintf>
  801a7c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801a7f:	a1 38 52 94 00       	mov    0x945238,%eax
  801a84:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801a8a:	83 ec 08             	sub    $0x8,%esp
  801a8d:	50                   	push   %eax
  801a8e:	68 1c 47 80 00       	push   $0x80471c
  801a93:	e8 34 03 00 00       	call   801dcc <cprintf>
  801a98:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801a9b:	a1 38 52 94 00       	mov    0x945238,%eax
  801aa0:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801aa6:	83 ec 08             	sub    $0x8,%esp
  801aa9:	50                   	push   %eax
  801aaa:	68 3c 47 80 00       	push   $0x80473c
  801aaf:	e8 18 03 00 00       	call   801dcc <cprintf>
  801ab4:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ab7:	83 ec 0c             	sub    $0xc,%esp
  801aba:	68 fc 45 80 00       	push   $0x8045fc
  801abf:	e8 08 03 00 00       	call   801dcc <cprintf>
  801ac4:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ac7:	e8 96 13 00 00       	call   802e62 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801acc:	e8 1f 00 00 00       	call   801af0 <exit>
}
  801ad1:	90                   	nop
  801ad2:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ad5:	5b                   	pop    %ebx
  801ad6:	5e                   	pop    %esi
  801ad7:	5f                   	pop    %edi
  801ad8:	5d                   	pop    %ebp
  801ad9:	c3                   	ret    

00801ada <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801ada:	55                   	push   %ebp
  801adb:	89 e5                	mov    %esp,%ebp
  801add:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ae0:	83 ec 0c             	sub    $0xc,%esp
  801ae3:	6a 00                	push   $0x0
  801ae5:	e8 a2 15 00 00       	call   80308c <sys_destroy_env>
  801aea:	83 c4 10             	add    $0x10,%esp
}
  801aed:	90                   	nop
  801aee:	c9                   	leave  
  801aef:	c3                   	ret    

00801af0 <exit>:

void
exit(void)
{
  801af0:	55                   	push   %ebp
  801af1:	89 e5                	mov    %esp,%ebp
  801af3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801af6:	e8 f7 15 00 00       	call   8030f2 <sys_exit_env>
}
  801afb:	90                   	nop
  801afc:	c9                   	leave  
  801afd:	c3                   	ret    

00801afe <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801afe:	55                   	push   %ebp
  801aff:	89 e5                	mov    %esp,%ebp
  801b01:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b04:	8d 45 10             	lea    0x10(%ebp),%eax
  801b07:	83 c0 04             	add    $0x4,%eax
  801b0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b0d:	a1 28 53 94 00       	mov    0x945328,%eax
  801b12:	85 c0                	test   %eax,%eax
  801b14:	74 16                	je     801b2c <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b16:	a1 28 53 94 00       	mov    0x945328,%eax
  801b1b:	83 ec 08             	sub    $0x8,%esp
  801b1e:	50                   	push   %eax
  801b1f:	68 28 48 80 00       	push   $0x804828
  801b24:	e8 a3 02 00 00       	call   801dcc <cprintf>
  801b29:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b2c:	a1 04 50 80 00       	mov    0x805004,%eax
  801b31:	83 ec 0c             	sub    $0xc,%esp
  801b34:	ff 75 0c             	pushl  0xc(%ebp)
  801b37:	ff 75 08             	pushl  0x8(%ebp)
  801b3a:	50                   	push   %eax
  801b3b:	68 30 48 80 00       	push   $0x804830
  801b40:	6a 74                	push   $0x74
  801b42:	e8 b2 02 00 00       	call   801df9 <cprintf_colored>
  801b47:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b4a:	8b 45 10             	mov    0x10(%ebp),%eax
  801b4d:	83 ec 08             	sub    $0x8,%esp
  801b50:	ff 75 f4             	pushl  -0xc(%ebp)
  801b53:	50                   	push   %eax
  801b54:	e8 04 02 00 00       	call   801d5d <vcprintf>
  801b59:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b5c:	83 ec 08             	sub    $0x8,%esp
  801b5f:	6a 00                	push   $0x0
  801b61:	68 58 48 80 00       	push   $0x804858
  801b66:	e8 f2 01 00 00       	call   801d5d <vcprintf>
  801b6b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b6e:	e8 7d ff ff ff       	call   801af0 <exit>

	// should not return here
	while (1) ;
  801b73:	eb fe                	jmp    801b73 <_panic+0x75>

00801b75 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b75:	55                   	push   %ebp
  801b76:	89 e5                	mov    %esp,%ebp
  801b78:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b7b:	a1 38 52 94 00       	mov    0x945238,%eax
  801b80:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801b86:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b89:	39 c2                	cmp    %eax,%edx
  801b8b:	74 14                	je     801ba1 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b8d:	83 ec 04             	sub    $0x4,%esp
  801b90:	68 5c 48 80 00       	push   $0x80485c
  801b95:	6a 26                	push   $0x26
  801b97:	68 a8 48 80 00       	push   $0x8048a8
  801b9c:	e8 5d ff ff ff       	call   801afe <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ba1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801ba8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801baf:	e9 c5 00 00 00       	jmp    801c79 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bb4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bb7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc1:	01 d0                	add    %edx,%eax
  801bc3:	8b 00                	mov    (%eax),%eax
  801bc5:	85 c0                	test   %eax,%eax
  801bc7:	75 08                	jne    801bd1 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bc9:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bcc:	e9 a5 00 00 00       	jmp    801c76 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bd1:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bd8:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801bdf:	eb 69                	jmp    801c4a <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801be1:	a1 38 52 94 00       	mov    0x945238,%eax
  801be6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bec:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bef:	89 d0                	mov    %edx,%eax
  801bf1:	01 c0                	add    %eax,%eax
  801bf3:	01 d0                	add    %edx,%eax
  801bf5:	c1 e0 03             	shl    $0x3,%eax
  801bf8:	01 c8                	add    %ecx,%eax
  801bfa:	8a 40 04             	mov    0x4(%eax),%al
  801bfd:	84 c0                	test   %al,%al
  801bff:	75 46                	jne    801c47 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c01:	a1 38 52 94 00       	mov    0x945238,%eax
  801c06:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c0c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c0f:	89 d0                	mov    %edx,%eax
  801c11:	01 c0                	add    %eax,%eax
  801c13:	01 d0                	add    %edx,%eax
  801c15:	c1 e0 03             	shl    $0x3,%eax
  801c18:	01 c8                	add    %ecx,%eax
  801c1a:	8b 00                	mov    (%eax),%eax
  801c1c:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c1f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c22:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c27:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c2c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c33:	8b 45 08             	mov    0x8(%ebp),%eax
  801c36:	01 c8                	add    %ecx,%eax
  801c38:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c3a:	39 c2                	cmp    %eax,%edx
  801c3c:	75 09                	jne    801c47 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c3e:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c45:	eb 15                	jmp    801c5c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c47:	ff 45 e8             	incl   -0x18(%ebp)
  801c4a:	a1 38 52 94 00       	mov    0x945238,%eax
  801c4f:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c55:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c58:	39 c2                	cmp    %eax,%edx
  801c5a:	77 85                	ja     801be1 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c5c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c60:	75 14                	jne    801c76 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c62:	83 ec 04             	sub    $0x4,%esp
  801c65:	68 b4 48 80 00       	push   $0x8048b4
  801c6a:	6a 3a                	push   $0x3a
  801c6c:	68 a8 48 80 00       	push   $0x8048a8
  801c71:	e8 88 fe ff ff       	call   801afe <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c76:	ff 45 f0             	incl   -0x10(%ebp)
  801c79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c7c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c7f:	0f 8c 2f ff ff ff    	jl     801bb4 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c85:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c8c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c93:	eb 26                	jmp    801cbb <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c95:	a1 38 52 94 00       	mov    0x945238,%eax
  801c9a:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ca0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ca3:	89 d0                	mov    %edx,%eax
  801ca5:	01 c0                	add    %eax,%eax
  801ca7:	01 d0                	add    %edx,%eax
  801ca9:	c1 e0 03             	shl    $0x3,%eax
  801cac:	01 c8                	add    %ecx,%eax
  801cae:	8a 40 04             	mov    0x4(%eax),%al
  801cb1:	3c 01                	cmp    $0x1,%al
  801cb3:	75 03                	jne    801cb8 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cb5:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cb8:	ff 45 e0             	incl   -0x20(%ebp)
  801cbb:	a1 38 52 94 00       	mov    0x945238,%eax
  801cc0:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801cc6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cc9:	39 c2                	cmp    %eax,%edx
  801ccb:	77 c8                	ja     801c95 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801ccd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd0:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cd3:	74 14                	je     801ce9 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cd5:	83 ec 04             	sub    $0x4,%esp
  801cd8:	68 08 49 80 00       	push   $0x804908
  801cdd:	6a 44                	push   $0x44
  801cdf:	68 a8 48 80 00       	push   $0x8048a8
  801ce4:	e8 15 fe ff ff       	call   801afe <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801ce9:	90                   	nop
  801cea:	c9                   	leave  
  801ceb:	c3                   	ret    

00801cec <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cec:	55                   	push   %ebp
  801ced:	89 e5                	mov    %esp,%ebp
  801cef:	53                   	push   %ebx
  801cf0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf6:	8b 00                	mov    (%eax),%eax
  801cf8:	8d 48 01             	lea    0x1(%eax),%ecx
  801cfb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cfe:	89 0a                	mov    %ecx,(%edx)
  801d00:	8b 55 08             	mov    0x8(%ebp),%edx
  801d03:	88 d1                	mov    %dl,%cl
  801d05:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d08:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801d0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0f:	8b 00                	mov    (%eax),%eax
  801d11:	3d ff 00 00 00       	cmp    $0xff,%eax
  801d16:	75 30                	jne    801d48 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801d18:	8b 15 2c 53 94 00    	mov    0x94532c,%edx
  801d1e:	a0 40 52 94 00       	mov    0x945240,%al
  801d23:	0f b6 c0             	movzbl %al,%eax
  801d26:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d29:	8b 09                	mov    (%ecx),%ecx
  801d2b:	89 cb                	mov    %ecx,%ebx
  801d2d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d30:	83 c1 08             	add    $0x8,%ecx
  801d33:	52                   	push   %edx
  801d34:	50                   	push   %eax
  801d35:	53                   	push   %ebx
  801d36:	51                   	push   %ecx
  801d37:	e8 c8 10 00 00       	call   802e04 <sys_cputs>
  801d3c:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d3f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d42:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d48:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4b:	8b 40 04             	mov    0x4(%eax),%eax
  801d4e:	8d 50 01             	lea    0x1(%eax),%edx
  801d51:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d54:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d57:	90                   	nop
  801d58:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d5b:	c9                   	leave  
  801d5c:	c3                   	ret    

00801d5d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d5d:	55                   	push   %ebp
  801d5e:	89 e5                	mov    %esp,%ebp
  801d60:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d66:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d6d:	00 00 00 
	b.cnt = 0;
  801d70:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d77:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d7a:	ff 75 0c             	pushl  0xc(%ebp)
  801d7d:	ff 75 08             	pushl  0x8(%ebp)
  801d80:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d86:	50                   	push   %eax
  801d87:	68 ec 1c 80 00       	push   $0x801cec
  801d8c:	e8 5a 02 00 00       	call   801feb <vprintfmt>
  801d91:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d94:	8b 15 2c 53 94 00    	mov    0x94532c,%edx
  801d9a:	a0 40 52 94 00       	mov    0x945240,%al
  801d9f:	0f b6 c0             	movzbl %al,%eax
  801da2:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801da8:	52                   	push   %edx
  801da9:	50                   	push   %eax
  801daa:	51                   	push   %ecx
  801dab:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801db1:	83 c0 08             	add    $0x8,%eax
  801db4:	50                   	push   %eax
  801db5:	e8 4a 10 00 00       	call   802e04 <sys_cputs>
  801dba:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801dbd:	c6 05 40 52 94 00 00 	movb   $0x0,0x945240
	return b.cnt;
  801dc4:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801dca:	c9                   	leave  
  801dcb:	c3                   	ret    

00801dcc <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801dcc:	55                   	push   %ebp
  801dcd:	89 e5                	mov    %esp,%ebp
  801dcf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dd2:	c6 05 40 52 94 00 01 	movb   $0x1,0x945240
	va_start(ap, fmt);
  801dd9:	8d 45 0c             	lea    0xc(%ebp),%eax
  801ddc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801ddf:	8b 45 08             	mov    0x8(%ebp),%eax
  801de2:	83 ec 08             	sub    $0x8,%esp
  801de5:	ff 75 f4             	pushl  -0xc(%ebp)
  801de8:	50                   	push   %eax
  801de9:	e8 6f ff ff ff       	call   801d5d <vcprintf>
  801dee:	83 c4 10             	add    $0x10,%esp
  801df1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801df4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801df7:	c9                   	leave  
  801df8:	c3                   	ret    

00801df9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801df9:	55                   	push   %ebp
  801dfa:	89 e5                	mov    %esp,%ebp
  801dfc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dff:	c6 05 40 52 94 00 01 	movb   $0x1,0x945240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801e06:	8b 45 08             	mov    0x8(%ebp),%eax
  801e09:	c1 e0 08             	shl    $0x8,%eax
  801e0c:	a3 2c 53 94 00       	mov    %eax,0x94532c
	va_start(ap, fmt);
  801e11:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e14:	83 c0 04             	add    $0x4,%eax
  801e17:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e1d:	83 ec 08             	sub    $0x8,%esp
  801e20:	ff 75 f4             	pushl  -0xc(%ebp)
  801e23:	50                   	push   %eax
  801e24:	e8 34 ff ff ff       	call   801d5d <vcprintf>
  801e29:	83 c4 10             	add    $0x10,%esp
  801e2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e2f:	c7 05 2c 53 94 00 00 	movl   $0x700,0x94532c
  801e36:	07 00 00 

	return cnt;
  801e39:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
  801e41:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e44:	e8 ff 0f 00 00       	call   802e48 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e49:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e52:	83 ec 08             	sub    $0x8,%esp
  801e55:	ff 75 f4             	pushl  -0xc(%ebp)
  801e58:	50                   	push   %eax
  801e59:	e8 ff fe ff ff       	call   801d5d <vcprintf>
  801e5e:	83 c4 10             	add    $0x10,%esp
  801e61:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e64:	e8 f9 0f 00 00       	call   802e62 <sys_unlock_cons>
	return cnt;
  801e69:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e6c:	c9                   	leave  
  801e6d:	c3                   	ret    

00801e6e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e6e:	55                   	push   %ebp
  801e6f:	89 e5                	mov    %esp,%ebp
  801e71:	53                   	push   %ebx
  801e72:	83 ec 14             	sub    $0x14,%esp
  801e75:	8b 45 10             	mov    0x10(%ebp),%eax
  801e78:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e7b:	8b 45 14             	mov    0x14(%ebp),%eax
  801e7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e81:	8b 45 18             	mov    0x18(%ebp),%eax
  801e84:	ba 00 00 00 00       	mov    $0x0,%edx
  801e89:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e8c:	77 55                	ja     801ee3 <printnum+0x75>
  801e8e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e91:	72 05                	jb     801e98 <printnum+0x2a>
  801e93:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e96:	77 4b                	ja     801ee3 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e98:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801e9b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801e9e:	8b 45 18             	mov    0x18(%ebp),%eax
  801ea1:	ba 00 00 00 00       	mov    $0x0,%edx
  801ea6:	52                   	push   %edx
  801ea7:	50                   	push   %eax
  801ea8:	ff 75 f4             	pushl  -0xc(%ebp)
  801eab:	ff 75 f0             	pushl  -0x10(%ebp)
  801eae:	e8 c5 1b 00 00       	call   803a78 <__udivdi3>
  801eb3:	83 c4 10             	add    $0x10,%esp
  801eb6:	83 ec 04             	sub    $0x4,%esp
  801eb9:	ff 75 20             	pushl  0x20(%ebp)
  801ebc:	53                   	push   %ebx
  801ebd:	ff 75 18             	pushl  0x18(%ebp)
  801ec0:	52                   	push   %edx
  801ec1:	50                   	push   %eax
  801ec2:	ff 75 0c             	pushl  0xc(%ebp)
  801ec5:	ff 75 08             	pushl  0x8(%ebp)
  801ec8:	e8 a1 ff ff ff       	call   801e6e <printnum>
  801ecd:	83 c4 20             	add    $0x20,%esp
  801ed0:	eb 1a                	jmp    801eec <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801ed2:	83 ec 08             	sub    $0x8,%esp
  801ed5:	ff 75 0c             	pushl  0xc(%ebp)
  801ed8:	ff 75 20             	pushl  0x20(%ebp)
  801edb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ede:	ff d0                	call   *%eax
  801ee0:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ee3:	ff 4d 1c             	decl   0x1c(%ebp)
  801ee6:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801eea:	7f e6                	jg     801ed2 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801eec:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801eef:	bb 00 00 00 00       	mov    $0x0,%ebx
  801ef4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ef7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801efa:	53                   	push   %ebx
  801efb:	51                   	push   %ecx
  801efc:	52                   	push   %edx
  801efd:	50                   	push   %eax
  801efe:	e8 85 1c 00 00       	call   803b88 <__umoddi3>
  801f03:	83 c4 10             	add    $0x10,%esp
  801f06:	05 74 4b 80 00       	add    $0x804b74,%eax
  801f0b:	8a 00                	mov    (%eax),%al
  801f0d:	0f be c0             	movsbl %al,%eax
  801f10:	83 ec 08             	sub    $0x8,%esp
  801f13:	ff 75 0c             	pushl  0xc(%ebp)
  801f16:	50                   	push   %eax
  801f17:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1a:	ff d0                	call   *%eax
  801f1c:	83 c4 10             	add    $0x10,%esp
}
  801f1f:	90                   	nop
  801f20:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f23:	c9                   	leave  
  801f24:	c3                   	ret    

00801f25 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f25:	55                   	push   %ebp
  801f26:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f28:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f2c:	7e 1c                	jle    801f4a <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f31:	8b 00                	mov    (%eax),%eax
  801f33:	8d 50 08             	lea    0x8(%eax),%edx
  801f36:	8b 45 08             	mov    0x8(%ebp),%eax
  801f39:	89 10                	mov    %edx,(%eax)
  801f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3e:	8b 00                	mov    (%eax),%eax
  801f40:	83 e8 08             	sub    $0x8,%eax
  801f43:	8b 50 04             	mov    0x4(%eax),%edx
  801f46:	8b 00                	mov    (%eax),%eax
  801f48:	eb 40                	jmp    801f8a <getuint+0x65>
	else if (lflag)
  801f4a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f4e:	74 1e                	je     801f6e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f50:	8b 45 08             	mov    0x8(%ebp),%eax
  801f53:	8b 00                	mov    (%eax),%eax
  801f55:	8d 50 04             	lea    0x4(%eax),%edx
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	89 10                	mov    %edx,(%eax)
  801f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f60:	8b 00                	mov    (%eax),%eax
  801f62:	83 e8 04             	sub    $0x4,%eax
  801f65:	8b 00                	mov    (%eax),%eax
  801f67:	ba 00 00 00 00       	mov    $0x0,%edx
  801f6c:	eb 1c                	jmp    801f8a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f6e:	8b 45 08             	mov    0x8(%ebp),%eax
  801f71:	8b 00                	mov    (%eax),%eax
  801f73:	8d 50 04             	lea    0x4(%eax),%edx
  801f76:	8b 45 08             	mov    0x8(%ebp),%eax
  801f79:	89 10                	mov    %edx,(%eax)
  801f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7e:	8b 00                	mov    (%eax),%eax
  801f80:	83 e8 04             	sub    $0x4,%eax
  801f83:	8b 00                	mov    (%eax),%eax
  801f85:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f8a:	5d                   	pop    %ebp
  801f8b:	c3                   	ret    

00801f8c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f8c:	55                   	push   %ebp
  801f8d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f8f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f93:	7e 1c                	jle    801fb1 <getint+0x25>
		return va_arg(*ap, long long);
  801f95:	8b 45 08             	mov    0x8(%ebp),%eax
  801f98:	8b 00                	mov    (%eax),%eax
  801f9a:	8d 50 08             	lea    0x8(%eax),%edx
  801f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa0:	89 10                	mov    %edx,(%eax)
  801fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa5:	8b 00                	mov    (%eax),%eax
  801fa7:	83 e8 08             	sub    $0x8,%eax
  801faa:	8b 50 04             	mov    0x4(%eax),%edx
  801fad:	8b 00                	mov    (%eax),%eax
  801faf:	eb 38                	jmp    801fe9 <getint+0x5d>
	else if (lflag)
  801fb1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801fb5:	74 1a                	je     801fd1 <getint+0x45>
		return va_arg(*ap, long);
  801fb7:	8b 45 08             	mov    0x8(%ebp),%eax
  801fba:	8b 00                	mov    (%eax),%eax
  801fbc:	8d 50 04             	lea    0x4(%eax),%edx
  801fbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc2:	89 10                	mov    %edx,(%eax)
  801fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc7:	8b 00                	mov    (%eax),%eax
  801fc9:	83 e8 04             	sub    $0x4,%eax
  801fcc:	8b 00                	mov    (%eax),%eax
  801fce:	99                   	cltd   
  801fcf:	eb 18                	jmp    801fe9 <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fd1:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd4:	8b 00                	mov    (%eax),%eax
  801fd6:	8d 50 04             	lea    0x4(%eax),%edx
  801fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdc:	89 10                	mov    %edx,(%eax)
  801fde:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe1:	8b 00                	mov    (%eax),%eax
  801fe3:	83 e8 04             	sub    $0x4,%eax
  801fe6:	8b 00                	mov    (%eax),%eax
  801fe8:	99                   	cltd   
}
  801fe9:	5d                   	pop    %ebp
  801fea:	c3                   	ret    

00801feb <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801feb:	55                   	push   %ebp
  801fec:	89 e5                	mov    %esp,%ebp
  801fee:	56                   	push   %esi
  801fef:	53                   	push   %ebx
  801ff0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff3:	eb 17                	jmp    80200c <vprintfmt+0x21>
			if (ch == '\0')
  801ff5:	85 db                	test   %ebx,%ebx
  801ff7:	0f 84 c1 03 00 00    	je     8023be <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  801ffd:	83 ec 08             	sub    $0x8,%esp
  802000:	ff 75 0c             	pushl  0xc(%ebp)
  802003:	53                   	push   %ebx
  802004:	8b 45 08             	mov    0x8(%ebp),%eax
  802007:	ff d0                	call   *%eax
  802009:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80200c:	8b 45 10             	mov    0x10(%ebp),%eax
  80200f:	8d 50 01             	lea    0x1(%eax),%edx
  802012:	89 55 10             	mov    %edx,0x10(%ebp)
  802015:	8a 00                	mov    (%eax),%al
  802017:	0f b6 d8             	movzbl %al,%ebx
  80201a:	83 fb 25             	cmp    $0x25,%ebx
  80201d:	75 d6                	jne    801ff5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  80201f:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802023:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80202a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802031:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802038:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  80203f:	8b 45 10             	mov    0x10(%ebp),%eax
  802042:	8d 50 01             	lea    0x1(%eax),%edx
  802045:	89 55 10             	mov    %edx,0x10(%ebp)
  802048:	8a 00                	mov    (%eax),%al
  80204a:	0f b6 d8             	movzbl %al,%ebx
  80204d:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802050:	83 f8 5b             	cmp    $0x5b,%eax
  802053:	0f 87 3d 03 00 00    	ja     802396 <vprintfmt+0x3ab>
  802059:	8b 04 85 98 4b 80 00 	mov    0x804b98(,%eax,4),%eax
  802060:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802062:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802066:	eb d7                	jmp    80203f <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802068:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80206c:	eb d1                	jmp    80203f <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80206e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802075:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802078:	89 d0                	mov    %edx,%eax
  80207a:	c1 e0 02             	shl    $0x2,%eax
  80207d:	01 d0                	add    %edx,%eax
  80207f:	01 c0                	add    %eax,%eax
  802081:	01 d8                	add    %ebx,%eax
  802083:	83 e8 30             	sub    $0x30,%eax
  802086:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  802089:	8b 45 10             	mov    0x10(%ebp),%eax
  80208c:	8a 00                	mov    (%eax),%al
  80208e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802091:	83 fb 2f             	cmp    $0x2f,%ebx
  802094:	7e 3e                	jle    8020d4 <vprintfmt+0xe9>
  802096:	83 fb 39             	cmp    $0x39,%ebx
  802099:	7f 39                	jg     8020d4 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80209b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  80209e:	eb d5                	jmp    802075 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8020a0:	8b 45 14             	mov    0x14(%ebp),%eax
  8020a3:	83 c0 04             	add    $0x4,%eax
  8020a6:	89 45 14             	mov    %eax,0x14(%ebp)
  8020a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8020ac:	83 e8 04             	sub    $0x4,%eax
  8020af:	8b 00                	mov    (%eax),%eax
  8020b1:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8020b4:	eb 1f                	jmp    8020d5 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8020b6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020ba:	79 83                	jns    80203f <vprintfmt+0x54>
				width = 0;
  8020bc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020c3:	e9 77 ff ff ff       	jmp    80203f <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020c8:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020cf:	e9 6b ff ff ff       	jmp    80203f <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020d4:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020d5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020d9:	0f 89 60 ff ff ff    	jns    80203f <vprintfmt+0x54>
				width = precision, precision = -1;
  8020df:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020e5:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020ec:	e9 4e ff ff ff       	jmp    80203f <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020f1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020f4:	e9 46 ff ff ff       	jmp    80203f <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8020fc:	83 c0 04             	add    $0x4,%eax
  8020ff:	89 45 14             	mov    %eax,0x14(%ebp)
  802102:	8b 45 14             	mov    0x14(%ebp),%eax
  802105:	83 e8 04             	sub    $0x4,%eax
  802108:	8b 00                	mov    (%eax),%eax
  80210a:	83 ec 08             	sub    $0x8,%esp
  80210d:	ff 75 0c             	pushl  0xc(%ebp)
  802110:	50                   	push   %eax
  802111:	8b 45 08             	mov    0x8(%ebp),%eax
  802114:	ff d0                	call   *%eax
  802116:	83 c4 10             	add    $0x10,%esp
			break;
  802119:	e9 9b 02 00 00       	jmp    8023b9 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  80211e:	8b 45 14             	mov    0x14(%ebp),%eax
  802121:	83 c0 04             	add    $0x4,%eax
  802124:	89 45 14             	mov    %eax,0x14(%ebp)
  802127:	8b 45 14             	mov    0x14(%ebp),%eax
  80212a:	83 e8 04             	sub    $0x4,%eax
  80212d:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  80212f:	85 db                	test   %ebx,%ebx
  802131:	79 02                	jns    802135 <vprintfmt+0x14a>
				err = -err;
  802133:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802135:	83 fb 64             	cmp    $0x64,%ebx
  802138:	7f 0b                	jg     802145 <vprintfmt+0x15a>
  80213a:	8b 34 9d e0 49 80 00 	mov    0x8049e0(,%ebx,4),%esi
  802141:	85 f6                	test   %esi,%esi
  802143:	75 19                	jne    80215e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802145:	53                   	push   %ebx
  802146:	68 85 4b 80 00       	push   $0x804b85
  80214b:	ff 75 0c             	pushl  0xc(%ebp)
  80214e:	ff 75 08             	pushl  0x8(%ebp)
  802151:	e8 70 02 00 00       	call   8023c6 <printfmt>
  802156:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802159:	e9 5b 02 00 00       	jmp    8023b9 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80215e:	56                   	push   %esi
  80215f:	68 8e 4b 80 00       	push   $0x804b8e
  802164:	ff 75 0c             	pushl  0xc(%ebp)
  802167:	ff 75 08             	pushl  0x8(%ebp)
  80216a:	e8 57 02 00 00       	call   8023c6 <printfmt>
  80216f:	83 c4 10             	add    $0x10,%esp
			break;
  802172:	e9 42 02 00 00       	jmp    8023b9 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  802177:	8b 45 14             	mov    0x14(%ebp),%eax
  80217a:	83 c0 04             	add    $0x4,%eax
  80217d:	89 45 14             	mov    %eax,0x14(%ebp)
  802180:	8b 45 14             	mov    0x14(%ebp),%eax
  802183:	83 e8 04             	sub    $0x4,%eax
  802186:	8b 30                	mov    (%eax),%esi
  802188:	85 f6                	test   %esi,%esi
  80218a:	75 05                	jne    802191 <vprintfmt+0x1a6>
				p = "(null)";
  80218c:	be 91 4b 80 00       	mov    $0x804b91,%esi
			if (width > 0 && padc != '-')
  802191:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802195:	7e 6d                	jle    802204 <vprintfmt+0x219>
  802197:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80219b:	74 67                	je     802204 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80219d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a0:	83 ec 08             	sub    $0x8,%esp
  8021a3:	50                   	push   %eax
  8021a4:	56                   	push   %esi
  8021a5:	e8 1e 03 00 00       	call   8024c8 <strnlen>
  8021aa:	83 c4 10             	add    $0x10,%esp
  8021ad:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8021b0:	eb 16                	jmp    8021c8 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8021b2:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8021b6:	83 ec 08             	sub    $0x8,%esp
  8021b9:	ff 75 0c             	pushl  0xc(%ebp)
  8021bc:	50                   	push   %eax
  8021bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c0:	ff d0                	call   *%eax
  8021c2:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021c5:	ff 4d e4             	decl   -0x1c(%ebp)
  8021c8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021cc:	7f e4                	jg     8021b2 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021ce:	eb 34                	jmp    802204 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021d0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021d4:	74 1c                	je     8021f2 <vprintfmt+0x207>
  8021d6:	83 fb 1f             	cmp    $0x1f,%ebx
  8021d9:	7e 05                	jle    8021e0 <vprintfmt+0x1f5>
  8021db:	83 fb 7e             	cmp    $0x7e,%ebx
  8021de:	7e 12                	jle    8021f2 <vprintfmt+0x207>
					putch('?', putdat);
  8021e0:	83 ec 08             	sub    $0x8,%esp
  8021e3:	ff 75 0c             	pushl  0xc(%ebp)
  8021e6:	6a 3f                	push   $0x3f
  8021e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8021eb:	ff d0                	call   *%eax
  8021ed:	83 c4 10             	add    $0x10,%esp
  8021f0:	eb 0f                	jmp    802201 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021f2:	83 ec 08             	sub    $0x8,%esp
  8021f5:	ff 75 0c             	pushl  0xc(%ebp)
  8021f8:	53                   	push   %ebx
  8021f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8021fc:	ff d0                	call   *%eax
  8021fe:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802201:	ff 4d e4             	decl   -0x1c(%ebp)
  802204:	89 f0                	mov    %esi,%eax
  802206:	8d 70 01             	lea    0x1(%eax),%esi
  802209:	8a 00                	mov    (%eax),%al
  80220b:	0f be d8             	movsbl %al,%ebx
  80220e:	85 db                	test   %ebx,%ebx
  802210:	74 24                	je     802236 <vprintfmt+0x24b>
  802212:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802216:	78 b8                	js     8021d0 <vprintfmt+0x1e5>
  802218:	ff 4d e0             	decl   -0x20(%ebp)
  80221b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80221f:	79 af                	jns    8021d0 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802221:	eb 13                	jmp    802236 <vprintfmt+0x24b>
				putch(' ', putdat);
  802223:	83 ec 08             	sub    $0x8,%esp
  802226:	ff 75 0c             	pushl  0xc(%ebp)
  802229:	6a 20                	push   $0x20
  80222b:	8b 45 08             	mov    0x8(%ebp),%eax
  80222e:	ff d0                	call   *%eax
  802230:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802233:	ff 4d e4             	decl   -0x1c(%ebp)
  802236:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80223a:	7f e7                	jg     802223 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80223c:	e9 78 01 00 00       	jmp    8023b9 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802241:	83 ec 08             	sub    $0x8,%esp
  802244:	ff 75 e8             	pushl  -0x18(%ebp)
  802247:	8d 45 14             	lea    0x14(%ebp),%eax
  80224a:	50                   	push   %eax
  80224b:	e8 3c fd ff ff       	call   801f8c <getint>
  802250:	83 c4 10             	add    $0x10,%esp
  802253:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802256:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802259:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80225f:	85 d2                	test   %edx,%edx
  802261:	79 23                	jns    802286 <vprintfmt+0x29b>
				putch('-', putdat);
  802263:	83 ec 08             	sub    $0x8,%esp
  802266:	ff 75 0c             	pushl  0xc(%ebp)
  802269:	6a 2d                	push   $0x2d
  80226b:	8b 45 08             	mov    0x8(%ebp),%eax
  80226e:	ff d0                	call   *%eax
  802270:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802273:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802276:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802279:	f7 d8                	neg    %eax
  80227b:	83 d2 00             	adc    $0x0,%edx
  80227e:	f7 da                	neg    %edx
  802280:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802283:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802286:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80228d:	e9 bc 00 00 00       	jmp    80234e <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802292:	83 ec 08             	sub    $0x8,%esp
  802295:	ff 75 e8             	pushl  -0x18(%ebp)
  802298:	8d 45 14             	lea    0x14(%ebp),%eax
  80229b:	50                   	push   %eax
  80229c:	e8 84 fc ff ff       	call   801f25 <getuint>
  8022a1:	83 c4 10             	add    $0x10,%esp
  8022a4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022a7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8022aa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8022b1:	e9 98 00 00 00       	jmp    80234e <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8022b6:	83 ec 08             	sub    $0x8,%esp
  8022b9:	ff 75 0c             	pushl  0xc(%ebp)
  8022bc:	6a 58                	push   $0x58
  8022be:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c1:	ff d0                	call   *%eax
  8022c3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022c6:	83 ec 08             	sub    $0x8,%esp
  8022c9:	ff 75 0c             	pushl  0xc(%ebp)
  8022cc:	6a 58                	push   $0x58
  8022ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d1:	ff d0                	call   *%eax
  8022d3:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022d6:	83 ec 08             	sub    $0x8,%esp
  8022d9:	ff 75 0c             	pushl  0xc(%ebp)
  8022dc:	6a 58                	push   $0x58
  8022de:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e1:	ff d0                	call   *%eax
  8022e3:	83 c4 10             	add    $0x10,%esp
			break;
  8022e6:	e9 ce 00 00 00       	jmp    8023b9 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022eb:	83 ec 08             	sub    $0x8,%esp
  8022ee:	ff 75 0c             	pushl  0xc(%ebp)
  8022f1:	6a 30                	push   $0x30
  8022f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022f6:	ff d0                	call   *%eax
  8022f8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8022fb:	83 ec 08             	sub    $0x8,%esp
  8022fe:	ff 75 0c             	pushl  0xc(%ebp)
  802301:	6a 78                	push   $0x78
  802303:	8b 45 08             	mov    0x8(%ebp),%eax
  802306:	ff d0                	call   *%eax
  802308:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80230b:	8b 45 14             	mov    0x14(%ebp),%eax
  80230e:	83 c0 04             	add    $0x4,%eax
  802311:	89 45 14             	mov    %eax,0x14(%ebp)
  802314:	8b 45 14             	mov    0x14(%ebp),%eax
  802317:	83 e8 04             	sub    $0x4,%eax
  80231a:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80231c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80231f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802326:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80232d:	eb 1f                	jmp    80234e <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80232f:	83 ec 08             	sub    $0x8,%esp
  802332:	ff 75 e8             	pushl  -0x18(%ebp)
  802335:	8d 45 14             	lea    0x14(%ebp),%eax
  802338:	50                   	push   %eax
  802339:	e8 e7 fb ff ff       	call   801f25 <getuint>
  80233e:	83 c4 10             	add    $0x10,%esp
  802341:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802344:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802347:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80234e:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802352:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802355:	83 ec 04             	sub    $0x4,%esp
  802358:	52                   	push   %edx
  802359:	ff 75 e4             	pushl  -0x1c(%ebp)
  80235c:	50                   	push   %eax
  80235d:	ff 75 f4             	pushl  -0xc(%ebp)
  802360:	ff 75 f0             	pushl  -0x10(%ebp)
  802363:	ff 75 0c             	pushl  0xc(%ebp)
  802366:	ff 75 08             	pushl  0x8(%ebp)
  802369:	e8 00 fb ff ff       	call   801e6e <printnum>
  80236e:	83 c4 20             	add    $0x20,%esp
			break;
  802371:	eb 46                	jmp    8023b9 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802373:	83 ec 08             	sub    $0x8,%esp
  802376:	ff 75 0c             	pushl  0xc(%ebp)
  802379:	53                   	push   %ebx
  80237a:	8b 45 08             	mov    0x8(%ebp),%eax
  80237d:	ff d0                	call   *%eax
  80237f:	83 c4 10             	add    $0x10,%esp
			break;
  802382:	eb 35                	jmp    8023b9 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802384:	c6 05 40 52 94 00 00 	movb   $0x0,0x945240
			break;
  80238b:	eb 2c                	jmp    8023b9 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80238d:	c6 05 40 52 94 00 01 	movb   $0x1,0x945240
			break;
  802394:	eb 23                	jmp    8023b9 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802396:	83 ec 08             	sub    $0x8,%esp
  802399:	ff 75 0c             	pushl  0xc(%ebp)
  80239c:	6a 25                	push   $0x25
  80239e:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a1:	ff d0                	call   *%eax
  8023a3:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8023a6:	ff 4d 10             	decl   0x10(%ebp)
  8023a9:	eb 03                	jmp    8023ae <vprintfmt+0x3c3>
  8023ab:	ff 4d 10             	decl   0x10(%ebp)
  8023ae:	8b 45 10             	mov    0x10(%ebp),%eax
  8023b1:	48                   	dec    %eax
  8023b2:	8a 00                	mov    (%eax),%al
  8023b4:	3c 25                	cmp    $0x25,%al
  8023b6:	75 f3                	jne    8023ab <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8023b8:	90                   	nop
		}
	}
  8023b9:	e9 35 fc ff ff       	jmp    801ff3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023be:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023bf:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023c2:	5b                   	pop    %ebx
  8023c3:	5e                   	pop    %esi
  8023c4:	5d                   	pop    %ebp
  8023c5:	c3                   	ret    

008023c6 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023c6:	55                   	push   %ebp
  8023c7:	89 e5                	mov    %esp,%ebp
  8023c9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023cc:	8d 45 10             	lea    0x10(%ebp),%eax
  8023cf:	83 c0 04             	add    $0x4,%eax
  8023d2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8023d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8023db:	50                   	push   %eax
  8023dc:	ff 75 0c             	pushl  0xc(%ebp)
  8023df:	ff 75 08             	pushl  0x8(%ebp)
  8023e2:	e8 04 fc ff ff       	call   801feb <vprintfmt>
  8023e7:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023ea:	90                   	nop
  8023eb:	c9                   	leave  
  8023ec:	c3                   	ret    

008023ed <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023ed:	55                   	push   %ebp
  8023ee:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f3:	8b 40 08             	mov    0x8(%eax),%eax
  8023f6:	8d 50 01             	lea    0x1(%eax),%edx
  8023f9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023fc:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8023ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802402:	8b 10                	mov    (%eax),%edx
  802404:	8b 45 0c             	mov    0xc(%ebp),%eax
  802407:	8b 40 04             	mov    0x4(%eax),%eax
  80240a:	39 c2                	cmp    %eax,%edx
  80240c:	73 12                	jae    802420 <sprintputch+0x33>
		*b->buf++ = ch;
  80240e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802411:	8b 00                	mov    (%eax),%eax
  802413:	8d 48 01             	lea    0x1(%eax),%ecx
  802416:	8b 55 0c             	mov    0xc(%ebp),%edx
  802419:	89 0a                	mov    %ecx,(%edx)
  80241b:	8b 55 08             	mov    0x8(%ebp),%edx
  80241e:	88 10                	mov    %dl,(%eax)
}
  802420:	90                   	nop
  802421:	5d                   	pop    %ebp
  802422:	c3                   	ret    

00802423 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802423:	55                   	push   %ebp
  802424:	89 e5                	mov    %esp,%ebp
  802426:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802429:	8b 45 08             	mov    0x8(%ebp),%eax
  80242c:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80242f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802432:	8d 50 ff             	lea    -0x1(%eax),%edx
  802435:	8b 45 08             	mov    0x8(%ebp),%eax
  802438:	01 d0                	add    %edx,%eax
  80243a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80243d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802444:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802448:	74 06                	je     802450 <vsnprintf+0x2d>
  80244a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80244e:	7f 07                	jg     802457 <vsnprintf+0x34>
		return -E_INVAL;
  802450:	b8 03 00 00 00       	mov    $0x3,%eax
  802455:	eb 20                	jmp    802477 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802457:	ff 75 14             	pushl  0x14(%ebp)
  80245a:	ff 75 10             	pushl  0x10(%ebp)
  80245d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802460:	50                   	push   %eax
  802461:	68 ed 23 80 00       	push   $0x8023ed
  802466:	e8 80 fb ff ff       	call   801feb <vprintfmt>
  80246b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80246e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802471:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802474:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
  80247c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80247f:	8d 45 10             	lea    0x10(%ebp),%eax
  802482:	83 c0 04             	add    $0x4,%eax
  802485:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  802488:	8b 45 10             	mov    0x10(%ebp),%eax
  80248b:	ff 75 f4             	pushl  -0xc(%ebp)
  80248e:	50                   	push   %eax
  80248f:	ff 75 0c             	pushl  0xc(%ebp)
  802492:	ff 75 08             	pushl  0x8(%ebp)
  802495:	e8 89 ff ff ff       	call   802423 <vsnprintf>
  80249a:	83 c4 10             	add    $0x10,%esp
  80249d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8024a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024a3:	c9                   	leave  
  8024a4:	c3                   	ret    

008024a5 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8024a5:	55                   	push   %ebp
  8024a6:	89 e5                	mov    %esp,%ebp
  8024a8:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8024ab:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024b2:	eb 06                	jmp    8024ba <strlen+0x15>
		n++;
  8024b4:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8024b7:	ff 45 08             	incl   0x8(%ebp)
  8024ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bd:	8a 00                	mov    (%eax),%al
  8024bf:	84 c0                	test   %al,%al
  8024c1:	75 f1                	jne    8024b4 <strlen+0xf>
		n++;
	return n;
  8024c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024c6:	c9                   	leave  
  8024c7:	c3                   	ret    

008024c8 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024c8:	55                   	push   %ebp
  8024c9:	89 e5                	mov    %esp,%ebp
  8024cb:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024ce:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024d5:	eb 09                	jmp    8024e0 <strnlen+0x18>
		n++;
  8024d7:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024da:	ff 45 08             	incl   0x8(%ebp)
  8024dd:	ff 4d 0c             	decl   0xc(%ebp)
  8024e0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024e4:	74 09                	je     8024ef <strnlen+0x27>
  8024e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e9:	8a 00                	mov    (%eax),%al
  8024eb:	84 c0                	test   %al,%al
  8024ed:	75 e8                	jne    8024d7 <strnlen+0xf>
		n++;
	return n;
  8024ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024f2:	c9                   	leave  
  8024f3:	c3                   	ret    

008024f4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024f4:	55                   	push   %ebp
  8024f5:	89 e5                	mov    %esp,%ebp
  8024f7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802500:	90                   	nop
  802501:	8b 45 08             	mov    0x8(%ebp),%eax
  802504:	8d 50 01             	lea    0x1(%eax),%edx
  802507:	89 55 08             	mov    %edx,0x8(%ebp)
  80250a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80250d:	8d 4a 01             	lea    0x1(%edx),%ecx
  802510:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802513:	8a 12                	mov    (%edx),%dl
  802515:	88 10                	mov    %dl,(%eax)
  802517:	8a 00                	mov    (%eax),%al
  802519:	84 c0                	test   %al,%al
  80251b:	75 e4                	jne    802501 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80251d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802520:	c9                   	leave  
  802521:	c3                   	ret    

00802522 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802522:	55                   	push   %ebp
  802523:	89 e5                	mov    %esp,%ebp
  802525:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802528:	8b 45 08             	mov    0x8(%ebp),%eax
  80252b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80252e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802535:	eb 1f                	jmp    802556 <strncpy+0x34>
		*dst++ = *src;
  802537:	8b 45 08             	mov    0x8(%ebp),%eax
  80253a:	8d 50 01             	lea    0x1(%eax),%edx
  80253d:	89 55 08             	mov    %edx,0x8(%ebp)
  802540:	8b 55 0c             	mov    0xc(%ebp),%edx
  802543:	8a 12                	mov    (%edx),%dl
  802545:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802547:	8b 45 0c             	mov    0xc(%ebp),%eax
  80254a:	8a 00                	mov    (%eax),%al
  80254c:	84 c0                	test   %al,%al
  80254e:	74 03                	je     802553 <strncpy+0x31>
			src++;
  802550:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802553:	ff 45 fc             	incl   -0x4(%ebp)
  802556:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802559:	3b 45 10             	cmp    0x10(%ebp),%eax
  80255c:	72 d9                	jb     802537 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80255e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802561:	c9                   	leave  
  802562:	c3                   	ret    

00802563 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802563:	55                   	push   %ebp
  802564:	89 e5                	mov    %esp,%ebp
  802566:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802569:	8b 45 08             	mov    0x8(%ebp),%eax
  80256c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80256f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802573:	74 30                	je     8025a5 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802575:	eb 16                	jmp    80258d <strlcpy+0x2a>
			*dst++ = *src++;
  802577:	8b 45 08             	mov    0x8(%ebp),%eax
  80257a:	8d 50 01             	lea    0x1(%eax),%edx
  80257d:	89 55 08             	mov    %edx,0x8(%ebp)
  802580:	8b 55 0c             	mov    0xc(%ebp),%edx
  802583:	8d 4a 01             	lea    0x1(%edx),%ecx
  802586:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802589:	8a 12                	mov    (%edx),%dl
  80258b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80258d:	ff 4d 10             	decl   0x10(%ebp)
  802590:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802594:	74 09                	je     80259f <strlcpy+0x3c>
  802596:	8b 45 0c             	mov    0xc(%ebp),%eax
  802599:	8a 00                	mov    (%eax),%al
  80259b:	84 c0                	test   %al,%al
  80259d:	75 d8                	jne    802577 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80259f:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a2:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8025a5:	8b 55 08             	mov    0x8(%ebp),%edx
  8025a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025ab:	29 c2                	sub    %eax,%edx
  8025ad:	89 d0                	mov    %edx,%eax
}
  8025af:	c9                   	leave  
  8025b0:	c3                   	ret    

008025b1 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8025b1:	55                   	push   %ebp
  8025b2:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8025b4:	eb 06                	jmp    8025bc <strcmp+0xb>
		p++, q++;
  8025b6:	ff 45 08             	incl   0x8(%ebp)
  8025b9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bf:	8a 00                	mov    (%eax),%al
  8025c1:	84 c0                	test   %al,%al
  8025c3:	74 0e                	je     8025d3 <strcmp+0x22>
  8025c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c8:	8a 10                	mov    (%eax),%dl
  8025ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025cd:	8a 00                	mov    (%eax),%al
  8025cf:	38 c2                	cmp    %al,%dl
  8025d1:	74 e3                	je     8025b6 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d6:	8a 00                	mov    (%eax),%al
  8025d8:	0f b6 d0             	movzbl %al,%edx
  8025db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025de:	8a 00                	mov    (%eax),%al
  8025e0:	0f b6 c0             	movzbl %al,%eax
  8025e3:	29 c2                	sub    %eax,%edx
  8025e5:	89 d0                	mov    %edx,%eax
}
  8025e7:	5d                   	pop    %ebp
  8025e8:	c3                   	ret    

008025e9 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025e9:	55                   	push   %ebp
  8025ea:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025ec:	eb 09                	jmp    8025f7 <strncmp+0xe>
		n--, p++, q++;
  8025ee:	ff 4d 10             	decl   0x10(%ebp)
  8025f1:	ff 45 08             	incl   0x8(%ebp)
  8025f4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025f7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8025fb:	74 17                	je     802614 <strncmp+0x2b>
  8025fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802600:	8a 00                	mov    (%eax),%al
  802602:	84 c0                	test   %al,%al
  802604:	74 0e                	je     802614 <strncmp+0x2b>
  802606:	8b 45 08             	mov    0x8(%ebp),%eax
  802609:	8a 10                	mov    (%eax),%dl
  80260b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80260e:	8a 00                	mov    (%eax),%al
  802610:	38 c2                	cmp    %al,%dl
  802612:	74 da                	je     8025ee <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802614:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802618:	75 07                	jne    802621 <strncmp+0x38>
		return 0;
  80261a:	b8 00 00 00 00       	mov    $0x0,%eax
  80261f:	eb 14                	jmp    802635 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802621:	8b 45 08             	mov    0x8(%ebp),%eax
  802624:	8a 00                	mov    (%eax),%al
  802626:	0f b6 d0             	movzbl %al,%edx
  802629:	8b 45 0c             	mov    0xc(%ebp),%eax
  80262c:	8a 00                	mov    (%eax),%al
  80262e:	0f b6 c0             	movzbl %al,%eax
  802631:	29 c2                	sub    %eax,%edx
  802633:	89 d0                	mov    %edx,%eax
}
  802635:	5d                   	pop    %ebp
  802636:	c3                   	ret    

00802637 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802637:	55                   	push   %ebp
  802638:	89 e5                	mov    %esp,%ebp
  80263a:	83 ec 04             	sub    $0x4,%esp
  80263d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802640:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802643:	eb 12                	jmp    802657 <strchr+0x20>
		if (*s == c)
  802645:	8b 45 08             	mov    0x8(%ebp),%eax
  802648:	8a 00                	mov    (%eax),%al
  80264a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80264d:	75 05                	jne    802654 <strchr+0x1d>
			return (char *) s;
  80264f:	8b 45 08             	mov    0x8(%ebp),%eax
  802652:	eb 11                	jmp    802665 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802654:	ff 45 08             	incl   0x8(%ebp)
  802657:	8b 45 08             	mov    0x8(%ebp),%eax
  80265a:	8a 00                	mov    (%eax),%al
  80265c:	84 c0                	test   %al,%al
  80265e:	75 e5                	jne    802645 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802660:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802665:	c9                   	leave  
  802666:	c3                   	ret    

00802667 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802667:	55                   	push   %ebp
  802668:	89 e5                	mov    %esp,%ebp
  80266a:	83 ec 04             	sub    $0x4,%esp
  80266d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802670:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802673:	eb 0d                	jmp    802682 <strfind+0x1b>
		if (*s == c)
  802675:	8b 45 08             	mov    0x8(%ebp),%eax
  802678:	8a 00                	mov    (%eax),%al
  80267a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80267d:	74 0e                	je     80268d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80267f:	ff 45 08             	incl   0x8(%ebp)
  802682:	8b 45 08             	mov    0x8(%ebp),%eax
  802685:	8a 00                	mov    (%eax),%al
  802687:	84 c0                	test   %al,%al
  802689:	75 ea                	jne    802675 <strfind+0xe>
  80268b:	eb 01                	jmp    80268e <strfind+0x27>
		if (*s == c)
			break;
  80268d:	90                   	nop
	return (char *) s;
  80268e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802691:	c9                   	leave  
  802692:	c3                   	ret    

00802693 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802693:	55                   	push   %ebp
  802694:	89 e5                	mov    %esp,%ebp
  802696:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802699:	8b 45 08             	mov    0x8(%ebp),%eax
  80269c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80269f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026a3:	76 63                	jbe    802708 <memset+0x75>
		uint64 data_block = c;
  8026a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026a8:	99                   	cltd   
  8026a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026ac:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8026af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026b2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026b5:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8026b9:	c1 e0 08             	shl    $0x8,%eax
  8026bc:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026bf:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026c2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026c5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026c8:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026cc:	c1 e0 10             	shl    $0x10,%eax
  8026cf:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026d2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026db:	89 c2                	mov    %eax,%edx
  8026dd:	b8 00 00 00 00       	mov    $0x0,%eax
  8026e2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026e5:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026e8:	eb 18                	jmp    802702 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026ea:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026ed:	8d 41 08             	lea    0x8(%ecx),%eax
  8026f0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026f6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026f9:	89 01                	mov    %eax,(%ecx)
  8026fb:	89 51 04             	mov    %edx,0x4(%ecx)
  8026fe:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802702:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802706:	77 e2                	ja     8026ea <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802708:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80270c:	74 23                	je     802731 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80270e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802711:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802714:	eb 0e                	jmp    802724 <memset+0x91>
			*p8++ = (uint8)c;
  802716:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802719:	8d 50 01             	lea    0x1(%eax),%edx
  80271c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80271f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802722:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802724:	8b 45 10             	mov    0x10(%ebp),%eax
  802727:	8d 50 ff             	lea    -0x1(%eax),%edx
  80272a:	89 55 10             	mov    %edx,0x10(%ebp)
  80272d:	85 c0                	test   %eax,%eax
  80272f:	75 e5                	jne    802716 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802731:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802734:	c9                   	leave  
  802735:	c3                   	ret    

00802736 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802736:	55                   	push   %ebp
  802737:	89 e5                	mov    %esp,%ebp
  802739:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80273c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80273f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802742:	8b 45 08             	mov    0x8(%ebp),%eax
  802745:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802748:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80274c:	76 24                	jbe    802772 <memcpy+0x3c>
		while(n >= 8){
  80274e:	eb 1c                	jmp    80276c <memcpy+0x36>
			*d64 = *s64;
  802750:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802753:	8b 50 04             	mov    0x4(%eax),%edx
  802756:	8b 00                	mov    (%eax),%eax
  802758:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80275b:	89 01                	mov    %eax,(%ecx)
  80275d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802760:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802764:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802768:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80276c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802770:	77 de                	ja     802750 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802772:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802776:	74 31                	je     8027a9 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802778:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80277b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80277e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802781:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802784:	eb 16                	jmp    80279c <memcpy+0x66>
			*d8++ = *s8++;
  802786:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802789:	8d 50 01             	lea    0x1(%eax),%edx
  80278c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80278f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802792:	8d 4a 01             	lea    0x1(%edx),%ecx
  802795:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802798:	8a 12                	mov    (%edx),%dl
  80279a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80279c:	8b 45 10             	mov    0x10(%ebp),%eax
  80279f:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027a2:	89 55 10             	mov    %edx,0x10(%ebp)
  8027a5:	85 c0                	test   %eax,%eax
  8027a7:	75 dd                	jne    802786 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8027a9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027ac:	c9                   	leave  
  8027ad:	c3                   	ret    

008027ae <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8027ae:	55                   	push   %ebp
  8027af:	89 e5                	mov    %esp,%ebp
  8027b1:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8027b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8027ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bd:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027c6:	73 50                	jae    802818 <memmove+0x6a>
  8027c8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8027ce:	01 d0                	add    %edx,%eax
  8027d0:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027d3:	76 43                	jbe    802818 <memmove+0x6a>
		s += n;
  8027d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d8:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027db:	8b 45 10             	mov    0x10(%ebp),%eax
  8027de:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027e1:	eb 10                	jmp    8027f3 <memmove+0x45>
			*--d = *--s;
  8027e3:	ff 4d f8             	decl   -0x8(%ebp)
  8027e6:	ff 4d fc             	decl   -0x4(%ebp)
  8027e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ec:	8a 10                	mov    (%eax),%dl
  8027ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027f1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8027f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8027fc:	85 c0                	test   %eax,%eax
  8027fe:	75 e3                	jne    8027e3 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802800:	eb 23                	jmp    802825 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802802:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802805:	8d 50 01             	lea    0x1(%eax),%edx
  802808:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80280b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80280e:	8d 4a 01             	lea    0x1(%edx),%ecx
  802811:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802814:	8a 12                	mov    (%edx),%dl
  802816:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802818:	8b 45 10             	mov    0x10(%ebp),%eax
  80281b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80281e:	89 55 10             	mov    %edx,0x10(%ebp)
  802821:	85 c0                	test   %eax,%eax
  802823:	75 dd                	jne    802802 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802825:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802828:	c9                   	leave  
  802829:	c3                   	ret    

0080282a <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80282a:	55                   	push   %ebp
  80282b:	89 e5                	mov    %esp,%ebp
  80282d:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802830:	8b 45 08             	mov    0x8(%ebp),%eax
  802833:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802836:	8b 45 0c             	mov    0xc(%ebp),%eax
  802839:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80283c:	eb 2a                	jmp    802868 <memcmp+0x3e>
		if (*s1 != *s2)
  80283e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802841:	8a 10                	mov    (%eax),%dl
  802843:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802846:	8a 00                	mov    (%eax),%al
  802848:	38 c2                	cmp    %al,%dl
  80284a:	74 16                	je     802862 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80284c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80284f:	8a 00                	mov    (%eax),%al
  802851:	0f b6 d0             	movzbl %al,%edx
  802854:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802857:	8a 00                	mov    (%eax),%al
  802859:	0f b6 c0             	movzbl %al,%eax
  80285c:	29 c2                	sub    %eax,%edx
  80285e:	89 d0                	mov    %edx,%eax
  802860:	eb 18                	jmp    80287a <memcmp+0x50>
		s1++, s2++;
  802862:	ff 45 fc             	incl   -0x4(%ebp)
  802865:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802868:	8b 45 10             	mov    0x10(%ebp),%eax
  80286b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80286e:	89 55 10             	mov    %edx,0x10(%ebp)
  802871:	85 c0                	test   %eax,%eax
  802873:	75 c9                	jne    80283e <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802875:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80287a:	c9                   	leave  
  80287b:	c3                   	ret    

0080287c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80287c:	55                   	push   %ebp
  80287d:	89 e5                	mov    %esp,%ebp
  80287f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802882:	8b 55 08             	mov    0x8(%ebp),%edx
  802885:	8b 45 10             	mov    0x10(%ebp),%eax
  802888:	01 d0                	add    %edx,%eax
  80288a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80288d:	eb 15                	jmp    8028a4 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80288f:	8b 45 08             	mov    0x8(%ebp),%eax
  802892:	8a 00                	mov    (%eax),%al
  802894:	0f b6 d0             	movzbl %al,%edx
  802897:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289a:	0f b6 c0             	movzbl %al,%eax
  80289d:	39 c2                	cmp    %eax,%edx
  80289f:	74 0d                	je     8028ae <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8028a1:	ff 45 08             	incl   0x8(%ebp)
  8028a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8028aa:	72 e3                	jb     80288f <memfind+0x13>
  8028ac:	eb 01                	jmp    8028af <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8028ae:	90                   	nop
	return (void *) s;
  8028af:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028b2:	c9                   	leave  
  8028b3:	c3                   	ret    

008028b4 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8028b4:	55                   	push   %ebp
  8028b5:	89 e5                	mov    %esp,%ebp
  8028b7:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8028ba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028c1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028c8:	eb 03                	jmp    8028cd <strtol+0x19>
		s++;
  8028ca:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d0:	8a 00                	mov    (%eax),%al
  8028d2:	3c 20                	cmp    $0x20,%al
  8028d4:	74 f4                	je     8028ca <strtol+0x16>
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	8a 00                	mov    (%eax),%al
  8028db:	3c 09                	cmp    $0x9,%al
  8028dd:	74 eb                	je     8028ca <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028df:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e2:	8a 00                	mov    (%eax),%al
  8028e4:	3c 2b                	cmp    $0x2b,%al
  8028e6:	75 05                	jne    8028ed <strtol+0x39>
		s++;
  8028e8:	ff 45 08             	incl   0x8(%ebp)
  8028eb:	eb 13                	jmp    802900 <strtol+0x4c>
	else if (*s == '-')
  8028ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f0:	8a 00                	mov    (%eax),%al
  8028f2:	3c 2d                	cmp    $0x2d,%al
  8028f4:	75 0a                	jne    802900 <strtol+0x4c>
		s++, neg = 1;
  8028f6:	ff 45 08             	incl   0x8(%ebp)
  8028f9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802900:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802904:	74 06                	je     80290c <strtol+0x58>
  802906:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80290a:	75 20                	jne    80292c <strtol+0x78>
  80290c:	8b 45 08             	mov    0x8(%ebp),%eax
  80290f:	8a 00                	mov    (%eax),%al
  802911:	3c 30                	cmp    $0x30,%al
  802913:	75 17                	jne    80292c <strtol+0x78>
  802915:	8b 45 08             	mov    0x8(%ebp),%eax
  802918:	40                   	inc    %eax
  802919:	8a 00                	mov    (%eax),%al
  80291b:	3c 78                	cmp    $0x78,%al
  80291d:	75 0d                	jne    80292c <strtol+0x78>
		s += 2, base = 16;
  80291f:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802923:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80292a:	eb 28                	jmp    802954 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80292c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802930:	75 15                	jne    802947 <strtol+0x93>
  802932:	8b 45 08             	mov    0x8(%ebp),%eax
  802935:	8a 00                	mov    (%eax),%al
  802937:	3c 30                	cmp    $0x30,%al
  802939:	75 0c                	jne    802947 <strtol+0x93>
		s++, base = 8;
  80293b:	ff 45 08             	incl   0x8(%ebp)
  80293e:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802945:	eb 0d                	jmp    802954 <strtol+0xa0>
	else if (base == 0)
  802947:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80294b:	75 07                	jne    802954 <strtol+0xa0>
		base = 10;
  80294d:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802954:	8b 45 08             	mov    0x8(%ebp),%eax
  802957:	8a 00                	mov    (%eax),%al
  802959:	3c 2f                	cmp    $0x2f,%al
  80295b:	7e 19                	jle    802976 <strtol+0xc2>
  80295d:	8b 45 08             	mov    0x8(%ebp),%eax
  802960:	8a 00                	mov    (%eax),%al
  802962:	3c 39                	cmp    $0x39,%al
  802964:	7f 10                	jg     802976 <strtol+0xc2>
			dig = *s - '0';
  802966:	8b 45 08             	mov    0x8(%ebp),%eax
  802969:	8a 00                	mov    (%eax),%al
  80296b:	0f be c0             	movsbl %al,%eax
  80296e:	83 e8 30             	sub    $0x30,%eax
  802971:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802974:	eb 42                	jmp    8029b8 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802976:	8b 45 08             	mov    0x8(%ebp),%eax
  802979:	8a 00                	mov    (%eax),%al
  80297b:	3c 60                	cmp    $0x60,%al
  80297d:	7e 19                	jle    802998 <strtol+0xe4>
  80297f:	8b 45 08             	mov    0x8(%ebp),%eax
  802982:	8a 00                	mov    (%eax),%al
  802984:	3c 7a                	cmp    $0x7a,%al
  802986:	7f 10                	jg     802998 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802988:	8b 45 08             	mov    0x8(%ebp),%eax
  80298b:	8a 00                	mov    (%eax),%al
  80298d:	0f be c0             	movsbl %al,%eax
  802990:	83 e8 57             	sub    $0x57,%eax
  802993:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802996:	eb 20                	jmp    8029b8 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802998:	8b 45 08             	mov    0x8(%ebp),%eax
  80299b:	8a 00                	mov    (%eax),%al
  80299d:	3c 40                	cmp    $0x40,%al
  80299f:	7e 39                	jle    8029da <strtol+0x126>
  8029a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a4:	8a 00                	mov    (%eax),%al
  8029a6:	3c 5a                	cmp    $0x5a,%al
  8029a8:	7f 30                	jg     8029da <strtol+0x126>
			dig = *s - 'A' + 10;
  8029aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ad:	8a 00                	mov    (%eax),%al
  8029af:	0f be c0             	movsbl %al,%eax
  8029b2:	83 e8 37             	sub    $0x37,%eax
  8029b5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8029b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029bb:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029be:	7d 19                	jge    8029d9 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029c0:	ff 45 08             	incl   0x8(%ebp)
  8029c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029c6:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029ca:	89 c2                	mov    %eax,%edx
  8029cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029cf:	01 d0                	add    %edx,%eax
  8029d1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029d4:	e9 7b ff ff ff       	jmp    802954 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029d9:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029de:	74 08                	je     8029e8 <strtol+0x134>
		*endptr = (char *) s;
  8029e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e3:	8b 55 08             	mov    0x8(%ebp),%edx
  8029e6:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029e8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029ec:	74 07                	je     8029f5 <strtol+0x141>
  8029ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f1:	f7 d8                	neg    %eax
  8029f3:	eb 03                	jmp    8029f8 <strtol+0x144>
  8029f5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029f8:	c9                   	leave  
  8029f9:	c3                   	ret    

008029fa <ltostr>:

void
ltostr(long value, char *str)
{
  8029fa:	55                   	push   %ebp
  8029fb:	89 e5                	mov    %esp,%ebp
  8029fd:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802a00:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802a07:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802a0e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a12:	79 13                	jns    802a27 <ltostr+0x2d>
	{
		neg = 1;
  802a14:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1e:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a21:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a24:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a27:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2a:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a2f:	99                   	cltd   
  802a30:	f7 f9                	idiv   %ecx
  802a32:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a38:	8d 50 01             	lea    0x1(%eax),%edx
  802a3b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a3e:	89 c2                	mov    %eax,%edx
  802a40:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a43:	01 d0                	add    %edx,%eax
  802a45:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a48:	83 c2 30             	add    $0x30,%edx
  802a4b:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a4d:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a50:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a55:	f7 e9                	imul   %ecx
  802a57:	c1 fa 02             	sar    $0x2,%edx
  802a5a:	89 c8                	mov    %ecx,%eax
  802a5c:	c1 f8 1f             	sar    $0x1f,%eax
  802a5f:	29 c2                	sub    %eax,%edx
  802a61:	89 d0                	mov    %edx,%eax
  802a63:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a66:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a6a:	75 bb                	jne    802a27 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a6c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a73:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a76:	48                   	dec    %eax
  802a77:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a7a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a7e:	74 3d                	je     802abd <ltostr+0xc3>
		start = 1 ;
  802a80:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a87:	eb 34                	jmp    802abd <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a89:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a8f:	01 d0                	add    %edx,%eax
  802a91:	8a 00                	mov    (%eax),%al
  802a93:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a96:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a99:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9c:	01 c2                	add    %eax,%edx
  802a9e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802aa1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa4:	01 c8                	add    %ecx,%eax
  802aa6:	8a 00                	mov    (%eax),%al
  802aa8:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802aaa:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802aad:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab0:	01 c2                	add    %eax,%edx
  802ab2:	8a 45 eb             	mov    -0x15(%ebp),%al
  802ab5:	88 02                	mov    %al,(%edx)
		start++ ;
  802ab7:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802aba:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802abd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ac3:	7c c4                	jl     802a89 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802ac5:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ac8:	8b 45 0c             	mov    0xc(%ebp),%eax
  802acb:	01 d0                	add    %edx,%eax
  802acd:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ad0:	90                   	nop
  802ad1:	c9                   	leave  
  802ad2:	c3                   	ret    

00802ad3 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ad3:	55                   	push   %ebp
  802ad4:	89 e5                	mov    %esp,%ebp
  802ad6:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ad9:	ff 75 08             	pushl  0x8(%ebp)
  802adc:	e8 c4 f9 ff ff       	call   8024a5 <strlen>
  802ae1:	83 c4 04             	add    $0x4,%esp
  802ae4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802ae7:	ff 75 0c             	pushl  0xc(%ebp)
  802aea:	e8 b6 f9 ff ff       	call   8024a5 <strlen>
  802aef:	83 c4 04             	add    $0x4,%esp
  802af2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802af5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802afc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802b03:	eb 17                	jmp    802b1c <strcconcat+0x49>
		final[s] = str1[s] ;
  802b05:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b08:	8b 45 10             	mov    0x10(%ebp),%eax
  802b0b:	01 c2                	add    %eax,%edx
  802b0d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b10:	8b 45 08             	mov    0x8(%ebp),%eax
  802b13:	01 c8                	add    %ecx,%eax
  802b15:	8a 00                	mov    (%eax),%al
  802b17:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802b19:	ff 45 fc             	incl   -0x4(%ebp)
  802b1c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b1f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b22:	7c e1                	jl     802b05 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b24:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b2b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b32:	eb 1f                	jmp    802b53 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b34:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b37:	8d 50 01             	lea    0x1(%eax),%edx
  802b3a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b3d:	89 c2                	mov    %eax,%edx
  802b3f:	8b 45 10             	mov    0x10(%ebp),%eax
  802b42:	01 c2                	add    %eax,%edx
  802b44:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b47:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b4a:	01 c8                	add    %ecx,%eax
  802b4c:	8a 00                	mov    (%eax),%al
  802b4e:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b50:	ff 45 f8             	incl   -0x8(%ebp)
  802b53:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b56:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b59:	7c d9                	jl     802b34 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b5e:	8b 45 10             	mov    0x10(%ebp),%eax
  802b61:	01 d0                	add    %edx,%eax
  802b63:	c6 00 00             	movb   $0x0,(%eax)
}
  802b66:	90                   	nop
  802b67:	c9                   	leave  
  802b68:	c3                   	ret    

00802b69 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b69:	55                   	push   %ebp
  802b6a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b6c:	8b 45 14             	mov    0x14(%ebp),%eax
  802b6f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b75:	8b 45 14             	mov    0x14(%ebp),%eax
  802b78:	8b 00                	mov    (%eax),%eax
  802b7a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b81:	8b 45 10             	mov    0x10(%ebp),%eax
  802b84:	01 d0                	add    %edx,%eax
  802b86:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b8c:	eb 0c                	jmp    802b9a <strsplit+0x31>
			*string++ = 0;
  802b8e:	8b 45 08             	mov    0x8(%ebp),%eax
  802b91:	8d 50 01             	lea    0x1(%eax),%edx
  802b94:	89 55 08             	mov    %edx,0x8(%ebp)
  802b97:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b9d:	8a 00                	mov    (%eax),%al
  802b9f:	84 c0                	test   %al,%al
  802ba1:	74 18                	je     802bbb <strsplit+0x52>
  802ba3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba6:	8a 00                	mov    (%eax),%al
  802ba8:	0f be c0             	movsbl %al,%eax
  802bab:	50                   	push   %eax
  802bac:	ff 75 0c             	pushl  0xc(%ebp)
  802baf:	e8 83 fa ff ff       	call   802637 <strchr>
  802bb4:	83 c4 08             	add    $0x8,%esp
  802bb7:	85 c0                	test   %eax,%eax
  802bb9:	75 d3                	jne    802b8e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802bbb:	8b 45 08             	mov    0x8(%ebp),%eax
  802bbe:	8a 00                	mov    (%eax),%al
  802bc0:	84 c0                	test   %al,%al
  802bc2:	74 5a                	je     802c1e <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802bc4:	8b 45 14             	mov    0x14(%ebp),%eax
  802bc7:	8b 00                	mov    (%eax),%eax
  802bc9:	83 f8 0f             	cmp    $0xf,%eax
  802bcc:	75 07                	jne    802bd5 <strsplit+0x6c>
		{
			return 0;
  802bce:	b8 00 00 00 00       	mov    $0x0,%eax
  802bd3:	eb 66                	jmp    802c3b <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bd5:	8b 45 14             	mov    0x14(%ebp),%eax
  802bd8:	8b 00                	mov    (%eax),%eax
  802bda:	8d 48 01             	lea    0x1(%eax),%ecx
  802bdd:	8b 55 14             	mov    0x14(%ebp),%edx
  802be0:	89 0a                	mov    %ecx,(%edx)
  802be2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802be9:	8b 45 10             	mov    0x10(%ebp),%eax
  802bec:	01 c2                	add    %eax,%edx
  802bee:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bf3:	eb 03                	jmp    802bf8 <strsplit+0x8f>
			string++;
  802bf5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bfb:	8a 00                	mov    (%eax),%al
  802bfd:	84 c0                	test   %al,%al
  802bff:	74 8b                	je     802b8c <strsplit+0x23>
  802c01:	8b 45 08             	mov    0x8(%ebp),%eax
  802c04:	8a 00                	mov    (%eax),%al
  802c06:	0f be c0             	movsbl %al,%eax
  802c09:	50                   	push   %eax
  802c0a:	ff 75 0c             	pushl  0xc(%ebp)
  802c0d:	e8 25 fa ff ff       	call   802637 <strchr>
  802c12:	83 c4 08             	add    $0x8,%esp
  802c15:	85 c0                	test   %eax,%eax
  802c17:	74 dc                	je     802bf5 <strsplit+0x8c>
			string++;
	}
  802c19:	e9 6e ff ff ff       	jmp    802b8c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c1e:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c1f:	8b 45 14             	mov    0x14(%ebp),%eax
  802c22:	8b 00                	mov    (%eax),%eax
  802c24:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c2b:	8b 45 10             	mov    0x10(%ebp),%eax
  802c2e:	01 d0                	add    %edx,%eax
  802c30:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c36:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c3b:	c9                   	leave  
  802c3c:	c3                   	ret    

00802c3d <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c3d:	55                   	push   %ebp
  802c3e:	89 e5                	mov    %esp,%ebp
  802c40:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c43:	8b 45 08             	mov    0x8(%ebp),%eax
  802c46:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c49:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c50:	eb 4a                	jmp    802c9c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c52:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c55:	8b 45 08             	mov    0x8(%ebp),%eax
  802c58:	01 c2                	add    %eax,%edx
  802c5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c60:	01 c8                	add    %ecx,%eax
  802c62:	8a 00                	mov    (%eax),%al
  802c64:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c66:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c69:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c6c:	01 d0                	add    %edx,%eax
  802c6e:	8a 00                	mov    (%eax),%al
  802c70:	3c 40                	cmp    $0x40,%al
  802c72:	7e 25                	jle    802c99 <str2lower+0x5c>
  802c74:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c77:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c7a:	01 d0                	add    %edx,%eax
  802c7c:	8a 00                	mov    (%eax),%al
  802c7e:	3c 5a                	cmp    $0x5a,%al
  802c80:	7f 17                	jg     802c99 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c82:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c85:	8b 45 08             	mov    0x8(%ebp),%eax
  802c88:	01 d0                	add    %edx,%eax
  802c8a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c8d:	8b 55 08             	mov    0x8(%ebp),%edx
  802c90:	01 ca                	add    %ecx,%edx
  802c92:	8a 12                	mov    (%edx),%dl
  802c94:	83 c2 20             	add    $0x20,%edx
  802c97:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c99:	ff 45 fc             	incl   -0x4(%ebp)
  802c9c:	ff 75 0c             	pushl  0xc(%ebp)
  802c9f:	e8 01 f8 ff ff       	call   8024a5 <strlen>
  802ca4:	83 c4 04             	add    $0x4,%esp
  802ca7:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802caa:	7f a6                	jg     802c52 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802cac:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802caf:	c9                   	leave  
  802cb0:	c3                   	ret    

00802cb1 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802cb1:	55                   	push   %ebp
  802cb2:	89 e5                	mov    %esp,%ebp
  802cb4:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802cb7:	a1 08 50 80 00       	mov    0x805008,%eax
  802cbc:	85 c0                	test   %eax,%eax
  802cbe:	74 2d                	je     802ced <uheap_init+0x3c>
	{
		buddy_init();
  802cc0:	e8 87 06 00 00       	call   80334c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802cc5:	e8 31 05 00 00       	call   8031fb <sys_get_uheap_strategy>
  802cca:	a3 4c 52 94 00       	mov    %eax,0x94524c
		uheapPageAllocStart = USER_HEAP_START;
  802ccf:	c7 05 20 53 94 00 00 	movl   $0x80000000,0x945320
  802cd6:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cd9:	c7 05 54 52 94 00 00 	movl   $0x80000000,0x945254
  802ce0:	00 00 80 
		__firstTimeFlag = 0;
  802ce3:	c7 05 08 50 80 00 00 	movl   $0x0,0x805008
  802cea:	00 00 00 
	}
}
  802ced:	90                   	nop
  802cee:	c9                   	leave  
  802cef:	c3                   	ret    

00802cf0 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802cf0:	55                   	push   %ebp
  802cf1:	89 e5                	mov    %esp,%ebp
  802cf3:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  802cf6:	83 ec 04             	sub    $0x4,%esp
  802cf9:	68 08 4d 80 00       	push   $0x804d08
  802cfe:	6a 25                	push   $0x25
  802d00:	68 39 4d 80 00       	push   $0x804d39
  802d05:	e8 f4 ed ff ff       	call   801afe <_panic>

00802d0a <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802d0a:	55                   	push   %ebp
  802d0b:	89 e5                	mov    %esp,%ebp
  802d0d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  802d10:	83 ec 04             	sub    $0x4,%esp
  802d13:	68 48 4d 80 00       	push   $0x804d48
  802d18:	6a 2f                	push   $0x2f
  802d1a:	68 39 4d 80 00       	push   $0x804d39
  802d1f:	e8 da ed ff ff       	call   801afe <_panic>

00802d24 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802d24:	55                   	push   %ebp
  802d25:	89 e5                	mov    %esp,%ebp
  802d27:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802d2a:	e8 82 ff ff ff       	call   802cb1 <uheap_init>
	if (size == 0) return NULL ;
  802d2f:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802d33:	75 07                	jne    802d3c <malloc+0x18>
  802d35:	b8 00 00 00 00       	mov    $0x0,%eax
  802d3a:	eb 14                	jmp    802d50 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  802d3c:	83 ec 04             	sub    $0x4,%esp
  802d3f:	68 7c 4d 80 00       	push   $0x804d7c
  802d44:	6a 43                	push   $0x43
  802d46:	68 39 4d 80 00       	push   $0x804d39
  802d4b:	e8 ae ed ff ff       	call   801afe <_panic>
}
  802d50:	c9                   	leave  
  802d51:	c3                   	ret    

00802d52 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802d52:	55                   	push   %ebp
  802d53:	89 e5                	mov    %esp,%ebp
  802d55:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  802d58:	83 ec 04             	sub    $0x4,%esp
  802d5b:	68 a4 4d 80 00       	push   $0x804da4
  802d60:	6a 4e                	push   $0x4e
  802d62:	68 39 4d 80 00       	push   $0x804d39
  802d67:	e8 92 ed ff ff       	call   801afe <_panic>

00802d6c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802d6c:	55                   	push   %ebp
  802d6d:	89 e5                	mov    %esp,%ebp
  802d6f:	83 ec 18             	sub    $0x18,%esp
  802d72:	8b 45 10             	mov    0x10(%ebp),%eax
  802d75:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802d78:	e8 34 ff ff ff       	call   802cb1 <uheap_init>
	if (size == 0) return NULL ;
  802d7d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802d81:	75 07                	jne    802d8a <smalloc+0x1e>
  802d83:	b8 00 00 00 00       	mov    $0x0,%eax
  802d88:	eb 14                	jmp    802d9e <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802d8a:	83 ec 04             	sub    $0x4,%esp
  802d8d:	68 c8 4d 80 00       	push   $0x804dc8
  802d92:	6a 5f                	push   $0x5f
  802d94:	68 39 4d 80 00       	push   $0x804d39
  802d99:	e8 60 ed ff ff       	call   801afe <_panic>
}
  802d9e:	c9                   	leave  
  802d9f:	c3                   	ret    

00802da0 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802da0:	55                   	push   %ebp
  802da1:	89 e5                	mov    %esp,%ebp
  802da3:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802da6:	e8 06 ff ff ff       	call   802cb1 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  802dab:	83 ec 04             	sub    $0x4,%esp
  802dae:	68 f0 4d 80 00       	push   $0x804df0
  802db3:	6a 6f                	push   $0x6f
  802db5:	68 39 4d 80 00       	push   $0x804d39
  802dba:	e8 3f ed ff ff       	call   801afe <_panic>

00802dbf <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802dbf:	55                   	push   %ebp
  802dc0:	89 e5                	mov    %esp,%ebp
  802dc2:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802dc5:	83 ec 04             	sub    $0x4,%esp
  802dc8:	68 14 4e 80 00       	push   $0x804e14
  802dcd:	6a 7e                	push   $0x7e
  802dcf:	68 39 4d 80 00       	push   $0x804d39
  802dd4:	e8 25 ed ff ff       	call   801afe <_panic>

00802dd9 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802dd9:	55                   	push   %ebp
  802dda:	89 e5                	mov    %esp,%ebp
  802ddc:	57                   	push   %edi
  802ddd:	56                   	push   %esi
  802dde:	53                   	push   %ebx
  802ddf:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802de2:	8b 45 08             	mov    0x8(%ebp),%eax
  802de5:	8b 55 0c             	mov    0xc(%ebp),%edx
  802de8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802deb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802dee:	8b 7d 18             	mov    0x18(%ebp),%edi
  802df1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802df4:	cd 30                	int    $0x30
  802df6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802df9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802dfc:	83 c4 10             	add    $0x10,%esp
  802dff:	5b                   	pop    %ebx
  802e00:	5e                   	pop    %esi
  802e01:	5f                   	pop    %edi
  802e02:	5d                   	pop    %ebp
  802e03:	c3                   	ret    

00802e04 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802e04:	55                   	push   %ebp
  802e05:	89 e5                	mov    %esp,%ebp
  802e07:	83 ec 04             	sub    $0x4,%esp
  802e0a:	8b 45 10             	mov    0x10(%ebp),%eax
  802e0d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802e10:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802e13:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802e17:	8b 45 08             	mov    0x8(%ebp),%eax
  802e1a:	6a 00                	push   $0x0
  802e1c:	51                   	push   %ecx
  802e1d:	52                   	push   %edx
  802e1e:	ff 75 0c             	pushl  0xc(%ebp)
  802e21:	50                   	push   %eax
  802e22:	6a 00                	push   $0x0
  802e24:	e8 b0 ff ff ff       	call   802dd9 <syscall>
  802e29:	83 c4 18             	add    $0x18,%esp
}
  802e2c:	90                   	nop
  802e2d:	c9                   	leave  
  802e2e:	c3                   	ret    

00802e2f <sys_cgetc>:

int
sys_cgetc(void)
{
  802e2f:	55                   	push   %ebp
  802e30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802e32:	6a 00                	push   $0x0
  802e34:	6a 00                	push   $0x0
  802e36:	6a 00                	push   $0x0
  802e38:	6a 00                	push   $0x0
  802e3a:	6a 00                	push   $0x0
  802e3c:	6a 02                	push   $0x2
  802e3e:	e8 96 ff ff ff       	call   802dd9 <syscall>
  802e43:	83 c4 18             	add    $0x18,%esp
}
  802e46:	c9                   	leave  
  802e47:	c3                   	ret    

00802e48 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802e48:	55                   	push   %ebp
  802e49:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802e4b:	6a 00                	push   $0x0
  802e4d:	6a 00                	push   $0x0
  802e4f:	6a 00                	push   $0x0
  802e51:	6a 00                	push   $0x0
  802e53:	6a 00                	push   $0x0
  802e55:	6a 03                	push   $0x3
  802e57:	e8 7d ff ff ff       	call   802dd9 <syscall>
  802e5c:	83 c4 18             	add    $0x18,%esp
}
  802e5f:	90                   	nop
  802e60:	c9                   	leave  
  802e61:	c3                   	ret    

00802e62 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802e62:	55                   	push   %ebp
  802e63:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802e65:	6a 00                	push   $0x0
  802e67:	6a 00                	push   $0x0
  802e69:	6a 00                	push   $0x0
  802e6b:	6a 00                	push   $0x0
  802e6d:	6a 00                	push   $0x0
  802e6f:	6a 04                	push   $0x4
  802e71:	e8 63 ff ff ff       	call   802dd9 <syscall>
  802e76:	83 c4 18             	add    $0x18,%esp
}
  802e79:	90                   	nop
  802e7a:	c9                   	leave  
  802e7b:	c3                   	ret    

00802e7c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802e7c:	55                   	push   %ebp
  802e7d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802e7f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802e82:	8b 45 08             	mov    0x8(%ebp),%eax
  802e85:	6a 00                	push   $0x0
  802e87:	6a 00                	push   $0x0
  802e89:	6a 00                	push   $0x0
  802e8b:	52                   	push   %edx
  802e8c:	50                   	push   %eax
  802e8d:	6a 08                	push   $0x8
  802e8f:	e8 45 ff ff ff       	call   802dd9 <syscall>
  802e94:	83 c4 18             	add    $0x18,%esp
}
  802e97:	c9                   	leave  
  802e98:	c3                   	ret    

00802e99 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802e99:	55                   	push   %ebp
  802e9a:	89 e5                	mov    %esp,%ebp
  802e9c:	56                   	push   %esi
  802e9d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802e9e:	8b 75 18             	mov    0x18(%ebp),%esi
  802ea1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802ea4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802ea7:	8b 55 0c             	mov    0xc(%ebp),%edx
  802eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  802ead:	56                   	push   %esi
  802eae:	53                   	push   %ebx
  802eaf:	51                   	push   %ecx
  802eb0:	52                   	push   %edx
  802eb1:	50                   	push   %eax
  802eb2:	6a 09                	push   $0x9
  802eb4:	e8 20 ff ff ff       	call   802dd9 <syscall>
  802eb9:	83 c4 18             	add    $0x18,%esp
}
  802ebc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802ebf:	5b                   	pop    %ebx
  802ec0:	5e                   	pop    %esi
  802ec1:	5d                   	pop    %ebp
  802ec2:	c3                   	ret    

00802ec3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802ec3:	55                   	push   %ebp
  802ec4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802ec6:	6a 00                	push   $0x0
  802ec8:	6a 00                	push   $0x0
  802eca:	6a 00                	push   $0x0
  802ecc:	6a 00                	push   $0x0
  802ece:	ff 75 08             	pushl  0x8(%ebp)
  802ed1:	6a 0a                	push   $0xa
  802ed3:	e8 01 ff ff ff       	call   802dd9 <syscall>
  802ed8:	83 c4 18             	add    $0x18,%esp
}
  802edb:	c9                   	leave  
  802edc:	c3                   	ret    

00802edd <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802edd:	55                   	push   %ebp
  802ede:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802ee0:	6a 00                	push   $0x0
  802ee2:	6a 00                	push   $0x0
  802ee4:	6a 00                	push   $0x0
  802ee6:	ff 75 0c             	pushl  0xc(%ebp)
  802ee9:	ff 75 08             	pushl  0x8(%ebp)
  802eec:	6a 0b                	push   $0xb
  802eee:	e8 e6 fe ff ff       	call   802dd9 <syscall>
  802ef3:	83 c4 18             	add    $0x18,%esp
}
  802ef6:	c9                   	leave  
  802ef7:	c3                   	ret    

00802ef8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802ef8:	55                   	push   %ebp
  802ef9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802efb:	6a 00                	push   $0x0
  802efd:	6a 00                	push   $0x0
  802eff:	6a 00                	push   $0x0
  802f01:	6a 00                	push   $0x0
  802f03:	6a 00                	push   $0x0
  802f05:	6a 0c                	push   $0xc
  802f07:	e8 cd fe ff ff       	call   802dd9 <syscall>
  802f0c:	83 c4 18             	add    $0x18,%esp
}
  802f0f:	c9                   	leave  
  802f10:	c3                   	ret    

00802f11 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802f11:	55                   	push   %ebp
  802f12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802f14:	6a 00                	push   $0x0
  802f16:	6a 00                	push   $0x0
  802f18:	6a 00                	push   $0x0
  802f1a:	6a 00                	push   $0x0
  802f1c:	6a 00                	push   $0x0
  802f1e:	6a 0d                	push   $0xd
  802f20:	e8 b4 fe ff ff       	call   802dd9 <syscall>
  802f25:	83 c4 18             	add    $0x18,%esp
}
  802f28:	c9                   	leave  
  802f29:	c3                   	ret    

00802f2a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802f2a:	55                   	push   %ebp
  802f2b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802f2d:	6a 00                	push   $0x0
  802f2f:	6a 00                	push   $0x0
  802f31:	6a 00                	push   $0x0
  802f33:	6a 00                	push   $0x0
  802f35:	6a 00                	push   $0x0
  802f37:	6a 0e                	push   $0xe
  802f39:	e8 9b fe ff ff       	call   802dd9 <syscall>
  802f3e:	83 c4 18             	add    $0x18,%esp
}
  802f41:	c9                   	leave  
  802f42:	c3                   	ret    

00802f43 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802f43:	55                   	push   %ebp
  802f44:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802f46:	6a 00                	push   $0x0
  802f48:	6a 00                	push   $0x0
  802f4a:	6a 00                	push   $0x0
  802f4c:	6a 00                	push   $0x0
  802f4e:	6a 00                	push   $0x0
  802f50:	6a 0f                	push   $0xf
  802f52:	e8 82 fe ff ff       	call   802dd9 <syscall>
  802f57:	83 c4 18             	add    $0x18,%esp
}
  802f5a:	c9                   	leave  
  802f5b:	c3                   	ret    

00802f5c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802f5c:	55                   	push   %ebp
  802f5d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802f5f:	6a 00                	push   $0x0
  802f61:	6a 00                	push   $0x0
  802f63:	6a 00                	push   $0x0
  802f65:	6a 00                	push   $0x0
  802f67:	ff 75 08             	pushl  0x8(%ebp)
  802f6a:	6a 10                	push   $0x10
  802f6c:	e8 68 fe ff ff       	call   802dd9 <syscall>
  802f71:	83 c4 18             	add    $0x18,%esp
}
  802f74:	c9                   	leave  
  802f75:	c3                   	ret    

00802f76 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802f76:	55                   	push   %ebp
  802f77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802f79:	6a 00                	push   $0x0
  802f7b:	6a 00                	push   $0x0
  802f7d:	6a 00                	push   $0x0
  802f7f:	6a 00                	push   $0x0
  802f81:	6a 00                	push   $0x0
  802f83:	6a 11                	push   $0x11
  802f85:	e8 4f fe ff ff       	call   802dd9 <syscall>
  802f8a:	83 c4 18             	add    $0x18,%esp
}
  802f8d:	90                   	nop
  802f8e:	c9                   	leave  
  802f8f:	c3                   	ret    

00802f90 <sys_cputc>:

void
sys_cputc(const char c)
{
  802f90:	55                   	push   %ebp
  802f91:	89 e5                	mov    %esp,%ebp
  802f93:	83 ec 04             	sub    $0x4,%esp
  802f96:	8b 45 08             	mov    0x8(%ebp),%eax
  802f99:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802f9c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802fa0:	6a 00                	push   $0x0
  802fa2:	6a 00                	push   $0x0
  802fa4:	6a 00                	push   $0x0
  802fa6:	6a 00                	push   $0x0
  802fa8:	50                   	push   %eax
  802fa9:	6a 01                	push   $0x1
  802fab:	e8 29 fe ff ff       	call   802dd9 <syscall>
  802fb0:	83 c4 18             	add    $0x18,%esp
}
  802fb3:	90                   	nop
  802fb4:	c9                   	leave  
  802fb5:	c3                   	ret    

00802fb6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802fb6:	55                   	push   %ebp
  802fb7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802fb9:	6a 00                	push   $0x0
  802fbb:	6a 00                	push   $0x0
  802fbd:	6a 00                	push   $0x0
  802fbf:	6a 00                	push   $0x0
  802fc1:	6a 00                	push   $0x0
  802fc3:	6a 14                	push   $0x14
  802fc5:	e8 0f fe ff ff       	call   802dd9 <syscall>
  802fca:	83 c4 18             	add    $0x18,%esp
}
  802fcd:	90                   	nop
  802fce:	c9                   	leave  
  802fcf:	c3                   	ret    

00802fd0 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802fd0:	55                   	push   %ebp
  802fd1:	89 e5                	mov    %esp,%ebp
  802fd3:	83 ec 04             	sub    $0x4,%esp
  802fd6:	8b 45 10             	mov    0x10(%ebp),%eax
  802fd9:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802fdc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802fdf:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe6:	6a 00                	push   $0x0
  802fe8:	51                   	push   %ecx
  802fe9:	52                   	push   %edx
  802fea:	ff 75 0c             	pushl  0xc(%ebp)
  802fed:	50                   	push   %eax
  802fee:	6a 15                	push   $0x15
  802ff0:	e8 e4 fd ff ff       	call   802dd9 <syscall>
  802ff5:	83 c4 18             	add    $0x18,%esp
}
  802ff8:	c9                   	leave  
  802ff9:	c3                   	ret    

00802ffa <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802ffa:	55                   	push   %ebp
  802ffb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802ffd:	8b 55 10             	mov    0x10(%ebp),%edx
  803000:	8b 45 0c             	mov    0xc(%ebp),%eax
  803003:	6a 00                	push   $0x0
  803005:	6a 00                	push   $0x0
  803007:	52                   	push   %edx
  803008:	50                   	push   %eax
  803009:	ff 75 08             	pushl  0x8(%ebp)
  80300c:	6a 16                	push   $0x16
  80300e:	e8 c6 fd ff ff       	call   802dd9 <syscall>
  803013:	83 c4 18             	add    $0x18,%esp
}
  803016:	c9                   	leave  
  803017:	c3                   	ret    

00803018 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803018:	55                   	push   %ebp
  803019:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80301b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80301e:	8b 45 08             	mov    0x8(%ebp),%eax
  803021:	6a 00                	push   $0x0
  803023:	6a 00                	push   $0x0
  803025:	6a 00                	push   $0x0
  803027:	52                   	push   %edx
  803028:	50                   	push   %eax
  803029:	6a 17                	push   $0x17
  80302b:	e8 a9 fd ff ff       	call   802dd9 <syscall>
  803030:	83 c4 18             	add    $0x18,%esp
}
  803033:	c9                   	leave  
  803034:	c3                   	ret    

00803035 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803035:	55                   	push   %ebp
  803036:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803038:	8b 55 0c             	mov    0xc(%ebp),%edx
  80303b:	8b 45 08             	mov    0x8(%ebp),%eax
  80303e:	6a 00                	push   $0x0
  803040:	6a 00                	push   $0x0
  803042:	6a 00                	push   $0x0
  803044:	52                   	push   %edx
  803045:	50                   	push   %eax
  803046:	6a 18                	push   $0x18
  803048:	e8 8c fd ff ff       	call   802dd9 <syscall>
  80304d:	83 c4 18             	add    $0x18,%esp
}
  803050:	c9                   	leave  
  803051:	c3                   	ret    

00803052 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803052:	55                   	push   %ebp
  803053:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803055:	8b 45 08             	mov    0x8(%ebp),%eax
  803058:	6a 00                	push   $0x0
  80305a:	ff 75 14             	pushl  0x14(%ebp)
  80305d:	ff 75 10             	pushl  0x10(%ebp)
  803060:	ff 75 0c             	pushl  0xc(%ebp)
  803063:	50                   	push   %eax
  803064:	6a 19                	push   $0x19
  803066:	e8 6e fd ff ff       	call   802dd9 <syscall>
  80306b:	83 c4 18             	add    $0x18,%esp
}
  80306e:	c9                   	leave  
  80306f:	c3                   	ret    

00803070 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803070:	55                   	push   %ebp
  803071:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803073:	8b 45 08             	mov    0x8(%ebp),%eax
  803076:	6a 00                	push   $0x0
  803078:	6a 00                	push   $0x0
  80307a:	6a 00                	push   $0x0
  80307c:	6a 00                	push   $0x0
  80307e:	50                   	push   %eax
  80307f:	6a 1a                	push   $0x1a
  803081:	e8 53 fd ff ff       	call   802dd9 <syscall>
  803086:	83 c4 18             	add    $0x18,%esp
}
  803089:	90                   	nop
  80308a:	c9                   	leave  
  80308b:	c3                   	ret    

0080308c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80308c:	55                   	push   %ebp
  80308d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80308f:	8b 45 08             	mov    0x8(%ebp),%eax
  803092:	6a 00                	push   $0x0
  803094:	6a 00                	push   $0x0
  803096:	6a 00                	push   $0x0
  803098:	6a 00                	push   $0x0
  80309a:	50                   	push   %eax
  80309b:	6a 1b                	push   $0x1b
  80309d:	e8 37 fd ff ff       	call   802dd9 <syscall>
  8030a2:	83 c4 18             	add    $0x18,%esp
}
  8030a5:	c9                   	leave  
  8030a6:	c3                   	ret    

008030a7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8030a7:	55                   	push   %ebp
  8030a8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8030aa:	6a 00                	push   $0x0
  8030ac:	6a 00                	push   $0x0
  8030ae:	6a 00                	push   $0x0
  8030b0:	6a 00                	push   $0x0
  8030b2:	6a 00                	push   $0x0
  8030b4:	6a 05                	push   $0x5
  8030b6:	e8 1e fd ff ff       	call   802dd9 <syscall>
  8030bb:	83 c4 18             	add    $0x18,%esp
}
  8030be:	c9                   	leave  
  8030bf:	c3                   	ret    

008030c0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8030c0:	55                   	push   %ebp
  8030c1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8030c3:	6a 00                	push   $0x0
  8030c5:	6a 00                	push   $0x0
  8030c7:	6a 00                	push   $0x0
  8030c9:	6a 00                	push   $0x0
  8030cb:	6a 00                	push   $0x0
  8030cd:	6a 06                	push   $0x6
  8030cf:	e8 05 fd ff ff       	call   802dd9 <syscall>
  8030d4:	83 c4 18             	add    $0x18,%esp
}
  8030d7:	c9                   	leave  
  8030d8:	c3                   	ret    

008030d9 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8030d9:	55                   	push   %ebp
  8030da:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8030dc:	6a 00                	push   $0x0
  8030de:	6a 00                	push   $0x0
  8030e0:	6a 00                	push   $0x0
  8030e2:	6a 00                	push   $0x0
  8030e4:	6a 00                	push   $0x0
  8030e6:	6a 07                	push   $0x7
  8030e8:	e8 ec fc ff ff       	call   802dd9 <syscall>
  8030ed:	83 c4 18             	add    $0x18,%esp
}
  8030f0:	c9                   	leave  
  8030f1:	c3                   	ret    

008030f2 <sys_exit_env>:


void sys_exit_env(void)
{
  8030f2:	55                   	push   %ebp
  8030f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8030f5:	6a 00                	push   $0x0
  8030f7:	6a 00                	push   $0x0
  8030f9:	6a 00                	push   $0x0
  8030fb:	6a 00                	push   $0x0
  8030fd:	6a 00                	push   $0x0
  8030ff:	6a 1c                	push   $0x1c
  803101:	e8 d3 fc ff ff       	call   802dd9 <syscall>
  803106:	83 c4 18             	add    $0x18,%esp
}
  803109:	90                   	nop
  80310a:	c9                   	leave  
  80310b:	c3                   	ret    

0080310c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80310c:	55                   	push   %ebp
  80310d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80310f:	6a 00                	push   $0x0
  803111:	6a 00                	push   $0x0
  803113:	ff 75 10             	pushl  0x10(%ebp)
  803116:	ff 75 0c             	pushl  0xc(%ebp)
  803119:	ff 75 08             	pushl  0x8(%ebp)
  80311c:	6a 13                	push   $0x13
  80311e:	e8 b6 fc ff ff       	call   802dd9 <syscall>
  803123:	83 c4 18             	add    $0x18,%esp
	return ;
  803126:	90                   	nop
}
  803127:	c9                   	leave  
  803128:	c3                   	ret    

00803129 <sys_rcr2>:
uint32 sys_rcr2()
{
  803129:	55                   	push   %ebp
  80312a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80312c:	6a 00                	push   $0x0
  80312e:	6a 00                	push   $0x0
  803130:	6a 00                	push   $0x0
  803132:	6a 00                	push   $0x0
  803134:	6a 00                	push   $0x0
  803136:	6a 1e                	push   $0x1e
  803138:	e8 9c fc ff ff       	call   802dd9 <syscall>
  80313d:	83 c4 18             	add    $0x18,%esp
}
  803140:	c9                   	leave  
  803141:	c3                   	ret    

00803142 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803142:	55                   	push   %ebp
  803143:	89 e5                	mov    %esp,%ebp
  803145:	83 ec 04             	sub    $0x4,%esp
  803148:	8b 45 08             	mov    0x8(%ebp),%eax
  80314b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80314e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803152:	6a 00                	push   $0x0
  803154:	6a 00                	push   $0x0
  803156:	6a 00                	push   $0x0
  803158:	6a 00                	push   $0x0
  80315a:	50                   	push   %eax
  80315b:	6a 1f                	push   $0x1f
  80315d:	e8 77 fc ff ff       	call   802dd9 <syscall>
  803162:	83 c4 18             	add    $0x18,%esp
	return ;
  803165:	90                   	nop
}
  803166:	c9                   	leave  
  803167:	c3                   	ret    

00803168 <rsttst>:
void rsttst()
{
  803168:	55                   	push   %ebp
  803169:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80316b:	6a 00                	push   $0x0
  80316d:	6a 00                	push   $0x0
  80316f:	6a 00                	push   $0x0
  803171:	6a 00                	push   $0x0
  803173:	6a 00                	push   $0x0
  803175:	6a 21                	push   $0x21
  803177:	e8 5d fc ff ff       	call   802dd9 <syscall>
  80317c:	83 c4 18             	add    $0x18,%esp
	return ;
  80317f:	90                   	nop
}
  803180:	c9                   	leave  
  803181:	c3                   	ret    

00803182 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803182:	55                   	push   %ebp
  803183:	89 e5                	mov    %esp,%ebp
  803185:	83 ec 04             	sub    $0x4,%esp
  803188:	8b 45 14             	mov    0x14(%ebp),%eax
  80318b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80318e:	8b 55 18             	mov    0x18(%ebp),%edx
  803191:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803195:	52                   	push   %edx
  803196:	50                   	push   %eax
  803197:	ff 75 10             	pushl  0x10(%ebp)
  80319a:	ff 75 0c             	pushl  0xc(%ebp)
  80319d:	ff 75 08             	pushl  0x8(%ebp)
  8031a0:	6a 20                	push   $0x20
  8031a2:	e8 32 fc ff ff       	call   802dd9 <syscall>
  8031a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8031aa:	90                   	nop
}
  8031ab:	c9                   	leave  
  8031ac:	c3                   	ret    

008031ad <chktst>:
void chktst(uint32 n)
{
  8031ad:	55                   	push   %ebp
  8031ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8031b0:	6a 00                	push   $0x0
  8031b2:	6a 00                	push   $0x0
  8031b4:	6a 00                	push   $0x0
  8031b6:	6a 00                	push   $0x0
  8031b8:	ff 75 08             	pushl  0x8(%ebp)
  8031bb:	6a 22                	push   $0x22
  8031bd:	e8 17 fc ff ff       	call   802dd9 <syscall>
  8031c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8031c5:	90                   	nop
}
  8031c6:	c9                   	leave  
  8031c7:	c3                   	ret    

008031c8 <inctst>:

void inctst()
{
  8031c8:	55                   	push   %ebp
  8031c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8031cb:	6a 00                	push   $0x0
  8031cd:	6a 00                	push   $0x0
  8031cf:	6a 00                	push   $0x0
  8031d1:	6a 00                	push   $0x0
  8031d3:	6a 00                	push   $0x0
  8031d5:	6a 23                	push   $0x23
  8031d7:	e8 fd fb ff ff       	call   802dd9 <syscall>
  8031dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8031df:	90                   	nop
}
  8031e0:	c9                   	leave  
  8031e1:	c3                   	ret    

008031e2 <gettst>:
uint32 gettst()
{
  8031e2:	55                   	push   %ebp
  8031e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8031e5:	6a 00                	push   $0x0
  8031e7:	6a 00                	push   $0x0
  8031e9:	6a 00                	push   $0x0
  8031eb:	6a 00                	push   $0x0
  8031ed:	6a 00                	push   $0x0
  8031ef:	6a 24                	push   $0x24
  8031f1:	e8 e3 fb ff ff       	call   802dd9 <syscall>
  8031f6:	83 c4 18             	add    $0x18,%esp
}
  8031f9:	c9                   	leave  
  8031fa:	c3                   	ret    

008031fb <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8031fb:	55                   	push   %ebp
  8031fc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8031fe:	6a 00                	push   $0x0
  803200:	6a 00                	push   $0x0
  803202:	6a 00                	push   $0x0
  803204:	6a 00                	push   $0x0
  803206:	6a 00                	push   $0x0
  803208:	6a 25                	push   $0x25
  80320a:	e8 ca fb ff ff       	call   802dd9 <syscall>
  80320f:	83 c4 18             	add    $0x18,%esp
  803212:	a3 4c 52 94 00       	mov    %eax,0x94524c
	return uheapPlaceStrategy ;
  803217:	a1 4c 52 94 00       	mov    0x94524c,%eax
}
  80321c:	c9                   	leave  
  80321d:	c3                   	ret    

0080321e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80321e:	55                   	push   %ebp
  80321f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803221:	8b 45 08             	mov    0x8(%ebp),%eax
  803224:	a3 4c 52 94 00       	mov    %eax,0x94524c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803229:	6a 00                	push   $0x0
  80322b:	6a 00                	push   $0x0
  80322d:	6a 00                	push   $0x0
  80322f:	6a 00                	push   $0x0
  803231:	ff 75 08             	pushl  0x8(%ebp)
  803234:	6a 26                	push   $0x26
  803236:	e8 9e fb ff ff       	call   802dd9 <syscall>
  80323b:	83 c4 18             	add    $0x18,%esp
	return ;
  80323e:	90                   	nop
}
  80323f:	c9                   	leave  
  803240:	c3                   	ret    

00803241 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803241:	55                   	push   %ebp
  803242:	89 e5                	mov    %esp,%ebp
  803244:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803245:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803248:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80324b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80324e:	8b 45 08             	mov    0x8(%ebp),%eax
  803251:	6a 00                	push   $0x0
  803253:	53                   	push   %ebx
  803254:	51                   	push   %ecx
  803255:	52                   	push   %edx
  803256:	50                   	push   %eax
  803257:	6a 27                	push   $0x27
  803259:	e8 7b fb ff ff       	call   802dd9 <syscall>
  80325e:	83 c4 18             	add    $0x18,%esp
}
  803261:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803264:	c9                   	leave  
  803265:	c3                   	ret    

00803266 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803266:	55                   	push   %ebp
  803267:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803269:	8b 55 0c             	mov    0xc(%ebp),%edx
  80326c:	8b 45 08             	mov    0x8(%ebp),%eax
  80326f:	6a 00                	push   $0x0
  803271:	6a 00                	push   $0x0
  803273:	6a 00                	push   $0x0
  803275:	52                   	push   %edx
  803276:	50                   	push   %eax
  803277:	6a 28                	push   $0x28
  803279:	e8 5b fb ff ff       	call   802dd9 <syscall>
  80327e:	83 c4 18             	add    $0x18,%esp
}
  803281:	c9                   	leave  
  803282:	c3                   	ret    

00803283 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803283:	55                   	push   %ebp
  803284:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803286:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803289:	8b 55 0c             	mov    0xc(%ebp),%edx
  80328c:	8b 45 08             	mov    0x8(%ebp),%eax
  80328f:	6a 00                	push   $0x0
  803291:	51                   	push   %ecx
  803292:	ff 75 10             	pushl  0x10(%ebp)
  803295:	52                   	push   %edx
  803296:	50                   	push   %eax
  803297:	6a 29                	push   $0x29
  803299:	e8 3b fb ff ff       	call   802dd9 <syscall>
  80329e:	83 c4 18             	add    $0x18,%esp
}
  8032a1:	c9                   	leave  
  8032a2:	c3                   	ret    

008032a3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8032a3:	55                   	push   %ebp
  8032a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8032a6:	6a 00                	push   $0x0
  8032a8:	6a 00                	push   $0x0
  8032aa:	ff 75 10             	pushl  0x10(%ebp)
  8032ad:	ff 75 0c             	pushl  0xc(%ebp)
  8032b0:	ff 75 08             	pushl  0x8(%ebp)
  8032b3:	6a 12                	push   $0x12
  8032b5:	e8 1f fb ff ff       	call   802dd9 <syscall>
  8032ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8032bd:	90                   	nop
}
  8032be:	c9                   	leave  
  8032bf:	c3                   	ret    

008032c0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8032c0:	55                   	push   %ebp
  8032c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8032c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8032c9:	6a 00                	push   $0x0
  8032cb:	6a 00                	push   $0x0
  8032cd:	6a 00                	push   $0x0
  8032cf:	52                   	push   %edx
  8032d0:	50                   	push   %eax
  8032d1:	6a 2a                	push   $0x2a
  8032d3:	e8 01 fb ff ff       	call   802dd9 <syscall>
  8032d8:	83 c4 18             	add    $0x18,%esp
	return;
  8032db:	90                   	nop
}
  8032dc:	c9                   	leave  
  8032dd:	c3                   	ret    

008032de <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8032de:	55                   	push   %ebp
  8032df:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8032e1:	6a 00                	push   $0x0
  8032e3:	6a 00                	push   $0x0
  8032e5:	6a 00                	push   $0x0
  8032e7:	6a 00                	push   $0x0
  8032e9:	6a 00                	push   $0x0
  8032eb:	6a 2b                	push   $0x2b
  8032ed:	e8 e7 fa ff ff       	call   802dd9 <syscall>
  8032f2:	83 c4 18             	add    $0x18,%esp
}
  8032f5:	c9                   	leave  
  8032f6:	c3                   	ret    

008032f7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8032f7:	55                   	push   %ebp
  8032f8:	89 e5                	mov    %esp,%ebp
  8032fa:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8032fd:	83 ec 04             	sub    $0x4,%esp
  803300:	68 38 4e 80 00       	push   $0x804e38
  803305:	68 0a 01 00 00       	push   $0x10a
  80330a:	68 48 4e 80 00       	push   $0x804e48
  80330f:	e8 ea e7 ff ff       	call   801afe <_panic>

00803314 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803314:	55                   	push   %ebp
  803315:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803317:	6a 00                	push   $0x0
  803319:	6a 00                	push   $0x0
  80331b:	6a 00                	push   $0x0
  80331d:	ff 75 0c             	pushl  0xc(%ebp)
  803320:	ff 75 08             	pushl  0x8(%ebp)
  803323:	6a 33                	push   $0x33
  803325:	e8 af fa ff ff       	call   802dd9 <syscall>
  80332a:	83 c4 18             	add    $0x18,%esp
	return;
  80332d:	90                   	nop
}
  80332e:	c9                   	leave  
  80332f:	c3                   	ret    

00803330 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803330:	55                   	push   %ebp
  803331:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803333:	6a 00                	push   $0x0
  803335:	6a 00                	push   $0x0
  803337:	6a 00                	push   $0x0
  803339:	ff 75 0c             	pushl  0xc(%ebp)
  80333c:	ff 75 08             	pushl  0x8(%ebp)
  80333f:	6a 34                	push   $0x34
  803341:	e8 93 fa ff ff       	call   802dd9 <syscall>
  803346:	83 c4 18             	add    $0x18,%esp
	return ;
  803349:	90                   	nop
}
  80334a:	c9                   	leave  
  80334b:	c3                   	ret    

0080334c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80334c:	55                   	push   %ebp
  80334d:	89 e5                	mov    %esp,%ebp
  80334f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803352:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803359:	eb 36                	jmp    803391 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80335b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80335e:	c1 e0 04             	shl    $0x4,%eax
  803361:	05 60 52 94 00       	add    $0x945260,%eax
  803366:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80336c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80336f:	c1 e0 04             	shl    $0x4,%eax
  803372:	05 64 52 94 00       	add    $0x945264,%eax
  803377:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80337d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803380:	c1 e0 04             	shl    $0x4,%eax
  803383:	05 6c 52 94 00       	add    $0x94526c,%eax
  803388:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80338e:	ff 45 fc             	incl   -0x4(%ebp)
  803391:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803395:	7e c4                	jle    80335b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803397:	90                   	nop
  803398:	c9                   	leave  
  803399:	c3                   	ret    

0080339a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80339a:	55                   	push   %ebp
  80339b:	89 e5                	mov    %esp,%ebp
  80339d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8033a0:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8033a7:	eb 24                	jmp    8033cd <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8033a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033ac:	c1 e0 04             	shl    $0x4,%eax
  8033af:	05 6c 52 94 00       	add    $0x94526c,%eax
  8033b4:	8b 00                	mov    (%eax),%eax
  8033b6:	83 ec 04             	sub    $0x4,%esp
  8033b9:	50                   	push   %eax
  8033ba:	ff 75 f4             	pushl  -0xc(%ebp)
  8033bd:	68 58 4e 80 00       	push   $0x804e58
  8033c2:	e8 05 ea ff ff       	call   801dcc <cprintf>
  8033c7:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8033ca:	ff 45 f4             	incl   -0xc(%ebp)
  8033cd:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8033d1:	7e d6                	jle    8033a9 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8033d3:	90                   	nop
  8033d4:	c9                   	leave  
  8033d5:	c3                   	ret    

008033d6 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8033d6:	55                   	push   %ebp
  8033d7:	89 e5                	mov    %esp,%ebp
  8033d9:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8033dc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033e0:	75 07                	jne    8033e9 <get_block_size+0x13>
			return 0;
  8033e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8033e7:	eb 1c                	jmp    803405 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8033e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8033ec:	83 e8 0a             	sub    $0xa,%eax
  8033ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8033f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8033f5:	8a 00                	mov    (%eax),%al
  8033f7:	0f b6 c0             	movzbl %al,%eax
  8033fa:	ba 01 00 00 00       	mov    $0x1,%edx
  8033ff:	88 c1                	mov    %al,%cl
  803401:	d3 e2                	shl    %cl,%edx
  803403:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  803405:	c9                   	leave  
  803406:	c3                   	ret    

00803407 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803407:	55                   	push   %ebp
  803408:	89 e5                	mov    %esp,%ebp
  80340a:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  80340d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803411:	75 0a                	jne    80341d <alloc_block+0x16>
			return NULL;
  803413:	b8 00 00 00 00       	mov    $0x0,%eax
  803418:	e9 b7 02 00 00       	jmp    8036d4 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  80341d:	8b 45 08             	mov    0x8(%ebp),%eax
  803420:	83 c0 0a             	add    $0xa,%eax
  803423:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803426:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  80342d:	eb 03                	jmp    803432 <alloc_block+0x2b>
		{
			target_level++;
  80342f:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803432:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803435:	ba 01 00 00 00       	mov    $0x1,%edx
  80343a:	88 c1                	mov    %al,%cl
  80343c:	d3 e2                	shl    %cl,%edx
  80343e:	89 d0                	mov    %edx,%eax
  803440:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803443:	72 ea                	jb     80342f <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803445:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803449:	7e 0a                	jle    803455 <alloc_block+0x4e>
			return NULL;
  80344b:	b8 00 00 00 00       	mov    $0x0,%eax
  803450:	e9 7f 02 00 00       	jmp    8036d4 <alloc_block+0x2cd>

		int current_level = target_level;
  803455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803458:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80345b:	eb 03                	jmp    803460 <alloc_block+0x59>
		{
			current_level++;
  80345d:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803460:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803464:	7f 11                	jg     803477 <alloc_block+0x70>
  803466:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803469:	c1 e0 04             	shl    $0x4,%eax
  80346c:	05 60 52 94 00       	add    $0x945260,%eax
  803471:	8b 00                	mov    (%eax),%eax
  803473:	85 c0                	test   %eax,%eax
  803475:	74 e6                	je     80345d <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803477:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80347b:	0f 8e 94 00 00 00    	jle    803515 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803481:	e8 6a f8 ff ff       	call   802cf0 <create_buddy_space>
  803486:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803489:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80348d:	75 0a                	jne    803499 <alloc_block+0x92>
				return NULL;
  80348f:	b8 00 00 00 00       	mov    $0x0,%eax
  803494:	e9 3b 02 00 00       	jmp    8036d4 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803499:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80349c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80349f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034a2:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8034a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034a8:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8034ac:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8034b0:	75 14                	jne    8034c6 <alloc_block+0xbf>
  8034b2:	83 ec 04             	sub    $0x4,%esp
  8034b5:	68 68 4e 80 00       	push   $0x804e68
  8034ba:	6a 5b                	push   $0x5b
  8034bc:	68 8b 4e 80 00       	push   $0x804e8b
  8034c1:	e8 38 e6 ff ff       	call   801afe <_panic>
  8034c6:	8b 15 10 53 94 00    	mov    0x945310,%edx
  8034cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034cf:	89 50 02             	mov    %edx,0x2(%eax)
  8034d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034d5:	8b 40 02             	mov    0x2(%eax),%eax
  8034d8:	85 c0                	test   %eax,%eax
  8034da:	74 0d                	je     8034e9 <alloc_block+0xe2>
  8034dc:	a1 10 53 94 00       	mov    0x945310,%eax
  8034e1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8034e4:	89 50 06             	mov    %edx,0x6(%eax)
  8034e7:	eb 08                	jmp    8034f1 <alloc_block+0xea>
  8034e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034ec:	a3 14 53 94 00       	mov    %eax,0x945314
  8034f1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034f4:	a3 10 53 94 00       	mov    %eax,0x945310
  8034f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034fc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803503:	a1 1c 53 94 00       	mov    0x94531c,%eax
  803508:	40                   	inc    %eax
  803509:	a3 1c 53 94 00       	mov    %eax,0x94531c
			current_level = BUDDY_UPPER_LEVEL;
  80350e:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  803515:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803518:	c1 e0 04             	shl    $0x4,%eax
  80351b:	05 60 52 94 00       	add    $0x945260,%eax
  803520:	8b 00                	mov    (%eax),%eax
  803522:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  803525:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803529:	75 14                	jne    80353f <alloc_block+0x138>
  80352b:	83 ec 04             	sub    $0x4,%esp
  80352e:	68 a3 4e 80 00       	push   $0x804ea3
  803533:	6a 60                	push   $0x60
  803535:	68 8b 4e 80 00       	push   $0x804e8b
  80353a:	e8 bf e5 ff ff       	call   801afe <_panic>
  80353f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803542:	8b 40 02             	mov    0x2(%eax),%eax
  803545:	85 c0                	test   %eax,%eax
  803547:	74 11                	je     80355a <alloc_block+0x153>
  803549:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80354c:	8b 40 02             	mov    0x2(%eax),%eax
  80354f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803552:	8b 52 06             	mov    0x6(%edx),%edx
  803555:	89 50 06             	mov    %edx,0x6(%eax)
  803558:	eb 14                	jmp    80356e <alloc_block+0x167>
  80355a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80355d:	8b 40 06             	mov    0x6(%eax),%eax
  803560:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803563:	c1 e2 04             	shl    $0x4,%edx
  803566:	81 c2 64 52 94 00    	add    $0x945264,%edx
  80356c:	89 02                	mov    %eax,(%edx)
  80356e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803571:	8b 40 06             	mov    0x6(%eax),%eax
  803574:	85 c0                	test   %eax,%eax
  803576:	74 11                	je     803589 <alloc_block+0x182>
  803578:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80357b:	8b 40 06             	mov    0x6(%eax),%eax
  80357e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803581:	8b 52 02             	mov    0x2(%edx),%edx
  803584:	89 50 02             	mov    %edx,0x2(%eax)
  803587:	eb 14                	jmp    80359d <alloc_block+0x196>
  803589:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80358c:	8b 40 02             	mov    0x2(%eax),%eax
  80358f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803592:	c1 e2 04             	shl    $0x4,%edx
  803595:	81 c2 60 52 94 00    	add    $0x945260,%edx
  80359b:	89 02                	mov    %eax,(%edx)
  80359d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035a0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8035a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035aa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035b4:	c1 e0 04             	shl    $0x4,%eax
  8035b7:	05 6c 52 94 00       	add    $0x94526c,%eax
  8035bc:	8b 00                	mov    (%eax),%eax
  8035be:	8d 50 ff             	lea    -0x1(%eax),%edx
  8035c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035c4:	c1 e0 04             	shl    $0x4,%eax
  8035c7:	05 6c 52 94 00       	add    $0x94526c,%eax
  8035cc:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8035ce:	e9 de 00 00 00       	jmp    8036b1 <alloc_block+0x2aa>
		{
			current_level--;
  8035d3:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8035d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035d9:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  8035dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035df:	ba 01 00 00 00       	mov    $0x1,%edx
  8035e4:	88 c1                	mov    %al,%cl
  8035e6:	d3 e2                	shl    %cl,%edx
  8035e8:	89 d0                	mov    %edx,%eax
  8035ea:	89 c2                	mov    %eax,%edx
  8035ec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8035ef:	01 d0                	add    %edx,%eax
  8035f1:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8035f4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8035f7:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8035fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035fd:	88 c2                	mov    %al,%dl
  8035ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803602:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803604:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803607:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  80360b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80360e:	88 c2                	mov    %al,%dl
  803610:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803613:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803615:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803618:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  80361c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803620:	75 14                	jne    803636 <alloc_block+0x22f>
  803622:	83 ec 04             	sub    $0x4,%esp
  803625:	68 68 4e 80 00       	push   $0x804e68
  80362a:	6a 70                	push   $0x70
  80362c:	68 8b 4e 80 00       	push   $0x804e8b
  803631:	e8 c8 e4 ff ff       	call   801afe <_panic>
  803636:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803639:	c1 e0 04             	shl    $0x4,%eax
  80363c:	05 60 52 94 00       	add    $0x945260,%eax
  803641:	8b 10                	mov    (%eax),%edx
  803643:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803646:	89 50 02             	mov    %edx,0x2(%eax)
  803649:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80364c:	8b 40 02             	mov    0x2(%eax),%eax
  80364f:	85 c0                	test   %eax,%eax
  803651:	74 15                	je     803668 <alloc_block+0x261>
  803653:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803656:	c1 e0 04             	shl    $0x4,%eax
  803659:	05 60 52 94 00       	add    $0x945260,%eax
  80365e:	8b 00                	mov    (%eax),%eax
  803660:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803663:	89 50 06             	mov    %edx,0x6(%eax)
  803666:	eb 11                	jmp    803679 <alloc_block+0x272>
  803668:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80366b:	c1 e0 04             	shl    $0x4,%eax
  80366e:	8d 90 64 52 94 00    	lea    0x945264(%eax),%edx
  803674:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803677:	89 02                	mov    %eax,(%edx)
  803679:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80367c:	c1 e0 04             	shl    $0x4,%eax
  80367f:	8d 90 60 52 94 00    	lea    0x945260(%eax),%edx
  803685:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803688:	89 02                	mov    %eax,(%edx)
  80368a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80368d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803694:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803697:	c1 e0 04             	shl    $0x4,%eax
  80369a:	05 6c 52 94 00       	add    $0x94526c,%eax
  80369f:	8b 00                	mov    (%eax),%eax
  8036a1:	8d 50 01             	lea    0x1(%eax),%edx
  8036a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036a7:	c1 e0 04             	shl    $0x4,%eax
  8036aa:	05 6c 52 94 00       	add    $0x94526c,%eax
  8036af:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8036b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036b4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8036b7:	0f 8f 16 ff ff ff    	jg     8035d3 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8036bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036c0:	88 c2                	mov    %al,%dl
  8036c2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036c5:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8036c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036ca:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  8036ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036d1:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8036d4:	c9                   	leave  
  8036d5:	c3                   	ret    

008036d6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8036d6:	55                   	push   %ebp
  8036d7:	89 e5                	mov    %esp,%ebp
  8036d9:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8036dc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8036e0:	0f 84 6e 03 00 00    	je     803a54 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8036e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8036e9:	83 e8 0a             	sub    $0xa,%eax
  8036ec:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8036ef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8036f2:	8a 40 01             	mov    0x1(%eax),%al
  8036f5:	84 c0                	test   %al,%al
  8036f7:	0f 85 5a 03 00 00    	jne    803a57 <free_block+0x381>
			return;

		int current_level = block->level;
  8036fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803700:	8a 00                	mov    (%eax),%al
  803702:	0f b6 c0             	movzbl %al,%eax
  803705:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  803708:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80370b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  80370f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803712:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  803715:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803718:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80371b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80371e:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803723:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  803726:	e9 34 01 00 00       	jmp    80385f <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  80372b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80372e:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803731:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803734:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803737:	ba 01 00 00 00       	mov    $0x1,%edx
  80373c:	88 c1                	mov    %al,%cl
  80373e:	d3 e2                	shl    %cl,%edx
  803740:	89 d0                	mov    %edx,%eax
  803742:	33 45 e0             	xor    -0x20(%ebp),%eax
  803745:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803748:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80374b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80374e:	01 d0                	add    %edx,%eax
  803750:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803753:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803756:	05 00 10 00 00       	add    $0x1000,%eax
  80375b:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80375e:	0f 86 07 01 00 00    	jbe    80386b <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803764:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803767:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80376a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80376d:	8a 40 01             	mov    0x1(%eax),%al
  803770:	84 c0                	test   %al,%al
  803772:	0f 84 f4 00 00 00    	je     80386c <free_block+0x196>
  803778:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80377b:	8a 00                	mov    (%eax),%al
  80377d:	0f b6 c0             	movzbl %al,%eax
  803780:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803783:	0f 85 e3 00 00 00    	jne    80386c <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803789:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80378d:	75 17                	jne    8037a6 <free_block+0xd0>
  80378f:	83 ec 04             	sub    $0x4,%esp
  803792:	68 a3 4e 80 00       	push   $0x804ea3
  803797:	68 9f 00 00 00       	push   $0x9f
  80379c:	68 8b 4e 80 00       	push   $0x804e8b
  8037a1:	e8 58 e3 ff ff       	call   801afe <_panic>
  8037a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037a9:	8b 40 02             	mov    0x2(%eax),%eax
  8037ac:	85 c0                	test   %eax,%eax
  8037ae:	74 11                	je     8037c1 <free_block+0xeb>
  8037b0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037b3:	8b 40 02             	mov    0x2(%eax),%eax
  8037b6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8037b9:	8b 52 06             	mov    0x6(%edx),%edx
  8037bc:	89 50 06             	mov    %edx,0x6(%eax)
  8037bf:	eb 14                	jmp    8037d5 <free_block+0xff>
  8037c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037c4:	8b 40 06             	mov    0x6(%eax),%eax
  8037c7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8037ca:	c1 e2 04             	shl    $0x4,%edx
  8037cd:	81 c2 64 52 94 00    	add    $0x945264,%edx
  8037d3:	89 02                	mov    %eax,(%edx)
  8037d5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037d8:	8b 40 06             	mov    0x6(%eax),%eax
  8037db:	85 c0                	test   %eax,%eax
  8037dd:	74 11                	je     8037f0 <free_block+0x11a>
  8037df:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037e2:	8b 40 06             	mov    0x6(%eax),%eax
  8037e5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8037e8:	8b 52 02             	mov    0x2(%edx),%edx
  8037eb:	89 50 02             	mov    %edx,0x2(%eax)
  8037ee:	eb 14                	jmp    803804 <free_block+0x12e>
  8037f0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8037f3:	8b 40 02             	mov    0x2(%eax),%eax
  8037f6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8037f9:	c1 e2 04             	shl    $0x4,%edx
  8037fc:	81 c2 60 52 94 00    	add    $0x945260,%edx
  803802:	89 02                	mov    %eax,(%edx)
  803804:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803807:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80380e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803811:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803818:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80381b:	c1 e0 04             	shl    $0x4,%eax
  80381e:	05 6c 52 94 00       	add    $0x94526c,%eax
  803823:	8b 00                	mov    (%eax),%eax
  803825:	8d 50 ff             	lea    -0x1(%eax),%edx
  803828:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80382b:	c1 e0 04             	shl    $0x4,%eax
  80382e:	05 6c 52 94 00       	add    $0x94526c,%eax
  803833:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803835:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803838:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80383b:	39 c2                	cmp    %eax,%edx
  80383d:	73 06                	jae    803845 <free_block+0x16f>
				{
					block = buddy;
  80383f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803842:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803845:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803848:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80384b:	88 c2                	mov    %al,%dl
  80384d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803850:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803852:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803855:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803859:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80385c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80385f:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803863:	0f 8e c2 fe ff ff    	jle    80372b <free_block+0x55>
  803869:	eb 01                	jmp    80386c <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80386b:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80386c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803870:	0f 85 44 01 00 00    	jne    8039ba <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803876:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803879:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80387c:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80387f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803882:	80 f4 08             	xor    $0x8,%ah
  803885:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803888:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80388b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80388e:	01 d0                	add    %edx,%eax
  803890:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803893:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803896:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803899:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80389c:	8a 40 01             	mov    0x1(%eax),%al
  80389f:	84 c0                	test   %al,%al
  8038a1:	0f 84 a9 00 00 00    	je     803950 <free_block+0x27a>
  8038a7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8038aa:	8a 00                	mov    (%eax),%al
  8038ac:	3c 0b                	cmp    $0xb,%al
  8038ae:	0f 85 9c 00 00 00    	jne    803950 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8038b4:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8038b8:	75 17                	jne    8038d1 <free_block+0x1fb>
  8038ba:	83 ec 04             	sub    $0x4,%esp
  8038bd:	68 a3 4e 80 00       	push   $0x804ea3
  8038c2:	68 bb 00 00 00       	push   $0xbb
  8038c7:	68 8b 4e 80 00       	push   $0x804e8b
  8038cc:	e8 2d e2 ff ff       	call   801afe <_panic>
  8038d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8038d4:	8b 40 02             	mov    0x2(%eax),%eax
  8038d7:	85 c0                	test   %eax,%eax
  8038d9:	74 11                	je     8038ec <free_block+0x216>
  8038db:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8038de:	8b 40 02             	mov    0x2(%eax),%eax
  8038e1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8038e4:	8b 52 06             	mov    0x6(%edx),%edx
  8038e7:	89 50 06             	mov    %edx,0x6(%eax)
  8038ea:	eb 0b                	jmp    8038f7 <free_block+0x221>
  8038ec:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8038ef:	8b 40 06             	mov    0x6(%eax),%eax
  8038f2:	a3 14 53 94 00       	mov    %eax,0x945314
  8038f7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8038fa:	8b 40 06             	mov    0x6(%eax),%eax
  8038fd:	85 c0                	test   %eax,%eax
  8038ff:	74 11                	je     803912 <free_block+0x23c>
  803901:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803904:	8b 40 06             	mov    0x6(%eax),%eax
  803907:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80390a:	8b 52 02             	mov    0x2(%edx),%edx
  80390d:	89 50 02             	mov    %edx,0x2(%eax)
  803910:	eb 0b                	jmp    80391d <free_block+0x247>
  803912:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803915:	8b 40 02             	mov    0x2(%eax),%eax
  803918:	a3 10 53 94 00       	mov    %eax,0x945310
  80391d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803920:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803927:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80392a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803931:	a1 1c 53 94 00       	mov    0x94531c,%eax
  803936:	48                   	dec    %eax
  803937:	a3 1c 53 94 00       	mov    %eax,0x94531c
				delete_buddy_space((void *)page_start_va);
  80393c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80393f:	83 ec 0c             	sub    $0xc,%esp
  803942:	50                   	push   %eax
  803943:	e8 c2 f3 ff ff       	call   802d0a <delete_buddy_space>
  803948:	83 c4 10             	add    $0x10,%esp
  80394b:	e9 08 01 00 00       	jmp    803a58 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803950:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803954:	75 17                	jne    80396d <free_block+0x297>
  803956:	83 ec 04             	sub    $0x4,%esp
  803959:	68 c4 4e 80 00       	push   $0x804ec4
  80395e:	68 c0 00 00 00       	push   $0xc0
  803963:	68 8b 4e 80 00       	push   $0x804e8b
  803968:	e8 91 e1 ff ff       	call   801afe <_panic>
  80396d:	8b 15 14 53 94 00    	mov    0x945314,%edx
  803973:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803976:	89 50 06             	mov    %edx,0x6(%eax)
  803979:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80397c:	8b 40 06             	mov    0x6(%eax),%eax
  80397f:	85 c0                	test   %eax,%eax
  803981:	74 0d                	je     803990 <free_block+0x2ba>
  803983:	a1 14 53 94 00       	mov    0x945314,%eax
  803988:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80398b:	89 50 02             	mov    %edx,0x2(%eax)
  80398e:	eb 08                	jmp    803998 <free_block+0x2c2>
  803990:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803993:	a3 10 53 94 00       	mov    %eax,0x945310
  803998:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80399b:	a3 14 53 94 00       	mov    %eax,0x945314
  8039a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039a3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8039aa:	a1 1c 53 94 00       	mov    0x94531c,%eax
  8039af:	40                   	inc    %eax
  8039b0:	a3 1c 53 94 00       	mov    %eax,0x94531c
  8039b5:	e9 9e 00 00 00       	jmp    803a58 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8039ba:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8039be:	75 17                	jne    8039d7 <free_block+0x301>
  8039c0:	83 ec 04             	sub    $0x4,%esp
  8039c3:	68 c4 4e 80 00       	push   $0x804ec4
  8039c8:	68 c5 00 00 00       	push   $0xc5
  8039cd:	68 8b 4e 80 00       	push   $0x804e8b
  8039d2:	e8 27 e1 ff ff       	call   801afe <_panic>
  8039d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039da:	c1 e0 04             	shl    $0x4,%eax
  8039dd:	05 64 52 94 00       	add    $0x945264,%eax
  8039e2:	8b 10                	mov    (%eax),%edx
  8039e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039e7:	89 50 06             	mov    %edx,0x6(%eax)
  8039ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8039ed:	8b 40 06             	mov    0x6(%eax),%eax
  8039f0:	85 c0                	test   %eax,%eax
  8039f2:	74 15                	je     803a09 <free_block+0x333>
  8039f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039f7:	c1 e0 04             	shl    $0x4,%eax
  8039fa:	05 64 52 94 00       	add    $0x945264,%eax
  8039ff:	8b 00                	mov    (%eax),%eax
  803a01:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a04:	89 50 02             	mov    %edx,0x2(%eax)
  803a07:	eb 11                	jmp    803a1a <free_block+0x344>
  803a09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a0c:	c1 e0 04             	shl    $0x4,%eax
  803a0f:	8d 90 60 52 94 00    	lea    0x945260(%eax),%edx
  803a15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a18:	89 02                	mov    %eax,(%edx)
  803a1a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a1d:	c1 e0 04             	shl    $0x4,%eax
  803a20:	8d 90 64 52 94 00    	lea    0x945264(%eax),%edx
  803a26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a29:	89 02                	mov    %eax,(%edx)
  803a2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a2e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803a35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a38:	c1 e0 04             	shl    $0x4,%eax
  803a3b:	05 6c 52 94 00       	add    $0x94526c,%eax
  803a40:	8b 00                	mov    (%eax),%eax
  803a42:	8d 50 01             	lea    0x1(%eax),%edx
  803a45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a48:	c1 e0 04             	shl    $0x4,%eax
  803a4b:	05 6c 52 94 00       	add    $0x94526c,%eax
  803a50:	89 10                	mov    %edx,(%eax)
  803a52:	eb 04                	jmp    803a58 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803a54:	90                   	nop
  803a55:	eb 01                	jmp    803a58 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803a57:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803a58:	c9                   	leave  
  803a59:	c3                   	ret    

00803a5a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803a5a:	55                   	push   %ebp
  803a5b:	89 e5                	mov    %esp,%ebp
  803a5d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803a60:	83 ec 04             	sub    $0x4,%esp
  803a63:	68 e8 4e 80 00       	push   $0x804ee8
  803a68:	68 d6 00 00 00       	push   $0xd6
  803a6d:	68 8b 4e 80 00       	push   $0x804e8b
  803a72:	e8 87 e0 ff ff       	call   801afe <_panic>
  803a77:	90                   	nop

00803a78 <__udivdi3>:
  803a78:	55                   	push   %ebp
  803a79:	57                   	push   %edi
  803a7a:	56                   	push   %esi
  803a7b:	53                   	push   %ebx
  803a7c:	83 ec 1c             	sub    $0x1c,%esp
  803a7f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803a83:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803a87:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803a8b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803a8f:	89 ca                	mov    %ecx,%edx
  803a91:	89 f8                	mov    %edi,%eax
  803a93:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803a97:	85 f6                	test   %esi,%esi
  803a99:	75 2d                	jne    803ac8 <__udivdi3+0x50>
  803a9b:	39 cf                	cmp    %ecx,%edi
  803a9d:	77 65                	ja     803b04 <__udivdi3+0x8c>
  803a9f:	89 fd                	mov    %edi,%ebp
  803aa1:	85 ff                	test   %edi,%edi
  803aa3:	75 0b                	jne    803ab0 <__udivdi3+0x38>
  803aa5:	b8 01 00 00 00       	mov    $0x1,%eax
  803aaa:	31 d2                	xor    %edx,%edx
  803aac:	f7 f7                	div    %edi
  803aae:	89 c5                	mov    %eax,%ebp
  803ab0:	31 d2                	xor    %edx,%edx
  803ab2:	89 c8                	mov    %ecx,%eax
  803ab4:	f7 f5                	div    %ebp
  803ab6:	89 c1                	mov    %eax,%ecx
  803ab8:	89 d8                	mov    %ebx,%eax
  803aba:	f7 f5                	div    %ebp
  803abc:	89 cf                	mov    %ecx,%edi
  803abe:	89 fa                	mov    %edi,%edx
  803ac0:	83 c4 1c             	add    $0x1c,%esp
  803ac3:	5b                   	pop    %ebx
  803ac4:	5e                   	pop    %esi
  803ac5:	5f                   	pop    %edi
  803ac6:	5d                   	pop    %ebp
  803ac7:	c3                   	ret    
  803ac8:	39 ce                	cmp    %ecx,%esi
  803aca:	77 28                	ja     803af4 <__udivdi3+0x7c>
  803acc:	0f bd fe             	bsr    %esi,%edi
  803acf:	83 f7 1f             	xor    $0x1f,%edi
  803ad2:	75 40                	jne    803b14 <__udivdi3+0x9c>
  803ad4:	39 ce                	cmp    %ecx,%esi
  803ad6:	72 0a                	jb     803ae2 <__udivdi3+0x6a>
  803ad8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803adc:	0f 87 9e 00 00 00    	ja     803b80 <__udivdi3+0x108>
  803ae2:	b8 01 00 00 00       	mov    $0x1,%eax
  803ae7:	89 fa                	mov    %edi,%edx
  803ae9:	83 c4 1c             	add    $0x1c,%esp
  803aec:	5b                   	pop    %ebx
  803aed:	5e                   	pop    %esi
  803aee:	5f                   	pop    %edi
  803aef:	5d                   	pop    %ebp
  803af0:	c3                   	ret    
  803af1:	8d 76 00             	lea    0x0(%esi),%esi
  803af4:	31 ff                	xor    %edi,%edi
  803af6:	31 c0                	xor    %eax,%eax
  803af8:	89 fa                	mov    %edi,%edx
  803afa:	83 c4 1c             	add    $0x1c,%esp
  803afd:	5b                   	pop    %ebx
  803afe:	5e                   	pop    %esi
  803aff:	5f                   	pop    %edi
  803b00:	5d                   	pop    %ebp
  803b01:	c3                   	ret    
  803b02:	66 90                	xchg   %ax,%ax
  803b04:	89 d8                	mov    %ebx,%eax
  803b06:	f7 f7                	div    %edi
  803b08:	31 ff                	xor    %edi,%edi
  803b0a:	89 fa                	mov    %edi,%edx
  803b0c:	83 c4 1c             	add    $0x1c,%esp
  803b0f:	5b                   	pop    %ebx
  803b10:	5e                   	pop    %esi
  803b11:	5f                   	pop    %edi
  803b12:	5d                   	pop    %ebp
  803b13:	c3                   	ret    
  803b14:	bd 20 00 00 00       	mov    $0x20,%ebp
  803b19:	89 eb                	mov    %ebp,%ebx
  803b1b:	29 fb                	sub    %edi,%ebx
  803b1d:	89 f9                	mov    %edi,%ecx
  803b1f:	d3 e6                	shl    %cl,%esi
  803b21:	89 c5                	mov    %eax,%ebp
  803b23:	88 d9                	mov    %bl,%cl
  803b25:	d3 ed                	shr    %cl,%ebp
  803b27:	89 e9                	mov    %ebp,%ecx
  803b29:	09 f1                	or     %esi,%ecx
  803b2b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803b2f:	89 f9                	mov    %edi,%ecx
  803b31:	d3 e0                	shl    %cl,%eax
  803b33:	89 c5                	mov    %eax,%ebp
  803b35:	89 d6                	mov    %edx,%esi
  803b37:	88 d9                	mov    %bl,%cl
  803b39:	d3 ee                	shr    %cl,%esi
  803b3b:	89 f9                	mov    %edi,%ecx
  803b3d:	d3 e2                	shl    %cl,%edx
  803b3f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803b43:	88 d9                	mov    %bl,%cl
  803b45:	d3 e8                	shr    %cl,%eax
  803b47:	09 c2                	or     %eax,%edx
  803b49:	89 d0                	mov    %edx,%eax
  803b4b:	89 f2                	mov    %esi,%edx
  803b4d:	f7 74 24 0c          	divl   0xc(%esp)
  803b51:	89 d6                	mov    %edx,%esi
  803b53:	89 c3                	mov    %eax,%ebx
  803b55:	f7 e5                	mul    %ebp
  803b57:	39 d6                	cmp    %edx,%esi
  803b59:	72 19                	jb     803b74 <__udivdi3+0xfc>
  803b5b:	74 0b                	je     803b68 <__udivdi3+0xf0>
  803b5d:	89 d8                	mov    %ebx,%eax
  803b5f:	31 ff                	xor    %edi,%edi
  803b61:	e9 58 ff ff ff       	jmp    803abe <__udivdi3+0x46>
  803b66:	66 90                	xchg   %ax,%ax
  803b68:	8b 54 24 08          	mov    0x8(%esp),%edx
  803b6c:	89 f9                	mov    %edi,%ecx
  803b6e:	d3 e2                	shl    %cl,%edx
  803b70:	39 c2                	cmp    %eax,%edx
  803b72:	73 e9                	jae    803b5d <__udivdi3+0xe5>
  803b74:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803b77:	31 ff                	xor    %edi,%edi
  803b79:	e9 40 ff ff ff       	jmp    803abe <__udivdi3+0x46>
  803b7e:	66 90                	xchg   %ax,%ax
  803b80:	31 c0                	xor    %eax,%eax
  803b82:	e9 37 ff ff ff       	jmp    803abe <__udivdi3+0x46>
  803b87:	90                   	nop

00803b88 <__umoddi3>:
  803b88:	55                   	push   %ebp
  803b89:	57                   	push   %edi
  803b8a:	56                   	push   %esi
  803b8b:	53                   	push   %ebx
  803b8c:	83 ec 1c             	sub    $0x1c,%esp
  803b8f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803b93:	8b 74 24 34          	mov    0x34(%esp),%esi
  803b97:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803b9b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803b9f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803ba3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803ba7:	89 f3                	mov    %esi,%ebx
  803ba9:	89 fa                	mov    %edi,%edx
  803bab:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803baf:	89 34 24             	mov    %esi,(%esp)
  803bb2:	85 c0                	test   %eax,%eax
  803bb4:	75 1a                	jne    803bd0 <__umoddi3+0x48>
  803bb6:	39 f7                	cmp    %esi,%edi
  803bb8:	0f 86 a2 00 00 00    	jbe    803c60 <__umoddi3+0xd8>
  803bbe:	89 c8                	mov    %ecx,%eax
  803bc0:	89 f2                	mov    %esi,%edx
  803bc2:	f7 f7                	div    %edi
  803bc4:	89 d0                	mov    %edx,%eax
  803bc6:	31 d2                	xor    %edx,%edx
  803bc8:	83 c4 1c             	add    $0x1c,%esp
  803bcb:	5b                   	pop    %ebx
  803bcc:	5e                   	pop    %esi
  803bcd:	5f                   	pop    %edi
  803bce:	5d                   	pop    %ebp
  803bcf:	c3                   	ret    
  803bd0:	39 f0                	cmp    %esi,%eax
  803bd2:	0f 87 ac 00 00 00    	ja     803c84 <__umoddi3+0xfc>
  803bd8:	0f bd e8             	bsr    %eax,%ebp
  803bdb:	83 f5 1f             	xor    $0x1f,%ebp
  803bde:	0f 84 ac 00 00 00    	je     803c90 <__umoddi3+0x108>
  803be4:	bf 20 00 00 00       	mov    $0x20,%edi
  803be9:	29 ef                	sub    %ebp,%edi
  803beb:	89 fe                	mov    %edi,%esi
  803bed:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803bf1:	89 e9                	mov    %ebp,%ecx
  803bf3:	d3 e0                	shl    %cl,%eax
  803bf5:	89 d7                	mov    %edx,%edi
  803bf7:	89 f1                	mov    %esi,%ecx
  803bf9:	d3 ef                	shr    %cl,%edi
  803bfb:	09 c7                	or     %eax,%edi
  803bfd:	89 e9                	mov    %ebp,%ecx
  803bff:	d3 e2                	shl    %cl,%edx
  803c01:	89 14 24             	mov    %edx,(%esp)
  803c04:	89 d8                	mov    %ebx,%eax
  803c06:	d3 e0                	shl    %cl,%eax
  803c08:	89 c2                	mov    %eax,%edx
  803c0a:	8b 44 24 08          	mov    0x8(%esp),%eax
  803c0e:	d3 e0                	shl    %cl,%eax
  803c10:	89 44 24 04          	mov    %eax,0x4(%esp)
  803c14:	8b 44 24 08          	mov    0x8(%esp),%eax
  803c18:	89 f1                	mov    %esi,%ecx
  803c1a:	d3 e8                	shr    %cl,%eax
  803c1c:	09 d0                	or     %edx,%eax
  803c1e:	d3 eb                	shr    %cl,%ebx
  803c20:	89 da                	mov    %ebx,%edx
  803c22:	f7 f7                	div    %edi
  803c24:	89 d3                	mov    %edx,%ebx
  803c26:	f7 24 24             	mull   (%esp)
  803c29:	89 c6                	mov    %eax,%esi
  803c2b:	89 d1                	mov    %edx,%ecx
  803c2d:	39 d3                	cmp    %edx,%ebx
  803c2f:	0f 82 87 00 00 00    	jb     803cbc <__umoddi3+0x134>
  803c35:	0f 84 91 00 00 00    	je     803ccc <__umoddi3+0x144>
  803c3b:	8b 54 24 04          	mov    0x4(%esp),%edx
  803c3f:	29 f2                	sub    %esi,%edx
  803c41:	19 cb                	sbb    %ecx,%ebx
  803c43:	89 d8                	mov    %ebx,%eax
  803c45:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803c49:	d3 e0                	shl    %cl,%eax
  803c4b:	89 e9                	mov    %ebp,%ecx
  803c4d:	d3 ea                	shr    %cl,%edx
  803c4f:	09 d0                	or     %edx,%eax
  803c51:	89 e9                	mov    %ebp,%ecx
  803c53:	d3 eb                	shr    %cl,%ebx
  803c55:	89 da                	mov    %ebx,%edx
  803c57:	83 c4 1c             	add    $0x1c,%esp
  803c5a:	5b                   	pop    %ebx
  803c5b:	5e                   	pop    %esi
  803c5c:	5f                   	pop    %edi
  803c5d:	5d                   	pop    %ebp
  803c5e:	c3                   	ret    
  803c5f:	90                   	nop
  803c60:	89 fd                	mov    %edi,%ebp
  803c62:	85 ff                	test   %edi,%edi
  803c64:	75 0b                	jne    803c71 <__umoddi3+0xe9>
  803c66:	b8 01 00 00 00       	mov    $0x1,%eax
  803c6b:	31 d2                	xor    %edx,%edx
  803c6d:	f7 f7                	div    %edi
  803c6f:	89 c5                	mov    %eax,%ebp
  803c71:	89 f0                	mov    %esi,%eax
  803c73:	31 d2                	xor    %edx,%edx
  803c75:	f7 f5                	div    %ebp
  803c77:	89 c8                	mov    %ecx,%eax
  803c79:	f7 f5                	div    %ebp
  803c7b:	89 d0                	mov    %edx,%eax
  803c7d:	e9 44 ff ff ff       	jmp    803bc6 <__umoddi3+0x3e>
  803c82:	66 90                	xchg   %ax,%ax
  803c84:	89 c8                	mov    %ecx,%eax
  803c86:	89 f2                	mov    %esi,%edx
  803c88:	83 c4 1c             	add    $0x1c,%esp
  803c8b:	5b                   	pop    %ebx
  803c8c:	5e                   	pop    %esi
  803c8d:	5f                   	pop    %edi
  803c8e:	5d                   	pop    %ebp
  803c8f:	c3                   	ret    
  803c90:	3b 04 24             	cmp    (%esp),%eax
  803c93:	72 06                	jb     803c9b <__umoddi3+0x113>
  803c95:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803c99:	77 0f                	ja     803caa <__umoddi3+0x122>
  803c9b:	89 f2                	mov    %esi,%edx
  803c9d:	29 f9                	sub    %edi,%ecx
  803c9f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803ca3:	89 14 24             	mov    %edx,(%esp)
  803ca6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803caa:	8b 44 24 04          	mov    0x4(%esp),%eax
  803cae:	8b 14 24             	mov    (%esp),%edx
  803cb1:	83 c4 1c             	add    $0x1c,%esp
  803cb4:	5b                   	pop    %ebx
  803cb5:	5e                   	pop    %esi
  803cb6:	5f                   	pop    %edi
  803cb7:	5d                   	pop    %ebp
  803cb8:	c3                   	ret    
  803cb9:	8d 76 00             	lea    0x0(%esi),%esi
  803cbc:	2b 04 24             	sub    (%esp),%eax
  803cbf:	19 fa                	sbb    %edi,%edx
  803cc1:	89 d1                	mov    %edx,%ecx
  803cc3:	89 c6                	mov    %eax,%esi
  803cc5:	e9 71 ff ff ff       	jmp    803c3b <__umoddi3+0xb3>
  803cca:	66 90                	xchg   %ax,%ax
  803ccc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803cd0:	72 ea                	jb     803cbc <__umoddi3+0x134>
  803cd2:	89 d9                	mov    %ebx,%ecx
  803cd4:	e9 62 ff ff ff       	jmp    803c3b <__umoddi3+0xb3>
