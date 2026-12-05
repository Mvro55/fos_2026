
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
  800067:	e8 5f 33 00 00       	call   8033cb <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 a2 33 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 30 31 00 00       	call   8031f7 <malloc>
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
  8000df:	e8 e7 32 00 00       	call   8033cb <sys_calculate_free_frames>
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
  800125:	68 c0 41 80 00       	push   $0x8041c0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 9b 21 00 00       	call   8022cc <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 dd 32 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 3c 42 80 00       	push   $0x80423c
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
  800174:	e8 52 32 00 00       	call   8033cb <sys_calculate_free_frames>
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
  8001b9:	e8 0d 32 00 00       	call   8033cb <sys_calculate_free_frames>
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
  8001f8:	68 b4 42 80 00       	push   $0x8042b4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c8 20 00 00       	call   8022cc <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 0a 32 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 40 43 80 00       	push   $0x804340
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
  800270:	e8 e1 34 00 00       	call   803756 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 b8 43 80 00       	push   $0x8043b8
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
  8002ae:	e8 18 31 00 00       	call   8033cb <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 5b 31 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 54 2f 00 00       	call   803225 <free>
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
  8002fc:	e8 15 31 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 f0 43 80 00       	push   $0x8043f0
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
  8003b4:	68 3c 44 80 00       	push   $0x80443c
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
  8003d8:	e8 79 33 00 00       	call   803756 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 78 44 80 00       	push   $0x804478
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
  800414:	68 b0 44 80 00       	push   $0x8044b0
  800419:	6a 03                	push   $0x3
  80041b:	e8 ac 1e 00 00       	call   8022cc <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 ca 2d 00 00       	call   8031f7 <malloc>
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
  800479:	68 fc 44 80 00       	push   $0x8044fc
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
  800542:	68 2c 45 80 00       	push   $0x80452c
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
  80061c:	68 2c 45 80 00       	push   $0x80452c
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
  8006f6:	68 2c 45 80 00       	push   $0x80452c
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
  8007d0:	68 2c 45 80 00       	push   $0x80452c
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
  8008aa:	68 2c 45 80 00       	push   $0x80452c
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
  800984:	68 2c 45 80 00       	push   $0x80452c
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
  800a82:	68 2c 45 80 00       	push   $0x80452c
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
  800b80:	68 2c 45 80 00       	push   $0x80452c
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
  800c7e:	68 2c 45 80 00       	push   $0x80452c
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
  800d7c:	68 2c 45 80 00       	push   $0x80452c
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
  800e69:	68 2c 45 80 00       	push   $0x80452c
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
  800f56:	68 2c 45 80 00       	push   $0x80452c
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
  801043:	68 2c 45 80 00       	push   $0x80452c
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
  801066:	68 7e 45 80 00       	push   $0x80457e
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
  801086:	e8 40 23 00 00       	call   8033cb <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 80 23 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 31 21 00 00       	call   8031f7 <malloc>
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
  8010f0:	68 9c 45 80 00       	push   $0x80459c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 d0 11 00 00       	call   8022cc <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 12 23 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 d8 45 80 00       	push   $0x8045d8
  801121:	6a 0c                	push   $0xc
  801123:	e8 a4 11 00 00       	call   8022cc <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 9b 22 00 00       	call   8033cb <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 48 46 80 00       	push   $0x804648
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
  80117e:	e8 74 20 00 00       	call   8031f7 <malloc>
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
  801225:	68 90 46 80 00       	push   $0x804690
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
  801256:	e8 fb 24 00 00       	call   803756 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 f0 46 80 00       	push   $0x8046f0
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
  8012b7:	e8 0f 21 00 00       	call   8033cb <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 52 21 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 34 47 80 00       	push   $0x804734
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
  801339:	68 6c 47 80 00       	push   $0x80476c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 8b 47 80 00       	push   $0x80478b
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
  801391:	68 a8 47 80 00       	push   $0x8047a8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 8b 47 80 00       	push   $0x80478b
  8013a0:	e8 2c 0c 00 00       	call   801fd1 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 c8 47 80 00       	push   $0x8047c8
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
  8013e3:	68 20 48 80 00       	push   $0x804820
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
  801420:	68 6c 48 80 00       	push   $0x80486c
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
  80149f:	68 ac 48 80 00       	push   $0x8048ac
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
  80155a:	68 04 49 80 00       	push   $0x804904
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
  8015fe:	68 2b 49 80 00       	push   $0x80492b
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
  80162b:	68 40 49 80 00       	push   $0x804940
  801630:	6a 03                	push   $0x3
  801632:	e8 95 0c 00 00       	call   8022cc <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 c9 1d 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 6c 49 80 00       	push   $0x80496c
  801667:	6a 0c                	push   $0xc
  801669:	e8 5e 0c 00 00       	call   8022cc <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 52 1d 00 00       	call   8033cb <sys_calculate_free_frames>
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
  8016cd:	68 d8 49 80 00       	push   $0x8049d8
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
  801703:	68 30 4a 80 00       	push   $0x804a30
  801708:	6a 0e                	push   $0xe
  80170a:	e8 bd 0b 00 00       	call   8022cc <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 64 4a 80 00       	push   $0x804a64
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 ab 0b 00 00       	call   8022cc <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 c0 4a 80 00       	push   $0x804ac0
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
  801753:	68 f8 4a 80 00       	push   $0x804af8
  801758:	6a 1b                	push   $0x1b
  80175a:	68 25 4b 80 00       	push   $0x804b25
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
  801783:	68 3c 4b 80 00       	push   $0x804b3c
  801788:	6a 03                	push   $0x3
  80178a:	e8 3d 0b 00 00       	call   8022cc <cprintf_colored>
  80178f:	83 c4 10             	add    $0x10,%esp
	{
		is_correct = 1;
  801792:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		freeFrames = sys_calculate_free_frames() ;
  801799:	e8 2d 1c 00 00       	call   8033cb <sys_calculate_free_frames>
  80179e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8017a1:	e8 70 1c 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  8017a6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		x = smalloc("x", PAGE_SIZE, 1);
  8017a9:	83 ec 04             	sub    $0x4,%esp
  8017ac:	6a 01                	push   $0x1
  8017ae:	68 00 10 00 00       	push   $0x1000
  8017b3:	68 7b 4b 80 00       	push   $0x804b7b
  8017b8:	e8 82 1a 00 00       	call   80323f <smalloc>
  8017bd:	83 c4 10             	add    $0x10,%esp
  8017c0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		if (x != (uint32*)pagealloc_start)
  8017c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8017c6:	39 45 d0             	cmp    %eax,-0x30(%ebp)
  8017c9:	74 19                	je     8017e4 <_main+0xf6>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Returned address is not correct. check the setting of it and/or the updating of the shared_mem_free_address");}
  8017cb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017d2:	83 ec 08             	sub    $0x8,%esp
  8017d5:	68 80 4b 80 00       	push   $0x804b80
  8017da:	6a 0c                	push   $0xc
  8017dc:	e8 eb 0a 00 00       	call   8022cc <cprintf_colored>
  8017e1:	83 c4 10             	add    $0x10,%esp
		expected = 1+1 ; /*1page +1table*/
  8017e4:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		int diff = (freeFrames - sys_calculate_free_frames());
  8017eb:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  8017ee:	e8 d8 1b 00 00       	call   8033cb <sys_calculate_free_frames>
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
  80182b:	e8 9b 1b 00 00       	call   8033cb <sys_calculate_free_frames>
  801830:	29 c6                	sub    %eax,%esi
  801832:	89 f0                	mov    %esi,%eax
  801834:	83 ec 0c             	sub    $0xc,%esp
  801837:	53                   	push   %ebx
  801838:	ff 75 cc             	pushl  -0x34(%ebp)
  80183b:	50                   	push   %eax
  80183c:	68 f0 4b 80 00       	push   $0x804bf0
  801841:	6a 0c                	push   $0xc
  801843:	e8 84 0a 00 00       	call   8022cc <cprintf_colored>
  801848:	83 c4 20             	add    $0x20,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80184b:	e8 c6 1b 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  801850:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801853:	74 19                	je     80186e <_main+0x180>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~1 Wrong page file allocation: ");}
  801855:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80185c:	83 ec 08             	sub    $0x8,%esp
  80185f:	68 94 4c 80 00       	push   $0x804c94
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
  8018b0:	e8 16 1b 00 00       	call   8033cb <sys_calculate_free_frames>
  8018b5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8018b8:	e8 59 1b 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  8018bd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		z = smalloc("z", PAGE_SIZE + 4, 1);
  8018c0:	83 ec 04             	sub    $0x4,%esp
  8018c3:	6a 01                	push   $0x1
  8018c5:	68 04 10 00 00       	push   $0x1004
  8018ca:	68 b5 4c 80 00       	push   $0x804cb5
  8018cf:	e8 6b 19 00 00       	call   80323f <smalloc>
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
  8018f1:	68 b8 4c 80 00       	push   $0x804cb8
  8018f6:	6a 0c                	push   $0xc
  8018f8:	e8 cf 09 00 00       	call   8022cc <cprintf_colored>
  8018fd:	83 c4 10             	add    $0x10,%esp
		expected = 2 ; /*2 pages*/
  801900:	c7 45 cc 02 00 00 00 	movl   $0x2,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801907:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  80190a:	e8 bc 1a 00 00       	call   8033cb <sys_calculate_free_frames>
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
  801941:	e8 85 1a 00 00       	call   8033cb <sys_calculate_free_frames>
  801946:	29 c3                	sub    %eax,%ebx
  801948:	89 d8                	mov    %ebx,%eax
  80194a:	ff 75 cc             	pushl  -0x34(%ebp)
  80194d:	50                   	push   %eax
  80194e:	68 28 4d 80 00       	push   $0x804d28
  801953:	6a 0c                	push   $0xc
  801955:	e8 72 09 00 00       	call   8022cc <cprintf_colored>
  80195a:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80195d:	e8 b4 1a 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  801962:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801965:	74 19                	je     801980 <_main+0x292>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~2 Wrong page file allocation: ");}
  801967:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80196e:	83 ec 08             	sub    $0x8,%esp
  801971:	68 c4 4d 80 00       	push   $0x804dc4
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
  8019c2:	e8 04 1a 00 00       	call   8033cb <sys_calculate_free_frames>
  8019c7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		usedDiskPages = sys_pf_calculate_allocated_pages();
  8019ca:	e8 47 1a 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		y = smalloc("y", 4, 1);
  8019d2:	83 ec 04             	sub    $0x4,%esp
  8019d5:	6a 01                	push   $0x1
  8019d7:	6a 04                	push   $0x4
  8019d9:	68 e5 4d 80 00       	push   $0x804de5
  8019de:	e8 5c 18 00 00       	call   80323f <smalloc>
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
  801a00:	68 e8 4d 80 00       	push   $0x804de8
  801a05:	6a 0c                	push   $0xc
  801a07:	e8 c0 08 00 00       	call   8022cc <cprintf_colored>
  801a0c:	83 c4 10             	add    $0x10,%esp
		expected = 1 ; /*1 page*/
  801a0f:	c7 45 cc 01 00 00 00 	movl   $0x1,-0x34(%ebp)
		diff = (freeFrames - sys_calculate_free_frames());
  801a16:	8b 5d d8             	mov    -0x28(%ebp),%ebx
  801a19:	e8 ad 19 00 00       	call   8033cb <sys_calculate_free_frames>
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
  801a50:	e8 76 19 00 00       	call   8033cb <sys_calculate_free_frames>
  801a55:	29 c3                	sub    %eax,%ebx
  801a57:	89 d8                	mov    %ebx,%eax
  801a59:	ff 75 cc             	pushl  -0x34(%ebp)
  801a5c:	50                   	push   %eax
  801a5d:	68 58 4e 80 00       	push   $0x804e58
  801a62:	6a 0c                	push   $0xc
  801a64:	e8 63 08 00 00       	call   8022cc <cprintf_colored>
  801a69:	83 c4 10             	add    $0x10,%esp
		if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a6c:	e8 a5 19 00 00       	call   803416 <sys_pf_calculate_allocated_pages>
  801a71:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a74:	74 19                	je     801a8f <_main+0x3a1>
		{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "%~3 Wrong page file allocation: ");}
  801a76:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a7d:	83 ec 08             	sub    $0x8,%esp
  801a80:	68 f4 4e 80 00       	push   $0x804ef4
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
  801ad4:	68 18 4f 80 00       	push   $0x804f18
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
  801afd:	68 44 4f 80 00       	push   $0x804f44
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
  801bb2:	68 70 4f 80 00       	push   $0x804f70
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
  801bd5:	68 a0 4f 80 00       	push   $0x804fa0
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
  801c61:	68 d0 4f 80 00       	push   $0x804fd0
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
  801c89:	68 d0 4f 80 00       	push   $0x804fd0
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
  801cac:	68 d0 4f 80 00       	push   $0x804fd0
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
  801cd4:	68 d0 4f 80 00       	push   $0x804fd0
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
  801cf7:	68 d0 4f 80 00       	push   $0x804fd0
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
  801d1f:	68 d0 4f 80 00       	push   $0x804fd0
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
  801d3e:	68 00 50 80 00       	push   $0x805000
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
  801d61:	e8 2d 18 00 00       	call   803593 <sys_getenvindex>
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
  801dd2:	bb bf 51 80 00       	mov    $0x8051bf,%ebx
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
  801e0a:	e8 84 19 00 00       	call   803793 <sys_utilities>
  801e0f:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801e12:	e8 04 15 00 00       	call   80331b <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801e17:	83 ec 0c             	sub    $0xc,%esp
  801e1a:	68 5c 50 80 00       	push   $0x80505c
  801e1f:	e8 7b 04 00 00       	call   80229f <cprintf>
  801e24:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801e27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801e2a:	85 c0                	test   %eax,%eax
  801e2c:	74 58                	je     801e86 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801e2e:	e8 7e 19 00 00       	call   8037b1 <sys_get_optimal_num_faults>
  801e33:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801e36:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801e3c:	bb 23 52 80 00       	mov    $0x805223,%ebx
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
  801e69:	e8 25 19 00 00       	call   803793 <sys_utilities>
  801e6e:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801e71:	83 ec 08             	sub    $0x8,%esp
  801e74:	ff 75 dc             	pushl  -0x24(%ebp)
  801e77:	68 84 50 80 00       	push   $0x805084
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
  801ea1:	68 a8 50 80 00       	push   $0x8050a8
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
  801ed2:	68 d4 50 80 00       	push   $0x8050d4
  801ed7:	e8 c3 03 00 00       	call   80229f <cprintf>
  801edc:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801edf:	a1 38 62 94 00       	mov    0x946238,%eax
  801ee4:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801eea:	83 ec 08             	sub    $0x8,%esp
  801eed:	50                   	push   %eax
  801eee:	68 31 51 80 00       	push   $0x805131
  801ef3:	e8 a7 03 00 00       	call   80229f <cprintf>
  801ef8:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801efb:	83 ec 0c             	sub    $0xc,%esp
  801efe:	68 4a 51 80 00       	push   $0x80514a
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
  801f2c:	68 66 51 80 00       	push   $0x805166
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
  801f45:	68 75 51 80 00       	push   $0x805175
  801f4a:	e8 50 03 00 00       	call   80229f <cprintf>
  801f4f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801f52:	a1 38 62 94 00       	mov    0x946238,%eax
  801f57:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801f5d:	83 ec 08             	sub    $0x8,%esp
  801f60:	50                   	push   %eax
  801f61:	68 7c 51 80 00       	push   $0x80517c
  801f66:	e8 34 03 00 00       	call   80229f <cprintf>
  801f6b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801f6e:	a1 38 62 94 00       	mov    0x946238,%eax
  801f73:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801f79:	83 ec 08             	sub    $0x8,%esp
  801f7c:	50                   	push   %eax
  801f7d:	68 9c 51 80 00       	push   $0x80519c
  801f82:	e8 18 03 00 00       	call   80229f <cprintf>
  801f87:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801f8a:	83 ec 0c             	sub    $0xc,%esp
  801f8d:	68 5c 50 80 00       	push   $0x80505c
  801f92:	e8 08 03 00 00       	call   80229f <cprintf>
  801f97:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801f9a:	e8 96 13 00 00       	call   803335 <sys_unlock_cons>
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
  801fb8:	e8 a2 15 00 00       	call   80355f <sys_destroy_env>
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
  801fc9:	e8 f7 15 00 00       	call   8035c5 <sys_exit_env>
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
  801ff2:	68 88 52 80 00       	push   $0x805288
  801ff7:	e8 a3 02 00 00       	call   80229f <cprintf>
  801ffc:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801fff:	a1 04 60 80 00       	mov    0x806004,%eax
  802004:	83 ec 0c             	sub    $0xc,%esp
  802007:	ff 75 0c             	pushl  0xc(%ebp)
  80200a:	ff 75 08             	pushl  0x8(%ebp)
  80200d:	50                   	push   %eax
  80200e:	68 90 52 80 00       	push   $0x805290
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
  802034:	68 b8 52 80 00       	push   $0x8052b8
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
  802063:	68 bc 52 80 00       	push   $0x8052bc
  802068:	6a 26                	push   $0x26
  80206a:	68 08 53 80 00       	push   $0x805308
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
  802138:	68 14 53 80 00       	push   $0x805314
  80213d:	6a 3a                	push   $0x3a
  80213f:	68 08 53 80 00       	push   $0x805308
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
  8021ab:	68 68 53 80 00       	push   $0x805368
  8021b0:	6a 44                	push   $0x44
  8021b2:	68 08 53 80 00       	push   $0x805308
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
  80220a:	e8 c8 10 00 00       	call   8032d7 <sys_cputs>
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
  802288:	e8 4a 10 00 00       	call   8032d7 <sys_cputs>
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
  802317:	e8 ff 0f 00 00       	call   80331b <sys_lock_cons>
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
  802337:	e8 f9 0f 00 00       	call   803335 <sys_unlock_cons>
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
  802381:	e8 c6 1b 00 00       	call   803f4c <__udivdi3>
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
  8023d1:	e8 86 1c 00 00       	call   80405c <__umoddi3>
  8023d6:	83 c4 10             	add    $0x10,%esp
  8023d9:	05 d4 55 80 00       	add    $0x8055d4,%eax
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
  80252c:	8b 04 85 f8 55 80 00 	mov    0x8055f8(,%eax,4),%eax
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
  80260d:	8b 34 9d 40 54 80 00 	mov    0x805440(,%ebx,4),%esi
  802614:	85 f6                	test   %esi,%esi
  802616:	75 19                	jne    802631 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802618:	53                   	push   %ebx
  802619:	68 e5 55 80 00       	push   $0x8055e5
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
  802632:	68 ee 55 80 00       	push   $0x8055ee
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
  80265f:	be f1 55 80 00       	mov    $0x8055f1,%esi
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
  803193:	e8 87 06 00 00       	call   80381f <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  803198:	e8 31 05 00 00       	call   8036ce <sys_get_uheap_strategy>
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
  8031c6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  8031c9:	83 ec 04             	sub    $0x4,%esp
  8031cc:	68 68 57 80 00       	push   $0x805768
  8031d1:	6a 25                	push   $0x25
  8031d3:	68 99 57 80 00       	push   $0x805799
  8031d8:	e8 f4 ed ff ff       	call   801fd1 <_panic>

