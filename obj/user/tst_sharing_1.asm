
obj/user/tst_sharing_1:     file format elf32-i386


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
  800031:	e8 1f 1d 00 00       	call   801d55 <libmain>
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
  800067:	e8 c0 39 00 00       	call   803a2c <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 03 3a 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 61 32 00 00       	call   803328 <malloc>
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
  8000df:	e8 48 39 00 00       	call   803a2c <sys_calculate_free_frames>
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
  800125:	68 20 48 80 00       	push   $0x804820
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 9b 21 00 00       	call   8022cc <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 3e 39 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 48 80 00       	push   $0x80489c
  800150:	6a 0c                	push   $0xc
  800152:	e8 75 21 00 00       	call   8022cc <cprintf_colored>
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
  800174:	e8 b3 38 00 00       	call   803a2c <sys_calculate_free_frames>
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
  8001b9:	e8 6e 38 00 00       	call   803a2c <sys_calculate_free_frames>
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
  8001f8:	68 14 49 80 00       	push   $0x804914
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c8 20 00 00       	call   8022cc <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 6b 38 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 49 80 00       	push   $0x8049a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 9b 20 00 00       	call   8022cc <cprintf_colored>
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
  800270:	e8 42 3b 00 00       	call   803db7 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 4a 80 00       	push   $0x804a18
  80028f:	6a 0c                	push   $0xc
  800291:	e8 36 20 00 00       	call   8022cc <cprintf_colored>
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
  8002ae:	e8 79 37 00 00       	call   803a2c <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 bc 37 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 df 32 00 00       	call   8035b0 <free>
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
  8002fc:	e8 76 37 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 4a 80 00       	push   $0x804a50
  800318:	6a 0c                	push   $0xc
  80031a:	e8 ad 1f 00 00       	call   8022cc <cprintf_colored>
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
  8003b4:	68 9c 4a 80 00       	push   $0x804a9c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 0c 1f 00 00       	call   8022cc <cprintf_colored>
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
  8003d8:	e8 da 39 00 00       	call   803db7 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 4a 80 00       	push   $0x804ad8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 ce 1e 00 00       	call   8022cc <cprintf_colored>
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
  800414:	68 10 4b 80 00       	push   $0x804b10
  800419:	6a 03                	push   $0x3
  80041b:	e8 ac 1e 00 00       	call   8022cc <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 fb 2e 00 00       	call   803328 <malloc>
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
  800479:	68 5c 4b 80 00       	push   $0x804b5c
  80047e:	6a 03                	push   $0x3
  800480:	e8 47 1e 00 00       	call   8022cc <cprintf_colored>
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
  800542:	68 8c 4b 80 00       	push   $0x804b8c
  800547:	6a 0c                	push   $0xc
  800549:	e8 7e 1d 00 00       	call   8022cc <cprintf_colored>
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
  80061c:	68 8c 4b 80 00       	push   $0x804b8c
  800621:	6a 0c                	push   $0xc
  800623:	e8 a4 1c 00 00       	call   8022cc <cprintf_colored>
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
  8006f6:	68 8c 4b 80 00       	push   $0x804b8c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 ca 1b 00 00       	call   8022cc <cprintf_colored>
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
  8007d0:	68 8c 4b 80 00       	push   $0x804b8c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 f0 1a 00 00       	call   8022cc <cprintf_colored>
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
  8008aa:	68 8c 4b 80 00       	push   $0x804b8c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 16 1a 00 00       	call   8022cc <cprintf_colored>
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
  800984:	68 8c 4b 80 00       	push   $0x804b8c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 3c 19 00 00       	call   8022cc <cprintf_colored>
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
  800a82:	68 8c 4b 80 00       	push   $0x804b8c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 3e 18 00 00       	call   8022cc <cprintf_colored>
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
  800b80:	68 8c 4b 80 00       	push   $0x804b8c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 40 17 00 00       	call   8022cc <cprintf_colored>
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
  800c7e:	68 8c 4b 80 00       	push   $0x804b8c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 42 16 00 00       	call   8022cc <cprintf_colored>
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
  800d7c:	68 8c 4b 80 00       	push   $0x804b8c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 44 15 00 00       	call   8022cc <cprintf_colored>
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
  800e69:	68 8c 4b 80 00       	push   $0x804b8c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 57 14 00 00       	call   8022cc <cprintf_colored>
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
  800f56:	68 8c 4b 80 00       	push   $0x804b8c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 6a 13 00 00       	call   8022cc <cprintf_colored>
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
  801043:	68 8c 4b 80 00       	push   $0x804b8c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 7d 12 00 00       	call   8022cc <cprintf_colored>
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
  801066:	68 de 4b 80 00       	push   $0x804bde
  80106b:	6a 03                	push   $0x3
  80106d:	e8 5a 12 00 00       	call   8022cc <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 a1 29 00 00       	call   803a2c <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 e1 29 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 62 22 00 00       	call   803328 <malloc>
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
  8010f0:	68 fc 4b 80 00       	push   $0x804bfc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 d0 11 00 00       	call   8022cc <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 73 29 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 4c 80 00       	push   $0x804c38
  801121:	6a 0c                	push   $0xc
  801123:	e8 a4 11 00 00       	call   8022cc <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 fc 28 00 00       	call   803a2c <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 4c 80 00       	push   $0x804ca8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 78 11 00 00       	call   8022cc <cprintf_colored>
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
  80117e:	e8 a5 21 00 00       	call   803328 <malloc>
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
  801225:	68 f0 4c 80 00       	push   $0x804cf0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 9b 10 00 00       	call   8022cc <cprintf_colored>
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
  801256:	e8 5c 2b 00 00       	call   803db7 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 4d 80 00       	push   $0x804d50
  801275:	6a 0c                	push   $0xc
  801277:	e8 50 10 00 00       	call   8022cc <cprintf_colored>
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
  801297:	e8 ca 18 00 00       	call   802b66 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 70 27 00 00       	call   803a2c <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 b3 27 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 4d 80 00       	push   $0x804d94
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 da 0f 00 00       	call   8022cc <cprintf_colored>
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
  801339:	68 cc 4d 80 00       	push   $0x804dcc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 4d 80 00       	push   $0x804deb
  801348:	e8 84 0c 00 00       	call   801fd1 <_panic>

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
  801391:	68 08 4e 80 00       	push   $0x804e08
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 4d 80 00       	push   $0x804deb
  8013a0:	e8 2c 0c 00 00       	call   801fd1 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 4e 80 00       	push   $0x804e28
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 18 0f 00 00       	call   8022cc <cprintf_colored>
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
  8013e3:	68 80 4e 80 00       	push   $0x804e80
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 dd 0e 00 00       	call   8022cc <cprintf_colored>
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
  801420:	68 cc 4e 80 00       	push   $0x804ecc
  801425:	6a 03                	push   $0x3
  801427:	e8 a0 0e 00 00       	call   8022cc <cprintf_colored>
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
  80149f:	68 0c 4f 80 00       	push   $0x804f0c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 21 0e 00 00       	call   8022cc <cprintf_colored>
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
  80155a:	68 64 4f 80 00       	push   $0x804f64
  80155f:	6a 03                	push   $0x3
  801561:	e8 66 0d 00 00       	call   8022cc <cprintf_colored>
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
  8015fe:	68 8b 4f 80 00       	push   $0x804f8b
  801603:	6a 0c                	push   $0xc
  801605:	e8 c2 0c 00 00       	call   8022cc <cprintf_colored>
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
  80162b:	68 a0 4f 80 00       	push   $0x804fa0
  801630:	6a 03                	push   $0x3
  801632:	e8 95 0c 00 00       	call   8022cc <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 2a 24 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 4f 80 00       	push   $0x804fcc
  801667:	6a 0c                	push   $0xc
  801669:	e8 5e 0c 00 00       	call   8022cc <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 b3 23 00 00       	call   803a2c <sys_calculate_free_frames>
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
  8016cd:	68 38 50 80 00       	push   $0x805038
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 f3 0b 00 00       	call   8022cc <cprintf_colored>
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
  8016f3:	83 ec 40             	sub    $0x40,%esp
	printStats = 0;
  8016f6:	c7 05 00 60 80 00 00 	movl   $0x0,0x806000
  8016fd:	00 00 00 
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/

	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 90 50 80 00       	push   $0x805090
  801708:	6a 0e                	push   $0xe
  80170a:	e8 bd 0b 00 00       	call   8022cc <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 c4 50 80 00       	push   $0x8050c4
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 ab 0b 00 00       	call   8022cc <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 20 51 80 00       	push   $0x805120
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 99 0b 00 00       	call   8022cc <cprintf_colored>
  801733:	83 c4 10             	add    $0x10,%esp

	/*=================================================*/
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
#if USE_KHEAP
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  801736:	a1 38 62 94 00       	mov    0x946238,%eax
  80173b:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801741:	a1 38 62 94 00       	mov    0x946238,%eax
  801746:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80174c:	39 c2                	cmp    %eax,%edx
  80174e:	72 14                	jb     801764 <_main+0x76>
			panic("InitialWSError1: Please increase the WS size");
  801750:	83 ec 04             	sub    $0x4,%esp
  801753:	68 58 51 80 00       	push   $0x805158
  801758:	6a 1b                	push   $0x1b
  80175a:	68 85 51 80 00       	push   $0x805185
  80175f:	e8 6d 08 00 00       	call   801fd1 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	int extraPages = 1;
  801772:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
	uint32 *x, *y, *z ;
	uint32 expected ;
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801779:	c7 45 dc 00 00 00 80 	movl   $0x80000000,-0x24(%ebp)
	int freeFrames, usedDiskPages ;

	cprintf_colored(TEXT_cyan, "\n%~STEP A: checking the creation of shared variables... [45%]\n");
  801780:	83 ec 08             	sub    $0x8,%esp
  801783:	68 9c 51 80 00       	push   $0x80519c
  801788:	6a 03                	push   $0x3
  80178a:	e8 3d 0b 00 00       	call   8022cc <cprintf_colored>
  80178f:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801792:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801799:	e8 8e 22 00 00       	call   803a2c <sys_calculate_free_frames>
  80179e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017a1:	e8 d1 22 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  8017a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017a9:	83 ec 04             	sub    $0x4,%esp
  8017ac:	6a 01                	push   $0x1
  8017ae:	68 00 10 00 00       	push   $0x1000
  8017b3:	68 db 51 80 00       	push   $0x8051db
  8017b8:	e8 da 20 00 00       	call   803897 <smalloc>
  8017bd:	83 c4 10             	add    $0x10,%esp
  8017c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (x != (uint32*)pagealloc_start)
  8017c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c6:	39 45 d0             	cmp    %eax,-0x30(%ebp)
  8017c9:	74 19                	je     8017e4 <_main+0xf6>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8017cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017d2:	83 ec 08             	sub    $0x8,%esp
  8017d5:	68 e0 51 80 00       	push   $0x8051e0
  8017da:	6a 0c                	push   $0xc
  8017dc:	e8 eb 0a 00 00       	call   8022cc <cprintf_colored>
  8017e1:	83 c4 10             	add    $0x10,%esp
		expected = 1+1 ; /*1page +1table*/
  8017e4:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		int diff = (freeFrames - sys_calculate_free_frames());
  8017eb:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  8017ee:	e8 39 22 00 00       	call   803a2c <sys_calculate_free_frames>
  8017f3:	29 c3                	sub    %eax,%ebx
  8017f5:	89 d8                	mov    %ebx,%eax
  8017f7:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: Max 1 page for Buddy (if any)*/ ))
  8017fa:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8017fd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801800:	01 d0                	add    %edx,%eax
  801802:	89 c2                	mov    %eax,%edx
  801804:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801807:	83 ec 04             	sub    $0x4,%esp
  80180a:	52                   	push   %edx
  80180b:	50                   	push   %eax
  80180c:	ff 75 c8             	pushl  -0x38(%ebp)
  80180f:	e8 24 e8 ff ff       	call   800038 <inRange>
  801814:	83 c4 10             	add    $0x10,%esp
  801817:	85 c0                	test   %eax,%eax
  801819:	75 30                	jne    80184b <_main+0x15d>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong allocation (actual=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  80181b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801822:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801825:	8d 58 03             	lea    0x3(%eax),%ebx
  801828:	8b 75 d8             	mov    -0x28(%ebp),%esi
  80182b:	e8 fc 21 00 00       	call   803a2c <sys_calculate_free_frames>
  801830:	29 c6                	sub    %eax,%esi
  801832:	89 f0                	mov    %esi,%eax
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	53                   	push   %ebx
  801838:	ff 75 cc             	pushl  -0x34(%ebp)
  80183b:	50                   	push   %eax
  80183c:	68 50 52 80 00       	push   $0x805250
  801841:	6a 0c                	push   $0xc
  801843:	e8 84 0a 00 00       	call   8022cc <cprintf_colored>
  801848:	83 c4 20             	add    $0x20,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80184b:	e8 27 22 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  801850:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801853:	74 19                	je     80186e <_main+0x180>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong page file allocation: ");}
  801855:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	68 f4 52 80 00       	push   $0x8052f4
  801864:	6a 0c                	push   $0xc
  801866:	e8 61 0a 00 00       	call   8022cc <cprintf_colored>
  80186b:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80186e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801871:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801874:	01 c2                	add    %eax,%edx
  801876:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801879:	39 c2                	cmp    %eax,%edx
  80187b:	75 09                	jne    801886 <_main+0x198>
  80187d:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801884:	eb 19                	jmp    80189f <_main+0x1b1>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801886:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801889:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80188c:	01 d0                	add    %edx,%eax
  80188e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801891:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801894:	39 c2                	cmp    %eax,%edx
  801896:	75 07                	jne    80189f <_main+0x1b1>
  801898:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  80189f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8018a3:	74 04                	je     8018a9 <_main+0x1bb>
  8018a5:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8018a9:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8018b0:	e8 77 21 00 00       	call   803a2c <sys_calculate_free_frames>
  8018b5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8018b8:	e8 ba 21 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  8018bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		z = smalloc("z", PAGE_SIZE + 4, 1);
  8018c0:	83 ec 04             	sub    $0x4,%esp
  8018c3:	6a 01                	push   $0x1
  8018c5:	68 04 10 00 00       	push   $0x1004
  8018ca:	68 15 53 80 00       	push   $0x805315
  8018cf:	e8 c3 1f 00 00       	call   803897 <smalloc>
  8018d4:	83 c4 10             	add    $0x10,%esp
  8018d7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		if (z != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018da:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8018dd:	05 00 10 00 00       	add    $0x1000,%eax
  8018e2:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
  8018e5:	74 19                	je     801900 <_main+0x212>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8018e7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018ee:	83 ec 08             	sub    $0x8,%esp
  8018f1:	68 18 53 80 00       	push   $0x805318
  8018f6:	6a 0c                	push   $0xc
  8018f8:	e8 cf 09 00 00       	call   8022cc <cprintf_colored>
  8018fd:	83 c4 10             	add    $0x10,%esp
		expected = 2 ; /*2 pages*/
  801900:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801907:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  80190a:	e8 1d 21 00 00       	call   803a2c <sys_calculate_free_frames>
  80190f:	29 c3                	sub    %eax,%ebx
  801911:	89 d8                	mov    %ebx,%eax
  801913:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801916:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801919:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	89 c2                	mov    %eax,%edx
  801920:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801923:	83 ec 04             	sub    $0x4,%esp
  801926:	52                   	push   %edx
  801927:	50                   	push   %eax
  801928:	ff 75 c8             	pushl  -0x38(%ebp)
  80192b:	e8 08 e7 ff ff       	call   800038 <inRange>
  801930:	83 c4 10             	add    $0x10,%esp
  801933:	85 c0                	test   %eax,%eax
  801935:	75 26                	jne    80195d <_main+0x26f>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801937:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80193e:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801941:	e8 e6 20 00 00       	call   803a2c <sys_calculate_free_frames>
  801946:	29 c3                	sub    %eax,%ebx
  801948:	89 d8                	mov    %ebx,%eax
  80194a:	ff 75 cc             	pushl  -0x34(%ebp)
  80194d:	50                   	push   %eax
  80194e:	68 88 53 80 00       	push   $0x805388
  801953:	6a 0c                	push   $0xc
  801955:	e8 72 09 00 00       	call   8022cc <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80195d:	e8 15 21 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  801962:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801965:	74 19                	je     801980 <_main+0x292>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong page file allocation: ");}
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	83 ec 08             	sub    $0x8,%esp
  801971:	68 24 54 80 00       	push   $0x805424
  801976:	6a 0c                	push   $0xc
  801978:	e8 4f 09 00 00       	call   8022cc <cprintf_colored>
  80197d:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801980:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801983:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801986:	01 c2                	add    %eax,%edx
  801988:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80198b:	39 c2                	cmp    %eax,%edx
  80198d:	75 09                	jne    801998 <_main+0x2aa>
  80198f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801996:	eb 19                	jmp    8019b1 <_main+0x2c3>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801998:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80199b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80199e:	01 d0                	add    %edx,%eax
  8019a0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019a3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8019a6:	39 c2                	cmp    %eax,%edx
  8019a8:	75 07                	jne    8019b1 <_main+0x2c3>
  8019aa:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  8019b1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8019b5:	74 04                	je     8019bb <_main+0x2cd>
  8019b7:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)

		is_correct = 1;
  8019bb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  8019c2:	e8 65 20 00 00       	call   803a2c <sys_calculate_free_frames>
  8019c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019ca:	e8 a8 20 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		y = smalloc("y", 4, 1);
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	6a 01                	push   $0x1
  8019d7:	6a 04                	push   $0x4
  8019d9:	68 45 54 80 00       	push   $0x805445
  8019de:	e8 b4 1e 00 00       	call   803897 <smalloc>
  8019e3:	83 c4 10             	add    $0x10,%esp
  8019e6:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if (y != (uint32*)(pagealloc_start + 3 * PAGE_SIZE))
  8019e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8019ec:	05 00 30 00 00       	add    $0x3000,%eax
  8019f1:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8019f4:	74 19                	je     801a0f <_main+0x321>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8019f6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019fd:	83 ec 08             	sub    $0x8,%esp
  801a00:	68 48 54 80 00       	push   $0x805448
  801a05:	6a 0c                	push   $0xc
  801a07:	e8 c0 08 00 00       	call   8022cc <cprintf_colored>
  801a0c:	83 c4 10             	add    $0x10,%esp
		expected = 1 ; /*1 page*/
  801a0f:	c7 45 cc 01 00 00 00 	movl   $0x1,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801a16:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a19:	e8 0e 20 00 00       	call   803a2c <sys_calculate_free_frames>
  801a1e:	29 c3                	sub    %eax,%ebx
  801a20:	89 d8                	mov    %ebx,%eax
  801a22:	89 45 c8             	mov    %eax,-0x38(%ebp)
		if (!inRange(diff, expected, expected+extraPages))
  801a25:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a2b:	01 d0                	add    %edx,%eax
  801a2d:	89 c2                	mov    %eax,%edx
  801a2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a32:	83 ec 04             	sub    $0x4,%esp
  801a35:	52                   	push   %edx
  801a36:	50                   	push   %eax
  801a37:	ff 75 c8             	pushl  -0x38(%ebp)
  801a3a:	e8 f9 e5 ff ff       	call   800038 <inRange>
  801a3f:	83 c4 10             	add    $0x10,%esp
  801a42:	85 c0                	test   %eax,%eax
  801a44:	75 26                	jne    801a6c <_main+0x37e>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  801a46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a4d:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a50:	e8 d7 1f 00 00       	call   803a2c <sys_calculate_free_frames>
  801a55:	29 c3                	sub    %eax,%ebx
  801a57:	89 d8                	mov    %ebx,%eax
  801a59:	ff 75 cc             	pushl  -0x34(%ebp)
  801a5c:	50                   	push   %eax
  801a5d:	68 b8 54 80 00       	push   $0x8054b8
  801a62:	6a 0c                	push   $0xc
  801a64:	e8 63 08 00 00       	call   8022cc <cprintf_colored>
  801a69:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a6c:	e8 06 20 00 00       	call   803a77 <sys_pf_calculate_allocated_pages>
  801a71:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a74:	74 19                	je     801a8f <_main+0x3a1>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong page file allocation: ");}
  801a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a7d:	83 ec 08             	sub    $0x8,%esp
  801a80:	68 54 55 80 00       	push   $0x805554
  801a85:	6a 0c                	push   $0xc
  801a87:	e8 40 08 00 00       	call   8022cc <cprintf_colored>
  801a8c:	83 c4 10             	add    $0x10,%esp
		if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a8f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801a92:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801a95:	01 c2                	add    %eax,%edx
  801a97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801a9a:	39 c2                	cmp    %eax,%edx
  801a9c:	75 09                	jne    801aa7 <_main+0x3b9>
  801a9e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801aa5:	eb 19                	jmp    801ac0 <_main+0x3d2>
		else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801aa7:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801aaa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801aad:	01 d0                	add    %edx,%eax
  801aaf:	8d 50 ff             	lea    -0x1(%eax),%edx
  801ab2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  801ab5:	39 c2                	cmp    %eax,%edx
  801ab7:	75 07                	jne    801ac0 <_main+0x3d2>
  801ab9:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
		if (is_correct) eval += 15 ;
  801ac0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801ac4:	74 04                	je     801aca <_main+0x3dc>
  801ac6:	83 45 f4 0f          	addl   $0xf,-0xc(%ebp)
	}

	is_correct = 1;
  801aca:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP B: checking the handles... [30%]\n");
  801ad1:	83 ec 08             	sub    $0x8,%esp
  801ad4:	68 78 55 80 00       	push   $0x805578
  801ad9:	6a 03                	push   $0x3
  801adb:	e8 ec 07 00 00       	call   8022cc <cprintf_colored>
  801ae0:	83 c4 10             	add    $0x10,%esp
	{
		if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801ae3:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae8:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801aee:	83 f8 03             	cmp    $0x3,%eax
  801af1:	74 19                	je     801b0c <_main+0x41e>
		{
			is_correct = 0;
  801af3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801afa:	83 ec 08             	sub    $0x8,%esp
  801afd:	68 a4 55 80 00       	push   $0x8055a4
  801b02:	6a 0c                	push   $0xc
  801b04:	e8 c3 07 00 00       	call   8022cc <cprintf_colored>
  801b09:	83 c4 10             	add    $0x10,%esp
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
  801b0c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b13:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801b1a:	eb 7c                	jmp    801b98 <_main+0x4aa>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
  801b1c:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
  801b22:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b25:	89 d0                	mov    %edx,%eax
  801b27:	c1 e0 03             	shl    $0x3,%eax
  801b2a:	01 d0                	add    %edx,%eax
  801b2c:	01 c0                	add    %eax,%eax
  801b2e:	01 d0                	add    %edx,%eax
  801b30:	c1 e0 02             	shl    $0x2,%eax
  801b33:	01 c8                	add    %ecx,%eax
  801b35:	05 88 05 00 00       	add    $0x588,%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	3c 78                	cmp    $0x78,%al
  801b3e:	75 05                	jne    801b45 <_main+0x457>
  801b40:	ff 45 e8             	incl   -0x18(%ebp)
  801b43:	eb 50                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
  801b45:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
  801b4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b4e:	89 d0                	mov    %edx,%eax
  801b50:	c1 e0 03             	shl    $0x3,%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	01 c0                	add    %eax,%eax
  801b57:	01 d0                	add    %edx,%eax
  801b59:	c1 e0 02             	shl    $0x2,%eax
  801b5c:	01 c8                	add    %ecx,%eax
  801b5e:	05 88 05 00 00       	add    $0x588,%eax
  801b63:	8a 00                	mov    (%eax),%al
  801b65:	3c 79                	cmp    $0x79,%al
  801b67:	75 05                	jne    801b6e <_main+0x480>
  801b69:	ff 45 e8             	incl   -0x18(%ebp)
  801b6c:	eb 27                	jmp    801b95 <_main+0x4a7>
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
  801b6e:	8b 0d 38 62 94 00    	mov    0x946238,%ecx
  801b74:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801b77:	89 d0                	mov    %edx,%eax
  801b79:	c1 e0 03             	shl    $0x3,%eax
  801b7c:	01 d0                	add    %edx,%eax
  801b7e:	01 c0                	add    %eax,%eax
  801b80:	01 d0                	add    %edx,%eax
  801b82:	c1 e0 02             	shl    $0x2,%eax
  801b85:	01 c8                	add    %ecx,%eax
  801b87:	05 88 05 00 00       	add    $0x588,%eax
  801b8c:	8a 00                	mov    (%eax),%al
  801b8e:	3c 7a                	cmp    $0x7a,%al
  801b90:	75 03                	jne    801b95 <_main+0x4a7>
  801b92:	ff 45 e8             	incl   -0x18(%ebp)
			is_correct = 0;
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
		}
		struct ShareHandle *handle ;
		int numOfCorrectHandles = 0;
		for (int i = 0; i < SHARE_MAX_HANDLES; ++i)
  801b95:	ff 45 e4             	incl   -0x1c(%ebp)
  801b98:	83 7d e4 1f          	cmpl   $0x1f,-0x1c(%ebp)
  801b9c:	0f 8e 7a ff ff ff    	jle    801b1c <_main+0x42e>
		{
			if (myEnv->__shs__[i].name[0] == 'x') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'y') { numOfCorrectHandles++ ; }
			else if (myEnv->__shs__[i].name[0] == 'z') { numOfCorrectHandles++ ; }
		}
		if (numOfCorrectHandles != 3)
  801ba2:	83 7d e8 03          	cmpl   $0x3,-0x18(%ebp)
  801ba6:	74 19                	je     801bc1 <_main+0x4d3>
		{
			is_correct = 0;
  801ba8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
			cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles info is not stored correctly\n");
  801baf:	83 ec 08             	sub    $0x8,%esp
  801bb2:	68 d0 55 80 00       	push   $0x8055d0
  801bb7:	6a 0c                	push   $0xc
  801bb9:	e8 0e 07 00 00       	call   8022cc <cprintf_colored>
  801bbe:	83 c4 10             	add    $0x10,%esp
		}
	}
	if (is_correct) eval += 30 ;
  801bc1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bc5:	74 04                	je     801bcb <_main+0x4dd>
  801bc7:	83 45 f4 1e          	addl   $0x1e,-0xc(%ebp)

	is_correct = 1;
  801bcb:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
  801bd2:	83 ec 08             	sub    $0x8,%esp
  801bd5:	68 00 56 80 00       	push   $0x805600
  801bda:	6a 03                	push   $0x3
  801bdc:	e8 eb 06 00 00       	call   8022cc <cprintf_colored>
  801be1:	83 c4 10             	add    $0x10,%esp
	{
		int i=0;
  801be4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<PAGE_SIZE/4;i++)
  801beb:	eb 2d                	jmp    801c1a <_main+0x52c>
		{
			x[i] = -1;
  801bed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801bf0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bf7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801bfa:	01 d0                	add    %edx,%eax
  801bfc:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			y[i] = -1;
  801c02:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c05:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c0c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c0f:	01 d0                	add    %edx,%eax
  801c11:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)

	is_correct = 1;
	cprintf_colored(TEXT_cyan, "\n%~STEP C: checking reading & writing... [25%]\n");
	{
		int i=0;
		for(;i<PAGE_SIZE/4;i++)
  801c17:	ff 45 e0             	incl   -0x20(%ebp)
  801c1a:	81 7d e0 ff 03 00 00 	cmpl   $0x3ff,-0x20(%ebp)
  801c21:	7e ca                	jle    801bed <_main+0x4ff>
		{
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
  801c23:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
		for(;i<2*PAGE_SIZE/4;i++)
  801c2a:	eb 18                	jmp    801c44 <_main+0x556>
		{
			z[i] = -1;
  801c2c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801c2f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801c36:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801c39:	01 d0                	add    %edx,%eax
  801c3b:	c7 00 ff ff ff ff    	movl   $0xffffffff,(%eax)
			x[i] = -1;
			y[i] = -1;
		}

		i=0;
		for(;i<2*PAGE_SIZE/4;i++)
  801c41:	ff 45 e0             	incl   -0x20(%ebp)
  801c44:	81 7d e0 ff 07 00 00 	cmpl   $0x7ff,-0x20(%ebp)
  801c4b:	7e df                	jle    801c2c <_main+0x53e>
		{
			z[i] = -1;
		}

		if( x[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c4d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c50:	8b 00                	mov    (%eax),%eax
  801c52:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c55:	74 19                	je     801c70 <_main+0x582>
  801c57:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c5e:	83 ec 08             	sub    $0x8,%esp
  801c61:	68 30 56 80 00       	push   $0x805630
  801c66:	6a 0c                	push   $0xc
  801c68:	e8 5f 06 00 00       	call   8022cc <cprintf_colored>
  801c6d:	83 c4 10             	add    $0x10,%esp
		if( x[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c70:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801c73:	05 fc 0f 00 00       	add    $0xffc,%eax
  801c78:	8b 00                	mov    (%eax),%eax
  801c7a:	83 f8 ff             	cmp    $0xffffffff,%eax
  801c7d:	74 19                	je     801c98 <_main+0x5aa>
  801c7f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c86:	83 ec 08             	sub    $0x8,%esp
  801c89:	68 30 56 80 00       	push   $0x805630
  801c8e:	6a 0c                	push   $0xc
  801c90:	e8 37 06 00 00       	call   8022cc <cprintf_colored>
  801c95:	83 c4 10             	add    $0x10,%esp

		if( y[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801c98:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801c9b:	8b 00                	mov    (%eax),%eax
  801c9d:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ca0:	74 19                	je     801cbb <_main+0x5cd>
  801ca2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801ca9:	83 ec 08             	sub    $0x8,%esp
  801cac:	68 30 56 80 00       	push   $0x805630
  801cb1:	6a 0c                	push   $0xc
  801cb3:	e8 14 06 00 00       	call   8022cc <cprintf_colored>
  801cb8:	83 c4 10             	add    $0x10,%esp
		if( y[PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801cbb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  801cbe:	05 fc 0f 00 00       	add    $0xffc,%eax
  801cc3:	8b 00                	mov    (%eax),%eax
  801cc5:	83 f8 ff             	cmp    $0xffffffff,%eax
  801cc8:	74 19                	je     801ce3 <_main+0x5f5>
  801cca:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cd1:	83 ec 08             	sub    $0x8,%esp
  801cd4:	68 30 56 80 00       	push   $0x805630
  801cd9:	6a 0c                	push   $0xc
  801cdb:	e8 ec 05 00 00       	call   8022cc <cprintf_colored>
  801ce0:	83 c4 10             	add    $0x10,%esp

		if( z[0] !=  -1)  					{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801ce3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801ce6:	8b 00                	mov    (%eax),%eax
  801ce8:	83 f8 ff             	cmp    $0xffffffff,%eax
  801ceb:	74 19                	je     801d06 <_main+0x618>
  801ced:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801cf4:	83 ec 08             	sub    $0x8,%esp
  801cf7:	68 30 56 80 00       	push   $0x805630
  801cfc:	6a 0c                	push   $0xc
  801cfe:	e8 c9 05 00 00       	call   8022cc <cprintf_colored>
  801d03:	83 c4 10             	add    $0x10,%esp
		if( z[2*PAGE_SIZE/4 - 1] !=  -1)  	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~Reading/Writing of shared object is failed");}
  801d06:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  801d09:	05 fc 1f 00 00       	add    $0x1ffc,%eax
  801d0e:	8b 00                	mov    (%eax),%eax
  801d10:	83 f8 ff             	cmp    $0xffffffff,%eax
  801d13:	74 19                	je     801d2e <_main+0x640>
  801d15:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801d1c:	83 ec 08             	sub    $0x8,%esp
  801d1f:	68 30 56 80 00       	push   $0x805630
  801d24:	6a 0c                	push   $0xc
  801d26:	e8 a1 05 00 00       	call   8022cc <cprintf_colored>
  801d2b:	83 c4 10             	add    $0x10,%esp
	}
	if (is_correct)
  801d2e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801d32:	74 04                	je     801d38 <_main+0x64a>
		eval += 25 ;
  801d34:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	cprintf_colored(TEXT_light_green, "%~\n%~Test of Shared Variables [Create] [1] completed. Eval = %d%%\n\n", eval);
  801d38:	83 ec 04             	sub    $0x4,%esp
  801d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  801d3e:	68 60 56 80 00       	push   $0x805660
  801d43:	6a 0a                	push   $0xa
  801d45:	e8 82 05 00 00       	call   8022cc <cprintf_colored>
  801d4a:	83 c4 10             	add    $0x10,%esp

	return;
  801d4d:	90                   	nop
}
  801d4e:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801d51:	5b                   	pop    %ebx
  801d52:	5e                   	pop    %esi
  801d53:	5d                   	pop    %ebp
  801d54:	c3                   	ret    

00801d55 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801d55:	55                   	push   %ebp
  801d56:	89 e5                	mov    %esp,%ebp
  801d58:	57                   	push   %edi
  801d59:	56                   	push   %esi
  801d5a:	53                   	push   %ebx
  801d5b:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801d61:	e8 8e 1e 00 00       	call   803bf4 <sys_getenvindex>
  801d66:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801d69:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801d6c:	89 d0                	mov    %edx,%eax
  801d6e:	c1 e0 03             	shl    $0x3,%eax
  801d71:	01 d0                	add    %edx,%eax
  801d73:	c1 e0 06             	shl    $0x6,%eax
  801d76:	01 d0                	add    %edx,%eax
  801d78:	c1 e0 03             	shl    $0x3,%eax
  801d7b:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801d80:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801d85:	a1 38 62 94 00       	mov    0x946238,%eax
  801d8a:	8a 40 10             	mov    0x10(%eax),%al
  801d8d:	84 c0                	test   %al,%al
  801d8f:	74 0d                	je     801d9e <libmain+0x49>
		binaryname = myEnv->prog_name;
  801d91:	a1 38 62 94 00       	mov    0x946238,%eax
  801d96:	83 c0 10             	add    $0x10,%eax
  801d99:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801d9e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801da2:	7e 0a                	jle    801dae <libmain+0x59>
		binaryname = argv[0];
  801da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da7:	8b 00                	mov    (%eax),%eax
  801da9:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801dae:	83 ec 08             	sub    $0x8,%esp
  801db1:	ff 75 0c             	pushl  0xc(%ebp)
  801db4:	ff 75 08             	pushl  0x8(%ebp)
  801db7:	e8 32 f9 ff ff       	call   8016ee <_main>
  801dbc:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801dbf:	a1 00 60 80 00       	mov    0x806000,%eax
  801dc4:	85 c0                	test   %eax,%eax
  801dc6:	0f 84 d3 01 00 00    	je     801f9f <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801dcc:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801dd2:	bb 1f 58 80 00       	mov    $0x80581f,%ebx
  801dd7:	ba 0e 00 00 00       	mov    $0xe,%edx
  801ddc:	89 c7                	mov    %eax,%edi
  801dde:	89 de                	mov    %ebx,%esi
  801de0:	89 d1                	mov    %edx,%ecx
  801de2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801de4:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801dea:	b9 56 00 00 00       	mov    $0x56,%ecx
  801def:	b0 00                	mov    $0x0,%al
  801df1:	89 d7                	mov    %edx,%edi
  801df3:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801df5:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801dfc:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801dff:	83 ec 08             	sub    $0x8,%esp
  801e02:	50                   	push   %eax
  801e03:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801e09:	50                   	push   %eax
  801e0a:	e8 e5 1f 00 00       	call   803df4 <sys_utilities>
  801e0f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e12:	e8 65 1b 00 00       	call   80397c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	68 bc 56 80 00       	push   $0x8056bc
  801e1f:	e8 7b 04 00 00       	call   80229f <cprintf>
  801e24:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	74 58                	je     801e86 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e2e:	e8 df 1f 00 00       	call   803e12 <sys_get_optimal_num_faults>
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e36:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e3c:	bb 83 58 80 00       	mov    $0x805883,%ebx
  801e41:	ba 11 00 00 00       	mov    $0x11,%edx
  801e46:	89 c7                	mov    %eax,%edi
  801e48:	89 de                	mov    %ebx,%esi
  801e4a:	89 d1                	mov    %edx,%ecx
  801e4c:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801e4e:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801e51:	b9 53 00 00 00       	mov    $0x53,%ecx
  801e56:	b0 00                	mov    $0x0,%al
  801e58:	89 d7                	mov    %edx,%edi
  801e5a:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801e5c:	83 ec 08             	sub    $0x8,%esp
  801e5f:	ff 75 dc             	pushl  -0x24(%ebp)
  801e62:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e68:	50                   	push   %eax
  801e69:	e8 86 1f 00 00       	call   803df4 <sys_utilities>
  801e6e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e71:	83 ec 08             	sub    $0x8,%esp
  801e74:	ff 75 dc             	pushl  -0x24(%ebp)
  801e77:	68 e4 56 80 00       	push   $0x8056e4
  801e7c:	e8 1e 04 00 00       	call   80229f <cprintf>
  801e81:	83 c4 10             	add    $0x10,%esp
  801e84:	eb 59                	jmp    801edf <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801e86:	a1 38 62 94 00       	mov    0x946238,%eax
  801e8b:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801e91:	a1 38 62 94 00       	mov    0x946238,%eax
  801e96:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801e9c:	83 ec 04             	sub    $0x4,%esp
  801e9f:	52                   	push   %edx
  801ea0:	50                   	push   %eax
  801ea1:	68 08 57 80 00       	push   $0x805708
  801ea6:	e8 f4 03 00 00       	call   80229f <cprintf>
  801eab:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801eae:	a1 38 62 94 00       	mov    0x946238,%eax
  801eb3:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801eb9:	a1 38 62 94 00       	mov    0x946238,%eax
  801ebe:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801ec4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ec9:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801ecf:	51                   	push   %ecx
  801ed0:	52                   	push   %edx
  801ed1:	50                   	push   %eax
  801ed2:	68 34 57 80 00       	push   $0x805734
  801ed7:	e8 c3 03 00 00       	call   80229f <cprintf>
  801edc:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801edf:	a1 38 62 94 00       	mov    0x946238,%eax
  801ee4:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	50                   	push   %eax
  801eee:	68 91 57 80 00       	push   $0x805791
  801ef3:	e8 a7 03 00 00       	call   80229f <cprintf>
  801ef8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801efb:	83 ec 0c             	sub    $0xc,%esp
  801efe:	68 aa 57 80 00       	push   $0x8057aa
  801f03:	e8 97 03 00 00       	call   80229f <cprintf>
  801f08:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f0b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801f12:	eb 28                	jmp    801f3c <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801f14:	a1 38 62 94 00       	mov    0x946238,%eax
  801f19:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801f1c:	81 c2 74 04 00 00    	add    $0x474,%edx
  801f22:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801f25:	83 ec 04             	sub    $0x4,%esp
  801f28:	50                   	push   %eax
  801f29:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f2c:	68 c6 57 80 00       	push   $0x8057c6
  801f31:	e8 69 03 00 00       	call   80229f <cprintf>
  801f36:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801f39:	ff 45 e4             	incl   -0x1c(%ebp)
  801f3c:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801f40:	7e d2                	jle    801f14 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801f42:	83 ec 0c             	sub    $0xc,%esp
  801f45:	68 d5 57 80 00       	push   $0x8057d5
  801f4a:	e8 50 03 00 00       	call   80229f <cprintf>
  801f4f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801f52:	a1 38 62 94 00       	mov    0x946238,%eax
  801f57:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801f5d:	83 ec 08             	sub    $0x8,%esp
  801f60:	50                   	push   %eax
  801f61:	68 dc 57 80 00       	push   $0x8057dc
  801f66:	e8 34 03 00 00       	call   80229f <cprintf>
  801f6b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801f6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801f73:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801f79:	83 ec 08             	sub    $0x8,%esp
  801f7c:	50                   	push   %eax
  801f7d:	68 fc 57 80 00       	push   $0x8057fc
  801f82:	e8 18 03 00 00       	call   80229f <cprintf>
  801f87:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f8a:	83 ec 0c             	sub    $0xc,%esp
  801f8d:	68 bc 56 80 00       	push   $0x8056bc
  801f92:	e8 08 03 00 00       	call   80229f <cprintf>
  801f97:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f9a:	e8 f7 19 00 00       	call   803996 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801f9f:	e8 1f 00 00 00       	call   801fc3 <exit>
}
  801fa4:	90                   	nop
  801fa5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801fa8:	5b                   	pop    %ebx
  801fa9:	5e                   	pop    %esi
  801faa:	5f                   	pop    %edi
  801fab:	5d                   	pop    %ebp
  801fac:	c3                   	ret    

00801fad <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801fad:	55                   	push   %ebp
  801fae:	89 e5                	mov    %esp,%ebp
  801fb0:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801fb3:	83 ec 0c             	sub    $0xc,%esp
  801fb6:	6a 00                	push   $0x0
  801fb8:	e8 03 1c 00 00       	call   803bc0 <sys_destroy_env>
  801fbd:	83 c4 10             	add    $0x10,%esp
}
  801fc0:	90                   	nop
  801fc1:	c9                   	leave  
  801fc2:	c3                   	ret    

00801fc3 <exit>:

void
exit(void)
{
  801fc3:	55                   	push   %ebp
  801fc4:	89 e5                	mov    %esp,%ebp
  801fc6:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801fc9:	e8 58 1c 00 00       	call   803c26 <sys_exit_env>
}
  801fce:	90                   	nop
  801fcf:	c9                   	leave  
  801fd0:	c3                   	ret    

00801fd1 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801fd1:	55                   	push   %ebp
  801fd2:	89 e5                	mov    %esp,%ebp
  801fd4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801fd7:	8d 45 10             	lea    0x10(%ebp),%eax
  801fda:	83 c0 04             	add    $0x4,%eax
  801fdd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801fe0:	a1 28 63 94 00       	mov    0x946328,%eax
  801fe5:	85 c0                	test   %eax,%eax
  801fe7:	74 16                	je     801fff <_panic+0x2e>
		cprintf("%s: ", argv0);
  801fe9:	a1 28 63 94 00       	mov    0x946328,%eax
  801fee:	83 ec 08             	sub    $0x8,%esp
  801ff1:	50                   	push   %eax
  801ff2:	68 e8 58 80 00       	push   $0x8058e8
  801ff7:	e8 a3 02 00 00       	call   80229f <cprintf>
  801ffc:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801fff:	a1 04 60 80 00       	mov    0x806004,%eax
  802004:	83 ec 0c             	sub    $0xc,%esp
  802007:	ff 75 0c             	pushl  0xc(%ebp)
  80200a:	ff 75 08             	pushl  0x8(%ebp)
  80200d:	50                   	push   %eax
  80200e:	68 f0 58 80 00       	push   $0x8058f0
  802013:	6a 74                	push   $0x74
  802015:	e8 b2 02 00 00       	call   8022cc <cprintf_colored>
  80201a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  80201d:	8b 45 10             	mov    0x10(%ebp),%eax
  802020:	83 ec 08             	sub    $0x8,%esp
  802023:	ff 75 f4             	pushl  -0xc(%ebp)
  802026:	50                   	push   %eax
  802027:	e8 04 02 00 00       	call   802230 <vcprintf>
  80202c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80202f:	83 ec 08             	sub    $0x8,%esp
  802032:	6a 00                	push   $0x0
  802034:	68 18 59 80 00       	push   $0x805918
  802039:	e8 f2 01 00 00       	call   802230 <vcprintf>
  80203e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  802041:	e8 7d ff ff ff       	call   801fc3 <exit>

	// should not return here
	while (1) ;
  802046:	eb fe                	jmp    802046 <_panic+0x75>

00802048 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  802048:	55                   	push   %ebp
  802049:	89 e5                	mov    %esp,%ebp
  80204b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80204e:	a1 38 62 94 00       	mov    0x946238,%eax
  802053:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802059:	8b 45 0c             	mov    0xc(%ebp),%eax
  80205c:	39 c2                	cmp    %eax,%edx
  80205e:	74 14                	je     802074 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  802060:	83 ec 04             	sub    $0x4,%esp
  802063:	68 1c 59 80 00       	push   $0x80591c
  802068:	6a 26                	push   $0x26
  80206a:	68 68 59 80 00       	push   $0x805968
  80206f:	e8 5d ff ff ff       	call   801fd1 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  802074:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80207b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  802082:	e9 c5 00 00 00       	jmp    80214c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  802087:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80208a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802091:	8b 45 08             	mov    0x8(%ebp),%eax
  802094:	01 d0                	add    %edx,%eax
  802096:	8b 00                	mov    (%eax),%eax
  802098:	85 c0                	test   %eax,%eax
  80209a:	75 08                	jne    8020a4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80209c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80209f:	e9 a5 00 00 00       	jmp    802149 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8020a4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020ab:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8020b2:	eb 69                	jmp    80211d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  8020b4:	a1 38 62 94 00       	mov    0x946238,%eax
  8020b9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020bf:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020c2:	89 d0                	mov    %edx,%eax
  8020c4:	01 c0                	add    %eax,%eax
  8020c6:	01 d0                	add    %edx,%eax
  8020c8:	c1 e0 03             	shl    $0x3,%eax
  8020cb:	01 c8                	add    %ecx,%eax
  8020cd:	8a 40 04             	mov    0x4(%eax),%al
  8020d0:	84 c0                	test   %al,%al
  8020d2:	75 46                	jne    80211a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8020d4:	a1 38 62 94 00       	mov    0x946238,%eax
  8020d9:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020df:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8020e2:	89 d0                	mov    %edx,%eax
  8020e4:	01 c0                	add    %eax,%eax
  8020e6:	01 d0                	add    %edx,%eax
  8020e8:	c1 e0 03             	shl    $0x3,%eax
  8020eb:	01 c8                	add    %ecx,%eax
  8020ed:	8b 00                	mov    (%eax),%eax
  8020ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8020f2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020f5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8020fa:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8020fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020ff:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  802106:	8b 45 08             	mov    0x8(%ebp),%eax
  802109:	01 c8                	add    %ecx,%eax
  80210b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80210d:	39 c2                	cmp    %eax,%edx
  80210f:	75 09                	jne    80211a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802111:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  802118:	eb 15                	jmp    80212f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80211a:	ff 45 e8             	incl   -0x18(%ebp)
  80211d:	a1 38 62 94 00       	mov    0x946238,%eax
  802122:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802128:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80212b:	39 c2                	cmp    %eax,%edx
  80212d:	77 85                	ja     8020b4 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80212f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802133:	75 14                	jne    802149 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  802135:	83 ec 04             	sub    $0x4,%esp
  802138:	68 74 59 80 00       	push   $0x805974
  80213d:	6a 3a                	push   $0x3a
  80213f:	68 68 59 80 00       	push   $0x805968
  802144:	e8 88 fe ff ff       	call   801fd1 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  802149:	ff 45 f0             	incl   -0x10(%ebp)
  80214c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80214f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  802152:	0f 8c 2f ff ff ff    	jl     802087 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  802158:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80215f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802166:	eb 26                	jmp    80218e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  802168:	a1 38 62 94 00       	mov    0x946238,%eax
  80216d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802173:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802176:	89 d0                	mov    %edx,%eax
  802178:	01 c0                	add    %eax,%eax
  80217a:	01 d0                	add    %edx,%eax
  80217c:	c1 e0 03             	shl    $0x3,%eax
  80217f:	01 c8                	add    %ecx,%eax
  802181:	8a 40 04             	mov    0x4(%eax),%al
  802184:	3c 01                	cmp    $0x1,%al
  802186:	75 03                	jne    80218b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  802188:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80218b:	ff 45 e0             	incl   -0x20(%ebp)
  80218e:	a1 38 62 94 00       	mov    0x946238,%eax
  802193:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  802199:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80219c:	39 c2                	cmp    %eax,%edx
  80219e:	77 c8                	ja     802168 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8021a0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021a3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8021a6:	74 14                	je     8021bc <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8021a8:	83 ec 04             	sub    $0x4,%esp
  8021ab:	68 c8 59 80 00       	push   $0x8059c8
  8021b0:	6a 44                	push   $0x44
  8021b2:	68 68 59 80 00       	push   $0x805968
  8021b7:	e8 15 fe ff ff       	call   801fd1 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  8021bc:	90                   	nop
  8021bd:	c9                   	leave  
  8021be:	c3                   	ret    

008021bf <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  8021bf:	55                   	push   %ebp
  8021c0:	89 e5                	mov    %esp,%ebp
  8021c2:	53                   	push   %ebx
  8021c3:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  8021c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021c9:	8b 00                	mov    (%eax),%eax
  8021cb:	8d 48 01             	lea    0x1(%eax),%ecx
  8021ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021d1:	89 0a                	mov    %ecx,(%edx)
  8021d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8021d6:	88 d1                	mov    %dl,%cl
  8021d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021db:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  8021df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8021e2:	8b 00                	mov    (%eax),%eax
  8021e4:	3d ff 00 00 00       	cmp    $0xff,%eax
  8021e9:	75 30                	jne    80221b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  8021eb:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  8021f1:	a0 40 62 94 00       	mov    0x946240,%al
  8021f6:	0f b6 c0             	movzbl %al,%eax
  8021f9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8021fc:	8b 09                	mov    (%ecx),%ecx
  8021fe:	89 cb                	mov    %ecx,%ebx
  802200:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802203:	83 c1 08             	add    $0x8,%ecx
  802206:	52                   	push   %edx
  802207:	50                   	push   %eax
  802208:	53                   	push   %ebx
  802209:	51                   	push   %ecx
  80220a:	e8 29 17 00 00       	call   803938 <sys_cputs>
  80220f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802212:	8b 45 0c             	mov    0xc(%ebp),%eax
  802215:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  80221b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80221e:	8b 40 04             	mov    0x4(%eax),%eax
  802221:	8d 50 01             	lea    0x1(%eax),%edx
  802224:	8b 45 0c             	mov    0xc(%ebp),%eax
  802227:	89 50 04             	mov    %edx,0x4(%eax)
}
  80222a:	90                   	nop
  80222b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80222e:	c9                   	leave  
  80222f:	c3                   	ret    

00802230 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802230:	55                   	push   %ebp
  802231:	89 e5                	mov    %esp,%ebp
  802233:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802239:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802240:	00 00 00 
	b.cnt = 0;
  802243:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  80224a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  80224d:	ff 75 0c             	pushl  0xc(%ebp)
  802250:	ff 75 08             	pushl  0x8(%ebp)
  802253:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802259:	50                   	push   %eax
  80225a:	68 bf 21 80 00       	push   $0x8021bf
  80225f:	e8 5a 02 00 00       	call   8024be <vprintfmt>
  802264:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  802267:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  80226d:	a0 40 62 94 00       	mov    0x946240,%al
  802272:	0f b6 c0             	movzbl %al,%eax
  802275:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  80227b:	52                   	push   %edx
  80227c:	50                   	push   %eax
  80227d:	51                   	push   %ecx
  80227e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  802284:	83 c0 08             	add    $0x8,%eax
  802287:	50                   	push   %eax
  802288:	e8 ab 16 00 00       	call   803938 <sys_cputs>
  80228d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  802290:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  802297:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  80229d:	c9                   	leave  
  80229e:	c3                   	ret    

0080229f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  80229f:	55                   	push   %ebp
  8022a0:	89 e5                	mov    %esp,%ebp
  8022a2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022a5:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  8022ac:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022af:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b5:	83 ec 08             	sub    $0x8,%esp
  8022b8:	ff 75 f4             	pushl  -0xc(%ebp)
  8022bb:	50                   	push   %eax
  8022bc:	e8 6f ff ff ff       	call   802230 <vcprintf>
  8022c1:	83 c4 10             	add    $0x10,%esp
  8022c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  8022c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8022ca:	c9                   	leave  
  8022cb:	c3                   	ret    

008022cc <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  8022cc:	55                   	push   %ebp
  8022cd:	89 e5                	mov    %esp,%ebp
  8022cf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8022d2:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  8022d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8022dc:	c1 e0 08             	shl    $0x8,%eax
  8022df:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  8022e4:	8d 45 0c             	lea    0xc(%ebp),%eax
  8022e7:	83 c0 04             	add    $0x4,%eax
  8022ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  8022ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8022f0:	83 ec 08             	sub    $0x8,%esp
  8022f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8022f6:	50                   	push   %eax
  8022f7:	e8 34 ff ff ff       	call   802230 <vcprintf>
  8022fc:	83 c4 10             	add    $0x10,%esp
  8022ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802302:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  802309:	07 00 00 

	return cnt;
  80230c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80230f:	c9                   	leave  
  802310:	c3                   	ret    

00802311 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802311:	55                   	push   %ebp
  802312:	89 e5                	mov    %esp,%ebp
  802314:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  802317:	e8 60 16 00 00       	call   80397c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  80231c:	8d 45 0c             	lea    0xc(%ebp),%eax
  80231f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802322:	8b 45 08             	mov    0x8(%ebp),%eax
  802325:	83 ec 08             	sub    $0x8,%esp
  802328:	ff 75 f4             	pushl  -0xc(%ebp)
  80232b:	50                   	push   %eax
  80232c:	e8 ff fe ff ff       	call   802230 <vcprintf>
  802331:	83 c4 10             	add    $0x10,%esp
  802334:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  802337:	e8 5a 16 00 00       	call   803996 <sys_unlock_cons>
	return cnt;
  80233c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80233f:	c9                   	leave  
  802340:	c3                   	ret    

00802341 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802341:	55                   	push   %ebp
  802342:	89 e5                	mov    %esp,%ebp
  802344:	53                   	push   %ebx
  802345:	83 ec 14             	sub    $0x14,%esp
  802348:	8b 45 10             	mov    0x10(%ebp),%eax
  80234b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80234e:	8b 45 14             	mov    0x14(%ebp),%eax
  802351:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  802354:	8b 45 18             	mov    0x18(%ebp),%eax
  802357:	ba 00 00 00 00       	mov    $0x0,%edx
  80235c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  80235f:	77 55                	ja     8023b6 <printnum+0x75>
  802361:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  802364:	72 05                	jb     80236b <printnum+0x2a>
  802366:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802369:	77 4b                	ja     8023b6 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  80236b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  80236e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  802371:	8b 45 18             	mov    0x18(%ebp),%eax
  802374:	ba 00 00 00 00       	mov    $0x0,%edx
  802379:	52                   	push   %edx
  80237a:	50                   	push   %eax
  80237b:	ff 75 f4             	pushl  -0xc(%ebp)
  80237e:	ff 75 f0             	pushl  -0x10(%ebp)
  802381:	e8 26 22 00 00       	call   8045ac <__udivdi3>
  802386:	83 c4 10             	add    $0x10,%esp
  802389:	83 ec 04             	sub    $0x4,%esp
  80238c:	ff 75 20             	pushl  0x20(%ebp)
  80238f:	53                   	push   %ebx
  802390:	ff 75 18             	pushl  0x18(%ebp)
  802393:	52                   	push   %edx
  802394:	50                   	push   %eax
  802395:	ff 75 0c             	pushl  0xc(%ebp)
  802398:	ff 75 08             	pushl  0x8(%ebp)
  80239b:	e8 a1 ff ff ff       	call   802341 <printnum>
  8023a0:	83 c4 20             	add    $0x20,%esp
  8023a3:	eb 1a                	jmp    8023bf <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8023a5:	83 ec 08             	sub    $0x8,%esp
  8023a8:	ff 75 0c             	pushl  0xc(%ebp)
  8023ab:	ff 75 20             	pushl  0x20(%ebp)
  8023ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b1:	ff d0                	call   *%eax
  8023b3:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  8023b6:	ff 4d 1c             	decl   0x1c(%ebp)
  8023b9:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  8023bd:	7f e6                	jg     8023a5 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  8023bf:	8b 4d 18             	mov    0x18(%ebp),%ecx
  8023c2:	bb 00 00 00 00       	mov    $0x0,%ebx
  8023c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8023cd:	53                   	push   %ebx
  8023ce:	51                   	push   %ecx
  8023cf:	52                   	push   %edx
  8023d0:	50                   	push   %eax
  8023d1:	e8 e6 22 00 00       	call   8046bc <__umoddi3>
  8023d6:	83 c4 10             	add    $0x10,%esp
  8023d9:	05 34 5c 80 00       	add    $0x805c34,%eax
  8023de:	8a 00                	mov    (%eax),%al
  8023e0:	0f be c0             	movsbl %al,%eax
  8023e3:	83 ec 08             	sub    $0x8,%esp
  8023e6:	ff 75 0c             	pushl  0xc(%ebp)
  8023e9:	50                   	push   %eax
  8023ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ed:	ff d0                	call   *%eax
  8023ef:	83 c4 10             	add    $0x10,%esp
}
  8023f2:	90                   	nop
  8023f3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8023f6:	c9                   	leave  
  8023f7:	c3                   	ret    

008023f8 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  8023f8:	55                   	push   %ebp
  8023f9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023fb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023ff:	7e 1c                	jle    80241d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802401:	8b 45 08             	mov    0x8(%ebp),%eax
  802404:	8b 00                	mov    (%eax),%eax
  802406:	8d 50 08             	lea    0x8(%eax),%edx
  802409:	8b 45 08             	mov    0x8(%ebp),%eax
  80240c:	89 10                	mov    %edx,(%eax)
  80240e:	8b 45 08             	mov    0x8(%ebp),%eax
  802411:	8b 00                	mov    (%eax),%eax
  802413:	83 e8 08             	sub    $0x8,%eax
  802416:	8b 50 04             	mov    0x4(%eax),%edx
  802419:	8b 00                	mov    (%eax),%eax
  80241b:	eb 40                	jmp    80245d <getuint+0x65>
	else if (lflag)
  80241d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802421:	74 1e                	je     802441 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  802423:	8b 45 08             	mov    0x8(%ebp),%eax
  802426:	8b 00                	mov    (%eax),%eax
  802428:	8d 50 04             	lea    0x4(%eax),%edx
  80242b:	8b 45 08             	mov    0x8(%ebp),%eax
  80242e:	89 10                	mov    %edx,(%eax)
  802430:	8b 45 08             	mov    0x8(%ebp),%eax
  802433:	8b 00                	mov    (%eax),%eax
  802435:	83 e8 04             	sub    $0x4,%eax
  802438:	8b 00                	mov    (%eax),%eax
  80243a:	ba 00 00 00 00       	mov    $0x0,%edx
  80243f:	eb 1c                	jmp    80245d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802441:	8b 45 08             	mov    0x8(%ebp),%eax
  802444:	8b 00                	mov    (%eax),%eax
  802446:	8d 50 04             	lea    0x4(%eax),%edx
  802449:	8b 45 08             	mov    0x8(%ebp),%eax
  80244c:	89 10                	mov    %edx,(%eax)
  80244e:	8b 45 08             	mov    0x8(%ebp),%eax
  802451:	8b 00                	mov    (%eax),%eax
  802453:	83 e8 04             	sub    $0x4,%eax
  802456:	8b 00                	mov    (%eax),%eax
  802458:	ba 00 00 00 00       	mov    $0x0,%edx
}
  80245d:	5d                   	pop    %ebp
  80245e:	c3                   	ret    

0080245f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  80245f:	55                   	push   %ebp
  802460:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802462:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802466:	7e 1c                	jle    802484 <getint+0x25>
		return va_arg(*ap, long long);
  802468:	8b 45 08             	mov    0x8(%ebp),%eax
  80246b:	8b 00                	mov    (%eax),%eax
  80246d:	8d 50 08             	lea    0x8(%eax),%edx
  802470:	8b 45 08             	mov    0x8(%ebp),%eax
  802473:	89 10                	mov    %edx,(%eax)
  802475:	8b 45 08             	mov    0x8(%ebp),%eax
  802478:	8b 00                	mov    (%eax),%eax
  80247a:	83 e8 08             	sub    $0x8,%eax
  80247d:	8b 50 04             	mov    0x4(%eax),%edx
  802480:	8b 00                	mov    (%eax),%eax
  802482:	eb 38                	jmp    8024bc <getint+0x5d>
	else if (lflag)
  802484:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802488:	74 1a                	je     8024a4 <getint+0x45>
		return va_arg(*ap, long);
  80248a:	8b 45 08             	mov    0x8(%ebp),%eax
  80248d:	8b 00                	mov    (%eax),%eax
  80248f:	8d 50 04             	lea    0x4(%eax),%edx
  802492:	8b 45 08             	mov    0x8(%ebp),%eax
  802495:	89 10                	mov    %edx,(%eax)
  802497:	8b 45 08             	mov    0x8(%ebp),%eax
  80249a:	8b 00                	mov    (%eax),%eax
  80249c:	83 e8 04             	sub    $0x4,%eax
  80249f:	8b 00                	mov    (%eax),%eax
  8024a1:	99                   	cltd   
  8024a2:	eb 18                	jmp    8024bc <getint+0x5d>
	else
		return va_arg(*ap, int);
  8024a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a7:	8b 00                	mov    (%eax),%eax
  8024a9:	8d 50 04             	lea    0x4(%eax),%edx
  8024ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8024af:	89 10                	mov    %edx,(%eax)
  8024b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b4:	8b 00                	mov    (%eax),%eax
  8024b6:	83 e8 04             	sub    $0x4,%eax
  8024b9:	8b 00                	mov    (%eax),%eax
  8024bb:	99                   	cltd   
}
  8024bc:	5d                   	pop    %ebp
  8024bd:	c3                   	ret    

008024be <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  8024be:	55                   	push   %ebp
  8024bf:	89 e5                	mov    %esp,%ebp
  8024c1:	56                   	push   %esi
  8024c2:	53                   	push   %ebx
  8024c3:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024c6:	eb 17                	jmp    8024df <vprintfmt+0x21>
			if (ch == '\0')
  8024c8:	85 db                	test   %ebx,%ebx
  8024ca:	0f 84 c1 03 00 00    	je     802891 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  8024d0:	83 ec 08             	sub    $0x8,%esp
  8024d3:	ff 75 0c             	pushl  0xc(%ebp)
  8024d6:	53                   	push   %ebx
  8024d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024da:	ff d0                	call   *%eax
  8024dc:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  8024df:	8b 45 10             	mov    0x10(%ebp),%eax
  8024e2:	8d 50 01             	lea    0x1(%eax),%edx
  8024e5:	89 55 10             	mov    %edx,0x10(%ebp)
  8024e8:	8a 00                	mov    (%eax),%al
  8024ea:	0f b6 d8             	movzbl %al,%ebx
  8024ed:	83 fb 25             	cmp    $0x25,%ebx
  8024f0:	75 d6                	jne    8024c8 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  8024f2:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  8024f6:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  8024fd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802504:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80250b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802512:	8b 45 10             	mov    0x10(%ebp),%eax
  802515:	8d 50 01             	lea    0x1(%eax),%edx
  802518:	89 55 10             	mov    %edx,0x10(%ebp)
  80251b:	8a 00                	mov    (%eax),%al
  80251d:	0f b6 d8             	movzbl %al,%ebx
  802520:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802523:	83 f8 5b             	cmp    $0x5b,%eax
  802526:	0f 87 3d 03 00 00    	ja     802869 <vprintfmt+0x3ab>
  80252c:	8b 04 85 58 5c 80 00 	mov    0x805c58(,%eax,4),%eax
  802533:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802535:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802539:	eb d7                	jmp    802512 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80253b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  80253f:	eb d1                	jmp    802512 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802541:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  802548:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80254b:	89 d0                	mov    %edx,%eax
  80254d:	c1 e0 02             	shl    $0x2,%eax
  802550:	01 d0                	add    %edx,%eax
  802552:	01 c0                	add    %eax,%eax
  802554:	01 d8                	add    %ebx,%eax
  802556:	83 e8 30             	sub    $0x30,%eax
  802559:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80255c:	8b 45 10             	mov    0x10(%ebp),%eax
  80255f:	8a 00                	mov    (%eax),%al
  802561:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802564:	83 fb 2f             	cmp    $0x2f,%ebx
  802567:	7e 3e                	jle    8025a7 <vprintfmt+0xe9>
  802569:	83 fb 39             	cmp    $0x39,%ebx
  80256c:	7f 39                	jg     8025a7 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  80256e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  802571:	eb d5                	jmp    802548 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  802573:	8b 45 14             	mov    0x14(%ebp),%eax
  802576:	83 c0 04             	add    $0x4,%eax
  802579:	89 45 14             	mov    %eax,0x14(%ebp)
  80257c:	8b 45 14             	mov    0x14(%ebp),%eax
  80257f:	83 e8 04             	sub    $0x4,%eax
  802582:	8b 00                	mov    (%eax),%eax
  802584:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  802587:	eb 1f                	jmp    8025a8 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  802589:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80258d:	79 83                	jns    802512 <vprintfmt+0x54>
				width = 0;
  80258f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  802596:	e9 77 ff ff ff       	jmp    802512 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80259b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8025a2:	e9 6b ff ff ff       	jmp    802512 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8025a7:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8025a8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025ac:	0f 89 60 ff ff ff    	jns    802512 <vprintfmt+0x54>
				width = precision, precision = -1;
  8025b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8025b8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8025bf:	e9 4e ff ff ff       	jmp    802512 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8025c4:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8025c7:	e9 46 ff ff ff       	jmp    802512 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8025cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8025cf:	83 c0 04             	add    $0x4,%eax
  8025d2:	89 45 14             	mov    %eax,0x14(%ebp)
  8025d5:	8b 45 14             	mov    0x14(%ebp),%eax
  8025d8:	83 e8 04             	sub    $0x4,%eax
  8025db:	8b 00                	mov    (%eax),%eax
  8025dd:	83 ec 08             	sub    $0x8,%esp
  8025e0:	ff 75 0c             	pushl  0xc(%ebp)
  8025e3:	50                   	push   %eax
  8025e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e7:	ff d0                	call   *%eax
  8025e9:	83 c4 10             	add    $0x10,%esp
			break;
  8025ec:	e9 9b 02 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  8025f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8025f4:	83 c0 04             	add    $0x4,%eax
  8025f7:	89 45 14             	mov    %eax,0x14(%ebp)
  8025fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8025fd:	83 e8 04             	sub    $0x4,%eax
  802600:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802602:	85 db                	test   %ebx,%ebx
  802604:	79 02                	jns    802608 <vprintfmt+0x14a>
				err = -err;
  802606:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  802608:	83 fb 64             	cmp    $0x64,%ebx
  80260b:	7f 0b                	jg     802618 <vprintfmt+0x15a>
  80260d:	8b 34 9d a0 5a 80 00 	mov    0x805aa0(,%ebx,4),%esi
  802614:	85 f6                	test   %esi,%esi
  802616:	75 19                	jne    802631 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802618:	53                   	push   %ebx
  802619:	68 45 5c 80 00       	push   $0x805c45
  80261e:	ff 75 0c             	pushl  0xc(%ebp)
  802621:	ff 75 08             	pushl  0x8(%ebp)
  802624:	e8 70 02 00 00       	call   802899 <printfmt>
  802629:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80262c:	e9 5b 02 00 00       	jmp    80288c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802631:	56                   	push   %esi
  802632:	68 4e 5c 80 00       	push   $0x805c4e
  802637:	ff 75 0c             	pushl  0xc(%ebp)
  80263a:	ff 75 08             	pushl  0x8(%ebp)
  80263d:	e8 57 02 00 00       	call   802899 <printfmt>
  802642:	83 c4 10             	add    $0x10,%esp
			break;
  802645:	e9 42 02 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80264a:	8b 45 14             	mov    0x14(%ebp),%eax
  80264d:	83 c0 04             	add    $0x4,%eax
  802650:	89 45 14             	mov    %eax,0x14(%ebp)
  802653:	8b 45 14             	mov    0x14(%ebp),%eax
  802656:	83 e8 04             	sub    $0x4,%eax
  802659:	8b 30                	mov    (%eax),%esi
  80265b:	85 f6                	test   %esi,%esi
  80265d:	75 05                	jne    802664 <vprintfmt+0x1a6>
				p = "(null)";
  80265f:	be 51 5c 80 00       	mov    $0x805c51,%esi
			if (width > 0 && padc != '-')
  802664:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802668:	7e 6d                	jle    8026d7 <vprintfmt+0x219>
  80266a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80266e:	74 67                	je     8026d7 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  802670:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802673:	83 ec 08             	sub    $0x8,%esp
  802676:	50                   	push   %eax
  802677:	56                   	push   %esi
  802678:	e8 1e 03 00 00       	call   80299b <strnlen>
  80267d:	83 c4 10             	add    $0x10,%esp
  802680:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  802683:	eb 16                	jmp    80269b <vprintfmt+0x1dd>
					putch(padc, putdat);
  802685:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  802689:	83 ec 08             	sub    $0x8,%esp
  80268c:	ff 75 0c             	pushl  0xc(%ebp)
  80268f:	50                   	push   %eax
  802690:	8b 45 08             	mov    0x8(%ebp),%eax
  802693:	ff d0                	call   *%eax
  802695:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  802698:	ff 4d e4             	decl   -0x1c(%ebp)
  80269b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80269f:	7f e4                	jg     802685 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026a1:	eb 34                	jmp    8026d7 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8026a3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8026a7:	74 1c                	je     8026c5 <vprintfmt+0x207>
  8026a9:	83 fb 1f             	cmp    $0x1f,%ebx
  8026ac:	7e 05                	jle    8026b3 <vprintfmt+0x1f5>
  8026ae:	83 fb 7e             	cmp    $0x7e,%ebx
  8026b1:	7e 12                	jle    8026c5 <vprintfmt+0x207>
					putch('?', putdat);
  8026b3:	83 ec 08             	sub    $0x8,%esp
  8026b6:	ff 75 0c             	pushl  0xc(%ebp)
  8026b9:	6a 3f                	push   $0x3f
  8026bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026be:	ff d0                	call   *%eax
  8026c0:	83 c4 10             	add    $0x10,%esp
  8026c3:	eb 0f                	jmp    8026d4 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8026c5:	83 ec 08             	sub    $0x8,%esp
  8026c8:	ff 75 0c             	pushl  0xc(%ebp)
  8026cb:	53                   	push   %ebx
  8026cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8026cf:	ff d0                	call   *%eax
  8026d1:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8026d4:	ff 4d e4             	decl   -0x1c(%ebp)
  8026d7:	89 f0                	mov    %esi,%eax
  8026d9:	8d 70 01             	lea    0x1(%eax),%esi
  8026dc:	8a 00                	mov    (%eax),%al
  8026de:	0f be d8             	movsbl %al,%ebx
  8026e1:	85 db                	test   %ebx,%ebx
  8026e3:	74 24                	je     802709 <vprintfmt+0x24b>
  8026e5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026e9:	78 b8                	js     8026a3 <vprintfmt+0x1e5>
  8026eb:	ff 4d e0             	decl   -0x20(%ebp)
  8026ee:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8026f2:	79 af                	jns    8026a3 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8026f4:	eb 13                	jmp    802709 <vprintfmt+0x24b>
				putch(' ', putdat);
  8026f6:	83 ec 08             	sub    $0x8,%esp
  8026f9:	ff 75 0c             	pushl  0xc(%ebp)
  8026fc:	6a 20                	push   $0x20
  8026fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802701:	ff d0                	call   *%eax
  802703:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802706:	ff 4d e4             	decl   -0x1c(%ebp)
  802709:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80270d:	7f e7                	jg     8026f6 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80270f:	e9 78 01 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802714:	83 ec 08             	sub    $0x8,%esp
  802717:	ff 75 e8             	pushl  -0x18(%ebp)
  80271a:	8d 45 14             	lea    0x14(%ebp),%eax
  80271d:	50                   	push   %eax
  80271e:	e8 3c fd ff ff       	call   80245f <getint>
  802723:	83 c4 10             	add    $0x10,%esp
  802726:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802729:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80272c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80272f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802732:	85 d2                	test   %edx,%edx
  802734:	79 23                	jns    802759 <vprintfmt+0x29b>
				putch('-', putdat);
  802736:	83 ec 08             	sub    $0x8,%esp
  802739:	ff 75 0c             	pushl  0xc(%ebp)
  80273c:	6a 2d                	push   $0x2d
  80273e:	8b 45 08             	mov    0x8(%ebp),%eax
  802741:	ff d0                	call   *%eax
  802743:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802746:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802749:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80274c:	f7 d8                	neg    %eax
  80274e:	83 d2 00             	adc    $0x0,%edx
  802751:	f7 da                	neg    %edx
  802753:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802756:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  802759:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802760:	e9 bc 00 00 00       	jmp    802821 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802765:	83 ec 08             	sub    $0x8,%esp
  802768:	ff 75 e8             	pushl  -0x18(%ebp)
  80276b:	8d 45 14             	lea    0x14(%ebp),%eax
  80276e:	50                   	push   %eax
  80276f:	e8 84 fc ff ff       	call   8023f8 <getuint>
  802774:	83 c4 10             	add    $0x10,%esp
  802777:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80277a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80277d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802784:	e9 98 00 00 00       	jmp    802821 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  802789:	83 ec 08             	sub    $0x8,%esp
  80278c:	ff 75 0c             	pushl  0xc(%ebp)
  80278f:	6a 58                	push   $0x58
  802791:	8b 45 08             	mov    0x8(%ebp),%eax
  802794:	ff d0                	call   *%eax
  802796:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802799:	83 ec 08             	sub    $0x8,%esp
  80279c:	ff 75 0c             	pushl  0xc(%ebp)
  80279f:	6a 58                	push   $0x58
  8027a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a4:	ff d0                	call   *%eax
  8027a6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8027a9:	83 ec 08             	sub    $0x8,%esp
  8027ac:	ff 75 0c             	pushl  0xc(%ebp)
  8027af:	6a 58                	push   $0x58
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	ff d0                	call   *%eax
  8027b6:	83 c4 10             	add    $0x10,%esp
			break;
  8027b9:	e9 ce 00 00 00       	jmp    80288c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8027be:	83 ec 08             	sub    $0x8,%esp
  8027c1:	ff 75 0c             	pushl  0xc(%ebp)
  8027c4:	6a 30                	push   $0x30
  8027c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c9:	ff d0                	call   *%eax
  8027cb:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8027ce:	83 ec 08             	sub    $0x8,%esp
  8027d1:	ff 75 0c             	pushl  0xc(%ebp)
  8027d4:	6a 78                	push   $0x78
  8027d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d9:	ff d0                	call   *%eax
  8027db:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8027de:	8b 45 14             	mov    0x14(%ebp),%eax
  8027e1:	83 c0 04             	add    $0x4,%eax
  8027e4:	89 45 14             	mov    %eax,0x14(%ebp)
  8027e7:	8b 45 14             	mov    0x14(%ebp),%eax
  8027ea:	83 e8 04             	sub    $0x4,%eax
  8027ed:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8027ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8027f2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8027f9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802800:	eb 1f                	jmp    802821 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802802:	83 ec 08             	sub    $0x8,%esp
  802805:	ff 75 e8             	pushl  -0x18(%ebp)
  802808:	8d 45 14             	lea    0x14(%ebp),%eax
  80280b:	50                   	push   %eax
  80280c:	e8 e7 fb ff ff       	call   8023f8 <getuint>
  802811:	83 c4 10             	add    $0x10,%esp
  802814:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802817:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80281a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802821:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802825:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802828:	83 ec 04             	sub    $0x4,%esp
  80282b:	52                   	push   %edx
  80282c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80282f:	50                   	push   %eax
  802830:	ff 75 f4             	pushl  -0xc(%ebp)
  802833:	ff 75 f0             	pushl  -0x10(%ebp)
  802836:	ff 75 0c             	pushl  0xc(%ebp)
  802839:	ff 75 08             	pushl  0x8(%ebp)
  80283c:	e8 00 fb ff ff       	call   802341 <printnum>
  802841:	83 c4 20             	add    $0x20,%esp
			break;
  802844:	eb 46                	jmp    80288c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802846:	83 ec 08             	sub    $0x8,%esp
  802849:	ff 75 0c             	pushl  0xc(%ebp)
  80284c:	53                   	push   %ebx
  80284d:	8b 45 08             	mov    0x8(%ebp),%eax
  802850:	ff d0                	call   *%eax
  802852:	83 c4 10             	add    $0x10,%esp
			break;
  802855:	eb 35                	jmp    80288c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802857:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  80285e:	eb 2c                	jmp    80288c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802860:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802867:	eb 23                	jmp    80288c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  802869:	83 ec 08             	sub    $0x8,%esp
  80286c:	ff 75 0c             	pushl  0xc(%ebp)
  80286f:	6a 25                	push   $0x25
  802871:	8b 45 08             	mov    0x8(%ebp),%eax
  802874:	ff d0                	call   *%eax
  802876:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  802879:	ff 4d 10             	decl   0x10(%ebp)
  80287c:	eb 03                	jmp    802881 <vprintfmt+0x3c3>
  80287e:	ff 4d 10             	decl   0x10(%ebp)
  802881:	8b 45 10             	mov    0x10(%ebp),%eax
  802884:	48                   	dec    %eax
  802885:	8a 00                	mov    (%eax),%al
  802887:	3c 25                	cmp    $0x25,%al
  802889:	75 f3                	jne    80287e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80288b:	90                   	nop
		}
	}
  80288c:	e9 35 fc ff ff       	jmp    8024c6 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  802891:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  802892:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802895:	5b                   	pop    %ebx
  802896:	5e                   	pop    %esi
  802897:	5d                   	pop    %ebp
  802898:	c3                   	ret    

00802899 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  802899:	55                   	push   %ebp
  80289a:	89 e5                	mov    %esp,%ebp
  80289c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80289f:	8d 45 10             	lea    0x10(%ebp),%eax
  8028a2:	83 c0 04             	add    $0x4,%eax
  8028a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8028a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8028ab:	ff 75 f4             	pushl  -0xc(%ebp)
  8028ae:	50                   	push   %eax
  8028af:	ff 75 0c             	pushl  0xc(%ebp)
  8028b2:	ff 75 08             	pushl  0x8(%ebp)
  8028b5:	e8 04 fc ff ff       	call   8024be <vprintfmt>
  8028ba:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8028bd:	90                   	nop
  8028be:	c9                   	leave  
  8028bf:	c3                   	ret    

008028c0 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8028c0:	55                   	push   %ebp
  8028c1:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8028c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028c6:	8b 40 08             	mov    0x8(%eax),%eax
  8028c9:	8d 50 01             	lea    0x1(%eax),%edx
  8028cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028cf:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8028d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028d5:	8b 10                	mov    (%eax),%edx
  8028d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028da:	8b 40 04             	mov    0x4(%eax),%eax
  8028dd:	39 c2                	cmp    %eax,%edx
  8028df:	73 12                	jae    8028f3 <sprintputch+0x33>
		*b->buf++ = ch;
  8028e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028e4:	8b 00                	mov    (%eax),%eax
  8028e6:	8d 48 01             	lea    0x1(%eax),%ecx
  8028e9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ec:	89 0a                	mov    %ecx,(%edx)
  8028ee:	8b 55 08             	mov    0x8(%ebp),%edx
  8028f1:	88 10                	mov    %dl,(%eax)
}
  8028f3:	90                   	nop
  8028f4:	5d                   	pop    %ebp
  8028f5:	c3                   	ret    