008031dd <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  8031dd:	55                   	push   %ebp
  8031de:	89 e5                	mov    %esp,%ebp
  8031e0:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  8031e3:	83 ec 04             	sub    $0x4,%esp
  8031e6:	68 a8 57 80 00       	push   $0x8057a8
  8031eb:	6a 2f                	push   $0x2f
  8031ed:	68 99 57 80 00       	push   $0x805799
  8031f2:	e8 da ed ff ff       	call   801fd1 <_panic>

008031f7 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  8031f7:	55                   	push   %ebp
  8031f8:	89 e5                	mov    %esp,%ebp
  8031fa:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8031fd:	e8 82 ff ff ff       	call   803184 <uheap_init>
	if (size == 0) return NULL ;
  803202:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803206:	75 07                	jne    80320f <malloc+0x18>
  803208:	b8 00 00 00 00       	mov    $0x0,%eax
  80320d:	eb 14                	jmp    803223 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  80320f:	83 ec 04             	sub    $0x4,%esp
  803212:	68 dc 57 80 00       	push   $0x8057dc
  803217:	6a 43                	push   $0x43
  803219:	68 99 57 80 00       	push   $0x805799
  80321e:	e8 ae ed ff ff       	call   801fd1 <_panic>
}
  803223:	c9                   	leave  
  803224:	c3                   	ret    

00803225 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  803225:	55                   	push   %ebp
  803226:	89 e5                	mov    %esp,%ebp
  803228:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  80322b:	83 ec 04             	sub    $0x4,%esp
  80322e:	68 04 58 80 00       	push   $0x805804
  803233:	6a 4e                	push   $0x4e
  803235:	68 99 57 80 00       	push   $0x805799
  80323a:	e8 92 ed ff ff       	call   801fd1 <_panic>

0080323f <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80323f:	55                   	push   %ebp
  803240:	89 e5                	mov    %esp,%ebp
  803242:	83 ec 18             	sub    $0x18,%esp
  803245:	8b 45 10             	mov    0x10(%ebp),%eax
  803248:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80324b:	e8 34 ff ff ff       	call   803184 <uheap_init>
	if (size == 0) return NULL ;
  803250:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803254:	75 07                	jne    80325d <smalloc+0x1e>
  803256:	b8 00 00 00 00       	mov    $0x0,%eax
  80325b:	eb 14                	jmp    803271 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  80325d:	83 ec 04             	sub    $0x4,%esp
  803260:	68 28 58 80 00       	push   $0x805828
  803265:	6a 5f                	push   $0x5f
  803267:	68 99 57 80 00       	push   $0x805799
  80326c:	e8 60 ed ff ff       	call   801fd1 <_panic>
}
  803271:	c9                   	leave  
  803272:	c3                   	ret    

00803273 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803273:	55                   	push   %ebp
  803274:	89 e5                	mov    %esp,%ebp
  803276:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803279:	e8 06 ff ff ff       	call   803184 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80327e:	83 ec 04             	sub    $0x4,%esp
  803281:	68 50 58 80 00       	push   $0x805850
  803286:	6a 6f                	push   $0x6f
  803288:	68 99 57 80 00       	push   $0x805799
  80328d:	e8 3f ed ff ff       	call   801fd1 <_panic>

00803292 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803292:	55                   	push   %ebp
  803293:	89 e5                	mov    %esp,%ebp
  803295:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803298:	83 ec 04             	sub    $0x4,%esp
  80329b:	68 74 58 80 00       	push   $0x805874
  8032a0:	6a 7e                	push   $0x7e
  8032a2:	68 99 57 80 00       	push   $0x805799
  8032a7:	e8 25 ed ff ff       	call   801fd1 <_panic>

008032ac <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8032ac:	55                   	push   %ebp
  8032ad:	89 e5                	mov    %esp,%ebp
  8032af:	57                   	push   %edi
  8032b0:	56                   	push   %esi
  8032b1:	53                   	push   %ebx
  8032b2:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8032b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8032b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032bb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8032be:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8032c1:	8b 7d 18             	mov    0x18(%ebp),%edi
  8032c4:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8032c7:	cd 30                	int    $0x30
  8032c9:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8032cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8032cf:	83 c4 10             	add    $0x10,%esp
  8032d2:	5b                   	pop    %ebx
  8032d3:	5e                   	pop    %esi
  8032d4:	5f                   	pop    %edi
  8032d5:	5d                   	pop    %ebp
  8032d6:	c3                   	ret    

008032d7 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8032d7:	55                   	push   %ebp
  8032d8:	89 e5                	mov    %esp,%ebp
  8032da:	83 ec 04             	sub    $0x4,%esp
  8032dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8032e0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8032e3:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8032e6:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8032ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8032ed:	6a 00                	push   $0x0
  8032ef:	51                   	push   %ecx
  8032f0:	52                   	push   %edx
  8032f1:	ff 75 0c             	pushl  0xc(%ebp)
  8032f4:	50                   	push   %eax
  8032f5:	6a 00                	push   $0x0
  8032f7:	e8 b0 ff ff ff       	call   8032ac <syscall>
  8032fc:	83 c4 18             	add    $0x18,%esp
}
  8032ff:	90                   	nop
  803300:	c9                   	leave  
  803301:	c3                   	ret    

00803302 <sys_cgetc>:

int
sys_cgetc(void)
{
  803302:	55                   	push   %ebp
  803303:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803305:	6a 00                	push   $0x0
  803307:	6a 00                	push   $0x0
  803309:	6a 00                	push   $0x0
  80330b:	6a 00                	push   $0x0
  80330d:	6a 00                	push   $0x0
  80330f:	6a 02                	push   $0x2
  803311:	e8 96 ff ff ff       	call   8032ac <syscall>
  803316:	83 c4 18             	add    $0x18,%esp
}
  803319:	c9                   	leave  
  80331a:	c3                   	ret    

0080331b <sys_lock_cons>:

void sys_lock_cons(void)
{
  80331b:	55                   	push   %ebp
  80331c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80331e:	6a 00                	push   $0x0
  803320:	6a 00                	push   $0x0
  803322:	6a 00                	push   $0x0
  803324:	6a 00                	push   $0x0
  803326:	6a 00                	push   $0x0
  803328:	6a 03                	push   $0x3
  80332a:	e8 7d ff ff ff       	call   8032ac <syscall>
  80332f:	83 c4 18             	add    $0x18,%esp
}
  803332:	90                   	nop
  803333:	c9                   	leave  
  803334:	c3                   	ret    

00803335 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  803335:	55                   	push   %ebp
  803336:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  803338:	6a 00                	push   $0x0
  80333a:	6a 00                	push   $0x0
  80333c:	6a 00                	push   $0x0
  80333e:	6a 00                	push   $0x0
  803340:	6a 00                	push   $0x0
  803342:	6a 04                	push   $0x4
  803344:	e8 63 ff ff ff       	call   8032ac <syscall>
  803349:	83 c4 18             	add    $0x18,%esp
}
  80334c:	90                   	nop
  80334d:	c9                   	leave  
  80334e:	c3                   	ret    

0080334f <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80334f:	55                   	push   %ebp
  803350:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  803352:	8b 55 0c             	mov    0xc(%ebp),%edx
  803355:	8b 45 08             	mov    0x8(%ebp),%eax
  803358:	6a 00                	push   $0x0
  80335a:	6a 00                	push   $0x0
  80335c:	6a 00                	push   $0x0
  80335e:	52                   	push   %edx
  80335f:	50                   	push   %eax
  803360:	6a 08                	push   $0x8
  803362:	e8 45 ff ff ff       	call   8032ac <syscall>
  803367:	83 c4 18             	add    $0x18,%esp
}
  80336a:	c9                   	leave  
  80336b:	c3                   	ret    

0080336c <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80336c:	55                   	push   %ebp
  80336d:	89 e5                	mov    %esp,%ebp
  80336f:	56                   	push   %esi
  803370:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803371:	8b 75 18             	mov    0x18(%ebp),%esi
  803374:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803377:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80337a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80337d:	8b 45 08             	mov    0x8(%ebp),%eax
  803380:	56                   	push   %esi
  803381:	53                   	push   %ebx
  803382:	51                   	push   %ecx
  803383:	52                   	push   %edx
  803384:	50                   	push   %eax
  803385:	6a 09                	push   $0x9
  803387:	e8 20 ff ff ff       	call   8032ac <syscall>
  80338c:	83 c4 18             	add    $0x18,%esp
}
  80338f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803392:	5b                   	pop    %ebx
  803393:	5e                   	pop    %esi
  803394:	5d                   	pop    %ebp
  803395:	c3                   	ret    

00803396 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803396:	55                   	push   %ebp
  803397:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  803399:	6a 00                	push   $0x0
  80339b:	6a 00                	push   $0x0
  80339d:	6a 00                	push   $0x0
  80339f:	6a 00                	push   $0x0
  8033a1:	ff 75 08             	pushl  0x8(%ebp)
  8033a4:	6a 0a                	push   $0xa
  8033a6:	e8 01 ff ff ff       	call   8032ac <syscall>
  8033ab:	83 c4 18             	add    $0x18,%esp
}
  8033ae:	c9                   	leave  
  8033af:	c3                   	ret    

008033b0 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8033b0:	55                   	push   %ebp
  8033b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8033b3:	6a 00                	push   $0x0
  8033b5:	6a 00                	push   $0x0
  8033b7:	6a 00                	push   $0x0
  8033b9:	ff 75 0c             	pushl  0xc(%ebp)
  8033bc:	ff 75 08             	pushl  0x8(%ebp)
  8033bf:	6a 0b                	push   $0xb
  8033c1:	e8 e6 fe ff ff       	call   8032ac <syscall>
  8033c6:	83 c4 18             	add    $0x18,%esp
}
  8033c9:	c9                   	leave  
  8033ca:	c3                   	ret    

008033cb <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8033cb:	55                   	push   %ebp
  8033cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8033ce:	6a 00                	push   $0x0
  8033d0:	6a 00                	push   $0x0
  8033d2:	6a 00                	push   $0x0
  8033d4:	6a 00                	push   $0x0
  8033d6:	6a 00                	push   $0x0
  8033d8:	6a 0c                	push   $0xc
  8033da:	e8 cd fe ff ff       	call   8032ac <syscall>
  8033df:	83 c4 18             	add    $0x18,%esp
}
  8033e2:	c9                   	leave  
  8033e3:	c3                   	ret    

008033e4 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8033e4:	55                   	push   %ebp
  8033e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8033e7:	6a 00                	push   $0x0
  8033e9:	6a 00                	push   $0x0
  8033eb:	6a 00                	push   $0x0
  8033ed:	6a 00                	push   $0x0
  8033ef:	6a 00                	push   $0x0
  8033f1:	6a 0d                	push   $0xd
  8033f3:	e8 b4 fe ff ff       	call   8032ac <syscall>
  8033f8:	83 c4 18             	add    $0x18,%esp
}
  8033fb:	c9                   	leave  
  8033fc:	c3                   	ret    

008033fd <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8033fd:	55                   	push   %ebp
  8033fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803400:	6a 00                	push   $0x0
  803402:	6a 00                	push   $0x0
  803404:	6a 00                	push   $0x0
  803406:	6a 00                	push   $0x0
  803408:	6a 00                	push   $0x0
  80340a:	6a 0e                	push   $0xe
  80340c:	e8 9b fe ff ff       	call   8032ac <syscall>
  803411:	83 c4 18             	add    $0x18,%esp
}
  803414:	c9                   	leave  
  803415:	c3                   	ret    

00803416 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803416:	55                   	push   %ebp
  803417:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803419:	6a 00                	push   $0x0
  80341b:	6a 00                	push   $0x0
  80341d:	6a 00                	push   $0x0
  80341f:	6a 00                	push   $0x0
  803421:	6a 00                	push   $0x0
  803423:	6a 0f                	push   $0xf
  803425:	e8 82 fe ff ff       	call   8032ac <syscall>
  80342a:	83 c4 18             	add    $0x18,%esp
}
  80342d:	c9                   	leave  
  80342e:	c3                   	ret    

0080342f <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80342f:	55                   	push   %ebp
  803430:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803432:	6a 00                	push   $0x0
  803434:	6a 00                	push   $0x0
  803436:	6a 00                	push   $0x0
  803438:	6a 00                	push   $0x0
  80343a:	ff 75 08             	pushl  0x8(%ebp)
  80343d:	6a 10                	push   $0x10
  80343f:	e8 68 fe ff ff       	call   8032ac <syscall>
  803444:	83 c4 18             	add    $0x18,%esp
}
  803447:	c9                   	leave  
  803448:	c3                   	ret    

00803449 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803449:	55                   	push   %ebp
  80344a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80344c:	6a 00                	push   $0x0
  80344e:	6a 00                	push   $0x0
  803450:	6a 00                	push   $0x0
  803452:	6a 00                	push   $0x0
  803454:	6a 00                	push   $0x0
  803456:	6a 11                	push   $0x11
  803458:	e8 4f fe ff ff       	call   8032ac <syscall>
  80345d:	83 c4 18             	add    $0x18,%esp
}
  803460:	90                   	nop
  803461:	c9                   	leave  
  803462:	c3                   	ret    

00803463 <sys_cputc>:

void
sys_cputc(const char c)
{
  803463:	55                   	push   %ebp
  803464:	89 e5                	mov    %esp,%ebp
  803466:	83 ec 04             	sub    $0x4,%esp
  803469:	8b 45 08             	mov    0x8(%ebp),%eax
  80346c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80346f:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803473:	6a 00                	push   $0x0
  803475:	6a 00                	push   $0x0
  803477:	6a 00                	push   $0x0
  803479:	6a 00                	push   $0x0
  80347b:	50                   	push   %eax
  80347c:	6a 01                	push   $0x1
  80347e:	e8 29 fe ff ff       	call   8032ac <syscall>
  803483:	83 c4 18             	add    $0x18,%esp
}
  803486:	90                   	nop
  803487:	c9                   	leave  
  803488:	c3                   	ret    

00803489 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803489:	55                   	push   %ebp
  80348a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80348c:	6a 00                	push   $0x0
  80348e:	6a 00                	push   $0x0
  803490:	6a 00                	push   $0x0
  803492:	6a 00                	push   $0x0
  803494:	6a 00                	push   $0x0
  803496:	6a 14                	push   $0x14
  803498:	e8 0f fe ff ff       	call   8032ac <syscall>
  80349d:	83 c4 18             	add    $0x18,%esp
}
  8034a0:	90                   	nop
  8034a1:	c9                   	leave  
  8034a2:	c3                   	ret    

008034a3 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8034a3:	55                   	push   %ebp
  8034a4:	89 e5                	mov    %esp,%ebp
  8034a6:	83 ec 04             	sub    $0x4,%esp
  8034a9:	8b 45 10             	mov    0x10(%ebp),%eax
  8034ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8034af:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8034b2:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8034b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8034b9:	6a 00                	push   $0x0
  8034bb:	51                   	push   %ecx
  8034bc:	52                   	push   %edx
  8034bd:	ff 75 0c             	pushl  0xc(%ebp)
  8034c0:	50                   	push   %eax
  8034c1:	6a 15                	push   $0x15
  8034c3:	e8 e4 fd ff ff       	call   8032ac <syscall>
  8034c8:	83 c4 18             	add    $0x18,%esp
}
  8034cb:	c9                   	leave  
  8034cc:	c3                   	ret    