008028f6 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8028f6:	55                   	push   %ebp
  8028f7:	89 e5                	mov    %esp,%ebp
  8028f9:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8028fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802902:	8b 45 0c             	mov    0xc(%ebp),%eax
  802905:	8d 50 ff             	lea    -0x1(%eax),%edx
  802908:	8b 45 08             	mov    0x8(%ebp),%eax
  80290b:	01 d0                	add    %edx,%eax
  80290d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802910:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802917:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80291b:	74 06                	je     802923 <vsnprintf+0x2d>
  80291d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802921:	7f 07                	jg     80292a <vsnprintf+0x34>
		return -E_INVAL;
  802923:	b8 03 00 00 00       	mov    $0x3,%eax
  802928:	eb 20                	jmp    80294a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80292a:	ff 75 14             	pushl  0x14(%ebp)
  80292d:	ff 75 10             	pushl  0x10(%ebp)
  802930:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802933:	50                   	push   %eax
  802934:	68 c0 28 80 00       	push   $0x8028c0
  802939:	e8 80 fb ff ff       	call   8024be <vprintfmt>
  80293e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802941:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802944:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802947:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
  80294f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802952:	8d 45 10             	lea    0x10(%ebp),%eax
  802955:	83 c0 04             	add    $0x4,%eax
  802958:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80295b:	8b 45 10             	mov    0x10(%ebp),%eax
  80295e:	ff 75 f4             	pushl  -0xc(%ebp)
  802961:	50                   	push   %eax
  802962:	ff 75 0c             	pushl  0xc(%ebp)
  802965:	ff 75 08             	pushl  0x8(%ebp)
  802968:	e8 89 ff ff ff       	call   8028f6 <vsnprintf>
  80296d:	83 c4 10             	add    $0x10,%esp
  802970:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  802973:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802976:	c9                   	leave  
  802977:	c3                   	ret    

00802978 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  802978:	55                   	push   %ebp
  802979:	89 e5                	mov    %esp,%ebp
  80297b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80297e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802985:	eb 06                	jmp    80298d <strlen+0x15>
		n++;
  802987:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80298a:	ff 45 08             	incl   0x8(%ebp)
  80298d:	8b 45 08             	mov    0x8(%ebp),%eax
  802990:	8a 00                	mov    (%eax),%al
  802992:	84 c0                	test   %al,%al
  802994:	75 f1                	jne    802987 <strlen+0xf>
		n++;
	return n;
  802996:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802999:	c9                   	leave  
  80299a:	c3                   	ret    

0080299b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80299b:	55                   	push   %ebp
  80299c:	89 e5                	mov    %esp,%ebp
  80299e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8029a8:	eb 09                	jmp    8029b3 <strnlen+0x18>
		n++;
  8029aa:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8029ad:	ff 45 08             	incl   0x8(%ebp)
  8029b0:	ff 4d 0c             	decl   0xc(%ebp)
  8029b3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029b7:	74 09                	je     8029c2 <strnlen+0x27>
  8029b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029bc:	8a 00                	mov    (%eax),%al
  8029be:	84 c0                	test   %al,%al
  8029c0:	75 e8                	jne    8029aa <strnlen+0xf>
		n++;
	return n;
  8029c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
  8029ca:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8029cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8029d3:	90                   	nop
  8029d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d7:	8d 50 01             	lea    0x1(%eax),%edx
  8029da:	89 55 08             	mov    %edx,0x8(%ebp)
  8029dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029e0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029e3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029e6:	8a 12                	mov    (%edx),%dl
  8029e8:	88 10                	mov    %dl,(%eax)
  8029ea:	8a 00                	mov    (%eax),%al
  8029ec:	84 c0                	test   %al,%al
  8029ee:	75 e4                	jne    8029d4 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8029f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
  8029f8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8029fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fe:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802a01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802a08:	eb 1f                	jmp    802a29 <strncpy+0x34>
		*dst++ = *src;
  802a0a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a0d:	8d 50 01             	lea    0x1(%eax),%edx
  802a10:	89 55 08             	mov    %edx,0x8(%ebp)
  802a13:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a16:	8a 12                	mov    (%edx),%dl
  802a18:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802a1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a1d:	8a 00                	mov    (%eax),%al
  802a1f:	84 c0                	test   %al,%al
  802a21:	74 03                	je     802a26 <strncpy+0x31>
			src++;
  802a23:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802a26:	ff 45 fc             	incl   -0x4(%ebp)
  802a29:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a2c:	3b 45 10             	cmp    0x10(%ebp),%eax
  802a2f:	72 d9                	jb     802a0a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802a31:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802a34:	c9                   	leave  
  802a35:	c3                   	ret    