008034cd <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8034cd:	55                   	push   %ebp
  8034ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8034d0:	8b 55 10             	mov    0x10(%ebp),%edx
  8034d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8034d6:	6a 00                	push   $0x0
  8034d8:	6a 00                	push   $0x0
  8034da:	52                   	push   %edx
  8034db:	50                   	push   %eax
  8034dc:	ff 75 08             	pushl  0x8(%ebp)
  8034df:	6a 16                	push   $0x16
  8034e1:	e8 c6 fd ff ff       	call   8032ac <syscall>
  8034e6:	83 c4 18             	add    $0x18,%esp
}
  8034e9:	c9                   	leave  
  8034ea:	c3                   	ret    

008034eb <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8034eb:	55                   	push   %ebp
  8034ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8034ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8034f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f4:	6a 00                	push   $0x0
  8034f6:	6a 00                	push   $0x0
  8034f8:	6a 00                	push   $0x0
  8034fa:	52                   	push   %edx
  8034fb:	50                   	push   %eax
  8034fc:	6a 17                	push   $0x17
  8034fe:	e8 a9 fd ff ff       	call   8032ac <syscall>
  803503:	83 c4 18             	add    $0x18,%esp
}
  803506:	c9                   	leave  
  803507:	c3                   	ret    

00803508 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803508:	55                   	push   %ebp
  803509:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80350b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80350e:	8b 45 08             	mov    0x8(%ebp),%eax
  803511:	6a 00                	push   $0x0
  803513:	6a 00                	push   $0x0
  803515:	6a 00                	push   $0x0
  803517:	52                   	push   %edx
  803518:	50                   	push   %eax
  803519:	6a 18                	push   $0x18
  80351b:	e8 8c fd ff ff       	call   8032ac <syscall>
  803520:	83 c4 18             	add    $0x18,%esp
}
  803523:	c9                   	leave  
  803524:	c3                   	ret    

00803525 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803525:	55                   	push   %ebp
  803526:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803528:	8b 45 08             	mov    0x8(%ebp),%eax
  80352b:	6a 00                	push   $0x0
  80352d:	ff 75 14             	pushl  0x14(%ebp)
  803530:	ff 75 10             	pushl  0x10(%ebp)
  803533:	ff 75 0c             	pushl  0xc(%ebp)
  803536:	50                   	push   %eax
  803537:	6a 19                	push   $0x19
  803539:	e8 6e fd ff ff       	call   8032ac <syscall>
  80353e:	83 c4 18             	add    $0x18,%esp
}
  803541:	c9                   	leave  
  803542:	c3                   	ret    

00803543 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803543:	55                   	push   %ebp
  803544:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803546:	8b 45 08             	mov    0x8(%ebp),%eax
  803549:	6a 00                	push   $0x0
  80354b:	6a 00                	push   $0x0
  80354d:	6a 00                	push   $0x0
  80354f:	6a 00                	push   $0x0
  803551:	50                   	push   %eax
  803552:	6a 1a                	push   $0x1a
  803554:	e8 53 fd ff ff       	call   8032ac <syscall>
  803559:	83 c4 18             	add    $0x18,%esp
}
  80355c:	90                   	nop
  80355d:	c9                   	leave  
  80355e:	c3                   	ret    

0080355f <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80355f:	55                   	push   %ebp
  803560:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  803562:	8b 45 08             	mov    0x8(%ebp),%eax
  803565:	6a 00                	push   $0x0
  803567:	6a 00                	push   $0x0
  803569:	6a 00                	push   $0x0
  80356b:	6a 00                	push   $0x0
  80356d:	50                   	push   %eax
  80356e:	6a 1b                	push   $0x1b
  803570:	e8 37 fd ff ff       	call   8032ac <syscall>
  803575:	83 c4 18             	add    $0x18,%esp
}
  803578:	c9                   	leave  
  803579:	c3                   	ret    

0080357a <sys_getenvid>:

int32 sys_getenvid(void)
{
  80357a:	55                   	push   %ebp
  80357b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80357d:	6a 00                	push   $0x0
  80357f:	6a 00                	push   $0x0
  803581:	6a 00                	push   $0x0
  803583:	6a 00                	push   $0x0
  803585:	6a 00                	push   $0x0
  803587:	6a 05                	push   $0x5
  803589:	e8 1e fd ff ff       	call   8032ac <syscall>
  80358e:	83 c4 18             	add    $0x18,%esp
}
  803591:	c9                   	leave  
  803592:	c3                   	ret    

00803593 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803593:	55                   	push   %ebp
  803594:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803596:	6a 00                	push   $0x0
  803598:	6a 00                	push   $0x0
  80359a:	6a 00                	push   $0x0
  80359c:	6a 00                	push   $0x0
  80359e:	6a 00                	push   $0x0
  8035a0:	6a 06                	push   $0x6
  8035a2:	e8 05 fd ff ff       	call   8032ac <syscall>
  8035a7:	83 c4 18             	add    $0x18,%esp
}
  8035aa:	c9                   	leave  
  8035ab:	c3                   	ret    

008035ac <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8035ac:	55                   	push   %ebp
  8035ad:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8035af:	6a 00                	push   $0x0
  8035b1:	6a 00                	push   $0x0
  8035b3:	6a 00                	push   $0x0
  8035b5:	6a 00                	push   $0x0
  8035b7:	6a 00                	push   $0x0
  8035b9:	6a 07                	push   $0x7
  8035bb:	e8 ec fc ff ff       	call   8032ac <syscall>
  8035c0:	83 c4 18             	add    $0x18,%esp
}
  8035c3:	c9                   	leave  
  8035c4:	c3                   	ret    

008035c5 <sys_exit_env>:


void sys_exit_env(void)
{
  8035c5:	55                   	push   %ebp
  8035c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8035c8:	6a 00                	push   $0x0
  8035ca:	6a 00                	push   $0x0
  8035cc:	6a 00                	push   $0x0
  8035ce:	6a 00                	push   $0x0
  8035d0:	6a 00                	push   $0x0
  8035d2:	6a 1c                	push   $0x1c
  8035d4:	e8 d3 fc ff ff       	call   8032ac <syscall>
  8035d9:	83 c4 18             	add    $0x18,%esp
}
  8035dc:	90                   	nop
  8035dd:	c9                   	leave  
  8035de:	c3                   	ret    

008035df <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8035df:	55                   	push   %ebp
  8035e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8035e2:	6a 00                	push   $0x0
  8035e4:	6a 00                	push   $0x0
  8035e6:	ff 75 10             	pushl  0x10(%ebp)
  8035e9:	ff 75 0c             	pushl  0xc(%ebp)
  8035ec:	ff 75 08             	pushl  0x8(%ebp)
  8035ef:	6a 13                	push   $0x13
  8035f1:	e8 b6 fc ff ff       	call   8032ac <syscall>
  8035f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8035f9:	90                   	nop
}
  8035fa:	c9                   	leave  
  8035fb:	c3                   	ret    

008035fc <sys_rcr2>:
uint32 sys_rcr2()
{
  8035fc:	55                   	push   %ebp
  8035fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8035ff:	6a 00                	push   $0x0
  803601:	6a 00                	push   $0x0
  803603:	6a 00                	push   $0x0
  803605:	6a 00                	push   $0x0
  803607:	6a 00                	push   $0x0
  803609:	6a 1e                	push   $0x1e
  80360b:	e8 9c fc ff ff       	call   8032ac <syscall>
  803610:	83 c4 18             	add    $0x18,%esp
}
  803613:	c9                   	leave  
  803614:	c3                   	ret    

00803615 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803615:	55                   	push   %ebp
  803616:	89 e5                	mov    %esp,%ebp
  803618:	83 ec 04             	sub    $0x4,%esp
  80361b:	8b 45 08             	mov    0x8(%ebp),%eax
  80361e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803621:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803625:	6a 00                	push   $0x0
  803627:	6a 00                	push   $0x0
  803629:	6a 00                	push   $0x0
  80362b:	6a 00                	push   $0x0
  80362d:	50                   	push   %eax
  80362e:	6a 1f                	push   $0x1f
  803630:	e8 77 fc ff ff       	call   8032ac <syscall>
  803635:	83 c4 18             	add    $0x18,%esp
	return ;
  803638:	90                   	nop
}
  803639:	c9                   	leave  
  80363a:	c3                   	ret    

0080363b <rsttst>:
void rsttst()
{
  80363b:	55                   	push   %ebp
  80363c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80363e:	6a 00                	push   $0x0
  803640:	6a 00                	push   $0x0
  803642:	6a 00                	push   $0x0
  803644:	6a 00                	push   $0x0
  803646:	6a 00                	push   $0x0
  803648:	6a 21                	push   $0x21
  80364a:	e8 5d fc ff ff       	call   8032ac <syscall>
  80364f:	83 c4 18             	add    $0x18,%esp
	return ;
  803652:	90                   	nop
}
  803653:	c9                   	leave  
  803654:	c3                   	ret    

00803655 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803655:	55                   	push   %ebp
  803656:	89 e5                	mov    %esp,%ebp
  803658:	83 ec 04             	sub    $0x4,%esp
  80365b:	8b 45 14             	mov    0x14(%ebp),%eax
  80365e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  803661:	8b 55 18             	mov    0x18(%ebp),%edx
  803664:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803668:	52                   	push   %edx
  803669:	50                   	push   %eax
  80366a:	ff 75 10             	pushl  0x10(%ebp)
  80366d:	ff 75 0c             	pushl  0xc(%ebp)
  803670:	ff 75 08             	pushl  0x8(%ebp)
  803673:	6a 20                	push   $0x20
  803675:	e8 32 fc ff ff       	call   8032ac <syscall>
  80367a:	83 c4 18             	add    $0x18,%esp
	return ;
  80367d:	90                   	nop
}
  80367e:	c9                   	leave  
  80367f:	c3                   	ret    

00803680 <chktst>:
void chktst(uint32 n)
{
  803680:	55                   	push   %ebp
  803681:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803683:	6a 00                	push   $0x0
  803685:	6a 00                	push   $0x0
  803687:	6a 00                	push   $0x0
  803689:	6a 00                	push   $0x0
  80368b:	ff 75 08             	pushl  0x8(%ebp)
  80368e:	6a 22                	push   $0x22
  803690:	e8 17 fc ff ff       	call   8032ac <syscall>
  803695:	83 c4 18             	add    $0x18,%esp
	return ;
  803698:	90                   	nop
}
  803699:	c9                   	leave  
  80369a:	c3                   	ret    

0080369b <inctst>:

void inctst()
{
  80369b:	55                   	push   %ebp
  80369c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80369e:	6a 00                	push   $0x0
  8036a0:	6a 00                	push   $0x0
  8036a2:	6a 00                	push   $0x0
  8036a4:	6a 00                	push   $0x0
  8036a6:	6a 00                	push   $0x0
  8036a8:	6a 23                	push   $0x23
  8036aa:	e8 fd fb ff ff       	call   8032ac <syscall>
  8036af:	83 c4 18             	add    $0x18,%esp
	return ;
  8036b2:	90                   	nop
}
  8036b3:	c9                   	leave  
  8036b4:	c3                   	ret    