00802a36 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802a36:	55                   	push   %ebp
  802a37:	89 e5                	mov    %esp,%ebp
  802a39:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802a42:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a46:	74 30                	je     802a78 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  802a48:	eb 16                	jmp    802a60 <strlcpy+0x2a>
			*dst++ = *src++;
  802a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4d:	8d 50 01             	lea    0x1(%eax),%edx
  802a50:	89 55 08             	mov    %edx,0x8(%ebp)
  802a53:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a56:	8d 4a 01             	lea    0x1(%edx),%ecx
  802a59:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802a5c:	8a 12                	mov    (%edx),%dl
  802a5e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802a60:	ff 4d 10             	decl   0x10(%ebp)
  802a63:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a67:	74 09                	je     802a72 <strlcpy+0x3c>
  802a69:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a6c:	8a 00                	mov    (%eax),%al
  802a6e:	84 c0                	test   %al,%al
  802a70:	75 d8                	jne    802a4a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  802a72:	8b 45 08             	mov    0x8(%ebp),%eax
  802a75:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  802a78:	8b 55 08             	mov    0x8(%ebp),%edx
  802a7b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a7e:	29 c2                	sub    %eax,%edx
  802a80:	89 d0                	mov    %edx,%eax
}
  802a82:	c9                   	leave  
  802a83:	c3                   	ret    

00802a84 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  802a84:	55                   	push   %ebp
  802a85:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  802a87:	eb 06                	jmp    802a8f <strcmp+0xb>
		p++, q++;
  802a89:	ff 45 08             	incl   0x8(%ebp)
  802a8c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  802a8f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a92:	8a 00                	mov    (%eax),%al
  802a94:	84 c0                	test   %al,%al
  802a96:	74 0e                	je     802aa6 <strcmp+0x22>
  802a98:	8b 45 08             	mov    0x8(%ebp),%eax
  802a9b:	8a 10                	mov    (%eax),%dl
  802a9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa0:	8a 00                	mov    (%eax),%al
  802aa2:	38 c2                	cmp    %al,%dl
  802aa4:	74 e3                	je     802a89 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  802aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa9:	8a 00                	mov    (%eax),%al
  802aab:	0f b6 d0             	movzbl %al,%edx
  802aae:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab1:	8a 00                	mov    (%eax),%al
  802ab3:	0f b6 c0             	movzbl %al,%eax
  802ab6:	29 c2                	sub    %eax,%edx
  802ab8:	89 d0                	mov    %edx,%eax
}
  802aba:	5d                   	pop    %ebp
  802abb:	c3                   	ret    

00802abc <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802abc:	55                   	push   %ebp
  802abd:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802abf:	eb 09                	jmp    802aca <strncmp+0xe>
		n--, p++, q++;
  802ac1:	ff 4d 10             	decl   0x10(%ebp)
  802ac4:	ff 45 08             	incl   0x8(%ebp)
  802ac7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802aca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ace:	74 17                	je     802ae7 <strncmp+0x2b>
  802ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  802ad3:	8a 00                	mov    (%eax),%al
  802ad5:	84 c0                	test   %al,%al
  802ad7:	74 0e                	je     802ae7 <strncmp+0x2b>
  802ad9:	8b 45 08             	mov    0x8(%ebp),%eax
  802adc:	8a 10                	mov    (%eax),%dl
  802ade:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ae1:	8a 00                	mov    (%eax),%al
  802ae3:	38 c2                	cmp    %al,%dl
  802ae5:	74 da                	je     802ac1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802ae7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802aeb:	75 07                	jne    802af4 <strncmp+0x38>
		return 0;
  802aed:	b8 00 00 00 00       	mov    $0x0,%eax
  802af2:	eb 14                	jmp    802b08 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802af4:	8b 45 08             	mov    0x8(%ebp),%eax
  802af7:	8a 00                	mov    (%eax),%al
  802af9:	0f b6 d0             	movzbl %al,%edx
  802afc:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aff:	8a 00                	mov    (%eax),%al
  802b01:	0f b6 c0             	movzbl %al,%eax
  802b04:	29 c2                	sub    %eax,%edx
  802b06:	89 d0                	mov    %edx,%eax
}
  802b08:	5d                   	pop    %ebp
  802b09:	c3                   	ret    

00802b0a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802b0a:	55                   	push   %ebp
  802b0b:	89 e5                	mov    %esp,%ebp
  802b0d:	83 ec 04             	sub    $0x4,%esp
  802b10:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b13:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b16:	eb 12                	jmp    802b2a <strchr+0x20>
		if (*s == c)
  802b18:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1b:	8a 00                	mov    (%eax),%al
  802b1d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b20:	75 05                	jne    802b27 <strchr+0x1d>
			return (char *) s;
  802b22:	8b 45 08             	mov    0x8(%ebp),%eax
  802b25:	eb 11                	jmp    802b38 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802b27:	ff 45 08             	incl   0x8(%ebp)
  802b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b2d:	8a 00                	mov    (%eax),%al
  802b2f:	84 c0                	test   %al,%al
  802b31:	75 e5                	jne    802b18 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802b33:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802b38:	c9                   	leave  
  802b39:	c3                   	ret    

00802b3a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802b3a:	55                   	push   %ebp
  802b3b:	89 e5                	mov    %esp,%ebp
  802b3d:	83 ec 04             	sub    $0x4,%esp
  802b40:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b43:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802b46:	eb 0d                	jmp    802b55 <strfind+0x1b>
		if (*s == c)
  802b48:	8b 45 08             	mov    0x8(%ebp),%eax
  802b4b:	8a 00                	mov    (%eax),%al
  802b4d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802b50:	74 0e                	je     802b60 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802b52:	ff 45 08             	incl   0x8(%ebp)
  802b55:	8b 45 08             	mov    0x8(%ebp),%eax
  802b58:	8a 00                	mov    (%eax),%al
  802b5a:	84 c0                	test   %al,%al
  802b5c:	75 ea                	jne    802b48 <strfind+0xe>
  802b5e:	eb 01                	jmp    802b61 <strfind+0x27>
		if (*s == c)
			break;
  802b60:	90                   	nop
	return (char *) s;
  802b61:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b64:	c9                   	leave  
  802b65:	c3                   	ret    

00802b66 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802b66:	55                   	push   %ebp
  802b67:	89 e5                	mov    %esp,%ebp
  802b69:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802b72:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b76:	76 63                	jbe    802bdb <memset+0x75>
		uint64 data_block = c;
  802b78:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b7b:	99                   	cltd   
  802b7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802b7f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802b82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b85:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b88:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802b8c:	c1 e0 08             	shl    $0x8,%eax
  802b8f:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b92:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802b95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b98:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b9b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802b9f:	c1 e0 10             	shl    $0x10,%eax
  802ba2:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ba5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802ba8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bae:	89 c2                	mov    %eax,%edx
  802bb0:	b8 00 00 00 00       	mov    $0x0,%eax
  802bb5:	09 45 f0             	or     %eax,-0x10(%ebp)
  802bb8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802bbb:	eb 18                	jmp    802bd5 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802bbd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802bc0:	8d 41 08             	lea    0x8(%ecx),%eax
  802bc3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802bc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bc9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bcc:	89 01                	mov    %eax,(%ecx)
  802bce:	89 51 04             	mov    %edx,0x4(%ecx)
  802bd1:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802bd5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802bd9:	77 e2                	ja     802bbd <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802bdb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802bdf:	74 23                	je     802c04 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802be1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802be4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802be7:	eb 0e                	jmp    802bf7 <memset+0x91>
			*p8++ = (uint8)c;
  802be9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bec:	8d 50 01             	lea    0x1(%eax),%edx
  802bef:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802bf2:	8b 55 0c             	mov    0xc(%ebp),%edx
  802bf5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802bf7:	8b 45 10             	mov    0x10(%ebp),%eax
  802bfa:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bfd:	89 55 10             	mov    %edx,0x10(%ebp)
  802c00:	85 c0                	test   %eax,%eax
  802c02:	75 e5                	jne    802be9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802c04:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c07:	c9                   	leave  
  802c08:	c3                   	ret    