008036b5 <gettst>:
uint32 gettst()
{
  8036b5:	55                   	push   %ebp
  8036b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8036b8:	6a 00                	push   $0x0
  8036ba:	6a 00                	push   $0x0
  8036bc:	6a 00                	push   $0x0
  8036be:	6a 00                	push   $0x0
  8036c0:	6a 00                	push   $0x0
  8036c2:	6a 24                	push   $0x24
  8036c4:	e8 e3 fb ff ff       	call   8032ac <syscall>
  8036c9:	83 c4 18             	add    $0x18,%esp
}
  8036cc:	c9                   	leave  
  8036cd:	c3                   	ret    

008036ce <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8036ce:	55                   	push   %ebp
  8036cf:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8036d1:	6a 00                	push   $0x0
  8036d3:	6a 00                	push   $0x0
  8036d5:	6a 00                	push   $0x0
  8036d7:	6a 00                	push   $0x0
  8036d9:	6a 00                	push   $0x0
  8036db:	6a 25                	push   $0x25
  8036dd:	e8 ca fb ff ff       	call   8032ac <syscall>
  8036e2:	83 c4 18             	add    $0x18,%esp
  8036e5:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  8036ea:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  8036ef:	c9                   	leave  
  8036f0:	c3                   	ret    

008036f1 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8036f1:	55                   	push   %ebp
  8036f2:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8036f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f7:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8036fc:	6a 00                	push   $0x0
  8036fe:	6a 00                	push   $0x0
  803700:	6a 00                	push   $0x0
  803702:	6a 00                	push   $0x0
  803704:	ff 75 08             	pushl  0x8(%ebp)
  803707:	6a 26                	push   $0x26
  803709:	e8 9e fb ff ff       	call   8032ac <syscall>
  80370e:	83 c4 18             	add    $0x18,%esp
	return ;
  803711:	90                   	nop
}
  803712:	c9                   	leave  
  803713:	c3                   	ret    

00803714 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803714:	55                   	push   %ebp
  803715:	89 e5                	mov    %esp,%ebp
  803717:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803718:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80371b:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80371e:	8b 55 0c             	mov    0xc(%ebp),%edx
  803721:	8b 45 08             	mov    0x8(%ebp),%eax
  803724:	6a 00                	push   $0x0
  803726:	53                   	push   %ebx
  803727:	51                   	push   %ecx
  803728:	52                   	push   %edx
  803729:	50                   	push   %eax
  80372a:	6a 27                	push   $0x27
  80372c:	e8 7b fb ff ff       	call   8032ac <syscall>
  803731:	83 c4 18             	add    $0x18,%esp
}
  803734:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803737:	c9                   	leave  
  803738:	c3                   	ret    

00803739 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803739:	55                   	push   %ebp
  80373a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80373c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80373f:	8b 45 08             	mov    0x8(%ebp),%eax
  803742:	6a 00                	push   $0x0
  803744:	6a 00                	push   $0x0
  803746:	6a 00                	push   $0x0
  803748:	52                   	push   %edx
  803749:	50                   	push   %eax
  80374a:	6a 28                	push   $0x28
  80374c:	e8 5b fb ff ff       	call   8032ac <syscall>
  803751:	83 c4 18             	add    $0x18,%esp
}
  803754:	c9                   	leave  
  803755:	c3                   	ret    

00803756 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803756:	55                   	push   %ebp
  803757:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803759:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80375c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80375f:	8b 45 08             	mov    0x8(%ebp),%eax
  803762:	6a 00                	push   $0x0
  803764:	51                   	push   %ecx
  803765:	ff 75 10             	pushl  0x10(%ebp)
  803768:	52                   	push   %edx
  803769:	50                   	push   %eax
  80376a:	6a 29                	push   $0x29
  80376c:	e8 3b fb ff ff       	call   8032ac <syscall>
  803771:	83 c4 18             	add    $0x18,%esp
}
  803774:	c9                   	leave  
  803775:	c3                   	ret    

00803776 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803776:	55                   	push   %ebp
  803777:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803779:	6a 00                	push   $0x0
  80377b:	6a 00                	push   $0x0
  80377d:	ff 75 10             	pushl  0x10(%ebp)
  803780:	ff 75 0c             	pushl  0xc(%ebp)
  803783:	ff 75 08             	pushl  0x8(%ebp)
  803786:	6a 12                	push   $0x12
  803788:	e8 1f fb ff ff       	call   8032ac <syscall>
  80378d:	83 c4 18             	add    $0x18,%esp
	return ;
  803790:	90                   	nop
}
  803791:	c9                   	leave  
  803792:	c3                   	ret    

00803793 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803793:	55                   	push   %ebp
  803794:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803796:	8b 55 0c             	mov    0xc(%ebp),%edx
  803799:	8b 45 08             	mov    0x8(%ebp),%eax
  80379c:	6a 00                	push   $0x0
  80379e:	6a 00                	push   $0x0
  8037a0:	6a 00                	push   $0x0
  8037a2:	52                   	push   %edx
  8037a3:	50                   	push   %eax
  8037a4:	6a 2a                	push   $0x2a
  8037a6:	e8 01 fb ff ff       	call   8032ac <syscall>
  8037ab:	83 c4 18             	add    $0x18,%esp
	return;
  8037ae:	90                   	nop
}
  8037af:	c9                   	leave  
  8037b0:	c3                   	ret    

008037b1 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8037b1:	55                   	push   %ebp
  8037b2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8037b4:	6a 00                	push   $0x0
  8037b6:	6a 00                	push   $0x0
  8037b8:	6a 00                	push   $0x0
  8037ba:	6a 00                	push   $0x0
  8037bc:	6a 00                	push   $0x0
  8037be:	6a 2b                	push   $0x2b
  8037c0:	e8 e7 fa ff ff       	call   8032ac <syscall>
  8037c5:	83 c4 18             	add    $0x18,%esp
}
  8037c8:	c9                   	leave  
  8037c9:	c3                   	ret    

008037ca <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8037ca:	55                   	push   %ebp
  8037cb:	89 e5                	mov    %esp,%ebp
  8037cd:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8037d0:	83 ec 04             	sub    $0x4,%esp
  8037d3:	68 98 58 80 00       	push   $0x805898
  8037d8:	68 0a 01 00 00       	push   $0x10a
  8037dd:	68 a8 58 80 00       	push   $0x8058a8
  8037e2:	e8 ea e7 ff ff       	call   801fd1 <_panic>

008037e7 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8037e7:	55                   	push   %ebp
  8037e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8037ea:	6a 00                	push   $0x0
  8037ec:	6a 00                	push   $0x0
  8037ee:	6a 00                	push   $0x0
  8037f0:	ff 75 0c             	pushl  0xc(%ebp)
  8037f3:	ff 75 08             	pushl  0x8(%ebp)
  8037f6:	6a 33                	push   $0x33
  8037f8:	e8 af fa ff ff       	call   8032ac <syscall>
  8037fd:	83 c4 18             	add    $0x18,%esp
	return;
  803800:	90                   	nop
}
  803801:	c9                   	leave  
  803802:	c3                   	ret    

00803803 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803803:	55                   	push   %ebp
  803804:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803806:	6a 00                	push   $0x0
  803808:	6a 00                	push   $0x0
  80380a:	6a 00                	push   $0x0
  80380c:	ff 75 0c             	pushl  0xc(%ebp)
  80380f:	ff 75 08             	pushl  0x8(%ebp)
  803812:	6a 34                	push   $0x34
  803814:	e8 93 fa ff ff       	call   8032ac <syscall>
  803819:	83 c4 18             	add    $0x18,%esp
	return ;
  80381c:	90                   	nop
}
  80381d:	c9                   	leave  
  80381e:	c3                   	ret    

0080381f <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80381f:	55                   	push   %ebp
  803820:	89 e5                	mov    %esp,%ebp
  803822:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803825:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80382c:	eb 36                	jmp    803864 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80382e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803831:	c1 e0 04             	shl    $0x4,%eax
  803834:	05 60 62 94 00       	add    $0x946260,%eax
  803839:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80383f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803842:	c1 e0 04             	shl    $0x4,%eax
  803845:	05 64 62 94 00       	add    $0x946264,%eax
  80384a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803850:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803853:	c1 e0 04             	shl    $0x4,%eax
  803856:	05 6c 62 94 00       	add    $0x94626c,%eax
  80385b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803861:	ff 45 fc             	incl   -0x4(%ebp)
  803864:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803868:	7e c4                	jle    80382e <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80386a:	90                   	nop
  80386b:	c9                   	leave  
  80386c:	c3                   	ret    

0080386d <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80386d:	55                   	push   %ebp
  80386e:	89 e5                	mov    %esp,%ebp
  803870:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803873:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80387a:	eb 24                	jmp    8038a0 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80387c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80387f:	c1 e0 04             	shl    $0x4,%eax
  803882:	05 6c 62 94 00       	add    $0x94626c,%eax
  803887:	8b 00                	mov    (%eax),%eax
  803889:	83 ec 04             	sub    $0x4,%esp
  80388c:	50                   	push   %eax
  80388d:	ff 75 f4             	pushl  -0xc(%ebp)
  803890:	68 b8 58 80 00       	push   $0x8058b8
  803895:	e8 05 ea ff ff       	call   80229f <cprintf>
  80389a:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80389d:	ff 45 f4             	incl   -0xc(%ebp)
  8038a0:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8038a4:	7e d6                	jle    80387c <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8038a6:	90                   	nop
  8038a7:	c9                   	leave  
  8038a8:	c3                   	ret    

008038a9 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8038a9:	55                   	push   %ebp
  8038aa:	89 e5                	mov    %esp,%ebp
  8038ac:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8038af:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8038b3:	75 07                	jne    8038bc <get_block_size+0x13>
			return 0;
  8038b5:	b8 00 00 00 00       	mov    $0x0,%eax
  8038ba:	eb 1c                	jmp    8038d8 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8038bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8038bf:	83 e8 0a             	sub    $0xa,%eax
  8038c2:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8038c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8038c8:	8a 00                	mov    (%eax),%al
  8038ca:	0f b6 c0             	movzbl %al,%eax
  8038cd:	ba 01 00 00 00       	mov    $0x1,%edx
  8038d2:	88 c1                	mov    %al,%cl
  8038d4:	d3 e2                	shl    %cl,%edx
  8038d6:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8038d8:	c9                   	leave  
  8038d9:	c3                   	ret    