00802c09 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802c09:	55                   	push   %ebp
  802c0a:	89 e5                	mov    %esp,%ebp
  802c0c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c12:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802c15:	8b 45 08             	mov    0x8(%ebp),%eax
  802c18:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802c1b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c1f:	76 24                	jbe    802c45 <memcpy+0x3c>
		while(n >= 8){
  802c21:	eb 1c                	jmp    802c3f <memcpy+0x36>
			*d64 = *s64;
  802c23:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c26:	8b 50 04             	mov    0x4(%eax),%edx
  802c29:	8b 00                	mov    (%eax),%eax
  802c2b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802c2e:	89 01                	mov    %eax,(%ecx)
  802c30:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802c33:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802c37:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802c3b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802c3f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802c43:	77 de                	ja     802c23 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802c45:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802c49:	74 31                	je     802c7c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802c4b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802c51:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c54:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802c57:	eb 16                	jmp    802c6f <memcpy+0x66>
			*d8++ = *s8++;
  802c59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c5c:	8d 50 01             	lea    0x1(%eax),%edx
  802c5f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802c62:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c65:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c68:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802c6b:	8a 12                	mov    (%edx),%dl
  802c6d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802c6f:	8b 45 10             	mov    0x10(%ebp),%eax
  802c72:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c75:	89 55 10             	mov    %edx,0x10(%ebp)
  802c78:	85 c0                	test   %eax,%eax
  802c7a:	75 dd                	jne    802c59 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802c7c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c7f:	c9                   	leave  
  802c80:	c3                   	ret    

00802c81 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802c81:	55                   	push   %ebp
  802c82:	89 e5                	mov    %esp,%ebp
  802c84:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802c87:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c8a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802c8d:	8b 45 08             	mov    0x8(%ebp),%eax
  802c90:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802c93:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c96:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802c99:	73 50                	jae    802ceb <memmove+0x6a>
  802c9b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c9e:	8b 45 10             	mov    0x10(%ebp),%eax
  802ca1:	01 d0                	add    %edx,%eax
  802ca3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802ca6:	76 43                	jbe    802ceb <memmove+0x6a>
		s += n;
  802ca8:	8b 45 10             	mov    0x10(%ebp),%eax
  802cab:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802cae:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802cb4:	eb 10                	jmp    802cc6 <memmove+0x45>
			*--d = *--s;
  802cb6:	ff 4d f8             	decl   -0x8(%ebp)
  802cb9:	ff 4d fc             	decl   -0x4(%ebp)
  802cbc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cbf:	8a 10                	mov    (%eax),%dl
  802cc1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cc4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802cc6:	8b 45 10             	mov    0x10(%ebp),%eax
  802cc9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ccc:	89 55 10             	mov    %edx,0x10(%ebp)
  802ccf:	85 c0                	test   %eax,%eax
  802cd1:	75 e3                	jne    802cb6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802cd3:	eb 23                	jmp    802cf8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802cd5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cd8:	8d 50 01             	lea    0x1(%eax),%edx
  802cdb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802cde:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802ce1:	8d 4a 01             	lea    0x1(%edx),%ecx
  802ce4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802ce7:	8a 12                	mov    (%edx),%dl
  802ce9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802ceb:	8b 45 10             	mov    0x10(%ebp),%eax
  802cee:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cf1:	89 55 10             	mov    %edx,0x10(%ebp)
  802cf4:	85 c0                	test   %eax,%eax
  802cf6:	75 dd                	jne    802cd5 <memmove+0x54>
			*d++ = *s++;

	return dst;
  802cf8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cfb:	c9                   	leave  
  802cfc:	c3                   	ret    

00802cfd <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802cfd:	55                   	push   %ebp
  802cfe:	89 e5                	mov    %esp,%ebp
  802d00:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802d03:	8b 45 08             	mov    0x8(%ebp),%eax
  802d06:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802d09:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d0c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802d0f:	eb 2a                	jmp    802d3b <memcmp+0x3e>
		if (*s1 != *s2)
  802d11:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d14:	8a 10                	mov    (%eax),%dl
  802d16:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d19:	8a 00                	mov    (%eax),%al
  802d1b:	38 c2                	cmp    %al,%dl
  802d1d:	74 16                	je     802d35 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802d1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802d22:	8a 00                	mov    (%eax),%al
  802d24:	0f b6 d0             	movzbl %al,%edx
  802d27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802d2a:	8a 00                	mov    (%eax),%al
  802d2c:	0f b6 c0             	movzbl %al,%eax
  802d2f:	29 c2                	sub    %eax,%edx
  802d31:	89 d0                	mov    %edx,%eax
  802d33:	eb 18                	jmp    802d4d <memcmp+0x50>
		s1++, s2++;
  802d35:	ff 45 fc             	incl   -0x4(%ebp)
  802d38:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802d3b:	8b 45 10             	mov    0x10(%ebp),%eax
  802d3e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d41:	89 55 10             	mov    %edx,0x10(%ebp)
  802d44:	85 c0                	test   %eax,%eax
  802d46:	75 c9                	jne    802d11 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802d48:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802d4d:	c9                   	leave  
  802d4e:	c3                   	ret    

00802d4f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802d4f:	55                   	push   %ebp
  802d50:	89 e5                	mov    %esp,%ebp
  802d52:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802d55:	8b 55 08             	mov    0x8(%ebp),%edx
  802d58:	8b 45 10             	mov    0x10(%ebp),%eax
  802d5b:	01 d0                	add    %edx,%eax
  802d5d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802d60:	eb 15                	jmp    802d77 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802d62:	8b 45 08             	mov    0x8(%ebp),%eax
  802d65:	8a 00                	mov    (%eax),%al
  802d67:	0f b6 d0             	movzbl %al,%edx
  802d6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802d6d:	0f b6 c0             	movzbl %al,%eax
  802d70:	39 c2                	cmp    %eax,%edx
  802d72:	74 0d                	je     802d81 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802d74:	ff 45 08             	incl   0x8(%ebp)
  802d77:	8b 45 08             	mov    0x8(%ebp),%eax
  802d7a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802d7d:	72 e3                	jb     802d62 <memfind+0x13>
  802d7f:	eb 01                	jmp    802d82 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802d81:	90                   	nop
	return (void *) s;
  802d82:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802d85:	c9                   	leave  
  802d86:	c3                   	ret    

00802d87 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802d87:	55                   	push   %ebp
  802d88:	89 e5                	mov    %esp,%ebp
  802d8a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802d8d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802d94:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802d9b:	eb 03                	jmp    802da0 <strtol+0x19>
		s++;
  802d9d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802da0:	8b 45 08             	mov    0x8(%ebp),%eax
  802da3:	8a 00                	mov    (%eax),%al
  802da5:	3c 20                	cmp    $0x20,%al
  802da7:	74 f4                	je     802d9d <strtol+0x16>
  802da9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dac:	8a 00                	mov    (%eax),%al
  802dae:	3c 09                	cmp    $0x9,%al
  802db0:	74 eb                	je     802d9d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802db2:	8b 45 08             	mov    0x8(%ebp),%eax
  802db5:	8a 00                	mov    (%eax),%al
  802db7:	3c 2b                	cmp    $0x2b,%al
  802db9:	75 05                	jne    802dc0 <strtol+0x39>
		s++;
  802dbb:	ff 45 08             	incl   0x8(%ebp)
  802dbe:	eb 13                	jmp    802dd3 <strtol+0x4c>
	else if (*s == '-')
  802dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc3:	8a 00                	mov    (%eax),%al
  802dc5:	3c 2d                	cmp    $0x2d,%al
  802dc7:	75 0a                	jne    802dd3 <strtol+0x4c>
		s++, neg = 1;
  802dc9:	ff 45 08             	incl   0x8(%ebp)
  802dcc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802dd3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802dd7:	74 06                	je     802ddf <strtol+0x58>
  802dd9:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802ddd:	75 20                	jne    802dff <strtol+0x78>
  802ddf:	8b 45 08             	mov    0x8(%ebp),%eax
  802de2:	8a 00                	mov    (%eax),%al
  802de4:	3c 30                	cmp    $0x30,%al
  802de6:	75 17                	jne    802dff <strtol+0x78>
  802de8:	8b 45 08             	mov    0x8(%ebp),%eax
  802deb:	40                   	inc    %eax
  802dec:	8a 00                	mov    (%eax),%al
  802dee:	3c 78                	cmp    $0x78,%al
  802df0:	75 0d                	jne    802dff <strtol+0x78>
		s += 2, base = 16;
  802df2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802df6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802dfd:	eb 28                	jmp    802e27 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802dff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e03:	75 15                	jne    802e1a <strtol+0x93>
  802e05:	8b 45 08             	mov    0x8(%ebp),%eax
  802e08:	8a 00                	mov    (%eax),%al
  802e0a:	3c 30                	cmp    $0x30,%al
  802e0c:	75 0c                	jne    802e1a <strtol+0x93>
		s++, base = 8;
  802e0e:	ff 45 08             	incl   0x8(%ebp)
  802e11:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802e18:	eb 0d                	jmp    802e27 <strtol+0xa0>
	else if (base == 0)
  802e1a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802e1e:	75 07                	jne    802e27 <strtol+0xa0>
		base = 10;
  802e20:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802e27:	8b 45 08             	mov    0x8(%ebp),%eax
  802e2a:	8a 00                	mov    (%eax),%al
  802e2c:	3c 2f                	cmp    $0x2f,%al
  802e2e:	7e 19                	jle    802e49 <strtol+0xc2>
  802e30:	8b 45 08             	mov    0x8(%ebp),%eax
  802e33:	8a 00                	mov    (%eax),%al
  802e35:	3c 39                	cmp    $0x39,%al
  802e37:	7f 10                	jg     802e49 <strtol+0xc2>
			dig = *s - '0';
  802e39:	8b 45 08             	mov    0x8(%ebp),%eax
  802e3c:	8a 00                	mov    (%eax),%al
  802e3e:	0f be c0             	movsbl %al,%eax
  802e41:	83 e8 30             	sub    $0x30,%eax
  802e44:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e47:	eb 42                	jmp    802e8b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802e49:	8b 45 08             	mov    0x8(%ebp),%eax
  802e4c:	8a 00                	mov    (%eax),%al
  802e4e:	3c 60                	cmp    $0x60,%al
  802e50:	7e 19                	jle    802e6b <strtol+0xe4>
  802e52:	8b 45 08             	mov    0x8(%ebp),%eax
  802e55:	8a 00                	mov    (%eax),%al
  802e57:	3c 7a                	cmp    $0x7a,%al
  802e59:	7f 10                	jg     802e6b <strtol+0xe4>
			dig = *s - 'a' + 10;
  802e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5e:	8a 00                	mov    (%eax),%al
  802e60:	0f be c0             	movsbl %al,%eax
  802e63:	83 e8 57             	sub    $0x57,%eax
  802e66:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802e69:	eb 20                	jmp    802e8b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802e6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802e6e:	8a 00                	mov    (%eax),%al
  802e70:	3c 40                	cmp    $0x40,%al
  802e72:	7e 39                	jle    802ead <strtol+0x126>
  802e74:	8b 45 08             	mov    0x8(%ebp),%eax
  802e77:	8a 00                	mov    (%eax),%al
  802e79:	3c 5a                	cmp    $0x5a,%al
  802e7b:	7f 30                	jg     802ead <strtol+0x126>
			dig = *s - 'A' + 10;
  802e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  802e80:	8a 00                	mov    (%eax),%al
  802e82:	0f be c0             	movsbl %al,%eax
  802e85:	83 e8 37             	sub    $0x37,%eax
  802e88:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802e8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e8e:	3b 45 10             	cmp    0x10(%ebp),%eax
  802e91:	7d 19                	jge    802eac <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802e93:	ff 45 08             	incl   0x8(%ebp)
  802e96:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e99:	0f af 45 10          	imul   0x10(%ebp),%eax
  802e9d:	89 c2                	mov    %eax,%edx
  802e9f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea2:	01 d0                	add    %edx,%eax
  802ea4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802ea7:	e9 7b ff ff ff       	jmp    802e27 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802eac:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802ead:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802eb1:	74 08                	je     802ebb <strtol+0x134>
		*endptr = (char *) s;
  802eb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb6:	8b 55 08             	mov    0x8(%ebp),%edx
  802eb9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802ebb:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ebf:	74 07                	je     802ec8 <strtol+0x141>
  802ec1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ec4:	f7 d8                	neg    %eax
  802ec6:	eb 03                	jmp    802ecb <strtol+0x144>
  802ec8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802ecb:	c9                   	leave  
  802ecc:	c3                   	ret    

00802ecd <ltostr>:

void
ltostr(long value, char *str)
{
  802ecd:	55                   	push   %ebp
  802ece:	89 e5                	mov    %esp,%ebp
  802ed0:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802ed3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802eda:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802ee1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802ee5:	79 13                	jns    802efa <ltostr+0x2d>
	{
		neg = 1;
  802ee7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802eee:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ef1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802ef4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802ef7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802efa:	8b 45 08             	mov    0x8(%ebp),%eax
  802efd:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802f02:	99                   	cltd   
  802f03:	f7 f9                	idiv   %ecx
  802f05:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802f08:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f0b:	8d 50 01             	lea    0x1(%eax),%edx
  802f0e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802f11:	89 c2                	mov    %eax,%edx
  802f13:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f16:	01 d0                	add    %edx,%eax
  802f18:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802f1b:	83 c2 30             	add    $0x30,%edx
  802f1e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802f20:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802f23:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802f28:	f7 e9                	imul   %ecx
  802f2a:	c1 fa 02             	sar    $0x2,%edx
  802f2d:	89 c8                	mov    %ecx,%eax
  802f2f:	c1 f8 1f             	sar    $0x1f,%eax
  802f32:	29 c2                	sub    %eax,%edx
  802f34:	89 d0                	mov    %edx,%eax
  802f36:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802f39:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802f3d:	75 bb                	jne    802efa <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802f3f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802f46:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f49:	48                   	dec    %eax
  802f4a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802f4d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802f51:	74 3d                	je     802f90 <ltostr+0xc3>
		start = 1 ;
  802f53:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802f5a:	eb 34                	jmp    802f90 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802f5c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f62:	01 d0                	add    %edx,%eax
  802f64:	8a 00                	mov    (%eax),%al
  802f66:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802f69:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f6f:	01 c2                	add    %eax,%edx
  802f71:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802f74:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f77:	01 c8                	add    %ecx,%eax
  802f79:	8a 00                	mov    (%eax),%al
  802f7b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802f7d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f80:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f83:	01 c2                	add    %eax,%edx
  802f85:	8a 45 eb             	mov    -0x15(%ebp),%al
  802f88:	88 02                	mov    %al,(%edx)
		start++ ;
  802f8a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802f8d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802f90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f93:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f96:	7c c4                	jl     802f5c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802f98:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802f9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f9e:	01 d0                	add    %edx,%eax
  802fa0:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802fa3:	90                   	nop
  802fa4:	c9                   	leave  
  802fa5:	c3                   	ret    

00802fa6 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802fa6:	55                   	push   %ebp
  802fa7:	89 e5                	mov    %esp,%ebp
  802fa9:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802fac:	ff 75 08             	pushl  0x8(%ebp)
  802faf:	e8 c4 f9 ff ff       	call   802978 <strlen>
  802fb4:	83 c4 04             	add    $0x4,%esp
  802fb7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802fba:	ff 75 0c             	pushl  0xc(%ebp)
  802fbd:	e8 b6 f9 ff ff       	call   802978 <strlen>
  802fc2:	83 c4 04             	add    $0x4,%esp
  802fc5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802fc8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802fcf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802fd6:	eb 17                	jmp    802fef <strcconcat+0x49>
		final[s] = str1[s] ;
  802fd8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802fdb:	8b 45 10             	mov    0x10(%ebp),%eax
  802fde:	01 c2                	add    %eax,%edx
  802fe0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe6:	01 c8                	add    %ecx,%eax
  802fe8:	8a 00                	mov    (%eax),%al
  802fea:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802fec:	ff 45 fc             	incl   -0x4(%ebp)
  802fef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ff2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ff5:	7c e1                	jl     802fd8 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802ff7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802ffe:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  803005:	eb 1f                	jmp    803026 <strcconcat+0x80>
		final[s++] = str2[i] ;
  803007:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80300a:	8d 50 01             	lea    0x1(%eax),%edx
  80300d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  803010:	89 c2                	mov    %eax,%edx
  803012:	8b 45 10             	mov    0x10(%ebp),%eax
  803015:	01 c2                	add    %eax,%edx
  803017:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80301a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80301d:	01 c8                	add    %ecx,%eax
  80301f:	8a 00                	mov    (%eax),%al
  803021:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  803023:	ff 45 f8             	incl   -0x8(%ebp)
  803026:	8b 45 f8             	mov    -0x8(%ebp),%eax
  803029:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80302c:	7c d9                	jl     803007 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  80302e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803031:	8b 45 10             	mov    0x10(%ebp),%eax
  803034:	01 d0                	add    %edx,%eax
  803036:	c6 00 00             	movb   $0x0,(%eax)
}
  803039:	90                   	nop
  80303a:	c9                   	leave  
  80303b:	c3                   	ret    

0080303c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  80303c:	55                   	push   %ebp
  80303d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80303f:	8b 45 14             	mov    0x14(%ebp),%eax
  803042:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  803048:	8b 45 14             	mov    0x14(%ebp),%eax
  80304b:	8b 00                	mov    (%eax),%eax
  80304d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803054:	8b 45 10             	mov    0x10(%ebp),%eax
  803057:	01 d0                	add    %edx,%eax
  803059:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80305f:	eb 0c                	jmp    80306d <strsplit+0x31>
			*string++ = 0;
  803061:	8b 45 08             	mov    0x8(%ebp),%eax
  803064:	8d 50 01             	lea    0x1(%eax),%edx
  803067:	89 55 08             	mov    %edx,0x8(%ebp)
  80306a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  80306d:	8b 45 08             	mov    0x8(%ebp),%eax
  803070:	8a 00                	mov    (%eax),%al
  803072:	84 c0                	test   %al,%al
  803074:	74 18                	je     80308e <strsplit+0x52>
  803076:	8b 45 08             	mov    0x8(%ebp),%eax
  803079:	8a 00                	mov    (%eax),%al
  80307b:	0f be c0             	movsbl %al,%eax
  80307e:	50                   	push   %eax
  80307f:	ff 75 0c             	pushl  0xc(%ebp)
  803082:	e8 83 fa ff ff       	call   802b0a <strchr>
  803087:	83 c4 08             	add    $0x8,%esp
  80308a:	85 c0                	test   %eax,%eax
  80308c:	75 d3                	jne    803061 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  80308e:	8b 45 08             	mov    0x8(%ebp),%eax
  803091:	8a 00                	mov    (%eax),%al
  803093:	84 c0                	test   %al,%al
  803095:	74 5a                	je     8030f1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  803097:	8b 45 14             	mov    0x14(%ebp),%eax
  80309a:	8b 00                	mov    (%eax),%eax
  80309c:	83 f8 0f             	cmp    $0xf,%eax
  80309f:	75 07                	jne    8030a8 <strsplit+0x6c>
		{
			return 0;
  8030a1:	b8 00 00 00 00       	mov    $0x0,%eax
  8030a6:	eb 66                	jmp    80310e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  8030a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8030ab:	8b 00                	mov    (%eax),%eax
  8030ad:	8d 48 01             	lea    0x1(%eax),%ecx
  8030b0:	8b 55 14             	mov    0x14(%ebp),%edx
  8030b3:	89 0a                	mov    %ecx,(%edx)
  8030b5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8030bf:	01 c2                	add    %eax,%edx
  8030c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030c6:	eb 03                	jmp    8030cb <strsplit+0x8f>
			string++;
  8030c8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  8030cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8030ce:	8a 00                	mov    (%eax),%al
  8030d0:	84 c0                	test   %al,%al
  8030d2:	74 8b                	je     80305f <strsplit+0x23>
  8030d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	0f be c0             	movsbl %al,%eax
  8030dc:	50                   	push   %eax
  8030dd:	ff 75 0c             	pushl  0xc(%ebp)
  8030e0:	e8 25 fa ff ff       	call   802b0a <strchr>
  8030e5:	83 c4 08             	add    $0x8,%esp
  8030e8:	85 c0                	test   %eax,%eax
  8030ea:	74 dc                	je     8030c8 <strsplit+0x8c>
			string++;
	}
  8030ec:	e9 6e ff ff ff       	jmp    80305f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  8030f1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  8030f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8030f5:	8b 00                	mov    (%eax),%eax
  8030f7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8030fe:	8b 45 10             	mov    0x10(%ebp),%eax
  803101:	01 d0                	add    %edx,%eax
  803103:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803109:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80310e:	c9                   	leave  
  80310f:	c3                   	ret    

00803110 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803110:	55                   	push   %ebp
  803111:	89 e5                	mov    %esp,%ebp
  803113:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  803116:	8b 45 08             	mov    0x8(%ebp),%eax
  803119:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  80311c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  803123:	eb 4a                	jmp    80316f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  803125:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803128:	8b 45 08             	mov    0x8(%ebp),%eax
  80312b:	01 c2                	add    %eax,%edx
  80312d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803130:	8b 45 0c             	mov    0xc(%ebp),%eax
  803133:	01 c8                	add    %ecx,%eax
  803135:	8a 00                	mov    (%eax),%al
  803137:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803139:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80313c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80313f:	01 d0                	add    %edx,%eax
  803141:	8a 00                	mov    (%eax),%al
  803143:	3c 40                	cmp    $0x40,%al
  803145:	7e 25                	jle    80316c <str2lower+0x5c>
  803147:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80314a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80314d:	01 d0                	add    %edx,%eax
  80314f:	8a 00                	mov    (%eax),%al
  803151:	3c 5a                	cmp    $0x5a,%al
  803153:	7f 17                	jg     80316c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  803155:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803158:	8b 45 08             	mov    0x8(%ebp),%eax
  80315b:	01 d0                	add    %edx,%eax
  80315d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803160:	8b 55 08             	mov    0x8(%ebp),%edx
  803163:	01 ca                	add    %ecx,%edx
  803165:	8a 12                	mov    (%edx),%dl
  803167:	83 c2 20             	add    $0x20,%edx
  80316a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  80316c:	ff 45 fc             	incl   -0x4(%ebp)
  80316f:	ff 75 0c             	pushl  0xc(%ebp)
  803172:	e8 01 f8 ff ff       	call   802978 <strlen>
  803177:	83 c4 04             	add    $0x4,%esp
  80317a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80317d:	7f a6                	jg     803125 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  80317f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  803182:	c9                   	leave  
  803183:	c3                   	ret    

00803184 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  803184:	55                   	push   %ebp
  803185:	89 e5                	mov    %esp,%ebp
  803187:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  80318a:	a1 08 60 80 00       	mov    0x806008,%eax
  80318f:	85 c0                	test   %eax,%eax
  803191:	74 2d                	je     8031c0 <uheap_init+0x3c>
	{
		buddy_init();
  803193:	e8 e8 0c 00 00       	call   803e80 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803198:	e8 92 0b 00 00       	call   803d2f <sys_get_uheap_strategy>
  80319d:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  8031a2:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  8031a9:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  8031ac:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  8031b3:	00 00 80 
		__firstTimeFlag = 0;
  8031b6:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  8031bd:	00 00 00 
	}
}
  8031c0:	90                   	nop
  8031c1:	c9                   	leave  
  8031c2:	c3                   	ret    

008031c3 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  8031c3:	55                   	push   %ebp
  8031c4:	89 e5                	mov    %esp,%ebp
  8031c6:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  8031c9:	83 ec 0c             	sub    $0xc,%esp
  8031cc:	68 00 10 00 00       	push   $0x1000
  8031d1:	e8 52 01 00 00       	call   803328 <malloc>
  8031d6:	83 c4 10             	add    $0x10,%esp
  8031d9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  8031dc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8031e0:	75 0a                	jne    8031ec <create_buddy_space+0x29>
			return NULL;
  8031e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8031e7:	e9 9f 00 00 00       	jmp    80328b <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  8031ec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8031ef:	a1 20 63 94 00       	mov    0x946320,%eax
  8031f4:	29 c2                	sub    %eax,%edx
  8031f6:	89 d0                	mov    %edx,%eax
  8031f8:	c1 e8 0c             	shr    $0xc,%eax
  8031fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  8031fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803201:	01 c0                	add    %eax,%eax
  803203:	c7 04 85 40 63 94 00 	movl   $0x20000001,0x946340(,%eax,4)
  80320a:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  80320e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803211:	05 00 08 00 00       	add    $0x800,%eax
  803216:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  803219:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80321c:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  80321f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803222:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  803226:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80322a:	75 14                	jne    803240 <create_buddy_space+0x7d>
  80322c:	83 ec 04             	sub    $0x4,%esp
  80322f:	68 c8 5d 80 00       	push   $0x805dc8
  803234:	6a 2f                	push   $0x2f
  803236:	68 eb 5d 80 00       	push   $0x805deb
  80323b:	e8 91 ed ff ff       	call   801fd1 <_panic>
  803240:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803246:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803249:	89 50 02             	mov    %edx,0x2(%eax)
  80324c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80324f:	8b 40 02             	mov    0x2(%eax),%eax
  803252:	85 c0                	test   %eax,%eax
  803254:	74 0d                	je     803263 <create_buddy_space+0xa0>
  803256:	a1 10 63 94 00       	mov    0x946310,%eax
  80325b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80325e:	89 50 06             	mov    %edx,0x6(%eax)
  803261:	eb 08                	jmp    80326b <create_buddy_space+0xa8>
  803263:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803266:	a3 14 63 94 00       	mov    %eax,0x946314
  80326b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80326e:	a3 10 63 94 00       	mov    %eax,0x946310
  803273:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803276:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80327d:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803282:	40                   	inc    %eax
  803283:	a3 1c 63 94 00       	mov    %eax,0x94631c
		return p;
  803288:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80328b:	c9                   	leave  
  80328c:	c3                   	ret    

0080328d <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  80328d:	55                   	push   %ebp
  80328e:	89 e5                	mov    %esp,%ebp
  803290:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  803293:	8b 45 08             	mov    0x8(%ebp),%eax
  803296:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  803299:	a1 20 63 94 00       	mov    0x946320,%eax
  80329e:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8032a1:	72 16                	jb     8032b9 <delete_buddy_space+0x2c>
  8032a3:	a1 54 62 94 00       	mov    0x946254,%eax
  8032a8:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  8032ab:	73 0c                	jae    8032b9 <delete_buddy_space+0x2c>
  8032ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b0:	25 ff 0f 00 00       	and    $0xfff,%eax
  8032b5:	85 c0                	test   %eax,%eax
  8032b7:	74 14                	je     8032cd <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  8032b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8032bc:	68 f8 5d 80 00       	push   $0x805df8
  8032c1:	6a 3e                	push   $0x3e
  8032c3:	68 eb 5d 80 00       	push   $0x805deb
  8032c8:	e8 04 ed ff ff       	call   801fd1 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  8032cd:	a1 20 63 94 00       	mov    0x946320,%eax
  8032d2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8032d5:	29 c2                	sub    %eax,%edx
  8032d7:	89 d0                	mov    %edx,%eax
  8032d9:	c1 e8 0c             	shr    $0xc,%eax
  8032dc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  8032df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e2:	01 c0                	add    %eax,%eax
  8032e4:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032eb:	c1 e8 1c             	shr    $0x1c,%eax
  8032ee:	83 f8 02             	cmp    $0x2,%eax
  8032f1:	74 14                	je     803307 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  8032f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8032f6:	68 24 5e 80 00       	push   $0x805e24
  8032fb:	6a 41                	push   $0x41
  8032fd:	68 eb 5d 80 00       	push   $0x805deb
  803302:	e8 ca ec ff ff       	call   801fd1 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  803307:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80330a:	01 c0                	add    %eax,%eax
  80330c:	c7 04 85 40 63 94 00 	movl   $0x10000001,0x946340(,%eax,4)
  803313:	01 00 00 10 
		free(va);
  803317:	83 ec 0c             	sub    $0xc,%esp
  80331a:	ff 75 08             	pushl  0x8(%ebp)
  80331d:	e8 8e 02 00 00       	call   8035b0 <free>
  803322:	83 c4 10             	add    $0x10,%esp
}
  803325:	90                   	nop
  803326:	c9                   	leave  
  803327:	c3                   	ret    