008038da <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8038da:	55                   	push   %ebp
  8038db:	89 e5                	mov    %esp,%ebp
  8038dd:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8038e0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8038e4:	75 0a                	jne    8038f0 <alloc_block+0x16>
			return NULL;
  8038e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8038eb:	e9 b7 02 00 00       	jmp    803ba7 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8038f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8038f3:	83 c0 0a             	add    $0xa,%eax
  8038f6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8038f9:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803900:	eb 03                	jmp    803905 <alloc_block+0x2b>
		{
			target_level++;
  803902:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803905:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803908:	ba 01 00 00 00       	mov    $0x1,%edx
  80390d:	88 c1                	mov    %al,%cl
  80390f:	d3 e2                	shl    %cl,%edx
  803911:	89 d0                	mov    %edx,%eax
  803913:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803916:	72 ea                	jb     803902 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803918:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  80391c:	7e 0a                	jle    803928 <alloc_block+0x4e>
			return NULL;
  80391e:	b8 00 00 00 00       	mov    $0x0,%eax
  803923:	e9 7f 02 00 00       	jmp    803ba7 <alloc_block+0x2cd>

		int current_level = target_level;
  803928:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80392b:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80392e:	eb 03                	jmp    803933 <alloc_block+0x59>
		{
			current_level++;
  803930:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803933:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803937:	7f 11                	jg     80394a <alloc_block+0x70>
  803939:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80393c:	c1 e0 04             	shl    $0x4,%eax
  80393f:	05 60 62 94 00       	add    $0x946260,%eax
  803944:	8b 00                	mov    (%eax),%eax
  803946:	85 c0                	test   %eax,%eax
  803948:	74 e6                	je     803930 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  80394a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80394e:	0f 8e 94 00 00 00    	jle    8039e8 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803954:	e8 6a f8 ff ff       	call   8031c3 <create_buddy_space>
  803959:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  80395c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803960:	75 0a                	jne    80396c <alloc_block+0x92>
				return NULL;
  803962:	b8 00 00 00 00       	mov    $0x0,%eax
  803967:	e9 3b 02 00 00       	jmp    803ba7 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  80396c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80396f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  803972:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803975:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803978:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80397b:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80397f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803983:	75 14                	jne    803999 <alloc_block+0xbf>
  803985:	83 ec 04             	sub    $0x4,%esp
  803988:	68 c8 58 80 00       	push   $0x8058c8
  80398d:	6a 5b                	push   $0x5b
  80398f:	68 eb 58 80 00       	push   $0x8058eb
  803994:	e8 38 e6 ff ff       	call   801fd1 <_panic>
  803999:	8b 15 10 63 94 00    	mov    0x946310,%edx
  80399f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039a2:	89 50 02             	mov    %edx,0x2(%eax)
  8039a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039a8:	8b 40 02             	mov    0x2(%eax),%eax
  8039ab:	85 c0                	test   %eax,%eax
  8039ad:	74 0d                	je     8039bc <alloc_block+0xe2>
  8039af:	a1 10 63 94 00       	mov    0x946310,%eax
  8039b4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8039b7:	89 50 06             	mov    %edx,0x6(%eax)
  8039ba:	eb 08                	jmp    8039c4 <alloc_block+0xea>
  8039bc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039bf:	a3 14 63 94 00       	mov    %eax,0x946314
  8039c4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039c7:	a3 10 63 94 00       	mov    %eax,0x946310
  8039cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8039cf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8039d6:	a1 1c 63 94 00       	mov    0x94631c,%eax
  8039db:	40                   	inc    %eax
  8039dc:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  8039e1:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8039e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039eb:	c1 e0 04             	shl    $0x4,%eax
  8039ee:	05 60 62 94 00       	add    $0x946260,%eax
  8039f3:	8b 00                	mov    (%eax),%eax
  8039f5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8039f8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8039fc:	75 14                	jne    803a12 <alloc_block+0x138>
  8039fe:	83 ec 04             	sub    $0x4,%esp
  803a01:	68 03 59 80 00       	push   $0x805903
  803a06:	6a 60                	push   $0x60
  803a08:	68 eb 58 80 00       	push   $0x8058eb
  803a0d:	e8 bf e5 ff ff       	call   801fd1 <_panic>
  803a12:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a15:	8b 40 02             	mov    0x2(%eax),%eax
  803a18:	85 c0                	test   %eax,%eax
  803a1a:	74 11                	je     803a2d <alloc_block+0x153>
  803a1c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a1f:	8b 40 02             	mov    0x2(%eax),%eax
  803a22:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803a25:	8b 52 06             	mov    0x6(%edx),%edx
  803a28:	89 50 06             	mov    %edx,0x6(%eax)
  803a2b:	eb 14                	jmp    803a41 <alloc_block+0x167>
  803a2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a30:	8b 40 06             	mov    0x6(%eax),%eax
  803a33:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803a36:	c1 e2 04             	shl    $0x4,%edx
  803a39:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803a3f:	89 02                	mov    %eax,(%edx)
  803a41:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a44:	8b 40 06             	mov    0x6(%eax),%eax
  803a47:	85 c0                	test   %eax,%eax
  803a49:	74 11                	je     803a5c <alloc_block+0x182>
  803a4b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a4e:	8b 40 06             	mov    0x6(%eax),%eax
  803a51:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803a54:	8b 52 02             	mov    0x2(%edx),%edx
  803a57:	89 50 02             	mov    %edx,0x2(%eax)
  803a5a:	eb 14                	jmp    803a70 <alloc_block+0x196>
  803a5c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a5f:	8b 40 02             	mov    0x2(%eax),%eax
  803a62:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803a65:	c1 e2 04             	shl    $0x4,%edx
  803a68:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803a6e:	89 02                	mov    %eax,(%edx)
  803a70:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a73:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803a7a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a7d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803a84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a87:	c1 e0 04             	shl    $0x4,%eax
  803a8a:	05 6c 62 94 00       	add    $0x94626c,%eax
  803a8f:	8b 00                	mov    (%eax),%eax
  803a91:	8d 50 ff             	lea    -0x1(%eax),%edx
  803a94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a97:	c1 e0 04             	shl    $0x4,%eax
  803a9a:	05 6c 62 94 00       	add    $0x94626c,%eax
  803a9f:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  803aa1:	e9 de 00 00 00       	jmp    803b84 <alloc_block+0x2aa>
		{
			current_level--;
  803aa6:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  803aa9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803aac:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  803aaf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ab2:	ba 01 00 00 00       	mov    $0x1,%edx
  803ab7:	88 c1                	mov    %al,%cl
  803ab9:	d3 e2                	shl    %cl,%edx
  803abb:	89 d0                	mov    %edx,%eax
  803abd:	89 c2                	mov    %eax,%edx
  803abf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803ac2:	01 d0                	add    %edx,%eax
  803ac4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803ac7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803aca:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  803acd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ad0:	88 c2                	mov    %al,%dl
  803ad2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ad5:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803ad7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ada:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  803ade:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ae1:	88 c2                	mov    %al,%dl
  803ae3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ae6:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803ae8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803aeb:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  803aef:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803af3:	75 14                	jne    803b09 <alloc_block+0x22f>
  803af5:	83 ec 04             	sub    $0x4,%esp
  803af8:	68 c8 58 80 00       	push   $0x8058c8
  803afd:	6a 70                	push   $0x70
  803aff:	68 eb 58 80 00       	push   $0x8058eb
  803b04:	e8 c8 e4 ff ff       	call   801fd1 <_panic>
  803b09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b0c:	c1 e0 04             	shl    $0x4,%eax
  803b0f:	05 60 62 94 00       	add    $0x946260,%eax
  803b14:	8b 10                	mov    (%eax),%edx
  803b16:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b19:	89 50 02             	mov    %edx,0x2(%eax)
  803b1c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b1f:	8b 40 02             	mov    0x2(%eax),%eax
  803b22:	85 c0                	test   %eax,%eax
  803b24:	74 15                	je     803b3b <alloc_block+0x261>
  803b26:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b29:	c1 e0 04             	shl    $0x4,%eax
  803b2c:	05 60 62 94 00       	add    $0x946260,%eax
  803b31:	8b 00                	mov    (%eax),%eax
  803b33:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803b36:	89 50 06             	mov    %edx,0x6(%eax)
  803b39:	eb 11                	jmp    803b4c <alloc_block+0x272>
  803b3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b3e:	c1 e0 04             	shl    $0x4,%eax
  803b41:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803b47:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b4a:	89 02                	mov    %eax,(%edx)
  803b4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b4f:	c1 e0 04             	shl    $0x4,%eax
  803b52:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803b58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b5b:	89 02                	mov    %eax,(%edx)
  803b5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b60:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803b67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b6a:	c1 e0 04             	shl    $0x4,%eax
  803b6d:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b72:	8b 00                	mov    (%eax),%eax
  803b74:	8d 50 01             	lea    0x1(%eax),%edx
  803b77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b7a:	c1 e0 04             	shl    $0x4,%eax
  803b7d:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b82:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  803b84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b87:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803b8a:	0f 8f 16 ff ff ff    	jg     803aa6 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  803b90:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b93:	88 c2                	mov    %al,%dl
  803b95:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803b98:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  803b9a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803b9d:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  803ba1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ba4:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  803ba7:	c9                   	leave  
  803ba8:	c3                   	ret    

00803ba9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803ba9:	55                   	push   %ebp
  803baa:	89 e5                	mov    %esp,%ebp
  803bac:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803baf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803bb3:	0f 84 6e 03 00 00    	je     803f27 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803bb9:	8b 45 08             	mov    0x8(%ebp),%eax
  803bbc:	83 e8 0a             	sub    $0xa,%eax
  803bbf:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  803bc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bc5:	8a 40 01             	mov    0x1(%eax),%al
  803bc8:	84 c0                	test   %al,%al
  803bca:	0f 85 5a 03 00 00    	jne    803f2a <free_block+0x381>
			return;

		int current_level = block->level;
  803bd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bd3:	8a 00                	mov    (%eax),%al
  803bd5:	0f b6 c0             	movzbl %al,%eax
  803bd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  803bdb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803bde:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  803be2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803be5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  803be8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803beb:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803bee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803bf1:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803bf6:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  803bf9:	e9 34 01 00 00       	jmp    803d32 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  803bfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803c01:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803c04:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803c07:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c0a:	ba 01 00 00 00       	mov    $0x1,%edx
  803c0f:	88 c1                	mov    %al,%cl
  803c11:	d3 e2                	shl    %cl,%edx
  803c13:	89 d0                	mov    %edx,%eax
  803c15:	33 45 e0             	xor    -0x20(%ebp),%eax
  803c18:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803c1b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803c1e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c21:	01 d0                	add    %edx,%eax
  803c23:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803c26:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803c29:	05 00 10 00 00       	add    $0x1000,%eax
  803c2e:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803c31:	0f 86 07 01 00 00    	jbe    803d3e <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803c37:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803c3a:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  803c3d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c40:	8a 40 01             	mov    0x1(%eax),%al
  803c43:	84 c0                	test   %al,%al
  803c45:	0f 84 f4 00 00 00    	je     803d3f <free_block+0x196>
  803c4b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c4e:	8a 00                	mov    (%eax),%al
  803c50:	0f b6 c0             	movzbl %al,%eax
  803c53:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803c56:	0f 85 e3 00 00 00    	jne    803d3f <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803c5c:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803c60:	75 17                	jne    803c79 <free_block+0xd0>
  803c62:	83 ec 04             	sub    $0x4,%esp
  803c65:	68 03 59 80 00       	push   $0x805903
  803c6a:	68 9f 00 00 00       	push   $0x9f
  803c6f:	68 eb 58 80 00       	push   $0x8058eb
  803c74:	e8 58 e3 ff ff       	call   801fd1 <_panic>
  803c79:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c7c:	8b 40 02             	mov    0x2(%eax),%eax
  803c7f:	85 c0                	test   %eax,%eax
  803c81:	74 11                	je     803c94 <free_block+0xeb>
  803c83:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c86:	8b 40 02             	mov    0x2(%eax),%eax
  803c89:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c8c:	8b 52 06             	mov    0x6(%edx),%edx
  803c8f:	89 50 06             	mov    %edx,0x6(%eax)
  803c92:	eb 14                	jmp    803ca8 <free_block+0xff>
  803c94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c97:	8b 40 06             	mov    0x6(%eax),%eax
  803c9a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803c9d:	c1 e2 04             	shl    $0x4,%edx
  803ca0:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803ca6:	89 02                	mov    %eax,(%edx)
  803ca8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cab:	8b 40 06             	mov    0x6(%eax),%eax
  803cae:	85 c0                	test   %eax,%eax
  803cb0:	74 11                	je     803cc3 <free_block+0x11a>
  803cb2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cb5:	8b 40 06             	mov    0x6(%eax),%eax
  803cb8:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803cbb:	8b 52 02             	mov    0x2(%edx),%edx
  803cbe:	89 50 02             	mov    %edx,0x2(%eax)
  803cc1:	eb 14                	jmp    803cd7 <free_block+0x12e>
  803cc3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cc6:	8b 40 02             	mov    0x2(%eax),%eax
  803cc9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803ccc:	c1 e2 04             	shl    $0x4,%edx
  803ccf:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803cd5:	89 02                	mov    %eax,(%edx)
  803cd7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cda:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803ce1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ce4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803ceb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cee:	c1 e0 04             	shl    $0x4,%eax
  803cf1:	05 6c 62 94 00       	add    $0x94626c,%eax
  803cf6:	8b 00                	mov    (%eax),%eax
  803cf8:	8d 50 ff             	lea    -0x1(%eax),%edx
  803cfb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cfe:	c1 e0 04             	shl    $0x4,%eax
  803d01:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d06:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803d08:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803d0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d0e:	39 c2                	cmp    %eax,%edx
  803d10:	73 06                	jae    803d18 <free_block+0x16f>
				{
					block = buddy;
  803d12:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803d15:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803d18:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803d1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d1e:	88 c2                	mov    %al,%dl
  803d20:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d23:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803d25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d28:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803d2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d2f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803d32:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803d36:	0f 8e c2 fe ff ff    	jle    803bfe <free_block+0x55>
  803d3c:	eb 01                	jmp    803d3f <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  803d3e:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  803d3f:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803d43:	0f 85 44 01 00 00    	jne    803e8d <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803d49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d4c:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803d4f:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803d52:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803d55:	80 f4 08             	xor    $0x8,%ah
  803d58:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803d5b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803d5e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803d61:	01 d0                	add    %edx,%eax
  803d63:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803d66:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803d69:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803d6c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d6f:	8a 40 01             	mov    0x1(%eax),%al
  803d72:	84 c0                	test   %al,%al
  803d74:	0f 84 a9 00 00 00    	je     803e23 <free_block+0x27a>
  803d7a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d7d:	8a 00                	mov    (%eax),%al
  803d7f:	3c 0b                	cmp    $0xb,%al
  803d81:	0f 85 9c 00 00 00    	jne    803e23 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  803d87:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803d8b:	75 17                	jne    803da4 <free_block+0x1fb>
  803d8d:	83 ec 04             	sub    $0x4,%esp
  803d90:	68 03 59 80 00       	push   $0x805903
  803d95:	68 bb 00 00 00       	push   $0xbb
  803d9a:	68 eb 58 80 00       	push   $0x8058eb
  803d9f:	e8 2d e2 ff ff       	call   801fd1 <_panic>
  803da4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803da7:	8b 40 02             	mov    0x2(%eax),%eax
  803daa:	85 c0                	test   %eax,%eax
  803dac:	74 11                	je     803dbf <free_block+0x216>
  803dae:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803db1:	8b 40 02             	mov    0x2(%eax),%eax
  803db4:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803db7:	8b 52 06             	mov    0x6(%edx),%edx
  803dba:	89 50 06             	mov    %edx,0x6(%eax)
  803dbd:	eb 0b                	jmp    803dca <free_block+0x221>
  803dbf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803dc2:	8b 40 06             	mov    0x6(%eax),%eax
  803dc5:	a3 14 63 94 00       	mov    %eax,0x946314
  803dca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803dcd:	8b 40 06             	mov    0x6(%eax),%eax
  803dd0:	85 c0                	test   %eax,%eax
  803dd2:	74 11                	je     803de5 <free_block+0x23c>
  803dd4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803dd7:	8b 40 06             	mov    0x6(%eax),%eax
  803dda:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803ddd:	8b 52 02             	mov    0x2(%edx),%edx
  803de0:	89 50 02             	mov    %edx,0x2(%eax)
  803de3:	eb 0b                	jmp    803df0 <free_block+0x247>
  803de5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803de8:	8b 40 02             	mov    0x2(%eax),%eax
  803deb:	a3 10 63 94 00       	mov    %eax,0x946310
  803df0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803df3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803dfa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803dfd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e04:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803e09:	48                   	dec    %eax
  803e0a:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  803e0f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803e12:	83 ec 0c             	sub    $0xc,%esp
  803e15:	50                   	push   %eax
  803e16:	e8 c2 f3 ff ff       	call   8031dd <delete_buddy_space>
  803e1b:	83 c4 10             	add    $0x10,%esp
  803e1e:	e9 08 01 00 00       	jmp    803f2b <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803e23:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803e27:	75 17                	jne    803e40 <free_block+0x297>
  803e29:	83 ec 04             	sub    $0x4,%esp
  803e2c:	68 24 59 80 00       	push   $0x805924
  803e31:	68 c0 00 00 00       	push   $0xc0
  803e36:	68 eb 58 80 00       	push   $0x8058eb
  803e3b:	e8 91 e1 ff ff       	call   801fd1 <_panic>
  803e40:	8b 15 14 63 94 00    	mov    0x946314,%edx
  803e46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e49:	89 50 06             	mov    %edx,0x6(%eax)
  803e4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e4f:	8b 40 06             	mov    0x6(%eax),%eax
  803e52:	85 c0                	test   %eax,%eax
  803e54:	74 0d                	je     803e63 <free_block+0x2ba>
  803e56:	a1 14 63 94 00       	mov    0x946314,%eax
  803e5b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803e5e:	89 50 02             	mov    %edx,0x2(%eax)
  803e61:	eb 08                	jmp    803e6b <free_block+0x2c2>
  803e63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e66:	a3 10 63 94 00       	mov    %eax,0x946310
  803e6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e6e:	a3 14 63 94 00       	mov    %eax,0x946314
  803e73:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e76:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e7d:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803e82:	40                   	inc    %eax
  803e83:	a3 1c 63 94 00       	mov    %eax,0x94631c
  803e88:	e9 9e 00 00 00       	jmp    803f2b <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  803e8d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803e91:	75 17                	jne    803eaa <free_block+0x301>
  803e93:	83 ec 04             	sub    $0x4,%esp
  803e96:	68 24 59 80 00       	push   $0x805924
  803e9b:	68 c5 00 00 00       	push   $0xc5
  803ea0:	68 eb 58 80 00       	push   $0x8058eb
  803ea5:	e8 27 e1 ff ff       	call   801fd1 <_panic>
  803eaa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ead:	c1 e0 04             	shl    $0x4,%eax
  803eb0:	05 64 62 94 00       	add    $0x946264,%eax
  803eb5:	8b 10                	mov    (%eax),%edx
  803eb7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803eba:	89 50 06             	mov    %edx,0x6(%eax)
  803ebd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ec0:	8b 40 06             	mov    0x6(%eax),%eax
  803ec3:	85 c0                	test   %eax,%eax
  803ec5:	74 15                	je     803edc <free_block+0x333>
  803ec7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803eca:	c1 e0 04             	shl    $0x4,%eax
  803ecd:	05 64 62 94 00       	add    $0x946264,%eax
  803ed2:	8b 00                	mov    (%eax),%eax
  803ed4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ed7:	89 50 02             	mov    %edx,0x2(%eax)
  803eda:	eb 11                	jmp    803eed <free_block+0x344>
  803edc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803edf:	c1 e0 04             	shl    $0x4,%eax
  803ee2:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803ee8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803eeb:	89 02                	mov    %eax,(%edx)
  803eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ef0:	c1 e0 04             	shl    $0x4,%eax
  803ef3:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803ef9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803efc:	89 02                	mov    %eax,(%edx)
  803efe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803f01:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f08:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f0b:	c1 e0 04             	shl    $0x4,%eax
  803f0e:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f13:	8b 00                	mov    (%eax),%eax
  803f15:	8d 50 01             	lea    0x1(%eax),%edx
  803f18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803f1b:	c1 e0 04             	shl    $0x4,%eax
  803f1e:	05 6c 62 94 00       	add    $0x94626c,%eax
  803f23:	89 10                	mov    %edx,(%eax)
  803f25:	eb 04                	jmp    803f2b <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803f27:	90                   	nop
  803f28:	eb 01                	jmp    803f2b <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803f2a:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803f2b:	c9                   	leave  
  803f2c:	c3                   	ret    

00803f2d <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803f2d:	55                   	push   %ebp
  803f2e:	89 e5                	mov    %esp,%ebp
  803f30:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803f33:	83 ec 04             	sub    $0x4,%esp
  803f36:	68 48 59 80 00       	push   $0x805948
  803f3b:	68 d6 00 00 00       	push   $0xd6
  803f40:	68 eb 58 80 00       	push   $0x8058eb
  803f45:	e8 87 e0 ff ff       	call   801fd1 <_panic>
  803f4a:	66 90                	xchg   %ax,%ax

00803f4c <__udivdi3>:
  803f4c:	55                   	push   %ebp
  803f4d:	57                   	push   %edi
  803f4e:	56                   	push   %esi
  803f4f:	53                   	push   %ebx
  803f50:	83 ec 1c             	sub    $0x1c,%esp
  803f53:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803f57:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803f5b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803f5f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803f63:	89 ca                	mov    %ecx,%edx
  803f65:	89 f8                	mov    %edi,%eax
  803f67:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803f6b:	85 f6                	test   %esi,%esi
  803f6d:	75 2d                	jne    803f9c <__udivdi3+0x50>
  803f6f:	39 cf                	cmp    %ecx,%edi
  803f71:	77 65                	ja     803fd8 <__udivdi3+0x8c>
  803f73:	89 fd                	mov    %edi,%ebp
  803f75:	85 ff                	test   %edi,%edi
  803f77:	75 0b                	jne    803f84 <__udivdi3+0x38>
  803f79:	b8 01 00 00 00       	mov    $0x1,%eax
  803f7e:	31 d2                	xor    %edx,%edx
  803f80:	f7 f7                	div    %edi
  803f82:	89 c5                	mov    %eax,%ebp
  803f84:	31 d2                	xor    %edx,%edx
  803f86:	89 c8                	mov    %ecx,%eax
  803f88:	f7 f5                	div    %ebp
  803f8a:	89 c1                	mov    %eax,%ecx
  803f8c:	89 d8                	mov    %ebx,%eax
  803f8e:	f7 f5                	div    %ebp
  803f90:	89 cf                	mov    %ecx,%edi
  803f92:	89 fa                	mov    %edi,%edx
  803f94:	83 c4 1c             	add    $0x1c,%esp
  803f97:	5b                   	pop    %ebx
  803f98:	5e                   	pop    %esi
  803f99:	5f                   	pop    %edi
  803f9a:	5d                   	pop    %ebp
  803f9b:	c3                   	ret    
  803f9c:	39 ce                	cmp    %ecx,%esi
  803f9e:	77 28                	ja     803fc8 <__udivdi3+0x7c>
  803fa0:	0f bd fe             	bsr    %esi,%edi
  803fa3:	83 f7 1f             	xor    $0x1f,%edi
  803fa6:	75 40                	jne    803fe8 <__udivdi3+0x9c>
  803fa8:	39 ce                	cmp    %ecx,%esi
  803faa:	72 0a                	jb     803fb6 <__udivdi3+0x6a>
  803fac:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803fb0:	0f 87 9e 00 00 00    	ja     804054 <__udivdi3+0x108>
  803fb6:	b8 01 00 00 00       	mov    $0x1,%eax
  803fbb:	89 fa                	mov    %edi,%edx
  803fbd:	83 c4 1c             	add    $0x1c,%esp
  803fc0:	5b                   	pop    %ebx
  803fc1:	5e                   	pop    %esi
  803fc2:	5f                   	pop    %edi
  803fc3:	5d                   	pop    %ebp
  803fc4:	c3                   	ret    
  803fc5:	8d 76 00             	lea    0x0(%esi),%esi
  803fc8:	31 ff                	xor    %edi,%edi
  803fca:	31 c0                	xor    %eax,%eax
  803fcc:	89 fa                	mov    %edi,%edx
  803fce:	83 c4 1c             	add    $0x1c,%esp
  803fd1:	5b                   	pop    %ebx
  803fd2:	5e                   	pop    %esi
  803fd3:	5f                   	pop    %edi
  803fd4:	5d                   	pop    %ebp
  803fd5:	c3                   	ret    
  803fd6:	66 90                	xchg   %ax,%ax
  803fd8:	89 d8                	mov    %ebx,%eax
  803fda:	f7 f7                	div    %edi
  803fdc:	31 ff                	xor    %edi,%edi
  803fde:	89 fa                	mov    %edi,%edx
  803fe0:	83 c4 1c             	add    $0x1c,%esp
  803fe3:	5b                   	pop    %ebx
  803fe4:	5e                   	pop    %esi
  803fe5:	5f                   	pop    %edi
  803fe6:	5d                   	pop    %ebp
  803fe7:	c3                   	ret    
  803fe8:	bd 20 00 00 00       	mov    $0x20,%ebp
  803fed:	89 eb                	mov    %ebp,%ebx
  803fef:	29 fb                	sub    %edi,%ebx
  803ff1:	89 f9                	mov    %edi,%ecx
  803ff3:	d3 e6                	shl    %cl,%esi
  803ff5:	89 c5                	mov    %eax,%ebp
  803ff7:	88 d9                	mov    %bl,%cl
  803ff9:	d3 ed                	shr    %cl,%ebp
  803ffb:	89 e9                	mov    %ebp,%ecx
  803ffd:	09 f1                	or     %esi,%ecx
  803fff:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804003:	89 f9                	mov    %edi,%ecx
  804005:	d3 e0                	shl    %cl,%eax
  804007:	89 c5                	mov    %eax,%ebp
  804009:	89 d6                	mov    %edx,%esi
  80400b:	88 d9                	mov    %bl,%cl
  80400d:	d3 ee                	shr    %cl,%esi
  80400f:	89 f9                	mov    %edi,%ecx
  804011:	d3 e2                	shl    %cl,%edx
  804013:	8b 44 24 08          	mov    0x8(%esp),%eax
  804017:	88 d9                	mov    %bl,%cl
  804019:	d3 e8                	shr    %cl,%eax
  80401b:	09 c2                	or     %eax,%edx
  80401d:	89 d0                	mov    %edx,%eax
  80401f:	89 f2                	mov    %esi,%edx
  804021:	f7 74 24 0c          	divl   0xc(%esp)
  804025:	89 d6                	mov    %edx,%esi
  804027:	89 c3                	mov    %eax,%ebx
  804029:	f7 e5                	mul    %ebp
  80402b:	39 d6                	cmp    %edx,%esi
  80402d:	72 19                	jb     804048 <__udivdi3+0xfc>
  80402f:	74 0b                	je     80403c <__udivdi3+0xf0>
  804031:	89 d8                	mov    %ebx,%eax
  804033:	31 ff                	xor    %edi,%edi
  804035:	e9 58 ff ff ff       	jmp    803f92 <__udivdi3+0x46>
  80403a:	66 90                	xchg   %ax,%ax
  80403c:	8b 54 24 08          	mov    0x8(%esp),%edx
  804040:	89 f9                	mov    %edi,%ecx
  804042:	d3 e2                	shl    %cl,%edx
  804044:	39 c2                	cmp    %eax,%edx
  804046:	73 e9                	jae    804031 <__udivdi3+0xe5>
  804048:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80404b:	31 ff                	xor    %edi,%edi
  80404d:	e9 40 ff ff ff       	jmp    803f92 <__udivdi3+0x46>
  804052:	66 90                	xchg   %ax,%ax
  804054:	31 c0                	xor    %eax,%eax
  804056:	e9 37 ff ff ff       	jmp    803f92 <__udivdi3+0x46>
  80405b:	90                   	nop

0080405c <__umoddi3>:
  80405c:	55                   	push   %ebp
  80405d:	57                   	push   %edi
  80405e:	56                   	push   %esi
  80405f:	53                   	push   %ebx
  804060:	83 ec 1c             	sub    $0x1c,%esp
  804063:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  804067:	8b 74 24 34          	mov    0x34(%esp),%esi
  80406b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80406f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804073:	89 44 24 0c          	mov    %eax,0xc(%esp)
  804077:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80407b:	89 f3                	mov    %esi,%ebx
  80407d:	89 fa                	mov    %edi,%edx
  80407f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804083:	89 34 24             	mov    %esi,(%esp)
  804086:	85 c0                	test   %eax,%eax
  804088:	75 1a                	jne    8040a4 <__umoddi3+0x48>
  80408a:	39 f7                	cmp    %esi,%edi
  80408c:	0f 86 a2 00 00 00    	jbe    804134 <__umoddi3+0xd8>
  804092:	89 c8                	mov    %ecx,%eax
  804094:	89 f2                	mov    %esi,%edx
  804096:	f7 f7                	div    %edi
  804098:	89 d0                	mov    %edx,%eax
  80409a:	31 d2                	xor    %edx,%edx
  80409c:	83 c4 1c             	add    $0x1c,%esp
  80409f:	5b                   	pop    %ebx
  8040a0:	5e                   	pop    %esi
  8040a1:	5f                   	pop    %edi
  8040a2:	5d                   	pop    %ebp
  8040a3:	c3                   	ret    
  8040a4:	39 f0                	cmp    %esi,%eax
  8040a6:	0f 87 ac 00 00 00    	ja     804158 <__umoddi3+0xfc>
  8040ac:	0f bd e8             	bsr    %eax,%ebp
  8040af:	83 f5 1f             	xor    $0x1f,%ebp
  8040b2:	0f 84 ac 00 00 00    	je     804164 <__umoddi3+0x108>
  8040b8:	bf 20 00 00 00       	mov    $0x20,%edi
  8040bd:	29 ef                	sub    %ebp,%edi
  8040bf:	89 fe                	mov    %edi,%esi
  8040c1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8040c5:	89 e9                	mov    %ebp,%ecx
  8040c7:	d3 e0                	shl    %cl,%eax
  8040c9:	89 d7                	mov    %edx,%edi
  8040cb:	89 f1                	mov    %esi,%ecx
  8040cd:	d3 ef                	shr    %cl,%edi
  8040cf:	09 c7                	or     %eax,%edi
  8040d1:	89 e9                	mov    %ebp,%ecx
  8040d3:	d3 e2                	shl    %cl,%edx
  8040d5:	89 14 24             	mov    %edx,(%esp)
  8040d8:	89 d8                	mov    %ebx,%eax
  8040da:	d3 e0                	shl    %cl,%eax
  8040dc:	89 c2                	mov    %eax,%edx
  8040de:	8b 44 24 08          	mov    0x8(%esp),%eax
  8040e2:	d3 e0                	shl    %cl,%eax
  8040e4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8040e8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8040ec:	89 f1                	mov    %esi,%ecx
  8040ee:	d3 e8                	shr    %cl,%eax
  8040f0:	09 d0                	or     %edx,%eax
  8040f2:	d3 eb                	shr    %cl,%ebx
  8040f4:	89 da                	mov    %ebx,%edx
  8040f6:	f7 f7                	div    %edi
  8040f8:	89 d3                	mov    %edx,%ebx
  8040fa:	f7 24 24             	mull   (%esp)
  8040fd:	89 c6                	mov    %eax,%esi
  8040ff:	89 d1                	mov    %edx,%ecx
  804101:	39 d3                	cmp    %edx,%ebx
  804103:	0f 82 87 00 00 00    	jb     804190 <__umoddi3+0x134>
  804109:	0f 84 91 00 00 00    	je     8041a0 <__umoddi3+0x144>
  80410f:	8b 54 24 04          	mov    0x4(%esp),%edx
  804113:	29 f2                	sub    %esi,%edx
  804115:	19 cb                	sbb    %ecx,%ebx
  804117:	89 d8                	mov    %ebx,%eax
  804119:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80411d:	d3 e0                	shl    %cl,%eax
  80411f:	89 e9                	mov    %ebp,%ecx
  804121:	d3 ea                	shr    %cl,%edx
  804123:	09 d0                	or     %edx,%eax
  804125:	89 e9                	mov    %ebp,%ecx
  804127:	d3 eb                	shr    %cl,%ebx
  804129:	89 da                	mov    %ebx,%edx
  80412b:	83 c4 1c             	add    $0x1c,%esp
  80412e:	5b                   	pop    %ebx
  80412f:	5e                   	pop    %esi
  804130:	5f                   	pop    %edi
  804131:	5d                   	pop    %ebp
  804132:	c3                   	ret    
  804133:	90                   	nop
  804134:	89 fd                	mov    %edi,%ebp
  804136:	85 ff                	test   %edi,%edi
  804138:	75 0b                	jne    804145 <__umoddi3+0xe9>
  80413a:	b8 01 00 00 00       	mov    $0x1,%eax
  80413f:	31 d2                	xor    %edx,%edx
  804141:	f7 f7                	div    %edi
  804143:	89 c5                	mov    %eax,%ebp
  804145:	89 f0                	mov    %esi,%eax
  804147:	31 d2                	xor    %edx,%edx
  804149:	f7 f5                	div    %ebp
  80414b:	89 c8                	mov    %ecx,%eax
  80414d:	f7 f5                	div    %ebp
  80414f:	89 d0                	mov    %edx,%eax
  804151:	e9 44 ff ff ff       	jmp    80409a <__umoddi3+0x3e>
  804156:	66 90                	xchg   %ax,%ax
  804158:	89 c8                	mov    %ecx,%eax
  80415a:	89 f2                	mov    %esi,%edx
  80415c:	83 c4 1c             	add    $0x1c,%esp
  80415f:	5b                   	pop    %ebx
  804160:	5e                   	pop    %esi
  804161:	5f                   	pop    %edi
  804162:	5d                   	pop    %ebp
  804163:	c3                   	ret    
  804164:	3b 04 24             	cmp    (%esp),%eax
  804167:	72 06                	jb     80416f <__umoddi3+0x113>
  804169:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80416d:	77 0f                	ja     80417e <__umoddi3+0x122>
  80416f:	89 f2                	mov    %esi,%edx
  804171:	29 f9                	sub    %edi,%ecx
  804173:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  804177:	89 14 24             	mov    %edx,(%esp)
  80417a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80417e:	8b 44 24 04          	mov    0x4(%esp),%eax
  804182:	8b 14 24             	mov    (%esp),%edx
  804185:	83 c4 1c             	add    $0x1c,%esp
  804188:	5b                   	pop    %ebx
  804189:	5e                   	pop    %esi
  80418a:	5f                   	pop    %edi
  80418b:	5d                   	pop    %ebp
  80418c:	c3                   	ret    
  80418d:	8d 76 00             	lea    0x0(%esi),%esi
  804190:	2b 04 24             	sub    (%esp),%eax
  804193:	19 fa                	sbb    %edi,%edx
  804195:	89 d1                	mov    %edx,%ecx
  804197:	89 c6                	mov    %eax,%esi
  804199:	e9 71 ff ff ff       	jmp    80410f <__umoddi3+0xb3>
  80419e:	66 90                	xchg   %ax,%ax
  8041a0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8041a4:	72 ea                	jb     804190 <__umoddi3+0x134>
  8041a6:	89 d9                	mov    %ebx,%ecx
  8041a8:	e9 62 ff ff ff       	jmp    80410f <__umoddi3+0xb3>