00803328 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  803328:	55                   	push   %ebp
  803329:	89 e5                	mov    %esp,%ebp
  80332b:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80332e:	e8 51 fe ff ff       	call   803184 <uheap_init>
	if (size == 0) return NULL ;
  803333:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803337:	75 0a                	jne    803343 <malloc+0x1b>
  803339:	b8 00 00 00 00       	mov    $0x0,%eax
  80333e:	e9 6b 02 00 00       	jmp    8035ae <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  803343:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  80334a:	77 13                	ja     80335f <malloc+0x37>
			return alloc_block(size);
  80334c:	83 ec 0c             	sub    $0xc,%esp
  80334f:	ff 75 08             	pushl  0x8(%ebp)
  803352:	e8 e4 0b 00 00       	call   803f3b <alloc_block>
  803357:	83 c4 10             	add    $0x10,%esp
  80335a:	e9 4f 02 00 00       	jmp    8035ae <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  80335f:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  803366:	76 0a                	jbe    803372 <malloc+0x4a>
			return NULL;
  803368:	b8 00 00 00 00       	mov    $0x0,%eax
  80336d:	e9 3c 02 00 00       	jmp    8035ae <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  803372:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  803379:	8b 55 08             	mov    0x8(%ebp),%edx
  80337c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80337f:	01 d0                	add    %edx,%eax
  803381:	48                   	dec    %eax
  803382:	89 45 d0             	mov    %eax,-0x30(%ebp)
  803385:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803388:	ba 00 00 00 00       	mov    $0x0,%edx
  80338d:	f7 75 d4             	divl   -0x2c(%ebp)
  803390:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803393:	29 d0                	sub    %edx,%eax
  803395:	c1 e8 0c             	shr    $0xc,%eax
  803398:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80339b:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  8033a2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033a5:	01 c0                	add    %eax,%eax
  8033a7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  8033aa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ad:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8033b4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8033b7:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  8033be:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8033c5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8033cc:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8033d3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8033da:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  8033e1:	eb 64                	jmp    803447 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  8033e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033e6:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8033eb:	01 c0                	add    %eax,%eax
  8033ed:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8033f4:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8033f9:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  8033fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8033ff:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803402:	75 0e                	jne    803412 <malloc+0xea>
			{
				exLink = cur;
  803404:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803407:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  80340a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340d:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  803410:	eb 3b                	jmp    80344d <malloc+0x125>
			}
			if (len > wLen)
  803412:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803415:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803418:	76 12                	jbe    80342c <malloc+0x104>
			{
				wLen = len;
  80341a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80341d:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  803420:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803423:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  803426:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803429:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  80342c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80342f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  803432:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803435:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80343a:	01 c0                	add    %eax,%eax
  80343c:	40                   	inc    %eax
  80343d:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803444:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  803447:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80344b:	75 96                	jne    8033e3 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  80344d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803451:	74 4f                	je     8034a2 <malloc+0x17a>
		{
			idx = exLink - 1;
  803453:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803456:	48                   	dec    %eax
  803457:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  80345a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80345e:	75 1c                	jne    80347c <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  803460:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803463:	01 c0                	add    %eax,%eax
  803465:	40                   	inc    %eax
  803466:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  80346d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803470:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803477:	e9 e2 00 00 00       	jmp    80355e <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  80347c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80347f:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803484:	01 c0                	add    %eax,%eax
  803486:	8d 50 01             	lea    0x1(%eax),%edx
  803489:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80348c:	01 c0                	add    %eax,%eax
  80348e:	40                   	inc    %eax
  80348f:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803496:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
  80349d:	e9 bc 00 00 00       	jmp    80355e <malloc+0x236>
		}
		else if (wLen > need)
  8034a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034a5:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8034a8:	76 77                	jbe    803521 <malloc+0x1f9>
		{
			idx = wLink - 1;
  8034aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8034ad:	48                   	dec    %eax
  8034ae:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  8034b1:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8034b4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8034b7:	01 d0                	add    %edx,%eax
  8034b9:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  8034bc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034bf:	01 c0                	add    %eax,%eax
  8034c1:	89 c2                	mov    %eax,%edx
  8034c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8034c6:	2b 45 cc             	sub    -0x34(%ebp),%eax
  8034c9:	0d 00 00 00 30       	or     $0x30000000,%eax
  8034ce:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  8034d5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034d8:	01 c0                	add    %eax,%eax
  8034da:	8d 50 01             	lea    0x1(%eax),%edx
  8034dd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8034e0:	01 c0                	add    %eax,%eax
  8034e2:	40                   	inc    %eax
  8034e3:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8034ea:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			if (wPrv == 0)
  8034f1:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8034f5:	75 12                	jne    803509 <malloc+0x1e1>
				__uhm[head] = r + 1;
  8034f7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8034fa:	8d 50 01             	lea    0x1(%eax),%edx
  8034fd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803500:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803507:	eb 55                	jmp    80355e <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  803509:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80350c:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803511:	01 c0                	add    %eax,%eax
  803513:	40                   	inc    %eax
  803514:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803517:	42                   	inc    %edx
  803518:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  80351f:	eb 3d                	jmp    80355e <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  803521:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803527:	a1 20 63 94 00       	mov    0x946320,%eax
  80352c:	29 c2                	sub    %eax,%edx
  80352e:	89 d0                	mov    %edx,%eax
  803530:	c1 e8 0c             	shr    $0xc,%eax
  803533:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  803536:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803539:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80353c:	01 d0                	add    %edx,%eax
  80353e:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803541:	76 07                	jbe    80354a <malloc+0x222>
				return NULL;
  803543:	b8 00 00 00 00       	mov    $0x0,%eax
  803548:	eb 64                	jmp    8035ae <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  80354a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80354d:	c1 e0 0c             	shl    $0xc,%eax
  803550:	89 c2                	mov    %eax,%edx
  803552:	a1 54 62 94 00       	mov    0x946254,%eax
  803557:	01 d0                	add    %edx,%eax
  803559:	a3 54 62 94 00       	mov    %eax,0x946254
		}

		__uhm[2 * idx] = need | (1u << 28);
  80355e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803561:	01 c0                	add    %eax,%eax
  803563:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803566:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  80356c:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  803573:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803576:	01 c0                	add    %eax,%eax
  803578:	40                   	inc    %eax
  803579:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803580:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  803584:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803587:	c1 e0 0c             	shl    $0xc,%eax
  80358a:	89 c2                	mov    %eax,%edx
  80358c:	a1 20 63 94 00       	mov    0x946320,%eax
  803591:	01 d0                	add    %edx,%eax
  803593:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  803596:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803599:	c1 e0 0c             	shl    $0xc,%eax
  80359c:	83 ec 08             	sub    $0x8,%esp
  80359f:	50                   	push   %eax
  8035a0:	ff 75 b8             	pushl  -0x48(%ebp)
  8035a3:	e8 bc 08 00 00       	call   803e64 <sys_allocate_user_mem>
  8035a8:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8035ab:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8035ae:	c9                   	leave  
  8035af:	c3                   	ret    

008035b0 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8035b0:	55                   	push   %ebp
  8035b1:	89 e5                	mov    %esp,%ebp
  8035b3:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8035b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8035b9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8035bc:	a1 20 63 94 00       	mov    0x946320,%eax
  8035c1:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8035c4:	72 0a                	jb     8035d0 <free+0x20>
  8035c6:	a1 54 62 94 00       	mov    0x946254,%eax
  8035cb:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8035ce:	72 17                	jb     8035e7 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  8035d0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8035d3:	68 58 5e 80 00       	push   $0x805e58
  8035d8:	68 a8 00 00 00       	push   $0xa8
  8035dd:	68 eb 5d 80 00       	push   $0x805deb
  8035e2:	e8 ea e9 ff ff       	call   801fd1 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  8035e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8035ea:	89 45 d0             	mov    %eax,-0x30(%ebp)
  8035ed:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035f0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8035f5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  8035f8:	a1 20 63 94 00       	mov    0x946320,%eax
  8035fd:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803600:	29 c2                	sub    %eax,%edx
  803602:	89 d0                	mov    %edx,%eax
  803604:	c1 e8 0c             	shr    $0xc,%eax
  803607:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  80360a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80360d:	01 c0                	add    %eax,%eax
  80360f:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803616:	c1 e8 1c             	shr    $0x1c,%eax
  803619:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  80361c:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  803620:	75 1b                	jne    80363d <free+0x8d>
  803622:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803625:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803628:	74 13                	je     80363d <free+0x8d>
		{
			free_block(virtual_address);
  80362a:	83 ec 0c             	sub    $0xc,%esp
  80362d:	ff 75 08             	pushl  0x8(%ebp)
  803630:	e8 d5 0b 00 00       	call   80420a <free_block>
  803635:	83 c4 10             	add    $0x10,%esp
			return;
  803638:	e9 58 02 00 00       	jmp    803895 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80363d:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  803641:	75 08                	jne    80364b <free+0x9b>
  803643:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803646:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  803649:	74 17                	je     803662 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  80364b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80364e:	68 58 5e 80 00       	push   $0x805e58
  803653:	68 b4 00 00 00       	push   $0xb4
  803658:	68 eb 5d 80 00       	push   $0x805deb
  80365d:	e8 6f e9 ff ff       	call   801fd1 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  803662:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803665:	01 c0                	add    %eax,%eax
  803667:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80366e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803673:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  803676:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803679:	c1 e0 0c             	shl    $0xc,%eax
  80367c:	83 ec 08             	sub    $0x8,%esp
  80367f:	50                   	push   %eax
  803680:	ff 75 d4             	pushl  -0x2c(%ebp)
  803683:	e8 c0 07 00 00       	call   803e48 <sys_free_user_mem>
  803688:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  80368b:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  803692:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803695:	01 c0                	add    %eax,%eax
  803697:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  80369a:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8036a0:	a1 20 63 94 00       	mov    0x946320,%eax
  8036a5:	29 c2                	sub    %eax,%edx
  8036a7:	89 d0                	mov    %edx,%eax
  8036a9:	c1 e8 0c             	shr    $0xc,%eax
  8036ac:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8036af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8036b6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8036bd:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8036c0:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8036c7:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8036ca:	eb 21                	jmp    8036ed <free+0x13d>
		{
			pp = prv;
  8036cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  8036d2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  8036d8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036db:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8036e0:	01 c0                	add    %eax,%eax
  8036e2:	40                   	inc    %eax
  8036e3:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8036ea:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  8036ed:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8036f1:	74 09                	je     8036fc <free+0x14c>
  8036f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036f6:	48                   	dec    %eax
  8036f7:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8036fa:	72 d0                	jb     8036cc <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  8036fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8036ff:	01 c0                	add    %eax,%eax
  803701:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803708:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  80370c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80370f:	01 c0                	add    %eax,%eax
  803711:	40                   	inc    %eax
  803712:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803719:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  80371d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803720:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803723:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803726:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  803729:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80372c:	89 45 e0             	mov    %eax,-0x20(%ebp)
  80372f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803732:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  803735:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803739:	74 6b                	je     8037a6 <free+0x1f6>
  80373b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80373e:	8d 48 ff             	lea    -0x1(%eax),%ecx
  803741:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803744:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803747:	01 d0                	add    %edx,%eax
  803749:	39 c1                	cmp    %eax,%ecx
  80374b:	75 59                	jne    8037a6 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80374d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803750:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803755:	01 c0                	add    %eax,%eax
  803757:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80375e:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803763:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  803766:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803769:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  80376e:	01 c0                	add    %eax,%eax
  803770:	40                   	inc    %eax
  803771:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803778:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  80377b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80377e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803783:	01 c0                	add    %eax,%eax
  803785:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80378c:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  803790:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803793:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803798:	01 c0                	add    %eax,%eax
  80379a:	40                   	inc    %eax
  80379b:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8037a2:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8037a6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8037aa:	74 44                	je     8037f0 <free+0x240>
  8037ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037af:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8037b4:	01 c0                	add    %eax,%eax
  8037b6:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8037bd:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8037c2:	89 c2                	mov    %eax,%edx
  8037c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037c7:	01 d0                	add    %edx,%eax
  8037c9:	48                   	dec    %eax
  8037ca:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8037cd:	75 21                	jne    8037f0 <free+0x240>
		{
			start = prv - 1;
  8037cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8037d2:	48                   	dec    %eax
  8037d3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  8037d6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037d9:	01 c0                	add    %eax,%eax
  8037db:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8037e2:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8037e7:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  8037ea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037ed:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  8037f0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8037f3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8037f6:	01 d0                	add    %edx,%eax
  8037f8:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  8037fb:	75 3e                	jne    80383b <free+0x28b>
		{
			__uhm[2 * start] = 0;
  8037fd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803800:	01 c0                	add    %eax,%eax
  803802:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  803809:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  80380d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803810:	01 c0                	add    %eax,%eax
  803812:	40                   	inc    %eax
  803813:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80381a:	00 00 00 00 
			link = 0;
  80381e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  803825:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803828:	c1 e0 0c             	shl    $0xc,%eax
  80382b:	89 c2                	mov    %eax,%edx
  80382d:	a1 20 63 94 00       	mov    0x946320,%eax
  803832:	01 d0                	add    %edx,%eax
  803834:	a3 54 62 94 00       	mov    %eax,0x946254
  803839:	eb 2e                	jmp    803869 <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  80383b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80383e:	01 c0                	add    %eax,%eax
  803840:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803843:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  803849:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  803850:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803853:	01 c0                	add    %eax,%eax
  803855:	8d 50 01             	lea    0x1(%eax),%edx
  803858:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80385b:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			link = start + 1;
  803862:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803865:	40                   	inc    %eax
  803866:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  803869:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80386d:	75 0f                	jne    80387e <free+0x2ce>
			__uhm[head] = link;
  80386f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803872:	8b 55 d8             	mov    -0x28(%ebp),%edx
  803875:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  80387c:	eb 17                	jmp    803895 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  80387e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803881:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803886:	01 c0                	add    %eax,%eax
  803888:	8d 50 01             	lea    0x1(%eax),%edx
  80388b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80388e:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
}
  803895:	c9                   	leave  
  803896:	c3                   	ret    

00803897 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803897:	55                   	push   %ebp
  803898:	89 e5                	mov    %esp,%ebp
  80389a:	83 ec 18             	sub    $0x18,%esp
  80389d:	8b 45 10             	mov    0x10(%ebp),%eax
  8038a0:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8038a3:	e8 dc f8 ff ff       	call   803184 <uheap_init>
	if (size == 0) return NULL ;
  8038a8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8038ac:	75 07                	jne    8038b5 <smalloc+0x1e>
  8038ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8038b3:	eb 17                	jmp    8038cc <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8038b5:	83 ec 04             	sub    $0x4,%esp
  8038b8:	68 7c 5e 80 00       	push   $0x805e7c
  8038bd:	68 fa 00 00 00       	push   $0xfa
  8038c2:	68 eb 5d 80 00       	push   $0x805deb
  8038c7:	e8 05 e7 ff ff       	call   801fd1 <_panic>
}
  8038cc:	c9                   	leave  
  8038cd:	c3                   	ret    

008038ce <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8038ce:	55                   	push   %ebp
  8038cf:	89 e5                	mov    %esp,%ebp
  8038d1:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8038d4:	e8 ab f8 ff ff       	call   803184 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8038d9:	83 ec 04             	sub    $0x4,%esp
  8038dc:	68 a4 5e 80 00       	push   $0x805ea4
  8038e1:	68 0a 01 00 00       	push   $0x10a
  8038e6:	68 eb 5d 80 00       	push   $0x805deb
  8038eb:	e8 e1 e6 ff ff       	call   801fd1 <_panic>

008038f0 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8038f0:	55                   	push   %ebp
  8038f1:	89 e5                	mov    %esp,%ebp
  8038f3:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8038f6:	83 ec 04             	sub    $0x4,%esp
  8038f9:	68 c8 5e 80 00       	push   $0x805ec8
  8038fe:	68 19 01 00 00       	push   $0x119
  803903:	68 eb 5d 80 00       	push   $0x805deb
  803908:	e8 c4 e6 ff ff       	call   801fd1 <_panic>

0080390d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80390d:	55                   	push   %ebp
  80390e:	89 e5                	mov    %esp,%ebp
  803910:	57                   	push   %edi
  803911:	56                   	push   %esi
  803912:	53                   	push   %ebx
  803913:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803916:	8b 45 08             	mov    0x8(%ebp),%eax
  803919:	8b 55 0c             	mov    0xc(%ebp),%edx
  80391c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80391f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803922:	8b 7d 18             	mov    0x18(%ebp),%edi
  803925:	8b 75 1c             	mov    0x1c(%ebp),%esi
  803928:	cd 30                	int    $0x30
  80392a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80392d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803930:	83 c4 10             	add    $0x10,%esp
  803933:	5b                   	pop    %ebx
  803934:	5e                   	pop    %esi
  803935:	5f                   	pop    %edi
  803936:	5d                   	pop    %ebp
  803937:	c3                   	ret    

00803938 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  803938:	55                   	push   %ebp
  803939:	89 e5                	mov    %esp,%ebp
  80393b:	83 ec 04             	sub    $0x4,%esp
  80393e:	8b 45 10             	mov    0x10(%ebp),%eax
  803941:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803944:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803947:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80394b:	8b 45 08             	mov    0x8(%ebp),%eax
  80394e:	6a 00                	push   $0x0
  803950:	51                   	push   %ecx
  803951:	52                   	push   %edx
  803952:	ff 75 0c             	pushl  0xc(%ebp)
  803955:	50                   	push   %eax
  803956:	6a 00                	push   $0x0
  803958:	e8 b0 ff ff ff       	call   80390d <syscall>
  80395d:	83 c4 18             	add    $0x18,%esp
}
  803960:	90                   	nop
  803961:	c9                   	leave  
  803962:	c3                   	ret    

00803963 <sys_cgetc>:

int
sys_cgetc(void)
{
  803963:	55                   	push   %ebp
  803964:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803966:	6a 00                	push   $0x0
  803968:	6a 00                	push   $0x0
  80396a:	6a 00                	push   $0x0
  80396c:	6a 00                	push   $0x0
  80396e:	6a 00                	push   $0x0
  803970:	6a 02                	push   $0x2
  803972:	e8 96 ff ff ff       	call   80390d <syscall>
  803977:	83 c4 18             	add    $0x18,%esp
}
  80397a:	c9                   	leave  
  80397b:	c3                   	ret    

0080397c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80397c:	55                   	push   %ebp
  80397d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80397f:	6a 00                	push   $0x0
  803981:	6a 00                	push   $0x0
  803983:	6a 00                	push   $0x0
  803985:	6a 00                	push   $0x0
  803987:	6a 00                	push   $0x0
  803989:	6a 03                	push   $0x3
  80398b:	e8 7d ff ff ff       	call   80390d <syscall>
  803990:	83 c4 18             	add    $0x18,%esp
}
  803993:	90                   	nop
  803994:	c9                   	leave  
  803995:	c3                   	ret    

00803996 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803996:	55                   	push   %ebp
  803997:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803999:	6a 00                	push   $0x0
  80399b:	6a 00                	push   $0x0
  80399d:	6a 00                	push   $0x0
  80399f:	6a 00                	push   $0x0
  8039a1:	6a 00                	push   $0x0
  8039a3:	6a 04                	push   $0x4
  8039a5:	e8 63 ff ff ff       	call   80390d <syscall>
  8039aa:	83 c4 18             	add    $0x18,%esp
}
  8039ad:	90                   	nop
  8039ae:	c9                   	leave  
  8039af:	c3                   	ret    

008039b0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8039b0:	55                   	push   %ebp
  8039b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8039b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8039b9:	6a 00                	push   $0x0
  8039bb:	6a 00                	push   $0x0
  8039bd:	6a 00                	push   $0x0
  8039bf:	52                   	push   %edx
  8039c0:	50                   	push   %eax
  8039c1:	6a 08                	push   $0x8
  8039c3:	e8 45 ff ff ff       	call   80390d <syscall>
  8039c8:	83 c4 18             	add    $0x18,%esp
}
  8039cb:	c9                   	leave  
  8039cc:	c3                   	ret    

008039cd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8039cd:	55                   	push   %ebp
  8039ce:	89 e5                	mov    %esp,%ebp
  8039d0:	56                   	push   %esi
  8039d1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8039d2:	8b 75 18             	mov    0x18(%ebp),%esi
  8039d5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8039d8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8039db:	8b 55 0c             	mov    0xc(%ebp),%edx
  8039de:	8b 45 08             	mov    0x8(%ebp),%eax
  8039e1:	56                   	push   %esi
  8039e2:	53                   	push   %ebx
  8039e3:	51                   	push   %ecx
  8039e4:	52                   	push   %edx
  8039e5:	50                   	push   %eax
  8039e6:	6a 09                	push   $0x9
  8039e8:	e8 20 ff ff ff       	call   80390d <syscall>
  8039ed:	83 c4 18             	add    $0x18,%esp
}
  8039f0:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8039f3:	5b                   	pop    %ebx
  8039f4:	5e                   	pop    %esi
  8039f5:	5d                   	pop    %ebp
  8039f6:	c3                   	ret    

008039f7 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8039f7:	55                   	push   %ebp
  8039f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8039fa:	6a 00                	push   $0x0
  8039fc:	6a 00                	push   $0x0
  8039fe:	6a 00                	push   $0x0
  803a00:	6a 00                	push   $0x0
  803a02:	ff 75 08             	pushl  0x8(%ebp)
  803a05:	6a 0a                	push   $0xa
  803a07:	e8 01 ff ff ff       	call   80390d <syscall>
  803a0c:	83 c4 18             	add    $0x18,%esp
}
  803a0f:	c9                   	leave  
  803a10:	c3                   	ret    

00803a11 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803a11:	55                   	push   %ebp
  803a12:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803a14:	6a 00                	push   $0x0
  803a16:	6a 00                	push   $0x0
  803a18:	6a 00                	push   $0x0
  803a1a:	ff 75 0c             	pushl  0xc(%ebp)
  803a1d:	ff 75 08             	pushl  0x8(%ebp)
  803a20:	6a 0b                	push   $0xb
  803a22:	e8 e6 fe ff ff       	call   80390d <syscall>
  803a27:	83 c4 18             	add    $0x18,%esp
}
  803a2a:	c9                   	leave  
  803a2b:	c3                   	ret    

00803a2c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803a2c:	55                   	push   %ebp
  803a2d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803a2f:	6a 00                	push   $0x0
  803a31:	6a 00                	push   $0x0
  803a33:	6a 00                	push   $0x0
  803a35:	6a 00                	push   $0x0
  803a37:	6a 00                	push   $0x0
  803a39:	6a 0c                	push   $0xc
  803a3b:	e8 cd fe ff ff       	call   80390d <syscall>
  803a40:	83 c4 18             	add    $0x18,%esp
}
  803a43:	c9                   	leave  
  803a44:	c3                   	ret    

00803a45 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803a45:	55                   	push   %ebp
  803a46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  803a48:	6a 00                	push   $0x0
  803a4a:	6a 00                	push   $0x0
  803a4c:	6a 00                	push   $0x0
  803a4e:	6a 00                	push   $0x0
  803a50:	6a 00                	push   $0x0
  803a52:	6a 0d                	push   $0xd
  803a54:	e8 b4 fe ff ff       	call   80390d <syscall>
  803a59:	83 c4 18             	add    $0x18,%esp
}
  803a5c:	c9                   	leave  
  803a5d:	c3                   	ret    

00803a5e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803a5e:	55                   	push   %ebp
  803a5f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803a61:	6a 00                	push   $0x0
  803a63:	6a 00                	push   $0x0
  803a65:	6a 00                	push   $0x0
  803a67:	6a 00                	push   $0x0
  803a69:	6a 00                	push   $0x0
  803a6b:	6a 0e                	push   $0xe
  803a6d:	e8 9b fe ff ff       	call   80390d <syscall>
  803a72:	83 c4 18             	add    $0x18,%esp
}
  803a75:	c9                   	leave  
  803a76:	c3                   	ret    

00803a77 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803a77:	55                   	push   %ebp
  803a78:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803a7a:	6a 00                	push   $0x0
  803a7c:	6a 00                	push   $0x0
  803a7e:	6a 00                	push   $0x0
  803a80:	6a 00                	push   $0x0
  803a82:	6a 00                	push   $0x0
  803a84:	6a 0f                	push   $0xf
  803a86:	e8 82 fe ff ff       	call   80390d <syscall>
  803a8b:	83 c4 18             	add    $0x18,%esp
}
  803a8e:	c9                   	leave  
  803a8f:	c3                   	ret    

00803a90 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803a90:	55                   	push   %ebp
  803a91:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803a93:	6a 00                	push   $0x0
  803a95:	6a 00                	push   $0x0
  803a97:	6a 00                	push   $0x0
  803a99:	6a 00                	push   $0x0
  803a9b:	ff 75 08             	pushl  0x8(%ebp)
  803a9e:	6a 10                	push   $0x10
  803aa0:	e8 68 fe ff ff       	call   80390d <syscall>
  803aa5:	83 c4 18             	add    $0x18,%esp
}
  803aa8:	c9                   	leave  
  803aa9:	c3                   	ret    

00803aaa <sys_scarce_memory>:

void sys_scarce_memory()
{
  803aaa:	55                   	push   %ebp
  803aab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803aad:	6a 00                	push   $0x0
  803aaf:	6a 00                	push   $0x0
  803ab1:	6a 00                	push   $0x0
  803ab3:	6a 00                	push   $0x0
  803ab5:	6a 00                	push   $0x0
  803ab7:	6a 11                	push   $0x11
  803ab9:	e8 4f fe ff ff       	call   80390d <syscall>
  803abe:	83 c4 18             	add    $0x18,%esp
}
  803ac1:	90                   	nop
  803ac2:	c9                   	leave  
  803ac3:	c3                   	ret    

00803ac4 <sys_cputc>:

void
sys_cputc(const char c)
{
  803ac4:	55                   	push   %ebp
  803ac5:	89 e5                	mov    %esp,%ebp
  803ac7:	83 ec 04             	sub    $0x4,%esp
  803aca:	8b 45 08             	mov    0x8(%ebp),%eax
  803acd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803ad0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803ad4:	6a 00                	push   $0x0
  803ad6:	6a 00                	push   $0x0
  803ad8:	6a 00                	push   $0x0
  803ada:	6a 00                	push   $0x0
  803adc:	50                   	push   %eax
  803add:	6a 01                	push   $0x1
  803adf:	e8 29 fe ff ff       	call   80390d <syscall>
  803ae4:	83 c4 18             	add    $0x18,%esp
}
  803ae7:	90                   	nop
  803ae8:	c9                   	leave  
  803ae9:	c3                   	ret    

00803aea <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803aea:	55                   	push   %ebp
  803aeb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803aed:	6a 00                	push   $0x0
  803aef:	6a 00                	push   $0x0
  803af1:	6a 00                	push   $0x0
  803af3:	6a 00                	push   $0x0
  803af5:	6a 00                	push   $0x0
  803af7:	6a 14                	push   $0x14
  803af9:	e8 0f fe ff ff       	call   80390d <syscall>
  803afe:	83 c4 18             	add    $0x18,%esp
}
  803b01:	90                   	nop
  803b02:	c9                   	leave  
  803b03:	c3                   	ret    

00803b04 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803b04:	55                   	push   %ebp
  803b05:	89 e5                	mov    %esp,%ebp
  803b07:	83 ec 04             	sub    $0x4,%esp
  803b0a:	8b 45 10             	mov    0x10(%ebp),%eax
  803b0d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803b10:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803b13:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803b17:	8b 45 08             	mov    0x8(%ebp),%eax
  803b1a:	6a 00                	push   $0x0
  803b1c:	51                   	push   %ecx
  803b1d:	52                   	push   %edx
  803b1e:	ff 75 0c             	pushl  0xc(%ebp)
  803b21:	50                   	push   %eax
  803b22:	6a 15                	push   $0x15
  803b24:	e8 e4 fd ff ff       	call   80390d <syscall>
  803b29:	83 c4 18             	add    $0x18,%esp
}
  803b2c:	c9                   	leave  
  803b2d:	c3                   	ret    

00803b2e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803b2e:	55                   	push   %ebp
  803b2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803b31:	8b 55 10             	mov    0x10(%ebp),%edx
  803b34:	8b 45 0c             	mov    0xc(%ebp),%eax
  803b37:	6a 00                	push   $0x0
  803b39:	6a 00                	push   $0x0
  803b3b:	52                   	push   %edx
  803b3c:	50                   	push   %eax
  803b3d:	ff 75 08             	pushl  0x8(%ebp)
  803b40:	6a 16                	push   $0x16
  803b42:	e8 c6 fd ff ff       	call   80390d <syscall>
  803b47:	83 c4 18             	add    $0x18,%esp
}
  803b4a:	c9                   	leave  
  803b4b:	c3                   	ret    

00803b4c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803b4c:	55                   	push   %ebp
  803b4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803b4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b52:	8b 45 08             	mov    0x8(%ebp),%eax
  803b55:	6a 00                	push   $0x0
  803b57:	6a 00                	push   $0x0
  803b59:	6a 00                	push   $0x0
  803b5b:	52                   	push   %edx
  803b5c:	50                   	push   %eax
  803b5d:	6a 17                	push   $0x17
  803b5f:	e8 a9 fd ff ff       	call   80390d <syscall>
  803b64:	83 c4 18             	add    $0x18,%esp
}
  803b67:	c9                   	leave  
  803b68:	c3                   	ret    

00803b69 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803b69:	55                   	push   %ebp
  803b6a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803b6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  803b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  803b72:	6a 00                	push   $0x0
  803b74:	6a 00                	push   $0x0
  803b76:	6a 00                	push   $0x0
  803b78:	52                   	push   %edx
  803b79:	50                   	push   %eax
  803b7a:	6a 18                	push   $0x18
  803b7c:	e8 8c fd ff ff       	call   80390d <syscall>
  803b81:	83 c4 18             	add    $0x18,%esp
}
  803b84:	c9                   	leave  
  803b85:	c3                   	ret    

00803b86 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803b86:	55                   	push   %ebp
  803b87:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803b89:	8b 45 08             	mov    0x8(%ebp),%eax
  803b8c:	6a 00                	push   $0x0
  803b8e:	ff 75 14             	pushl  0x14(%ebp)
  803b91:	ff 75 10             	pushl  0x10(%ebp)
  803b94:	ff 75 0c             	pushl  0xc(%ebp)
  803b97:	50                   	push   %eax
  803b98:	6a 19                	push   $0x19
  803b9a:	e8 6e fd ff ff       	call   80390d <syscall>
  803b9f:	83 c4 18             	add    $0x18,%esp
}
  803ba2:	c9                   	leave  
  803ba3:	c3                   	ret    

00803ba4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803ba4:	55                   	push   %ebp
  803ba5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803ba7:	8b 45 08             	mov    0x8(%ebp),%eax
  803baa:	6a 00                	push   $0x0
  803bac:	6a 00                	push   $0x0
  803bae:	6a 00                	push   $0x0
  803bb0:	6a 00                	push   $0x0
  803bb2:	50                   	push   %eax
  803bb3:	6a 1a                	push   $0x1a
  803bb5:	e8 53 fd ff ff       	call   80390d <syscall>
  803bba:	83 c4 18             	add    $0x18,%esp
}
  803bbd:	90                   	nop
  803bbe:	c9                   	leave  
  803bbf:	c3                   	ret    

00803bc0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  803bc0:	55                   	push   %ebp
  803bc1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  803bc6:	6a 00                	push   $0x0
  803bc8:	6a 00                	push   $0x0
  803bca:	6a 00                	push   $0x0
  803bcc:	6a 00                	push   $0x0
  803bce:	50                   	push   %eax
  803bcf:	6a 1b                	push   $0x1b
  803bd1:	e8 37 fd ff ff       	call   80390d <syscall>
  803bd6:	83 c4 18             	add    $0x18,%esp
}
  803bd9:	c9                   	leave  
  803bda:	c3                   	ret    

00803bdb <sys_getenvid>:

int32 sys_getenvid(void)
{
  803bdb:	55                   	push   %ebp
  803bdc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803bde:	6a 00                	push   $0x0
  803be0:	6a 00                	push   $0x0
  803be2:	6a 00                	push   $0x0
  803be4:	6a 00                	push   $0x0
  803be6:	6a 00                	push   $0x0
  803be8:	6a 05                	push   $0x5
  803bea:	e8 1e fd ff ff       	call   80390d <syscall>
  803bef:	83 c4 18             	add    $0x18,%esp
}
  803bf2:	c9                   	leave  
  803bf3:	c3                   	ret    

00803bf4 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803bf4:	55                   	push   %ebp
  803bf5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803bf7:	6a 00                	push   $0x0
  803bf9:	6a 00                	push   $0x0
  803bfb:	6a 00                	push   $0x0
  803bfd:	6a 00                	push   $0x0
  803bff:	6a 00                	push   $0x0
  803c01:	6a 06                	push   $0x6
  803c03:	e8 05 fd ff ff       	call   80390d <syscall>
  803c08:	83 c4 18             	add    $0x18,%esp
}
  803c0b:	c9                   	leave  
  803c0c:	c3                   	ret    

00803c0d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803c0d:	55                   	push   %ebp
  803c0e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803c10:	6a 00                	push   $0x0
  803c12:	6a 00                	push   $0x0
  803c14:	6a 00                	push   $0x0
  803c16:	6a 00                	push   $0x0
  803c18:	6a 00                	push   $0x0
  803c1a:	6a 07                	push   $0x7
  803c1c:	e8 ec fc ff ff       	call   80390d <syscall>
  803c21:	83 c4 18             	add    $0x18,%esp
}
  803c24:	c9                   	leave  
  803c25:	c3                   	ret    

00803c26 <sys_exit_env>:


void sys_exit_env(void)
{
  803c26:	55                   	push   %ebp
  803c27:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  803c29:	6a 00                	push   $0x0
  803c2b:	6a 00                	push   $0x0
  803c2d:	6a 00                	push   $0x0
  803c2f:	6a 00                	push   $0x0
  803c31:	6a 00                	push   $0x0
  803c33:	6a 1c                	push   $0x1c
  803c35:	e8 d3 fc ff ff       	call   80390d <syscall>
  803c3a:	83 c4 18             	add    $0x18,%esp
}
  803c3d:	90                   	nop
  803c3e:	c9                   	leave  
  803c3f:	c3                   	ret    

00803c40 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803c40:	55                   	push   %ebp
  803c41:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803c43:	6a 00                	push   $0x0
  803c45:	6a 00                	push   $0x0
  803c47:	ff 75 10             	pushl  0x10(%ebp)
  803c4a:	ff 75 0c             	pushl  0xc(%ebp)
  803c4d:	ff 75 08             	pushl  0x8(%ebp)
  803c50:	6a 13                	push   $0x13
  803c52:	e8 b6 fc ff ff       	call   80390d <syscall>
  803c57:	83 c4 18             	add    $0x18,%esp
	return ;
  803c5a:	90                   	nop
}
  803c5b:	c9                   	leave  
  803c5c:	c3                   	ret    

00803c5d <sys_rcr2>:
uint32 sys_rcr2()
{
  803c5d:	55                   	push   %ebp
  803c5e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803c60:	6a 00                	push   $0x0
  803c62:	6a 00                	push   $0x0
  803c64:	6a 00                	push   $0x0
  803c66:	6a 00                	push   $0x0
  803c68:	6a 00                	push   $0x0
  803c6a:	6a 1e                	push   $0x1e
  803c6c:	e8 9c fc ff ff       	call   80390d <syscall>
  803c71:	83 c4 18             	add    $0x18,%esp
}
  803c74:	c9                   	leave  
  803c75:	c3                   	ret    

00803c76 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803c76:	55                   	push   %ebp
  803c77:	89 e5                	mov    %esp,%ebp
  803c79:	83 ec 04             	sub    $0x4,%esp
  803c7c:	8b 45 08             	mov    0x8(%ebp),%eax
  803c7f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803c82:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803c86:	6a 00                	push   $0x0
  803c88:	6a 00                	push   $0x0
  803c8a:	6a 00                	push   $0x0
  803c8c:	6a 00                	push   $0x0
  803c8e:	50                   	push   %eax
  803c8f:	6a 1f                	push   $0x1f
  803c91:	e8 77 fc ff ff       	call   80390d <syscall>
  803c96:	83 c4 18             	add    $0x18,%esp
	return ;
  803c99:	90                   	nop
}
  803c9a:	c9                   	leave  
  803c9b:	c3                   	ret    

00803c9c <rsttst>:
void rsttst()
{
  803c9c:	55                   	push   %ebp
  803c9d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803c9f:	6a 00                	push   $0x0
  803ca1:	6a 00                	push   $0x0
  803ca3:	6a 00                	push   $0x0
  803ca5:	6a 00                	push   $0x0
  803ca7:	6a 00                	push   $0x0
  803ca9:	6a 21                	push   $0x21
  803cab:	e8 5d fc ff ff       	call   80390d <syscall>
  803cb0:	83 c4 18             	add    $0x18,%esp
	return ;
  803cb3:	90                   	nop
}
  803cb4:	c9                   	leave  
  803cb5:	c3                   	ret    

00803cb6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803cb6:	55                   	push   %ebp
  803cb7:	89 e5                	mov    %esp,%ebp
  803cb9:	83 ec 04             	sub    $0x4,%esp
  803cbc:	8b 45 14             	mov    0x14(%ebp),%eax
  803cbf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803cc2:	8b 55 18             	mov    0x18(%ebp),%edx
  803cc5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803cc9:	52                   	push   %edx
  803cca:	50                   	push   %eax
  803ccb:	ff 75 10             	pushl  0x10(%ebp)
  803cce:	ff 75 0c             	pushl  0xc(%ebp)
  803cd1:	ff 75 08             	pushl  0x8(%ebp)
  803cd4:	6a 20                	push   $0x20
  803cd6:	e8 32 fc ff ff       	call   80390d <syscall>
  803cdb:	83 c4 18             	add    $0x18,%esp
	return ;
  803cde:	90                   	nop
}
  803cdf:	c9                   	leave  
  803ce0:	c3                   	ret    

00803ce1 <chktst>:
void chktst(uint32 n)
{
  803ce1:	55                   	push   %ebp
  803ce2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803ce4:	6a 00                	push   $0x0
  803ce6:	6a 00                	push   $0x0
  803ce8:	6a 00                	push   $0x0
  803cea:	6a 00                	push   $0x0
  803cec:	ff 75 08             	pushl  0x8(%ebp)
  803cef:	6a 22                	push   $0x22
  803cf1:	e8 17 fc ff ff       	call   80390d <syscall>
  803cf6:	83 c4 18             	add    $0x18,%esp
	return ;
  803cf9:	90                   	nop
}
  803cfa:	c9                   	leave  
  803cfb:	c3                   	ret    

00803cfc <inctst>:

void inctst()
{
  803cfc:	55                   	push   %ebp
  803cfd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803cff:	6a 00                	push   $0x0
  803d01:	6a 00                	push   $0x0
  803d03:	6a 00                	push   $0x0
  803d05:	6a 00                	push   $0x0
  803d07:	6a 00                	push   $0x0
  803d09:	6a 23                	push   $0x23
  803d0b:	e8 fd fb ff ff       	call   80390d <syscall>
  803d10:	83 c4 18             	add    $0x18,%esp
	return ;
  803d13:	90                   	nop
}
  803d14:	c9                   	leave  
  803d15:	c3                   	ret    

00803d16 <gettst>:
uint32 gettst()
{
  803d16:	55                   	push   %ebp
  803d17:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  803d19:	6a 00                	push   $0x0
  803d1b:	6a 00                	push   $0x0
  803d1d:	6a 00                	push   $0x0
  803d1f:	6a 00                	push   $0x0
  803d21:	6a 00                	push   $0x0
  803d23:	6a 24                	push   $0x24
  803d25:	e8 e3 fb ff ff       	call   80390d <syscall>
  803d2a:	83 c4 18             	add    $0x18,%esp
}
  803d2d:	c9                   	leave  
  803d2e:	c3                   	ret    

00803d2f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803d2f:	55                   	push   %ebp
  803d30:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803d32:	6a 00                	push   $0x0
  803d34:	6a 00                	push   $0x0
  803d36:	6a 00                	push   $0x0
  803d38:	6a 00                	push   $0x0
  803d3a:	6a 00                	push   $0x0
  803d3c:	6a 25                	push   $0x25
  803d3e:	e8 ca fb ff ff       	call   80390d <syscall>
  803d43:	83 c4 18             	add    $0x18,%esp
  803d46:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803d4b:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803d50:	c9                   	leave  
  803d51:	c3                   	ret    

00803d52 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803d52:	55                   	push   %ebp
  803d53:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803d55:	8b 45 08             	mov    0x8(%ebp),%eax
  803d58:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803d5d:	6a 00                	push   $0x0
  803d5f:	6a 00                	push   $0x0
  803d61:	6a 00                	push   $0x0
  803d63:	6a 00                	push   $0x0
  803d65:	ff 75 08             	pushl  0x8(%ebp)
  803d68:	6a 26                	push   $0x26
  803d6a:	e8 9e fb ff ff       	call   80390d <syscall>
  803d6f:	83 c4 18             	add    $0x18,%esp
	return ;
  803d72:	90                   	nop
}
  803d73:	c9                   	leave  
  803d74:	c3                   	ret    

00803d75 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803d75:	55                   	push   %ebp
  803d76:	89 e5                	mov    %esp,%ebp
  803d78:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803d79:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803d7c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803d7f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803d82:	8b 45 08             	mov    0x8(%ebp),%eax
  803d85:	6a 00                	push   $0x0
  803d87:	53                   	push   %ebx
  803d88:	51                   	push   %ecx
  803d89:	52                   	push   %edx
  803d8a:	50                   	push   %eax
  803d8b:	6a 27                	push   $0x27
  803d8d:	e8 7b fb ff ff       	call   80390d <syscall>
  803d92:	83 c4 18             	add    $0x18,%esp
}
  803d95:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803d98:	c9                   	leave  
  803d99:	c3                   	ret    

00803d9a <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803d9a:	55                   	push   %ebp
  803d9b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803d9d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803da0:	8b 45 08             	mov    0x8(%ebp),%eax
  803da3:	6a 00                	push   $0x0
  803da5:	6a 00                	push   $0x0
  803da7:	6a 00                	push   $0x0
  803da9:	52                   	push   %edx
  803daa:	50                   	push   %eax
  803dab:	6a 28                	push   $0x28
  803dad:	e8 5b fb ff ff       	call   80390d <syscall>
  803db2:	83 c4 18             	add    $0x18,%esp
}
  803db5:	c9                   	leave  
  803db6:	c3                   	ret    

00803db7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803db7:	55                   	push   %ebp
  803db8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803dba:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803dbd:	8b 55 0c             	mov    0xc(%ebp),%edx
  803dc0:	8b 45 08             	mov    0x8(%ebp),%eax
  803dc3:	6a 00                	push   $0x0
  803dc5:	51                   	push   %ecx
  803dc6:	ff 75 10             	pushl  0x10(%ebp)
  803dc9:	52                   	push   %edx
  803dca:	50                   	push   %eax
  803dcb:	6a 29                	push   $0x29
  803dcd:	e8 3b fb ff ff       	call   80390d <syscall>
  803dd2:	83 c4 18             	add    $0x18,%esp
}
  803dd5:	c9                   	leave  
  803dd6:	c3                   	ret    

00803dd7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803dd7:	55                   	push   %ebp
  803dd8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803dda:	6a 00                	push   $0x0
  803ddc:	6a 00                	push   $0x0
  803dde:	ff 75 10             	pushl  0x10(%ebp)
  803de1:	ff 75 0c             	pushl  0xc(%ebp)
  803de4:	ff 75 08             	pushl  0x8(%ebp)
  803de7:	6a 12                	push   $0x12
  803de9:	e8 1f fb ff ff       	call   80390d <syscall>
  803dee:	83 c4 18             	add    $0x18,%esp
	return ;
  803df1:	90                   	nop
}
  803df2:	c9                   	leave  
  803df3:	c3                   	ret    

00803df4 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803df4:	55                   	push   %ebp
  803df5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803df7:	8b 55 0c             	mov    0xc(%ebp),%edx
  803dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  803dfd:	6a 00                	push   $0x0
  803dff:	6a 00                	push   $0x0
  803e01:	6a 00                	push   $0x0
  803e03:	52                   	push   %edx
  803e04:	50                   	push   %eax
  803e05:	6a 2a                	push   $0x2a
  803e07:	e8 01 fb ff ff       	call   80390d <syscall>
  803e0c:	83 c4 18             	add    $0x18,%esp
	return;
  803e0f:	90                   	nop
}
  803e10:	c9                   	leave  
  803e11:	c3                   	ret    

00803e12 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803e12:	55                   	push   %ebp
  803e13:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803e15:	6a 00                	push   $0x0
  803e17:	6a 00                	push   $0x0
  803e19:	6a 00                	push   $0x0
  803e1b:	6a 00                	push   $0x0
  803e1d:	6a 00                	push   $0x0
  803e1f:	6a 2b                	push   $0x2b
  803e21:	e8 e7 fa ff ff       	call   80390d <syscall>
  803e26:	83 c4 18             	add    $0x18,%esp
}
  803e29:	c9                   	leave  
  803e2a:	c3                   	ret    

00803e2b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803e2b:	55                   	push   %ebp
  803e2c:	89 e5                	mov    %esp,%ebp
  803e2e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803e31:	83 ec 04             	sub    $0x4,%esp
  803e34:	68 ec 5e 80 00       	push   $0x805eec
  803e39:	68 0a 01 00 00       	push   $0x10a
  803e3e:	68 fc 5e 80 00       	push   $0x805efc
  803e43:	e8 89 e1 ff ff       	call   801fd1 <_panic>

00803e48 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  803e48:	55                   	push   %ebp
  803e49:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803e4b:	6a 00                	push   $0x0
  803e4d:	6a 00                	push   $0x0
  803e4f:	6a 00                	push   $0x0
  803e51:	ff 75 0c             	pushl  0xc(%ebp)
  803e54:	ff 75 08             	pushl  0x8(%ebp)
  803e57:	6a 33                	push   $0x33
  803e59:	e8 af fa ff ff       	call   80390d <syscall>
  803e5e:	83 c4 18             	add    $0x18,%esp
	return;
  803e61:	90                   	nop
}
  803e62:	c9                   	leave  
  803e63:	c3                   	ret    

00803e64 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803e64:	55                   	push   %ebp
  803e65:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803e67:	6a 00                	push   $0x0
  803e69:	6a 00                	push   $0x0
  803e6b:	6a 00                	push   $0x0
  803e6d:	ff 75 0c             	pushl  0xc(%ebp)
  803e70:	ff 75 08             	pushl  0x8(%ebp)
  803e73:	6a 34                	push   $0x34
  803e75:	e8 93 fa ff ff       	call   80390d <syscall>
  803e7a:	83 c4 18             	add    $0x18,%esp
	return ;
  803e7d:	90                   	nop
}
  803e7e:	c9                   	leave  
  803e7f:	c3                   	ret    

00803e80 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803e80:	55                   	push   %ebp
  803e81:	89 e5                	mov    %esp,%ebp
  803e83:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803e86:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803e8d:	eb 36                	jmp    803ec5 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803e8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803e92:	c1 e0 04             	shl    $0x4,%eax
  803e95:	05 60 62 94 00       	add    $0x946260,%eax
  803e9a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803ea0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803ea3:	c1 e0 04             	shl    $0x4,%eax
  803ea6:	05 64 62 94 00       	add    $0x946264,%eax
  803eab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803eb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803eb4:	c1 e0 04             	shl    $0x4,%eax
  803eb7:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ebc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803ec2:	ff 45 fc             	incl   -0x4(%ebp)
  803ec5:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803ec9:	7e c4                	jle    803e8f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803ecb:	90                   	nop
  803ecc:	c9                   	leave  
  803ecd:	c3                   	ret    

00803ece <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803ece:	55                   	push   %ebp
  803ecf:	89 e5                	mov    %esp,%ebp
  803ed1:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803ed4:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803edb:	eb 24                	jmp    803f01 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803edd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ee0:	c1 e0 04             	shl    $0x4,%eax
  803ee3:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ee8:	8b 00                	mov    (%eax),%eax
  803eea:	83 ec 04             	sub    $0x4,%esp
  803eed:	50                   	push   %eax
  803eee:	ff 75 f4             	pushl  -0xc(%ebp)
  803ef1:	68 0c 5f 80 00       	push   $0x805f0c
  803ef6:	e8 a4 e3 ff ff       	call   80229f <cprintf>
  803efb:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803efe:	ff 45 f4             	incl   -0xc(%ebp)
  803f01:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803f05:	7e d6                	jle    803edd <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803f07:	90                   	nop
  803f08:	c9                   	leave  
  803f09:	c3                   	ret    

00803f0a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803f0a:	55                   	push   %ebp
  803f0b:	89 e5                	mov    %esp,%ebp
  803f0d:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803f10:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803f14:	75 07                	jne    803f1d <get_block_size+0x13>
			return 0;
  803f16:	b8 00 00 00 00       	mov    $0x0,%eax
  803f1b:	eb 1c                	jmp    803f39 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803f1d:	8b 45 08             	mov    0x8(%ebp),%eax
  803f20:	83 e8 0a             	sub    $0xa,%eax
  803f23:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  803f26:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803f29:	8a 00                	mov    (%eax),%al
  803f2b:	0f b6 c0             	movzbl %al,%eax
  803f2e:	ba 01 00 00 00       	mov    $0x1,%edx
  803f33:	88 c1                	mov    %al,%cl
  803f35:	d3 e2                	shl    %cl,%edx
  803f37:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  803f39:	c9                   	leave  
  803f3a:	c3                   	ret    

00803f3b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803f3b:	55                   	push   %ebp
  803f3c:	89 e5                	mov    %esp,%ebp
  803f3e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  803f41:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803f45:	75 0a                	jne    803f51 <alloc_block+0x16>
			return NULL;
  803f47:	b8 00 00 00 00       	mov    $0x0,%eax
  803f4c:	e9 b7 02 00 00       	jmp    804208 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  803f51:	8b 45 08             	mov    0x8(%ebp),%eax
  803f54:	83 c0 0a             	add    $0xa,%eax
  803f57:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803f5a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803f61:	eb 03                	jmp    803f66 <alloc_block+0x2b>
		{
			target_level++;
  803f63:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803f66:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f69:	ba 01 00 00 00       	mov    $0x1,%edx
  803f6e:	88 c1                	mov    %al,%cl
  803f70:	d3 e2                	shl    %cl,%edx
  803f72:	89 d0                	mov    %edx,%eax
  803f74:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803f77:	72 ea                	jb     803f63 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803f79:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803f7d:	7e 0a                	jle    803f89 <alloc_block+0x4e>
			return NULL;
  803f7f:	b8 00 00 00 00       	mov    $0x0,%eax
  803f84:	e9 7f 02 00 00       	jmp    804208 <alloc_block+0x2cd>

		int current_level = target_level;
  803f89:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f8c:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803f8f:	eb 03                	jmp    803f94 <alloc_block+0x59>
		{
			current_level++;
  803f91:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803f94:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803f98:	7f 11                	jg     803fab <alloc_block+0x70>
  803f9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f9d:	c1 e0 04             	shl    $0x4,%eax
  803fa0:	05 60 62 94 00       	add    $0x946260,%eax
  803fa5:	8b 00                	mov    (%eax),%eax
  803fa7:	85 c0                	test   %eax,%eax
  803fa9:	74 e6                	je     803f91 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803fab:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803faf:	0f 8e 94 00 00 00    	jle    804049 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803fb5:	e8 09 f2 ff ff       	call   8031c3 <create_buddy_space>
  803fba:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803fbd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803fc1:	75 0a                	jne    803fcd <alloc_block+0x92>
				return NULL;
  803fc3:	b8 00 00 00 00       	mov    $0x0,%eax
  803fc8:	e9 3b 02 00 00       	jmp    804208 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803fcd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803fd0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  803fd3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fd6:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803fd9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fdc:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  803fe0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803fe4:	75 14                	jne    803ffa <alloc_block+0xbf>
  803fe6:	83 ec 04             	sub    $0x4,%esp
  803fe9:	68 1c 5f 80 00       	push   $0x805f1c
  803fee:	6a 5b                	push   $0x5b
  803ff0:	68 3f 5f 80 00       	push   $0x805f3f
  803ff5:	e8 d7 df ff ff       	call   801fd1 <_panic>
  803ffa:	8b 15 10 63 94 00    	mov    0x946310,%edx
  804000:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804003:	89 50 02             	mov    %edx,0x2(%eax)
  804006:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804009:	8b 40 02             	mov    0x2(%eax),%eax
  80400c:	85 c0                	test   %eax,%eax
  80400e:	74 0d                	je     80401d <alloc_block+0xe2>
  804010:	a1 10 63 94 00       	mov    0x946310,%eax
  804015:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  804018:	89 50 06             	mov    %edx,0x6(%eax)
  80401b:	eb 08                	jmp    804025 <alloc_block+0xea>
  80401d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804020:	a3 14 63 94 00       	mov    %eax,0x946314
  804025:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804028:	a3 10 63 94 00       	mov    %eax,0x946310
  80402d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804030:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804037:	a1 1c 63 94 00       	mov    0x94631c,%eax
  80403c:	40                   	inc    %eax
  80403d:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  804042:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  804049:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80404c:	c1 e0 04             	shl    $0x4,%eax
  80404f:	05 60 62 94 00       	add    $0x946260,%eax
  804054:	8b 00                	mov    (%eax),%eax
  804056:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  804059:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80405d:	75 14                	jne    804073 <alloc_block+0x138>
  80405f:	83 ec 04             	sub    $0x4,%esp
  804062:	68 57 5f 80 00       	push   $0x805f57
  804067:	6a 60                	push   $0x60
  804069:	68 3f 5f 80 00       	push   $0x805f3f
  80406e:	e8 5e df ff ff       	call   801fd1 <_panic>
  804073:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804076:	8b 40 02             	mov    0x2(%eax),%eax
  804079:	85 c0                	test   %eax,%eax
  80407b:	74 11                	je     80408e <alloc_block+0x153>
  80407d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804080:	8b 40 02             	mov    0x2(%eax),%eax
  804083:	8b 55 e0             	mov    -0x20(%ebp),%edx
  804086:	8b 52 06             	mov    0x6(%edx),%edx
  804089:	89 50 06             	mov    %edx,0x6(%eax)
  80408c:	eb 14                	jmp    8040a2 <alloc_block+0x167>
  80408e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804091:	8b 40 06             	mov    0x6(%eax),%eax
  804094:	8b 55 f0             	mov    -0x10(%ebp),%edx
  804097:	c1 e2 04             	shl    $0x4,%edx
  80409a:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8040a0:	89 02                	mov    %eax,(%edx)
  8040a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8040a5:	8b 40 06             	mov    0x6(%eax),%eax
  8040a8:	85 c0                	test   %eax,%eax
  8040aa:	74 11                	je     8040bd <alloc_block+0x182>
  8040ac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8040af:	8b 40 06             	mov    0x6(%eax),%eax
  8040b2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8040b5:	8b 52 02             	mov    0x2(%edx),%edx
  8040b8:	89 50 02             	mov    %edx,0x2(%eax)
  8040bb:	eb 14                	jmp    8040d1 <alloc_block+0x196>
  8040bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8040c0:	8b 40 02             	mov    0x2(%eax),%eax
  8040c3:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8040c6:	c1 e2 04             	shl    $0x4,%edx
  8040c9:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8040cf:	89 02                	mov    %eax,(%edx)
  8040d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8040d4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8040db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8040de:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8040e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040e8:	c1 e0 04             	shl    $0x4,%eax
  8040eb:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040f0:	8b 00                	mov    (%eax),%eax
  8040f2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8040f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040f8:	c1 e0 04             	shl    $0x4,%eax
  8040fb:	05 6c 62 94 00       	add    $0x94626c,%eax
  804100:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  804102:	e9 de 00 00 00       	jmp    8041e5 <alloc_block+0x2aa>
		{
			current_level--;
  804107:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  80410a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80410d:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  804110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804113:	ba 01 00 00 00       	mov    $0x1,%edx
  804118:	88 c1                	mov    %al,%cl
  80411a:	d3 e2                	shl    %cl,%edx
  80411c:	89 d0                	mov    %edx,%eax
  80411e:	89 c2                	mov    %eax,%edx
  804120:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804123:	01 d0                	add    %edx,%eax
  804125:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  804128:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80412b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  80412e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804131:	88 c2                	mov    %al,%dl
  804133:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804136:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  804138:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80413b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  80413f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804142:	88 c2                	mov    %al,%dl
  804144:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804147:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  804149:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80414c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  804150:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  804154:	75 14                	jne    80416a <alloc_block+0x22f>
  804156:	83 ec 04             	sub    $0x4,%esp
  804159:	68 1c 5f 80 00       	push   $0x805f1c
  80415e:	6a 70                	push   $0x70
  804160:	68 3f 5f 80 00       	push   $0x805f3f
  804165:	e8 67 de ff ff       	call   801fd1 <_panic>
  80416a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80416d:	c1 e0 04             	shl    $0x4,%eax
  804170:	05 60 62 94 00       	add    $0x946260,%eax
  804175:	8b 10                	mov    (%eax),%edx
  804177:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80417a:	89 50 02             	mov    %edx,0x2(%eax)
  80417d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804180:	8b 40 02             	mov    0x2(%eax),%eax
  804183:	85 c0                	test   %eax,%eax
  804185:	74 15                	je     80419c <alloc_block+0x261>
  804187:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80418a:	c1 e0 04             	shl    $0x4,%eax
  80418d:	05 60 62 94 00       	add    $0x946260,%eax
  804192:	8b 00                	mov    (%eax),%eax
  804194:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  804197:	89 50 06             	mov    %edx,0x6(%eax)
  80419a:	eb 11                	jmp    8041ad <alloc_block+0x272>
  80419c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80419f:	c1 e0 04             	shl    $0x4,%eax
  8041a2:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  8041a8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041ab:	89 02                	mov    %eax,(%edx)
  8041ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041b0:	c1 e0 04             	shl    $0x4,%eax
  8041b3:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  8041b9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041bc:	89 02                	mov    %eax,(%edx)
  8041be:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8041c1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8041c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041cb:	c1 e0 04             	shl    $0x4,%eax
  8041ce:	05 6c 62 94 00       	add    $0x94626c,%eax
  8041d3:	8b 00                	mov    (%eax),%eax
  8041d5:	8d 50 01             	lea    0x1(%eax),%edx
  8041d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041db:	c1 e0 04             	shl    $0x4,%eax
  8041de:	05 6c 62 94 00       	add    $0x94626c,%eax
  8041e3:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  8041e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8041e8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8041eb:	0f 8f 16 ff ff ff    	jg     804107 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  8041f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8041f4:	88 c2                	mov    %al,%dl
  8041f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8041f9:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  8041fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8041fe:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  804202:	8b 45 e0             	mov    -0x20(%ebp),%eax
  804205:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  804208:	c9                   	leave  
  804209:	c3                   	ret    

0080420a <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  80420a:	55                   	push   %ebp
  80420b:	89 e5                	mov    %esp,%ebp
  80420d:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  804210:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  804214:	0f 84 6e 03 00 00    	je     804588 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  80421a:	8b 45 08             	mov    0x8(%ebp),%eax
  80421d:	83 e8 0a             	sub    $0xa,%eax
  804220:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  804223:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804226:	8a 40 01             	mov    0x1(%eax),%al
  804229:	84 c0                	test   %al,%al
  80422b:	0f 85 5a 03 00 00    	jne    80458b <free_block+0x381>
			return;

		int current_level = block->level;
  804231:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804234:	8a 00                	mov    (%eax),%al
  804236:	0f b6 c0             	movzbl %al,%eax
  804239:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  80423c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80423f:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  804243:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804246:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  804249:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80424c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  80424f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  804252:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  804257:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  80425a:	e9 34 01 00 00       	jmp    804393 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  80425f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  804262:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  804265:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  804268:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80426b:	ba 01 00 00 00       	mov    $0x1,%edx
  804270:	88 c1                	mov    %al,%cl
  804272:	d3 e2                	shl    %cl,%edx
  804274:	89 d0                	mov    %edx,%eax
  804276:	33 45 e0             	xor    -0x20(%ebp),%eax
  804279:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  80427c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80427f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  804282:	01 d0                	add    %edx,%eax
  804284:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  804287:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80428a:	05 00 10 00 00       	add    $0x1000,%eax
  80428f:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  804292:	0f 86 07 01 00 00    	jbe    80439f <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  804298:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80429b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80429e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042a1:	8a 40 01             	mov    0x1(%eax),%al
  8042a4:	84 c0                	test   %al,%al
  8042a6:	0f 84 f4 00 00 00    	je     8043a0 <free_block+0x196>
  8042ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042af:	8a 00                	mov    (%eax),%al
  8042b1:	0f b6 c0             	movzbl %al,%eax
  8042b4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8042b7:	0f 85 e3 00 00 00    	jne    8043a0 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  8042bd:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8042c1:	75 17                	jne    8042da <free_block+0xd0>
  8042c3:	83 ec 04             	sub    $0x4,%esp
  8042c6:	68 57 5f 80 00       	push   $0x805f57
  8042cb:	68 9f 00 00 00       	push   $0x9f
  8042d0:	68 3f 5f 80 00       	push   $0x805f3f
  8042d5:	e8 f7 dc ff ff       	call   801fd1 <_panic>
  8042da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042dd:	8b 40 02             	mov    0x2(%eax),%eax
  8042e0:	85 c0                	test   %eax,%eax
  8042e2:	74 11                	je     8042f5 <free_block+0xeb>
  8042e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042e7:	8b 40 02             	mov    0x2(%eax),%eax
  8042ea:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8042ed:	8b 52 06             	mov    0x6(%edx),%edx
  8042f0:	89 50 06             	mov    %edx,0x6(%eax)
  8042f3:	eb 14                	jmp    804309 <free_block+0xff>
  8042f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8042f8:	8b 40 06             	mov    0x6(%eax),%eax
  8042fb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8042fe:	c1 e2 04             	shl    $0x4,%edx
  804301:	81 c2 64 62 94 00    	add    $0x946264,%edx
  804307:	89 02                	mov    %eax,(%edx)
  804309:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80430c:	8b 40 06             	mov    0x6(%eax),%eax
  80430f:	85 c0                	test   %eax,%eax
  804311:	74 11                	je     804324 <free_block+0x11a>
  804313:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804316:	8b 40 06             	mov    0x6(%eax),%eax
  804319:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80431c:	8b 52 02             	mov    0x2(%edx),%edx
  80431f:	89 50 02             	mov    %edx,0x2(%eax)
  804322:	eb 14                	jmp    804338 <free_block+0x12e>
  804324:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804327:	8b 40 02             	mov    0x2(%eax),%eax
  80432a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80432d:	c1 e2 04             	shl    $0x4,%edx
  804330:	81 c2 60 62 94 00    	add    $0x946260,%edx
  804336:	89 02                	mov    %eax,(%edx)
  804338:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80433b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804342:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804345:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80434c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80434f:	c1 e0 04             	shl    $0x4,%eax
  804352:	05 6c 62 94 00       	add    $0x94626c,%eax
  804357:	8b 00                	mov    (%eax),%eax
  804359:	8d 50 ff             	lea    -0x1(%eax),%edx
  80435c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80435f:	c1 e0 04             	shl    $0x4,%eax
  804362:	05 6c 62 94 00       	add    $0x94626c,%eax
  804367:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  804369:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80436c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80436f:	39 c2                	cmp    %eax,%edx
  804371:	73 06                	jae    804379 <free_block+0x16f>
				{
					block = buddy;
  804373:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  804376:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  804379:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  80437c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80437f:	88 c2                	mov    %al,%dl
  804381:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804384:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  804386:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804389:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  80438d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804390:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  804393:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  804397:	0f 8e c2 fe ff ff    	jle    80425f <free_block+0x55>
  80439d:	eb 01                	jmp    8043a0 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80439f:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  8043a0:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8043a4:	0f 85 44 01 00 00    	jne    8044ee <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  8043aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8043ad:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  8043b0:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8043b3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8043b6:	80 f4 08             	xor    $0x8,%ah
  8043b9:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  8043bc:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8043bf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8043c2:	01 d0                	add    %edx,%eax
  8043c4:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8043c7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8043ca:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  8043cd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043d0:	8a 40 01             	mov    0x1(%eax),%al
  8043d3:	84 c0                	test   %al,%al
  8043d5:	0f 84 a9 00 00 00    	je     804484 <free_block+0x27a>
  8043db:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8043de:	8a 00                	mov    (%eax),%al
  8043e0:	3c 0b                	cmp    $0xb,%al
  8043e2:	0f 85 9c 00 00 00    	jne    804484 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  8043e8:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8043ec:	75 17                	jne    804405 <free_block+0x1fb>
  8043ee:	83 ec 04             	sub    $0x4,%esp
  8043f1:	68 57 5f 80 00       	push   $0x805f57
  8043f6:	68 bb 00 00 00       	push   $0xbb
  8043fb:	68 3f 5f 80 00       	push   $0x805f3f
  804400:	e8 cc db ff ff       	call   801fd1 <_panic>
  804405:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804408:	8b 40 02             	mov    0x2(%eax),%eax
  80440b:	85 c0                	test   %eax,%eax
  80440d:	74 11                	je     804420 <free_block+0x216>
  80440f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804412:	8b 40 02             	mov    0x2(%eax),%eax
  804415:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  804418:	8b 52 06             	mov    0x6(%edx),%edx
  80441b:	89 50 06             	mov    %edx,0x6(%eax)
  80441e:	eb 0b                	jmp    80442b <free_block+0x221>
  804420:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804423:	8b 40 06             	mov    0x6(%eax),%eax
  804426:	a3 14 63 94 00       	mov    %eax,0x946314
  80442b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80442e:	8b 40 06             	mov    0x6(%eax),%eax
  804431:	85 c0                	test   %eax,%eax
  804433:	74 11                	je     804446 <free_block+0x23c>
  804435:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804438:	8b 40 06             	mov    0x6(%eax),%eax
  80443b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80443e:	8b 52 02             	mov    0x2(%edx),%edx
  804441:	89 50 02             	mov    %edx,0x2(%eax)
  804444:	eb 0b                	jmp    804451 <free_block+0x247>
  804446:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804449:	8b 40 02             	mov    0x2(%eax),%eax
  80444c:	a3 10 63 94 00       	mov    %eax,0x946310
  804451:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  804454:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80445b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80445e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  804465:	a1 1c 63 94 00       	mov    0x94631c,%eax
  80446a:	48                   	dec    %eax
  80446b:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  804470:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  804473:	83 ec 0c             	sub    $0xc,%esp
  804476:	50                   	push   %eax
  804477:	e8 11 ee ff ff       	call   80328d <delete_buddy_space>
  80447c:	83 c4 10             	add    $0x10,%esp
  80447f:	e9 08 01 00 00       	jmp    80458c <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  804484:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804488:	75 17                	jne    8044a1 <free_block+0x297>
  80448a:	83 ec 04             	sub    $0x4,%esp
  80448d:	68 78 5f 80 00       	push   $0x805f78
  804492:	68 c0 00 00 00       	push   $0xc0
  804497:	68 3f 5f 80 00       	push   $0x805f3f
  80449c:	e8 30 db ff ff       	call   801fd1 <_panic>
  8044a1:	8b 15 14 63 94 00    	mov    0x946314,%edx
  8044a7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044aa:	89 50 06             	mov    %edx,0x6(%eax)
  8044ad:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044b0:	8b 40 06             	mov    0x6(%eax),%eax
  8044b3:	85 c0                	test   %eax,%eax
  8044b5:	74 0d                	je     8044c4 <free_block+0x2ba>
  8044b7:	a1 14 63 94 00       	mov    0x946314,%eax
  8044bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8044bf:	89 50 02             	mov    %edx,0x2(%eax)
  8044c2:	eb 08                	jmp    8044cc <free_block+0x2c2>
  8044c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044c7:	a3 10 63 94 00       	mov    %eax,0x946310
  8044cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044cf:	a3 14 63 94 00       	mov    %eax,0x946314
  8044d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8044d7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8044de:	a1 1c 63 94 00       	mov    0x94631c,%eax
  8044e3:	40                   	inc    %eax
  8044e4:	a3 1c 63 94 00       	mov    %eax,0x94631c
  8044e9:	e9 9e 00 00 00       	jmp    80458c <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  8044ee:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8044f2:	75 17                	jne    80450b <free_block+0x301>
  8044f4:	83 ec 04             	sub    $0x4,%esp
  8044f7:	68 78 5f 80 00       	push   $0x805f78
  8044fc:	68 c5 00 00 00       	push   $0xc5
  804501:	68 3f 5f 80 00       	push   $0x805f3f
  804506:	e8 c6 da ff ff       	call   801fd1 <_panic>
  80450b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80450e:	c1 e0 04             	shl    $0x4,%eax
  804511:	05 64 62 94 00       	add    $0x946264,%eax
  804516:	8b 10                	mov    (%eax),%edx
  804518:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80451b:	89 50 06             	mov    %edx,0x6(%eax)
  80451e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804521:	8b 40 06             	mov    0x6(%eax),%eax
  804524:	85 c0                	test   %eax,%eax
  804526:	74 15                	je     80453d <free_block+0x333>
  804528:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80452b:	c1 e0 04             	shl    $0x4,%eax
  80452e:	05 64 62 94 00       	add    $0x946264,%eax
  804533:	8b 00                	mov    (%eax),%eax
  804535:	8b 55 f4             	mov    -0xc(%ebp),%edx
  804538:	89 50 02             	mov    %edx,0x2(%eax)
  80453b:	eb 11                	jmp    80454e <free_block+0x344>
  80453d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804540:	c1 e0 04             	shl    $0x4,%eax
  804543:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  804549:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80454c:	89 02                	mov    %eax,(%edx)
  80454e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804551:	c1 e0 04             	shl    $0x4,%eax
  804554:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80455a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80455d:	89 02                	mov    %eax,(%edx)
  80455f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804562:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804569:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80456c:	c1 e0 04             	shl    $0x4,%eax
  80456f:	05 6c 62 94 00       	add    $0x94626c,%eax
  804574:	8b 00                	mov    (%eax),%eax
  804576:	8d 50 01             	lea    0x1(%eax),%edx
  804579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80457c:	c1 e0 04             	shl    $0x4,%eax
  80457f:	05 6c 62 94 00       	add    $0x94626c,%eax
  804584:	89 10                	mov    %edx,(%eax)
  804586:	eb 04                	jmp    80458c <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  804588:	90                   	nop
  804589:	eb 01                	jmp    80458c <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  80458b:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  80458c:	c9                   	leave  
  80458d:	c3                   	ret    

0080458e <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80458e:	55                   	push   %ebp
  80458f:	89 e5                	mov    %esp,%ebp
  804591:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  804594:	83 ec 04             	sub    $0x4,%esp
  804597:	68 9c 5f 80 00       	push   $0x805f9c
  80459c:	68 d6 00 00 00       	push   $0xd6
  8045a1:	68 3f 5f 80 00       	push   $0x805f3f
  8045a6:	e8 26 da ff ff       	call   801fd1 <_panic>
  8045ab:	90                   	nop

008045ac <__udivdi3>:
  8045ac:	55                   	push   %ebp
  8045ad:	57                   	push   %edi
  8045ae:	56                   	push   %esi
  8045af:	53                   	push   %ebx
  8045b0:	83 ec 1c             	sub    $0x1c,%esp
  8045b3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8045b7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8045bb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8045bf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8045c3:	89 ca                	mov    %ecx,%edx
  8045c5:	89 f8                	mov    %edi,%eax
  8045c7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8045cb:	85 f6                	test   %esi,%esi
  8045cd:	75 2d                	jne    8045fc <__udivdi3+0x50>
  8045cf:	39 cf                	cmp    %ecx,%edi
  8045d1:	77 65                	ja     804638 <__udivdi3+0x8c>
  8045d3:	89 fd                	mov    %edi,%ebp
  8045d5:	85 ff                	test   %edi,%edi
  8045d7:	75 0b                	jne    8045e4 <__udivdi3+0x38>
  8045d9:	b8 01 00 00 00       	mov    $0x1,%eax
  8045de:	31 d2                	xor    %edx,%edx
  8045e0:	f7 f7                	div    %edi
  8045e2:	89 c5                	mov    %eax,%ebp
  8045e4:	31 d2                	xor    %edx,%edx
  8045e6:	89 c8                	mov    %ecx,%eax
  8045e8:	f7 f5                	div    %ebp
  8045ea:	89 c1                	mov    %eax,%ecx
  8045ec:	89 d8                	mov    %ebx,%eax
  8045ee:	f7 f5                	div    %ebp
  8045f0:	89 cf                	mov    %ecx,%edi
  8045f2:	89 fa                	mov    %edi,%edx
  8045f4:	83 c4 1c             	add    $0x1c,%esp
  8045f7:	5b                   	pop    %ebx
  8045f8:	5e                   	pop    %esi
  8045f9:	5f                   	pop    %edi
  8045fa:	5d                   	pop    %ebp
  8045fb:	c3                   	ret    
  8045fc:	39 ce                	cmp    %ecx,%esi
  8045fe:	77 28                	ja     804628 <__udivdi3+0x7c>
  804600:	0f bd fe             	bsr    %esi,%edi
  804603:	83 f7 1f             	xor    $0x1f,%edi
  804606:	75 40                	jne    804648 <__udivdi3+0x9c>
  804608:	39 ce                	cmp    %ecx,%esi
  80460a:	72 0a                	jb     804616 <__udivdi3+0x6a>
  80460c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804610:	0f 87 9e 00 00 00    	ja     8046b4 <__udivdi3+0x108>
  804616:	b8 01 00 00 00       	mov    $0x1,%eax
  80461b:	89 fa                	mov    %edi,%edx
  80461d:	83 c4 1c             	add    $0x1c,%esp
  804620:	5b                   	pop    %ebx
  804621:	5e                   	pop    %esi
  804622:	5f                   	pop    %edi
  804623:	5d                   	pop    %ebp
  804624:	c3                   	ret    
  804625:	8d 76 00             	lea    0x0(%esi),%esi
  804628:	31 ff                	xor    %edi,%edi
  80462a:	31 c0                	xor    %eax,%eax
  80462c:	89 fa                	mov    %edi,%edx
  80462e:	83 c4 1c             	add    $0x1c,%esp
  804631:	5b                   	pop    %ebx
  804632:	5e                   	pop    %esi
  804633:	5f                   	pop    %edi
  804634:	5d                   	pop    %ebp
  804635:	c3                   	ret    
  804636:	66 90                	xchg   %ax,%ax
  804638:	89 d8                	mov    %ebx,%eax
  80463a:	f7 f7                	div    %edi
  80463c:	31 ff                	xor    %edi,%edi
  80463e:	89 fa                	mov    %edi,%edx
  804640:	83 c4 1c             	add    $0x1c,%esp
  804643:	5b                   	pop    %ebx
  804644:	5e                   	pop    %esi
  804645:	5f                   	pop    %edi
  804646:	5d                   	pop    %ebp
  804647:	c3                   	ret    
  804648:	bd 20 00 00 00       	mov    $0x20,%ebp
  80464d:	89 eb                	mov    %ebp,%ebx
  80464f:	29 fb                	sub    %edi,%ebx
  804651:	89 f9                	mov    %edi,%ecx
  804653:	d3 e6                	shl    %cl,%esi
  804655:	89 c5                	mov    %eax,%ebp
  804657:	88 d9                	mov    %bl,%cl
  804659:	d3 ed                	shr    %cl,%ebp
  80465b:	89 e9                	mov    %ebp,%ecx
  80465d:	09 f1                	or     %esi,%ecx
  80465f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804663:	89 f9                	mov    %edi,%ecx
  804665:	d3 e0                	shl    %cl,%eax
  804667:	89 c5                	mov    %eax,%ebp
  804669:	89 d6                	mov    %edx,%esi
  80466b:	88 d9                	mov    %bl,%cl
  80466d:	d3 ee                	shr    %cl,%esi
  80466f:	89 f9                	mov    %edi,%ecx
  804671:	d3 e2                	shl    %cl,%edx
  804673:	8b 44 24 08          	mov    0x8(%esp),%eax
  804677:	88 d9                	mov    %bl,%cl
  804679:	d3 e8                	shr    %cl,%eax
  80467b:	09 c2                	or     %eax,%edx
  80467d:	89 d0                	mov    %edx,%eax
  80467f:	89 f2                	mov    %esi,%edx
  804681:	f7 74 24 0c          	divl   0xc(%esp)
  804685:	89 d6                	mov    %edx,%esi
  804687:	89 c3                	mov    %eax,%ebx
  804689:	f7 e5                	mul    %ebp
  80468b:	39 d6                	cmp    %edx,%esi
  80468d:	72 19                	jb     8046a8 <__udivdi3+0xfc>
  80468f:	74 0b                	je     80469c <__udivdi3+0xf0>
  804691:	89 d8                	mov    %ebx,%eax
  804693:	31 ff                	xor    %edi,%edi
  804695:	e9 58 ff ff ff       	jmp    8045f2 <__udivdi3+0x46>
  80469a:	66 90                	xchg   %ax,%ax
  80469c:	8b 54 24 08          	mov    0x8(%esp),%edx
  8046a0:	89 f9                	mov    %edi,%ecx
  8046a2:	d3 e2                	shl    %cl,%edx
  8046a4:	39 c2                	cmp    %eax,%edx
  8046a6:	73 e9                	jae    804691 <__udivdi3+0xe5>
  8046a8:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8046ab:	31 ff                	xor    %edi,%edi
  8046ad:	e9 40 ff ff ff       	jmp    8045f2 <__udivdi3+0x46>
  8046b2:	66 90                	xchg   %ax,%ax
  8046b4:	31 c0                	xor    %eax,%eax
  8046b6:	e9 37 ff ff ff       	jmp    8045f2 <__udivdi3+0x46>
  8046bb:	90                   	nop

008046bc <__umoddi3>:
  8046bc:	55                   	push   %ebp
  8046bd:	57                   	push   %edi
  8046be:	56                   	push   %esi
  8046bf:	53                   	push   %ebx
  8046c0:	83 ec 1c             	sub    $0x1c,%esp
  8046c3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8046c7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8046cb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8046cf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8046d3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8046d7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8046db:	89 f3                	mov    %esi,%ebx
  8046dd:	89 fa                	mov    %edi,%edx
  8046df:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8046e3:	89 34 24             	mov    %esi,(%esp)
  8046e6:	85 c0                	test   %eax,%eax
  8046e8:	75 1a                	jne    804704 <__umoddi3+0x48>
  8046ea:	39 f7                	cmp    %esi,%edi
  8046ec:	0f 86 a2 00 00 00    	jbe    804794 <__umoddi3+0xd8>
  8046f2:	89 c8                	mov    %ecx,%eax
  8046f4:	89 f2                	mov    %esi,%edx
  8046f6:	f7 f7                	div    %edi
  8046f8:	89 d0                	mov    %edx,%eax
  8046fa:	31 d2                	xor    %edx,%edx
  8046fc:	83 c4 1c             	add    $0x1c,%esp
  8046ff:	5b                   	pop    %ebx
  804700:	5e                   	pop    %esi
  804701:	5f                   	pop    %edi
  804702:	5d                   	pop    %ebp
  804703:	c3                   	ret    
  804704:	39 f0                	cmp    %esi,%eax
  804706:	0f 87 ac 00 00 00    	ja     8047b8 <__umoddi3+0xfc>
  80470c:	0f bd e8             	bsr    %eax,%ebp
  80470f:	83 f5 1f             	xor    $0x1f,%ebp
  804712:	0f 84 ac 00 00 00    	je     8047c4 <__umoddi3+0x108>
  804718:	bf 20 00 00 00       	mov    $0x20,%edi
  80471d:	29 ef                	sub    %ebp,%edi
  80471f:	89 fe                	mov    %edi,%esi
  804721:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804725:	89 e9                	mov    %ebp,%ecx
  804727:	d3 e0                	shl    %cl,%eax
  804729:	89 d7                	mov    %edx,%edi
  80472b:	89 f1                	mov    %esi,%ecx
  80472d:	d3 ef                	shr    %cl,%edi
  80472f:	09 c7                	or     %eax,%edi
  804731:	89 e9                	mov    %ebp,%ecx
  804733:	d3 e2                	shl    %cl,%edx
  804735:	89 14 24             	mov    %edx,(%esp)
  804738:	89 d8                	mov    %ebx,%eax
  80473a:	d3 e0                	shl    %cl,%eax
  80473c:	89 c2                	mov    %eax,%edx
  80473e:	8b 44 24 08          	mov    0x8(%esp),%eax
  804742:	d3 e0                	shl    %cl,%eax
  804744:	89 44 24 04          	mov    %eax,0x4(%esp)
  804748:	8b 44 24 08          	mov    0x8(%esp),%eax
  80474c:	89 f1                	mov    %esi,%ecx
  80474e:	d3 e8                	shr    %cl,%eax
  804750:	09 d0                	or     %edx,%eax
  804752:	d3 eb                	shr    %cl,%ebx
  804754:	89 da                	mov    %ebx,%edx
  804756:	f7 f7                	div    %edi
  804758:	89 d3                	mov    %edx,%ebx
  80475a:	f7 24 24             	mull   (%esp)
  80475d:	89 c6                	mov    %eax,%esi
  80475f:	89 d1                	mov    %edx,%ecx
  804761:	39 d3                	cmp    %edx,%ebx
  804763:	0f 82 87 00 00 00    	jb     8047f0 <__umoddi3+0x134>
  804769:	0f 84 91 00 00 00    	je     804800 <__umoddi3+0x144>
  80476f:	8b 54 24 04          	mov    0x4(%esp),%edx
  804773:	29 f2                	sub    %esi,%edx
  804775:	19 cb                	sbb    %ecx,%ebx
  804777:	89 d8                	mov    %ebx,%eax
  804779:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80477d:	d3 e0                	shl    %cl,%eax
  80477f:	89 e9                	mov    %ebp,%ecx
  804781:	d3 ea                	shr    %cl,%edx
  804783:	09 d0                	or     %edx,%eax
  804785:	89 e9                	mov    %ebp,%ecx
  804787:	d3 eb                	shr    %cl,%ebx
  804789:	89 da                	mov    %ebx,%edx
  80478b:	83 c4 1c             	add    $0x1c,%esp
  80478e:	5b                   	pop    %ebx
  80478f:	5e                   	pop    %esi
  804790:	5f                   	pop    %edi
  804791:	5d                   	pop    %ebp
  804792:	c3                   	ret    
  804793:	90                   	nop
  804794:	89 fd                	mov    %edi,%ebp
  804796:	85 ff                	test   %edi,%edi
  804798:	75 0b                	jne    8047a5 <__umoddi3+0xe9>
  80479a:	b8 01 00 00 00       	mov    $0x1,%eax
  80479f:	31 d2                	xor    %edx,%edx
  8047a1:	f7 f7                	div    %edi
  8047a3:	89 c5                	mov    %eax,%ebp
  8047a5:	89 f0                	mov    %esi,%eax
  8047a7:	31 d2                	xor    %edx,%edx
  8047a9:	f7 f5                	div    %ebp
  8047ab:	89 c8                	mov    %ecx,%eax
  8047ad:	f7 f5                	div    %ebp
  8047af:	89 d0                	mov    %edx,%eax
  8047b1:	e9 44 ff ff ff       	jmp    8046fa <__umoddi3+0x3e>
  8047b6:	66 90                	xchg   %ax,%ax
  8047b8:	89 c8                	mov    %ecx,%eax
  8047ba:	89 f2                	mov    %esi,%edx
  8047bc:	83 c4 1c             	add    $0x1c,%esp
  8047bf:	5b                   	pop    %ebx
  8047c0:	5e                   	pop    %esi
  8047c1:	5f                   	pop    %edi
  8047c2:	5d                   	pop    %ebp
  8047c3:	c3                   	ret    
  8047c4:	3b 04 24             	cmp    (%esp),%eax
  8047c7:	72 06                	jb     8047cf <__umoddi3+0x113>
  8047c9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8047cd:	77 0f                	ja     8047de <__umoddi3+0x122>
  8047cf:	89 f2                	mov    %esi,%edx
  8047d1:	29 f9                	sub    %edi,%ecx
  8047d3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8047d7:	89 14 24             	mov    %edx,(%esp)
  8047da:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8047de:	8b 44 24 04          	mov    0x4(%esp),%eax
  8047e2:	8b 14 24             	mov    (%esp),%edx
  8047e5:	83 c4 1c             	add    $0x1c,%esp
  8047e8:	5b                   	pop    %ebx
  8047e9:	5e                   	pop    %esi
  8047ea:	5f                   	pop    %edi
  8047eb:	5d                   	pop    %ebp
  8047ec:	c3                   	ret    
  8047ed:	8d 76 00             	lea    0x0(%esi),%esi
  8047f0:	2b 04 24             	sub    (%esp),%eax
  8047f3:	19 fa                	sbb    %edi,%edx
  8047f5:	89 d1                	mov    %edx,%ecx
  8047f7:	89 c6                	mov    %eax,%esi
  8047f9:	e9 71 ff ff ff       	jmp    80476f <__umoddi3+0xb3>
  8047fe:	66 90                	xchg   %ax,%ax
  804800:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804804:	72 ea                	jb     8047f0 <__umoddi3+0x134>
  804806:	89 d9                	mov    %ebx,%ecx
  804808:	e9 62 ff ff ff       	jmp    80476f <__umoddi3+0xb3>
