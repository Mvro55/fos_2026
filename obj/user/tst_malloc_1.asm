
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
  800067:	e8 5c 2f 00 00       	call   802fc8 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 9f 2f 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 2d 2d 00 00       	call   802df4 <malloc>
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
  8000df:	e8 e4 2e 00 00       	call   802fc8 <sys_calculate_free_frames>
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
  800125:	68 c0 3d 80 00       	push   $0x803dc0
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 98 1d 00 00       	call   801ec9 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 da 2e 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 3c 3e 80 00       	push   $0x803e3c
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
  800174:	e8 4f 2e 00 00       	call   802fc8 <sys_calculate_free_frames>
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
  8001b9:	e8 0a 2e 00 00       	call   802fc8 <sys_calculate_free_frames>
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
  8001f8:	68 b4 3e 80 00       	push   $0x803eb4
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 c5 1c 00 00       	call   801ec9 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 07 2e 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 40 3f 80 00       	push   $0x803f40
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
  800270:	e8 de 30 00 00       	call   803353 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 b8 3f 80 00       	push   $0x803fb8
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
  8002ae:	e8 15 2d 00 00       	call   802fc8 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 58 2d 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 51 2b 00 00       	call   802e22 <free>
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
  8002fc:	e8 12 2d 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 f0 3f 80 00       	push   $0x803ff0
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
  8003b4:	68 3c 40 80 00       	push   $0x80403c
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
  8003d8:	e8 76 2f 00 00       	call   803353 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 78 40 80 00       	push   $0x804078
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
  800414:	68 b0 40 80 00       	push   $0x8040b0
  800419:	6a 03                	push   $0x3
  80041b:	e8 a9 1a 00 00       	call   801ec9 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 c7 29 00 00       	call   802df4 <malloc>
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
  800479:	68 fc 40 80 00       	push   $0x8040fc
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
  800542:	68 2c 41 80 00       	push   $0x80412c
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
  80061c:	68 2c 41 80 00       	push   $0x80412c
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
  8006f6:	68 2c 41 80 00       	push   $0x80412c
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
  8007d0:	68 2c 41 80 00       	push   $0x80412c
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
  8008aa:	68 2c 41 80 00       	push   $0x80412c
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
  800984:	68 2c 41 80 00       	push   $0x80412c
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
  800a82:	68 2c 41 80 00       	push   $0x80412c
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
  800b80:	68 2c 41 80 00       	push   $0x80412c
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
  800c7e:	68 2c 41 80 00       	push   $0x80412c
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
  800d7c:	68 2c 41 80 00       	push   $0x80412c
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
  800e69:	68 2c 41 80 00       	push   $0x80412c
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
  800f56:	68 2c 41 80 00       	push   $0x80412c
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
  801043:	68 2c 41 80 00       	push   $0x80412c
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
  801066:	68 7e 41 80 00       	push   $0x80417e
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
  801086:	e8 3d 1f 00 00       	call   802fc8 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 7d 1f 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 2e 1d 00 00       	call   802df4 <malloc>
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
  8010f0:	68 9c 41 80 00       	push   $0x80419c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 cd 0d 00 00       	call   801ec9 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 0f 1f 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 d8 41 80 00       	push   $0x8041d8
  801121:	6a 0c                	push   $0xc
  801123:	e8 a1 0d 00 00       	call   801ec9 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 98 1e 00 00       	call   802fc8 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 48 42 80 00       	push   $0x804248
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
  80117e:	e8 71 1c 00 00       	call   802df4 <malloc>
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
  801225:	68 90 42 80 00       	push   $0x804290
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
  801256:	e8 f8 20 00 00       	call   803353 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 f0 42 80 00       	push   $0x8042f0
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
  8012b7:	e8 0c 1d 00 00       	call   802fc8 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 4f 1d 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 34 43 80 00       	push   $0x804334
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
  801339:	68 6c 43 80 00       	push   $0x80436c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 8b 43 80 00       	push   $0x80438b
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
  801391:	68 a8 43 80 00       	push   $0x8043a8
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 8b 43 80 00       	push   $0x80438b
  8013a0:	e8 29 08 00 00       	call   801bce <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 c8 43 80 00       	push   $0x8043c8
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
  8013e3:	68 20 44 80 00       	push   $0x804420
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
  801420:	68 6c 44 80 00       	push   $0x80446c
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
  80149f:	68 ac 44 80 00       	push   $0x8044ac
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
  80155a:	68 04 45 80 00       	push   $0x804504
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
  8015fe:	68 2b 45 80 00       	push   $0x80452b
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
  80162b:	68 40 45 80 00       	push   $0x804540
  801630:	6a 03                	push   $0x3
  801632:	e8 92 08 00 00       	call   801ec9 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 c6 19 00 00       	call   803013 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 6c 45 80 00       	push   $0x80456c
  801667:	6a 0c                	push   $0xc
  801669:	e8 5b 08 00 00       	call   801ec9 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 4f 19 00 00       	call   802fc8 <sys_calculate_free_frames>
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
  8016cd:	68 d8 45 80 00       	push   $0x8045d8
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
  80171f:	68 30 46 80 00       	push   $0x804630
  801724:	6a 1a                	push   $0x1a
  801726:	68 5d 46 80 00       	push   $0x80465d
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
  801741:	68 71 46 80 00       	push   $0x804671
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
  8017b1:	68 90 46 80 00       	push   $0x804690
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
  80182f:	68 b8 46 80 00       	push   $0x8046b8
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
  801866:	68 f0 46 80 00       	push   $0x8046f0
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
  801906:	68 0c 47 80 00       	push   $0x80470c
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
  80193d:	68 4c 47 80 00       	push   $0x80474c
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
  80195e:	e8 2d 18 00 00       	call   803190 <sys_getenvindex>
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
  8019cf:	bb 03 49 80 00       	mov    $0x804903,%ebx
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
  801a07:	e8 84 19 00 00       	call   803390 <sys_utilities>
  801a0c:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801a0f:	e8 04 15 00 00       	call   802f18 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801a14:	83 ec 0c             	sub    $0xc,%esp
  801a17:	68 a0 47 80 00       	push   $0x8047a0
  801a1c:	e8 7b 04 00 00       	call   801e9c <cprintf>
  801a21:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801a24:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801a27:	85 c0                	test   %eax,%eax
  801a29:	74 58                	je     801a83 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801a2b:	e8 7e 19 00 00       	call   8033ae <sys_get_optimal_num_faults>
  801a30:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801a33:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801a39:	bb 67 49 80 00       	mov    $0x804967,%ebx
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
  801a66:	e8 25 19 00 00       	call   803390 <sys_utilities>
  801a6b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801a6e:	83 ec 08             	sub    $0x8,%esp
  801a71:	ff 75 dc             	pushl  -0x24(%ebp)
  801a74:	68 c8 47 80 00       	push   $0x8047c8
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
  801a9e:	68 ec 47 80 00       	push   $0x8047ec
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
  801acf:	68 18 48 80 00       	push   $0x804818
  801ad4:	e8 c3 03 00 00       	call   801e9c <cprintf>
  801ad9:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801adc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae1:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801ae7:	83 ec 08             	sub    $0x8,%esp
  801aea:	50                   	push   %eax
  801aeb:	68 75 48 80 00       	push   $0x804875
  801af0:	e8 a7 03 00 00       	call   801e9c <cprintf>
  801af5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801af8:	83 ec 0c             	sub    $0xc,%esp
  801afb:	68 8e 48 80 00       	push   $0x80488e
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
  801b29:	68 aa 48 80 00       	push   $0x8048aa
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
  801b42:	68 b9 48 80 00       	push   $0x8048b9
  801b47:	e8 50 03 00 00       	call   801e9c <cprintf>
  801b4c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801b4f:	a1 38 62 94 00       	mov    0x946238,%eax
  801b54:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801b5a:	83 ec 08             	sub    $0x8,%esp
  801b5d:	50                   	push   %eax
  801b5e:	68 c0 48 80 00       	push   $0x8048c0
  801b63:	e8 34 03 00 00       	call   801e9c <cprintf>
  801b68:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801b6b:	a1 38 62 94 00       	mov    0x946238,%eax
  801b70:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801b76:	83 ec 08             	sub    $0x8,%esp
  801b79:	50                   	push   %eax
  801b7a:	68 e0 48 80 00       	push   $0x8048e0
  801b7f:	e8 18 03 00 00       	call   801e9c <cprintf>
  801b84:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801b87:	83 ec 0c             	sub    $0xc,%esp
  801b8a:	68 a0 47 80 00       	push   $0x8047a0
  801b8f:	e8 08 03 00 00       	call   801e9c <cprintf>
  801b94:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801b97:	e8 96 13 00 00       	call   802f32 <sys_unlock_cons>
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
  801bb5:	e8 a2 15 00 00       	call   80315c <sys_destroy_env>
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
  801bc6:	e8 f7 15 00 00       	call   8031c2 <sys_exit_env>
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
  801bef:	68 cc 49 80 00       	push   $0x8049cc
  801bf4:	e8 a3 02 00 00       	call   801e9c <cprintf>
  801bf9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801bfc:	a1 04 60 80 00       	mov    0x806004,%eax
  801c01:	83 ec 0c             	sub    $0xc,%esp
  801c04:	ff 75 0c             	pushl  0xc(%ebp)
  801c07:	ff 75 08             	pushl  0x8(%ebp)
  801c0a:	50                   	push   %eax
  801c0b:	68 d4 49 80 00       	push   $0x8049d4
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
  801c31:	68 fc 49 80 00       	push   $0x8049fc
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
  801c60:	68 00 4a 80 00       	push   $0x804a00
  801c65:	6a 26                	push   $0x26
  801c67:	68 4c 4a 80 00       	push   $0x804a4c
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
  801d35:	68 58 4a 80 00       	push   $0x804a58
  801d3a:	6a 3a                	push   $0x3a
  801d3c:	68 4c 4a 80 00       	push   $0x804a4c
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
  801da8:	68 ac 4a 80 00       	push   $0x804aac
  801dad:	6a 44                	push   $0x44
  801daf:	68 4c 4a 80 00       	push   $0x804a4c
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
  801e07:	e8 c8 10 00 00       	call   802ed4 <sys_cputs>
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
  801e85:	e8 4a 10 00 00       	call   802ed4 <sys_cputs>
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
  801f14:	e8 ff 0f 00 00       	call   802f18 <sys_lock_cons>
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
  801f34:	e8 f9 0f 00 00       	call   802f32 <sys_unlock_cons>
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
  801f7e:	e8 c5 1b 00 00       	call   803b48 <__udivdi3>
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
  801fce:	e8 85 1c 00 00       	call   803c58 <__umoddi3>
  801fd3:	83 c4 10             	add    $0x10,%esp
  801fd6:	05 14 4d 80 00       	add    $0x804d14,%eax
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
  802129:	8b 04 85 38 4d 80 00 	mov    0x804d38(,%eax,4),%eax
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
  80220a:	8b 34 9d 80 4b 80 00 	mov    0x804b80(,%ebx,4),%esi
  802211:	85 f6                	test   %esi,%esi
  802213:	75 19                	jne    80222e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  802215:	53                   	push   %ebx
  802216:	68 25 4d 80 00       	push   $0x804d25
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
  80222f:	68 2e 4d 80 00       	push   $0x804d2e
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
  80225c:	be 31 4d 80 00       	mov    $0x804d31,%esi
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
  802d90:	e8 87 06 00 00       	call   80341c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802d95:	e8 31 05 00 00       	call   8032cb <sys_get_uheap_strategy>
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
  802dc3:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  802dc6:	83 ec 04             	sub    $0x4,%esp
  802dc9:	68 a8 4e 80 00       	push   $0x804ea8
  802dce:	6a 25                	push   $0x25
  802dd0:	68 d9 4e 80 00       	push   $0x804ed9
  802dd5:	e8 f4 ed ff ff       	call   801bce <_panic>

00802dda <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802dda:	55                   	push   %ebp
  802ddb:	89 e5                	mov    %esp,%ebp
  802ddd:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  802de0:	83 ec 04             	sub    $0x4,%esp
  802de3:	68 e8 4e 80 00       	push   $0x804ee8
  802de8:	6a 2f                	push   $0x2f
  802dea:	68 d9 4e 80 00       	push   $0x804ed9
  802def:	e8 da ed ff ff       	call   801bce <_panic>

00802df4 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802df4:	55                   	push   %ebp
  802df5:	89 e5                	mov    %esp,%ebp
  802df7:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802dfa:	e8 82 ff ff ff       	call   802d81 <uheap_init>
	if (size == 0) return NULL ;
  802dff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e03:	75 07                	jne    802e0c <malloc+0x18>
  802e05:	b8 00 00 00 00       	mov    $0x0,%eax
  802e0a:	eb 14                	jmp    802e20 <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  802e0c:	83 ec 04             	sub    $0x4,%esp
  802e0f:	68 1c 4f 80 00       	push   $0x804f1c
  802e14:	6a 43                	push   $0x43
  802e16:	68 d9 4e 80 00       	push   $0x804ed9
  802e1b:	e8 ae ed ff ff       	call   801bce <_panic>
}
  802e20:	c9                   	leave  
  802e21:	c3                   	ret    

00802e22 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802e22:	55                   	push   %ebp
  802e23:	89 e5                	mov    %esp,%ebp
  802e25:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  802e28:	83 ec 04             	sub    $0x4,%esp
  802e2b:	68 44 4f 80 00       	push   $0x804f44
  802e30:	6a 4e                	push   $0x4e
  802e32:	68 d9 4e 80 00       	push   $0x804ed9
  802e37:	e8 92 ed ff ff       	call   801bce <_panic>

00802e3c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802e3c:	55                   	push   %ebp
  802e3d:	89 e5                	mov    %esp,%ebp
  802e3f:	83 ec 18             	sub    $0x18,%esp
  802e42:	8b 45 10             	mov    0x10(%ebp),%eax
  802e45:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802e48:	e8 34 ff ff ff       	call   802d81 <uheap_init>
	if (size == 0) return NULL ;
  802e4d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e51:	75 07                	jne    802e5a <smalloc+0x1e>
  802e53:	b8 00 00 00 00       	mov    $0x0,%eax
  802e58:	eb 14                	jmp    802e6e <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802e5a:	83 ec 04             	sub    $0x4,%esp
  802e5d:	68 68 4f 80 00       	push   $0x804f68
  802e62:	6a 5f                	push   $0x5f
  802e64:	68 d9 4e 80 00       	push   $0x804ed9
  802e69:	e8 60 ed ff ff       	call   801bce <_panic>
}
  802e6e:	c9                   	leave  
  802e6f:	c3                   	ret    

00802e70 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802e70:	55                   	push   %ebp
  802e71:	89 e5                	mov    %esp,%ebp
  802e73:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802e76:	e8 06 ff ff ff       	call   802d81 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  802e7b:	83 ec 04             	sub    $0x4,%esp
  802e7e:	68 90 4f 80 00       	push   $0x804f90
  802e83:	6a 6f                	push   $0x6f
  802e85:	68 d9 4e 80 00       	push   $0x804ed9
  802e8a:	e8 3f ed ff ff       	call   801bce <_panic>

00802e8f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802e8f:	55                   	push   %ebp
  802e90:	89 e5                	mov    %esp,%ebp
  802e92:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802e95:	83 ec 04             	sub    $0x4,%esp
  802e98:	68 b4 4f 80 00       	push   $0x804fb4
  802e9d:	6a 7e                	push   $0x7e
  802e9f:	68 d9 4e 80 00       	push   $0x804ed9
  802ea4:	e8 25 ed ff ff       	call   801bce <_panic>

00802ea9 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802ea9:	55                   	push   %ebp
  802eaa:	89 e5                	mov    %esp,%ebp
  802eac:	57                   	push   %edi
  802ead:	56                   	push   %esi
  802eae:	53                   	push   %ebx
  802eaf:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  802eb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  802eb8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802ebb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802ebe:	8b 7d 18             	mov    0x18(%ebp),%edi
  802ec1:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802ec4:	cd 30                	int    $0x30
  802ec6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802ec9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802ecc:	83 c4 10             	add    $0x10,%esp
  802ecf:	5b                   	pop    %ebx
  802ed0:	5e                   	pop    %esi
  802ed1:	5f                   	pop    %edi
  802ed2:	5d                   	pop    %ebp
  802ed3:	c3                   	ret    

00802ed4 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802ed4:	55                   	push   %ebp
  802ed5:	89 e5                	mov    %esp,%ebp
  802ed7:	83 ec 04             	sub    $0x4,%esp
  802eda:	8b 45 10             	mov    0x10(%ebp),%eax
  802edd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802ee0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802ee3:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  802eea:	6a 00                	push   $0x0
  802eec:	51                   	push   %ecx
  802eed:	52                   	push   %edx
  802eee:	ff 75 0c             	pushl  0xc(%ebp)
  802ef1:	50                   	push   %eax
  802ef2:	6a 00                	push   $0x0
  802ef4:	e8 b0 ff ff ff       	call   802ea9 <syscall>
  802ef9:	83 c4 18             	add    $0x18,%esp
}
  802efc:	90                   	nop
  802efd:	c9                   	leave  
  802efe:	c3                   	ret    

00802eff <sys_cgetc>:

int
sys_cgetc(void)
{
  802eff:	55                   	push   %ebp
  802f00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802f02:	6a 00                	push   $0x0
  802f04:	6a 00                	push   $0x0
  802f06:	6a 00                	push   $0x0
  802f08:	6a 00                	push   $0x0
  802f0a:	6a 00                	push   $0x0
  802f0c:	6a 02                	push   $0x2
  802f0e:	e8 96 ff ff ff       	call   802ea9 <syscall>
  802f13:	83 c4 18             	add    $0x18,%esp
}
  802f16:	c9                   	leave  
  802f17:	c3                   	ret    

00802f18 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802f18:	55                   	push   %ebp
  802f19:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802f1b:	6a 00                	push   $0x0
  802f1d:	6a 00                	push   $0x0
  802f1f:	6a 00                	push   $0x0
  802f21:	6a 00                	push   $0x0
  802f23:	6a 00                	push   $0x0
  802f25:	6a 03                	push   $0x3
  802f27:	e8 7d ff ff ff       	call   802ea9 <syscall>
  802f2c:	83 c4 18             	add    $0x18,%esp
}
  802f2f:	90                   	nop
  802f30:	c9                   	leave  
  802f31:	c3                   	ret    

00802f32 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802f32:	55                   	push   %ebp
  802f33:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802f35:	6a 00                	push   $0x0
  802f37:	6a 00                	push   $0x0
  802f39:	6a 00                	push   $0x0
  802f3b:	6a 00                	push   $0x0
  802f3d:	6a 00                	push   $0x0
  802f3f:	6a 04                	push   $0x4
  802f41:	e8 63 ff ff ff       	call   802ea9 <syscall>
  802f46:	83 c4 18             	add    $0x18,%esp
}
  802f49:	90                   	nop
  802f4a:	c9                   	leave  
  802f4b:	c3                   	ret    

00802f4c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802f4c:	55                   	push   %ebp
  802f4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802f4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f52:	8b 45 08             	mov    0x8(%ebp),%eax
  802f55:	6a 00                	push   $0x0
  802f57:	6a 00                	push   $0x0
  802f59:	6a 00                	push   $0x0
  802f5b:	52                   	push   %edx
  802f5c:	50                   	push   %eax
  802f5d:	6a 08                	push   $0x8
  802f5f:	e8 45 ff ff ff       	call   802ea9 <syscall>
  802f64:	83 c4 18             	add    $0x18,%esp
}
  802f67:	c9                   	leave  
  802f68:	c3                   	ret    

00802f69 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802f69:	55                   	push   %ebp
  802f6a:	89 e5                	mov    %esp,%ebp
  802f6c:	56                   	push   %esi
  802f6d:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802f6e:	8b 75 18             	mov    0x18(%ebp),%esi
  802f71:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802f74:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802f77:	8b 55 0c             	mov    0xc(%ebp),%edx
  802f7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f7d:	56                   	push   %esi
  802f7e:	53                   	push   %ebx
  802f7f:	51                   	push   %ecx
  802f80:	52                   	push   %edx
  802f81:	50                   	push   %eax
  802f82:	6a 09                	push   $0x9
  802f84:	e8 20 ff ff ff       	call   802ea9 <syscall>
  802f89:	83 c4 18             	add    $0x18,%esp
}
  802f8c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802f8f:	5b                   	pop    %ebx
  802f90:	5e                   	pop    %esi
  802f91:	5d                   	pop    %ebp
  802f92:	c3                   	ret    

00802f93 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802f93:	55                   	push   %ebp
  802f94:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802f96:	6a 00                	push   $0x0
  802f98:	6a 00                	push   $0x0
  802f9a:	6a 00                	push   $0x0
  802f9c:	6a 00                	push   $0x0
  802f9e:	ff 75 08             	pushl  0x8(%ebp)
  802fa1:	6a 0a                	push   $0xa
  802fa3:	e8 01 ff ff ff       	call   802ea9 <syscall>
  802fa8:	83 c4 18             	add    $0x18,%esp
}
  802fab:	c9                   	leave  
  802fac:	c3                   	ret    

00802fad <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802fad:	55                   	push   %ebp
  802fae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802fb0:	6a 00                	push   $0x0
  802fb2:	6a 00                	push   $0x0
  802fb4:	6a 00                	push   $0x0
  802fb6:	ff 75 0c             	pushl  0xc(%ebp)
  802fb9:	ff 75 08             	pushl  0x8(%ebp)
  802fbc:	6a 0b                	push   $0xb
  802fbe:	e8 e6 fe ff ff       	call   802ea9 <syscall>
  802fc3:	83 c4 18             	add    $0x18,%esp
}
  802fc6:	c9                   	leave  
  802fc7:	c3                   	ret    

00802fc8 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802fc8:	55                   	push   %ebp
  802fc9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802fcb:	6a 00                	push   $0x0
  802fcd:	6a 00                	push   $0x0
  802fcf:	6a 00                	push   $0x0
  802fd1:	6a 00                	push   $0x0
  802fd3:	6a 00                	push   $0x0
  802fd5:	6a 0c                	push   $0xc
  802fd7:	e8 cd fe ff ff       	call   802ea9 <syscall>
  802fdc:	83 c4 18             	add    $0x18,%esp
}
  802fdf:	c9                   	leave  
  802fe0:	c3                   	ret    

00802fe1 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802fe1:	55                   	push   %ebp
  802fe2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802fe4:	6a 00                	push   $0x0
  802fe6:	6a 00                	push   $0x0
  802fe8:	6a 00                	push   $0x0
  802fea:	6a 00                	push   $0x0
  802fec:	6a 00                	push   $0x0
  802fee:	6a 0d                	push   $0xd
  802ff0:	e8 b4 fe ff ff       	call   802ea9 <syscall>
  802ff5:	83 c4 18             	add    $0x18,%esp
}
  802ff8:	c9                   	leave  
  802ff9:	c3                   	ret    

00802ffa <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802ffa:	55                   	push   %ebp
  802ffb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802ffd:	6a 00                	push   $0x0
  802fff:	6a 00                	push   $0x0
  803001:	6a 00                	push   $0x0
  803003:	6a 00                	push   $0x0
  803005:	6a 00                	push   $0x0
  803007:	6a 0e                	push   $0xe
  803009:	e8 9b fe ff ff       	call   802ea9 <syscall>
  80300e:	83 c4 18             	add    $0x18,%esp
}
  803011:	c9                   	leave  
  803012:	c3                   	ret    

00803013 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  803013:	55                   	push   %ebp
  803014:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803016:	6a 00                	push   $0x0
  803018:	6a 00                	push   $0x0
  80301a:	6a 00                	push   $0x0
  80301c:	6a 00                	push   $0x0
  80301e:	6a 00                	push   $0x0
  803020:	6a 0f                	push   $0xf
  803022:	e8 82 fe ff ff       	call   802ea9 <syscall>
  803027:	83 c4 18             	add    $0x18,%esp
}
  80302a:	c9                   	leave  
  80302b:	c3                   	ret    

0080302c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80302c:	55                   	push   %ebp
  80302d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80302f:	6a 00                	push   $0x0
  803031:	6a 00                	push   $0x0
  803033:	6a 00                	push   $0x0
  803035:	6a 00                	push   $0x0
  803037:	ff 75 08             	pushl  0x8(%ebp)
  80303a:	6a 10                	push   $0x10
  80303c:	e8 68 fe ff ff       	call   802ea9 <syscall>
  803041:	83 c4 18             	add    $0x18,%esp
}
  803044:	c9                   	leave  
  803045:	c3                   	ret    

00803046 <sys_scarce_memory>:

void sys_scarce_memory()
{
  803046:	55                   	push   %ebp
  803047:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  803049:	6a 00                	push   $0x0
  80304b:	6a 00                	push   $0x0
  80304d:	6a 00                	push   $0x0
  80304f:	6a 00                	push   $0x0
  803051:	6a 00                	push   $0x0
  803053:	6a 11                	push   $0x11
  803055:	e8 4f fe ff ff       	call   802ea9 <syscall>
  80305a:	83 c4 18             	add    $0x18,%esp
}
  80305d:	90                   	nop
  80305e:	c9                   	leave  
  80305f:	c3                   	ret    

00803060 <sys_cputc>:

void
sys_cputc(const char c)
{
  803060:	55                   	push   %ebp
  803061:	89 e5                	mov    %esp,%ebp
  803063:	83 ec 04             	sub    $0x4,%esp
  803066:	8b 45 08             	mov    0x8(%ebp),%eax
  803069:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80306c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803070:	6a 00                	push   $0x0
  803072:	6a 00                	push   $0x0
  803074:	6a 00                	push   $0x0
  803076:	6a 00                	push   $0x0
  803078:	50                   	push   %eax
  803079:	6a 01                	push   $0x1
  80307b:	e8 29 fe ff ff       	call   802ea9 <syscall>
  803080:	83 c4 18             	add    $0x18,%esp
}
  803083:	90                   	nop
  803084:	c9                   	leave  
  803085:	c3                   	ret    

00803086 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  803086:	55                   	push   %ebp
  803087:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  803089:	6a 00                	push   $0x0
  80308b:	6a 00                	push   $0x0
  80308d:	6a 00                	push   $0x0
  80308f:	6a 00                	push   $0x0
  803091:	6a 00                	push   $0x0
  803093:	6a 14                	push   $0x14
  803095:	e8 0f fe ff ff       	call   802ea9 <syscall>
  80309a:	83 c4 18             	add    $0x18,%esp
}
  80309d:	90                   	nop
  80309e:	c9                   	leave  
  80309f:	c3                   	ret    

008030a0 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8030a0:	55                   	push   %ebp
  8030a1:	89 e5                	mov    %esp,%ebp
  8030a3:	83 ec 04             	sub    $0x4,%esp
  8030a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8030a9:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8030ac:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8030af:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8030b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b6:	6a 00                	push   $0x0
  8030b8:	51                   	push   %ecx
  8030b9:	52                   	push   %edx
  8030ba:	ff 75 0c             	pushl  0xc(%ebp)
  8030bd:	50                   	push   %eax
  8030be:	6a 15                	push   $0x15
  8030c0:	e8 e4 fd ff ff       	call   802ea9 <syscall>
  8030c5:	83 c4 18             	add    $0x18,%esp
}
  8030c8:	c9                   	leave  
  8030c9:	c3                   	ret    

008030ca <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8030ca:	55                   	push   %ebp
  8030cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8030cd:	8b 55 10             	mov    0x10(%ebp),%edx
  8030d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030d3:	6a 00                	push   $0x0
  8030d5:	6a 00                	push   $0x0
  8030d7:	52                   	push   %edx
  8030d8:	50                   	push   %eax
  8030d9:	ff 75 08             	pushl  0x8(%ebp)
  8030dc:	6a 16                	push   $0x16
  8030de:	e8 c6 fd ff ff       	call   802ea9 <syscall>
  8030e3:	83 c4 18             	add    $0x18,%esp
}
  8030e6:	c9                   	leave  
  8030e7:	c3                   	ret    

008030e8 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8030e8:	55                   	push   %ebp
  8030e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8030eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8030ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8030f1:	6a 00                	push   $0x0
  8030f3:	6a 00                	push   $0x0
  8030f5:	6a 00                	push   $0x0
  8030f7:	52                   	push   %edx
  8030f8:	50                   	push   %eax
  8030f9:	6a 17                	push   $0x17
  8030fb:	e8 a9 fd ff ff       	call   802ea9 <syscall>
  803100:	83 c4 18             	add    $0x18,%esp
}
  803103:	c9                   	leave  
  803104:	c3                   	ret    

00803105 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  803105:	55                   	push   %ebp
  803106:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803108:	8b 55 0c             	mov    0xc(%ebp),%edx
  80310b:	8b 45 08             	mov    0x8(%ebp),%eax
  80310e:	6a 00                	push   $0x0
  803110:	6a 00                	push   $0x0
  803112:	6a 00                	push   $0x0
  803114:	52                   	push   %edx
  803115:	50                   	push   %eax
  803116:	6a 18                	push   $0x18
  803118:	e8 8c fd ff ff       	call   802ea9 <syscall>
  80311d:	83 c4 18             	add    $0x18,%esp
}
  803120:	c9                   	leave  
  803121:	c3                   	ret    

00803122 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  803122:	55                   	push   %ebp
  803123:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  803125:	8b 45 08             	mov    0x8(%ebp),%eax
  803128:	6a 00                	push   $0x0
  80312a:	ff 75 14             	pushl  0x14(%ebp)
  80312d:	ff 75 10             	pushl  0x10(%ebp)
  803130:	ff 75 0c             	pushl  0xc(%ebp)
  803133:	50                   	push   %eax
  803134:	6a 19                	push   $0x19
  803136:	e8 6e fd ff ff       	call   802ea9 <syscall>
  80313b:	83 c4 18             	add    $0x18,%esp
}
  80313e:	c9                   	leave  
  80313f:	c3                   	ret    

00803140 <sys_run_env>:

void sys_run_env(int32 envId)
{
  803140:	55                   	push   %ebp
  803141:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  803143:	8b 45 08             	mov    0x8(%ebp),%eax
  803146:	6a 00                	push   $0x0
  803148:	6a 00                	push   $0x0
  80314a:	6a 00                	push   $0x0
  80314c:	6a 00                	push   $0x0
  80314e:	50                   	push   %eax
  80314f:	6a 1a                	push   $0x1a
  803151:	e8 53 fd ff ff       	call   802ea9 <syscall>
  803156:	83 c4 18             	add    $0x18,%esp
}
  803159:	90                   	nop
  80315a:	c9                   	leave  
  80315b:	c3                   	ret    

0080315c <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80315c:	55                   	push   %ebp
  80315d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80315f:	8b 45 08             	mov    0x8(%ebp),%eax
  803162:	6a 00                	push   $0x0
  803164:	6a 00                	push   $0x0
  803166:	6a 00                	push   $0x0
  803168:	6a 00                	push   $0x0
  80316a:	50                   	push   %eax
  80316b:	6a 1b                	push   $0x1b
  80316d:	e8 37 fd ff ff       	call   802ea9 <syscall>
  803172:	83 c4 18             	add    $0x18,%esp
}
  803175:	c9                   	leave  
  803176:	c3                   	ret    

00803177 <sys_getenvid>:

int32 sys_getenvid(void)
{
  803177:	55                   	push   %ebp
  803178:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80317a:	6a 00                	push   $0x0
  80317c:	6a 00                	push   $0x0
  80317e:	6a 00                	push   $0x0
  803180:	6a 00                	push   $0x0
  803182:	6a 00                	push   $0x0
  803184:	6a 05                	push   $0x5
  803186:	e8 1e fd ff ff       	call   802ea9 <syscall>
  80318b:	83 c4 18             	add    $0x18,%esp
}
  80318e:	c9                   	leave  
  80318f:	c3                   	ret    

00803190 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803190:	55                   	push   %ebp
  803191:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803193:	6a 00                	push   $0x0
  803195:	6a 00                	push   $0x0
  803197:	6a 00                	push   $0x0
  803199:	6a 00                	push   $0x0
  80319b:	6a 00                	push   $0x0
  80319d:	6a 06                	push   $0x6
  80319f:	e8 05 fd ff ff       	call   802ea9 <syscall>
  8031a4:	83 c4 18             	add    $0x18,%esp
}
  8031a7:	c9                   	leave  
  8031a8:	c3                   	ret    

008031a9 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8031a9:	55                   	push   %ebp
  8031aa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8031ac:	6a 00                	push   $0x0
  8031ae:	6a 00                	push   $0x0
  8031b0:	6a 00                	push   $0x0
  8031b2:	6a 00                	push   $0x0
  8031b4:	6a 00                	push   $0x0
  8031b6:	6a 07                	push   $0x7
  8031b8:	e8 ec fc ff ff       	call   802ea9 <syscall>
  8031bd:	83 c4 18             	add    $0x18,%esp
}
  8031c0:	c9                   	leave  
  8031c1:	c3                   	ret    

008031c2 <sys_exit_env>:


void sys_exit_env(void)
{
  8031c2:	55                   	push   %ebp
  8031c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8031c5:	6a 00                	push   $0x0
  8031c7:	6a 00                	push   $0x0
  8031c9:	6a 00                	push   $0x0
  8031cb:	6a 00                	push   $0x0
  8031cd:	6a 00                	push   $0x0
  8031cf:	6a 1c                	push   $0x1c
  8031d1:	e8 d3 fc ff ff       	call   802ea9 <syscall>
  8031d6:	83 c4 18             	add    $0x18,%esp
}
  8031d9:	90                   	nop
  8031da:	c9                   	leave  
  8031db:	c3                   	ret    

008031dc <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8031dc:	55                   	push   %ebp
  8031dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8031df:	6a 00                	push   $0x0
  8031e1:	6a 00                	push   $0x0
  8031e3:	ff 75 10             	pushl  0x10(%ebp)
  8031e6:	ff 75 0c             	pushl  0xc(%ebp)
  8031e9:	ff 75 08             	pushl  0x8(%ebp)
  8031ec:	6a 13                	push   $0x13
  8031ee:	e8 b6 fc ff ff       	call   802ea9 <syscall>
  8031f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8031f6:	90                   	nop
}
  8031f7:	c9                   	leave  
  8031f8:	c3                   	ret    

008031f9 <sys_rcr2>:
uint32 sys_rcr2()
{
  8031f9:	55                   	push   %ebp
  8031fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8031fc:	6a 00                	push   $0x0
  8031fe:	6a 00                	push   $0x0
  803200:	6a 00                	push   $0x0
  803202:	6a 00                	push   $0x0
  803204:	6a 00                	push   $0x0
  803206:	6a 1e                	push   $0x1e
  803208:	e8 9c fc ff ff       	call   802ea9 <syscall>
  80320d:	83 c4 18             	add    $0x18,%esp
}
  803210:	c9                   	leave  
  803211:	c3                   	ret    

00803212 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  803212:	55                   	push   %ebp
  803213:	89 e5                	mov    %esp,%ebp
  803215:	83 ec 04             	sub    $0x4,%esp
  803218:	8b 45 08             	mov    0x8(%ebp),%eax
  80321b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80321e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  803222:	6a 00                	push   $0x0
  803224:	6a 00                	push   $0x0
  803226:	6a 00                	push   $0x0
  803228:	6a 00                	push   $0x0
  80322a:	50                   	push   %eax
  80322b:	6a 1f                	push   $0x1f
  80322d:	e8 77 fc ff ff       	call   802ea9 <syscall>
  803232:	83 c4 18             	add    $0x18,%esp
	return ;
  803235:	90                   	nop
}
  803236:	c9                   	leave  
  803237:	c3                   	ret    

00803238 <rsttst>:
void rsttst()
{
  803238:	55                   	push   %ebp
  803239:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80323b:	6a 00                	push   $0x0
  80323d:	6a 00                	push   $0x0
  80323f:	6a 00                	push   $0x0
  803241:	6a 00                	push   $0x0
  803243:	6a 00                	push   $0x0
  803245:	6a 21                	push   $0x21
  803247:	e8 5d fc ff ff       	call   802ea9 <syscall>
  80324c:	83 c4 18             	add    $0x18,%esp
	return ;
  80324f:	90                   	nop
}
  803250:	c9                   	leave  
  803251:	c3                   	ret    

00803252 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  803252:	55                   	push   %ebp
  803253:	89 e5                	mov    %esp,%ebp
  803255:	83 ec 04             	sub    $0x4,%esp
  803258:	8b 45 14             	mov    0x14(%ebp),%eax
  80325b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80325e:	8b 55 18             	mov    0x18(%ebp),%edx
  803261:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803265:	52                   	push   %edx
  803266:	50                   	push   %eax
  803267:	ff 75 10             	pushl  0x10(%ebp)
  80326a:	ff 75 0c             	pushl  0xc(%ebp)
  80326d:	ff 75 08             	pushl  0x8(%ebp)
  803270:	6a 20                	push   $0x20
  803272:	e8 32 fc ff ff       	call   802ea9 <syscall>
  803277:	83 c4 18             	add    $0x18,%esp
	return ;
  80327a:	90                   	nop
}
  80327b:	c9                   	leave  
  80327c:	c3                   	ret    

0080327d <chktst>:
void chktst(uint32 n)
{
  80327d:	55                   	push   %ebp
  80327e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803280:	6a 00                	push   $0x0
  803282:	6a 00                	push   $0x0
  803284:	6a 00                	push   $0x0
  803286:	6a 00                	push   $0x0
  803288:	ff 75 08             	pushl  0x8(%ebp)
  80328b:	6a 22                	push   $0x22
  80328d:	e8 17 fc ff ff       	call   802ea9 <syscall>
  803292:	83 c4 18             	add    $0x18,%esp
	return ;
  803295:	90                   	nop
}
  803296:	c9                   	leave  
  803297:	c3                   	ret    

00803298 <inctst>:

void inctst()
{
  803298:	55                   	push   %ebp
  803299:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80329b:	6a 00                	push   $0x0
  80329d:	6a 00                	push   $0x0
  80329f:	6a 00                	push   $0x0
  8032a1:	6a 00                	push   $0x0
  8032a3:	6a 00                	push   $0x0
  8032a5:	6a 23                	push   $0x23
  8032a7:	e8 fd fb ff ff       	call   802ea9 <syscall>
  8032ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8032af:	90                   	nop
}
  8032b0:	c9                   	leave  
  8032b1:	c3                   	ret    

008032b2 <gettst>:
uint32 gettst()
{
  8032b2:	55                   	push   %ebp
  8032b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8032b5:	6a 00                	push   $0x0
  8032b7:	6a 00                	push   $0x0
  8032b9:	6a 00                	push   $0x0
  8032bb:	6a 00                	push   $0x0
  8032bd:	6a 00                	push   $0x0
  8032bf:	6a 24                	push   $0x24
  8032c1:	e8 e3 fb ff ff       	call   802ea9 <syscall>
  8032c6:	83 c4 18             	add    $0x18,%esp
}
  8032c9:	c9                   	leave  
  8032ca:	c3                   	ret    

008032cb <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8032cb:	55                   	push   %ebp
  8032cc:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8032ce:	6a 00                	push   $0x0
  8032d0:	6a 00                	push   $0x0
  8032d2:	6a 00                	push   $0x0
  8032d4:	6a 00                	push   $0x0
  8032d6:	6a 00                	push   $0x0
  8032d8:	6a 25                	push   $0x25
  8032da:	e8 ca fb ff ff       	call   802ea9 <syscall>
  8032df:	83 c4 18             	add    $0x18,%esp
  8032e2:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  8032e7:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  8032ec:	c9                   	leave  
  8032ed:	c3                   	ret    

008032ee <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8032ee:	55                   	push   %ebp
  8032ef:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8032f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8032f4:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8032f9:	6a 00                	push   $0x0
  8032fb:	6a 00                	push   $0x0
  8032fd:	6a 00                	push   $0x0
  8032ff:	6a 00                	push   $0x0
  803301:	ff 75 08             	pushl  0x8(%ebp)
  803304:	6a 26                	push   $0x26
  803306:	e8 9e fb ff ff       	call   802ea9 <syscall>
  80330b:	83 c4 18             	add    $0x18,%esp
	return ;
  80330e:	90                   	nop
}
  80330f:	c9                   	leave  
  803310:	c3                   	ret    

00803311 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  803311:	55                   	push   %ebp
  803312:	89 e5                	mov    %esp,%ebp
  803314:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  803315:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803318:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80331b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80331e:	8b 45 08             	mov    0x8(%ebp),%eax
  803321:	6a 00                	push   $0x0
  803323:	53                   	push   %ebx
  803324:	51                   	push   %ecx
  803325:	52                   	push   %edx
  803326:	50                   	push   %eax
  803327:	6a 27                	push   $0x27
  803329:	e8 7b fb ff ff       	call   802ea9 <syscall>
  80332e:	83 c4 18             	add    $0x18,%esp
}
  803331:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  803334:	c9                   	leave  
  803335:	c3                   	ret    

00803336 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803336:	55                   	push   %ebp
  803337:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803339:	8b 55 0c             	mov    0xc(%ebp),%edx
  80333c:	8b 45 08             	mov    0x8(%ebp),%eax
  80333f:	6a 00                	push   $0x0
  803341:	6a 00                	push   $0x0
  803343:	6a 00                	push   $0x0
  803345:	52                   	push   %edx
  803346:	50                   	push   %eax
  803347:	6a 28                	push   $0x28
  803349:	e8 5b fb ff ff       	call   802ea9 <syscall>
  80334e:	83 c4 18             	add    $0x18,%esp
}
  803351:	c9                   	leave  
  803352:	c3                   	ret    

00803353 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  803353:	55                   	push   %ebp
  803354:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  803356:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803359:	8b 55 0c             	mov    0xc(%ebp),%edx
  80335c:	8b 45 08             	mov    0x8(%ebp),%eax
  80335f:	6a 00                	push   $0x0
  803361:	51                   	push   %ecx
  803362:	ff 75 10             	pushl  0x10(%ebp)
  803365:	52                   	push   %edx
  803366:	50                   	push   %eax
  803367:	6a 29                	push   $0x29
  803369:	e8 3b fb ff ff       	call   802ea9 <syscall>
  80336e:	83 c4 18             	add    $0x18,%esp
}
  803371:	c9                   	leave  
  803372:	c3                   	ret    

00803373 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803373:	55                   	push   %ebp
  803374:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  803376:	6a 00                	push   $0x0
  803378:	6a 00                	push   $0x0
  80337a:	ff 75 10             	pushl  0x10(%ebp)
  80337d:	ff 75 0c             	pushl  0xc(%ebp)
  803380:	ff 75 08             	pushl  0x8(%ebp)
  803383:	6a 12                	push   $0x12
  803385:	e8 1f fb ff ff       	call   802ea9 <syscall>
  80338a:	83 c4 18             	add    $0x18,%esp
	return ;
  80338d:	90                   	nop
}
  80338e:	c9                   	leave  
  80338f:	c3                   	ret    

00803390 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803390:	55                   	push   %ebp
  803391:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803393:	8b 55 0c             	mov    0xc(%ebp),%edx
  803396:	8b 45 08             	mov    0x8(%ebp),%eax
  803399:	6a 00                	push   $0x0
  80339b:	6a 00                	push   $0x0
  80339d:	6a 00                	push   $0x0
  80339f:	52                   	push   %edx
  8033a0:	50                   	push   %eax
  8033a1:	6a 2a                	push   $0x2a
  8033a3:	e8 01 fb ff ff       	call   802ea9 <syscall>
  8033a8:	83 c4 18             	add    $0x18,%esp
	return;
  8033ab:	90                   	nop
}
  8033ac:	c9                   	leave  
  8033ad:	c3                   	ret    

008033ae <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8033ae:	55                   	push   %ebp
  8033af:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8033b1:	6a 00                	push   $0x0
  8033b3:	6a 00                	push   $0x0
  8033b5:	6a 00                	push   $0x0
  8033b7:	6a 00                	push   $0x0
  8033b9:	6a 00                	push   $0x0
  8033bb:	6a 2b                	push   $0x2b
  8033bd:	e8 e7 fa ff ff       	call   802ea9 <syscall>
  8033c2:	83 c4 18             	add    $0x18,%esp
}
  8033c5:	c9                   	leave  
  8033c6:	c3                   	ret    

008033c7 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8033c7:	55                   	push   %ebp
  8033c8:	89 e5                	mov    %esp,%ebp
  8033ca:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8033cd:	83 ec 04             	sub    $0x4,%esp
  8033d0:	68 d8 4f 80 00       	push   $0x804fd8
  8033d5:	68 0a 01 00 00       	push   $0x10a
  8033da:	68 e8 4f 80 00       	push   $0x804fe8
  8033df:	e8 ea e7 ff ff       	call   801bce <_panic>

008033e4 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8033e4:	55                   	push   %ebp
  8033e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8033e7:	6a 00                	push   $0x0
  8033e9:	6a 00                	push   $0x0
  8033eb:	6a 00                	push   $0x0
  8033ed:	ff 75 0c             	pushl  0xc(%ebp)
  8033f0:	ff 75 08             	pushl  0x8(%ebp)
  8033f3:	6a 33                	push   $0x33
  8033f5:	e8 af fa ff ff       	call   802ea9 <syscall>
  8033fa:	83 c4 18             	add    $0x18,%esp
	return;
  8033fd:	90                   	nop
}
  8033fe:	c9                   	leave  
  8033ff:	c3                   	ret    

00803400 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803400:	55                   	push   %ebp
  803401:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803403:	6a 00                	push   $0x0
  803405:	6a 00                	push   $0x0
  803407:	6a 00                	push   $0x0
  803409:	ff 75 0c             	pushl  0xc(%ebp)
  80340c:	ff 75 08             	pushl  0x8(%ebp)
  80340f:	6a 34                	push   $0x34
  803411:	e8 93 fa ff ff       	call   802ea9 <syscall>
  803416:	83 c4 18             	add    $0x18,%esp
	return ;
  803419:	90                   	nop
}
  80341a:	c9                   	leave  
  80341b:	c3                   	ret    

0080341c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80341c:	55                   	push   %ebp
  80341d:	89 e5                	mov    %esp,%ebp
  80341f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  803422:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803429:	eb 36                	jmp    803461 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80342b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80342e:	c1 e0 04             	shl    $0x4,%eax
  803431:	05 60 62 94 00       	add    $0x946260,%eax
  803436:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80343c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80343f:	c1 e0 04             	shl    $0x4,%eax
  803442:	05 64 62 94 00       	add    $0x946264,%eax
  803447:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80344d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803450:	c1 e0 04             	shl    $0x4,%eax
  803453:	05 6c 62 94 00       	add    $0x94626c,%eax
  803458:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80345e:	ff 45 fc             	incl   -0x4(%ebp)
  803461:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  803465:	7e c4                	jle    80342b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  803467:	90                   	nop
  803468:	c9                   	leave  
  803469:	c3                   	ret    

0080346a <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80346a:	55                   	push   %ebp
  80346b:	89 e5                	mov    %esp,%ebp
  80346d:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803470:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803477:	eb 24                	jmp    80349d <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803479:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80347c:	c1 e0 04             	shl    $0x4,%eax
  80347f:	05 6c 62 94 00       	add    $0x94626c,%eax
  803484:	8b 00                	mov    (%eax),%eax
  803486:	83 ec 04             	sub    $0x4,%esp
  803489:	50                   	push   %eax
  80348a:	ff 75 f4             	pushl  -0xc(%ebp)
  80348d:	68 f8 4f 80 00       	push   $0x804ff8
  803492:	e8 05 ea ff ff       	call   801e9c <cprintf>
  803497:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80349a:	ff 45 f4             	incl   -0xc(%ebp)
  80349d:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8034a1:	7e d6                	jle    803479 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8034a3:	90                   	nop
  8034a4:	c9                   	leave  
  8034a5:	c3                   	ret    

008034a6 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8034a6:	55                   	push   %ebp
  8034a7:	89 e5                	mov    %esp,%ebp
  8034a9:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8034ac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8034b0:	75 07                	jne    8034b9 <get_block_size+0x13>
			return 0;
  8034b2:	b8 00 00 00 00       	mov    $0x0,%eax
  8034b7:	eb 1c                	jmp    8034d5 <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8034b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8034bc:	83 e8 0a             	sub    $0xa,%eax
  8034bf:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  8034c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8034c5:	8a 00                	mov    (%eax),%al
  8034c7:	0f b6 c0             	movzbl %al,%eax
  8034ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8034cf:	88 c1                	mov    %al,%cl
  8034d1:	d3 e2                	shl    %cl,%edx
  8034d3:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  8034d5:	c9                   	leave  
  8034d6:	c3                   	ret    

008034d7 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8034d7:	55                   	push   %ebp
  8034d8:	89 e5                	mov    %esp,%ebp
  8034da:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  8034dd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8034e1:	75 0a                	jne    8034ed <alloc_block+0x16>
			return NULL;
  8034e3:	b8 00 00 00 00       	mov    $0x0,%eax
  8034e8:	e9 b7 02 00 00       	jmp    8037a4 <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  8034ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f0:	83 c0 0a             	add    $0xa,%eax
  8034f3:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  8034f6:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  8034fd:	eb 03                	jmp    803502 <alloc_block+0x2b>
		{
			target_level++;
  8034ff:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803502:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803505:	ba 01 00 00 00       	mov    $0x1,%edx
  80350a:	88 c1                	mov    %al,%cl
  80350c:	d3 e2                	shl    %cl,%edx
  80350e:	89 d0                	mov    %edx,%eax
  803510:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803513:	72 ea                	jb     8034ff <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803515:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803519:	7e 0a                	jle    803525 <alloc_block+0x4e>
			return NULL;
  80351b:	b8 00 00 00 00       	mov    $0x0,%eax
  803520:	e9 7f 02 00 00       	jmp    8037a4 <alloc_block+0x2cd>

		int current_level = target_level;
  803525:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803528:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80352b:	eb 03                	jmp    803530 <alloc_block+0x59>
		{
			current_level++;
  80352d:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803530:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803534:	7f 11                	jg     803547 <alloc_block+0x70>
  803536:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803539:	c1 e0 04             	shl    $0x4,%eax
  80353c:	05 60 62 94 00       	add    $0x946260,%eax
  803541:	8b 00                	mov    (%eax),%eax
  803543:	85 c0                	test   %eax,%eax
  803545:	74 e6                	je     80352d <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803547:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80354b:	0f 8e 94 00 00 00    	jle    8035e5 <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803551:	e8 6a f8 ff ff       	call   802dc0 <create_buddy_space>
  803556:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803559:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80355d:	75 0a                	jne    803569 <alloc_block+0x92>
				return NULL;
  80355f:	b8 00 00 00 00       	mov    $0x0,%eax
  803564:	e9 3b 02 00 00       	jmp    8037a4 <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803569:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80356c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  80356f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803572:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803575:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803578:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  80357c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803580:	75 14                	jne    803596 <alloc_block+0xbf>
  803582:	83 ec 04             	sub    $0x4,%esp
  803585:	68 08 50 80 00       	push   $0x805008
  80358a:	6a 5b                	push   $0x5b
  80358c:	68 2b 50 80 00       	push   $0x80502b
  803591:	e8 38 e6 ff ff       	call   801bce <_panic>
  803596:	8b 15 10 63 94 00    	mov    0x946310,%edx
  80359c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80359f:	89 50 02             	mov    %edx,0x2(%eax)
  8035a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035a5:	8b 40 02             	mov    0x2(%eax),%eax
  8035a8:	85 c0                	test   %eax,%eax
  8035aa:	74 0d                	je     8035b9 <alloc_block+0xe2>
  8035ac:	a1 10 63 94 00       	mov    0x946310,%eax
  8035b1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8035b4:	89 50 06             	mov    %edx,0x6(%eax)
  8035b7:	eb 08                	jmp    8035c1 <alloc_block+0xea>
  8035b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035bc:	a3 14 63 94 00       	mov    %eax,0x946314
  8035c1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035c4:	a3 10 63 94 00       	mov    %eax,0x946310
  8035c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035cc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8035d3:	a1 1c 63 94 00       	mov    0x94631c,%eax
  8035d8:	40                   	inc    %eax
  8035d9:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  8035de:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  8035e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8035e8:	c1 e0 04             	shl    $0x4,%eax
  8035eb:	05 60 62 94 00       	add    $0x946260,%eax
  8035f0:	8b 00                	mov    (%eax),%eax
  8035f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  8035f5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8035f9:	75 14                	jne    80360f <alloc_block+0x138>
  8035fb:	83 ec 04             	sub    $0x4,%esp
  8035fe:	68 43 50 80 00       	push   $0x805043
  803603:	6a 60                	push   $0x60
  803605:	68 2b 50 80 00       	push   $0x80502b
  80360a:	e8 bf e5 ff ff       	call   801bce <_panic>
  80360f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803612:	8b 40 02             	mov    0x2(%eax),%eax
  803615:	85 c0                	test   %eax,%eax
  803617:	74 11                	je     80362a <alloc_block+0x153>
  803619:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80361c:	8b 40 02             	mov    0x2(%eax),%eax
  80361f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803622:	8b 52 06             	mov    0x6(%edx),%edx
  803625:	89 50 06             	mov    %edx,0x6(%eax)
  803628:	eb 14                	jmp    80363e <alloc_block+0x167>
  80362a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80362d:	8b 40 06             	mov    0x6(%eax),%eax
  803630:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803633:	c1 e2 04             	shl    $0x4,%edx
  803636:	81 c2 64 62 94 00    	add    $0x946264,%edx
  80363c:	89 02                	mov    %eax,(%edx)
  80363e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803641:	8b 40 06             	mov    0x6(%eax),%eax
  803644:	85 c0                	test   %eax,%eax
  803646:	74 11                	je     803659 <alloc_block+0x182>
  803648:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80364b:	8b 40 06             	mov    0x6(%eax),%eax
  80364e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803651:	8b 52 02             	mov    0x2(%edx),%edx
  803654:	89 50 02             	mov    %edx,0x2(%eax)
  803657:	eb 14                	jmp    80366d <alloc_block+0x196>
  803659:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80365c:	8b 40 02             	mov    0x2(%eax),%eax
  80365f:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803662:	c1 e2 04             	shl    $0x4,%edx
  803665:	81 c2 60 62 94 00    	add    $0x946260,%edx
  80366b:	89 02                	mov    %eax,(%edx)
  80366d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803670:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803677:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80367a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803681:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803684:	c1 e0 04             	shl    $0x4,%eax
  803687:	05 6c 62 94 00       	add    $0x94626c,%eax
  80368c:	8b 00                	mov    (%eax),%eax
  80368e:	8d 50 ff             	lea    -0x1(%eax),%edx
  803691:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803694:	c1 e0 04             	shl    $0x4,%eax
  803697:	05 6c 62 94 00       	add    $0x94626c,%eax
  80369c:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  80369e:	e9 de 00 00 00       	jmp    803781 <alloc_block+0x2aa>
		{
			current_level--;
  8036a3:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  8036a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036a9:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  8036ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036af:	ba 01 00 00 00       	mov    $0x1,%edx
  8036b4:	88 c1                	mov    %al,%cl
  8036b6:	d3 e2                	shl    %cl,%edx
  8036b8:	89 d0                	mov    %edx,%eax
  8036ba:	89 c2                	mov    %eax,%edx
  8036bc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8036bf:	01 d0                	add    %edx,%eax
  8036c1:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  8036c4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8036c7:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  8036ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036cd:	88 c2                	mov    %al,%dl
  8036cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036d2:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  8036d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8036d7:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  8036db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8036de:	88 c2                	mov    %al,%dl
  8036e0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8036e3:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  8036e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8036e8:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  8036ec:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8036f0:	75 14                	jne    803706 <alloc_block+0x22f>
  8036f2:	83 ec 04             	sub    $0x4,%esp
  8036f5:	68 08 50 80 00       	push   $0x805008
  8036fa:	6a 70                	push   $0x70
  8036fc:	68 2b 50 80 00       	push   $0x80502b
  803701:	e8 c8 e4 ff ff       	call   801bce <_panic>
  803706:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803709:	c1 e0 04             	shl    $0x4,%eax
  80370c:	05 60 62 94 00       	add    $0x946260,%eax
  803711:	8b 10                	mov    (%eax),%edx
  803713:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803716:	89 50 02             	mov    %edx,0x2(%eax)
  803719:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80371c:	8b 40 02             	mov    0x2(%eax),%eax
  80371f:	85 c0                	test   %eax,%eax
  803721:	74 15                	je     803738 <alloc_block+0x261>
  803723:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803726:	c1 e0 04             	shl    $0x4,%eax
  803729:	05 60 62 94 00       	add    $0x946260,%eax
  80372e:	8b 00                	mov    (%eax),%eax
  803730:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803733:	89 50 06             	mov    %edx,0x6(%eax)
  803736:	eb 11                	jmp    803749 <alloc_block+0x272>
  803738:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80373b:	c1 e0 04             	shl    $0x4,%eax
  80373e:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803744:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803747:	89 02                	mov    %eax,(%edx)
  803749:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80374c:	c1 e0 04             	shl    $0x4,%eax
  80374f:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803755:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803758:	89 02                	mov    %eax,(%edx)
  80375a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80375d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803764:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803767:	c1 e0 04             	shl    $0x4,%eax
  80376a:	05 6c 62 94 00       	add    $0x94626c,%eax
  80376f:	8b 00                	mov    (%eax),%eax
  803771:	8d 50 01             	lea    0x1(%eax),%edx
  803774:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803777:	c1 e0 04             	shl    $0x4,%eax
  80377a:	05 6c 62 94 00       	add    $0x94626c,%eax
  80377f:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  803781:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803784:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803787:	0f 8f 16 ff ff ff    	jg     8036a3 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  80378d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803790:	88 c2                	mov    %al,%dl
  803792:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803795:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  803797:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80379a:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  80379e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8037a1:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  8037a4:	c9                   	leave  
  8037a5:	c3                   	ret    

008037a6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8037a6:	55                   	push   %ebp
  8037a7:	89 e5                	mov    %esp,%ebp
  8037a9:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  8037ac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8037b0:	0f 84 6e 03 00 00    	je     803b24 <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  8037b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8037b9:	83 e8 0a             	sub    $0xa,%eax
  8037bc:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  8037bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037c2:	8a 40 01             	mov    0x1(%eax),%al
  8037c5:	84 c0                	test   %al,%al
  8037c7:	0f 85 5a 03 00 00    	jne    803b27 <free_block+0x381>
			return;

		int current_level = block->level;
  8037cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037d0:	8a 00                	mov    (%eax),%al
  8037d2:	0f b6 c0             	movzbl %al,%eax
  8037d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  8037d8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037db:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  8037df:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037e2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  8037e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8037e8:	89 45 e8             	mov    %eax,-0x18(%ebp)
  8037eb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8037ee:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8037f3:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  8037f6:	e9 34 01 00 00       	jmp    80392f <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  8037fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8037fe:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803801:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803804:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803807:	ba 01 00 00 00       	mov    $0x1,%edx
  80380c:	88 c1                	mov    %al,%cl
  80380e:	d3 e2                	shl    %cl,%edx
  803810:	89 d0                	mov    %edx,%eax
  803812:	33 45 e0             	xor    -0x20(%ebp),%eax
  803815:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803818:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80381b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80381e:	01 d0                	add    %edx,%eax
  803820:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803823:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803826:	05 00 10 00 00       	add    $0x1000,%eax
  80382b:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  80382e:	0f 86 07 01 00 00    	jbe    80393b <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803834:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803837:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  80383a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80383d:	8a 40 01             	mov    0x1(%eax),%al
  803840:	84 c0                	test   %al,%al
  803842:	0f 84 f4 00 00 00    	je     80393c <free_block+0x196>
  803848:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80384b:	8a 00                	mov    (%eax),%al
  80384d:	0f b6 c0             	movzbl %al,%eax
  803850:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803853:	0f 85 e3 00 00 00    	jne    80393c <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803859:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  80385d:	75 17                	jne    803876 <free_block+0xd0>
  80385f:	83 ec 04             	sub    $0x4,%esp
  803862:	68 43 50 80 00       	push   $0x805043
  803867:	68 9f 00 00 00       	push   $0x9f
  80386c:	68 2b 50 80 00       	push   $0x80502b
  803871:	e8 58 e3 ff ff       	call   801bce <_panic>
  803876:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803879:	8b 40 02             	mov    0x2(%eax),%eax
  80387c:	85 c0                	test   %eax,%eax
  80387e:	74 11                	je     803891 <free_block+0xeb>
  803880:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803883:	8b 40 02             	mov    0x2(%eax),%eax
  803886:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803889:	8b 52 06             	mov    0x6(%edx),%edx
  80388c:	89 50 06             	mov    %edx,0x6(%eax)
  80388f:	eb 14                	jmp    8038a5 <free_block+0xff>
  803891:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803894:	8b 40 06             	mov    0x6(%eax),%eax
  803897:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80389a:	c1 e2 04             	shl    $0x4,%edx
  80389d:	81 c2 64 62 94 00    	add    $0x946264,%edx
  8038a3:	89 02                	mov    %eax,(%edx)
  8038a5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038a8:	8b 40 06             	mov    0x6(%eax),%eax
  8038ab:	85 c0                	test   %eax,%eax
  8038ad:	74 11                	je     8038c0 <free_block+0x11a>
  8038af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038b2:	8b 40 06             	mov    0x6(%eax),%eax
  8038b5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8038b8:	8b 52 02             	mov    0x2(%edx),%edx
  8038bb:	89 50 02             	mov    %edx,0x2(%eax)
  8038be:	eb 14                	jmp    8038d4 <free_block+0x12e>
  8038c0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038c3:	8b 40 02             	mov    0x2(%eax),%eax
  8038c6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8038c9:	c1 e2 04             	shl    $0x4,%edx
  8038cc:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8038d2:	89 02                	mov    %eax,(%edx)
  8038d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038d7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8038de:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8038e1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8038e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8038eb:	c1 e0 04             	shl    $0x4,%eax
  8038ee:	05 6c 62 94 00       	add    $0x94626c,%eax
  8038f3:	8b 00                	mov    (%eax),%eax
  8038f5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8038f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8038fb:	c1 e0 04             	shl    $0x4,%eax
  8038fe:	05 6c 62 94 00       	add    $0x94626c,%eax
  803903:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803905:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803908:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80390b:	39 c2                	cmp    %eax,%edx
  80390d:	73 06                	jae    803915 <free_block+0x16f>
				{
					block = buddy;
  80390f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803912:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803915:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803918:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80391b:	88 c2                	mov    %al,%dl
  80391d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803920:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803922:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803925:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803929:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80392c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  80392f:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803933:	0f 8e c2 fe ff ff    	jle    8037fb <free_block+0x55>
  803939:	eb 01                	jmp    80393c <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  80393b:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  80393c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803940:	0f 85 44 01 00 00    	jne    803a8a <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803946:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803949:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  80394c:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  80394f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803952:	80 f4 08             	xor    $0x8,%ah
  803955:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803958:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80395b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80395e:	01 d0                	add    %edx,%eax
  803960:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803963:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803966:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803969:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80396c:	8a 40 01             	mov    0x1(%eax),%al
  80396f:	84 c0                	test   %al,%al
  803971:	0f 84 a9 00 00 00    	je     803a20 <free_block+0x27a>
  803977:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80397a:	8a 00                	mov    (%eax),%al
  80397c:	3c 0b                	cmp    $0xb,%al
  80397e:	0f 85 9c 00 00 00    	jne    803a20 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  803984:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803988:	75 17                	jne    8039a1 <free_block+0x1fb>
  80398a:	83 ec 04             	sub    $0x4,%esp
  80398d:	68 43 50 80 00       	push   $0x805043
  803992:	68 bb 00 00 00       	push   $0xbb
  803997:	68 2b 50 80 00       	push   $0x80502b
  80399c:	e8 2d e2 ff ff       	call   801bce <_panic>
  8039a1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039a4:	8b 40 02             	mov    0x2(%eax),%eax
  8039a7:	85 c0                	test   %eax,%eax
  8039a9:	74 11                	je     8039bc <free_block+0x216>
  8039ab:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039ae:	8b 40 02             	mov    0x2(%eax),%eax
  8039b1:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8039b4:	8b 52 06             	mov    0x6(%edx),%edx
  8039b7:	89 50 06             	mov    %edx,0x6(%eax)
  8039ba:	eb 0b                	jmp    8039c7 <free_block+0x221>
  8039bc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039bf:	8b 40 06             	mov    0x6(%eax),%eax
  8039c2:	a3 14 63 94 00       	mov    %eax,0x946314
  8039c7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039ca:	8b 40 06             	mov    0x6(%eax),%eax
  8039cd:	85 c0                	test   %eax,%eax
  8039cf:	74 11                	je     8039e2 <free_block+0x23c>
  8039d1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039d4:	8b 40 06             	mov    0x6(%eax),%eax
  8039d7:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8039da:	8b 52 02             	mov    0x2(%edx),%edx
  8039dd:	89 50 02             	mov    %edx,0x2(%eax)
  8039e0:	eb 0b                	jmp    8039ed <free_block+0x247>
  8039e2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039e5:	8b 40 02             	mov    0x2(%eax),%eax
  8039e8:	a3 10 63 94 00       	mov    %eax,0x946310
  8039ed:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039f0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8039f7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8039fa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803a01:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803a06:	48                   	dec    %eax
  803a07:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  803a0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803a0f:	83 ec 0c             	sub    $0xc,%esp
  803a12:	50                   	push   %eax
  803a13:	e8 c2 f3 ff ff       	call   802dda <delete_buddy_space>
  803a18:	83 c4 10             	add    $0x10,%esp
  803a1b:	e9 08 01 00 00       	jmp    803b28 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803a20:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803a24:	75 17                	jne    803a3d <free_block+0x297>
  803a26:	83 ec 04             	sub    $0x4,%esp
  803a29:	68 64 50 80 00       	push   $0x805064
  803a2e:	68 c0 00 00 00       	push   $0xc0
  803a33:	68 2b 50 80 00       	push   $0x80502b
  803a38:	e8 91 e1 ff ff       	call   801bce <_panic>
  803a3d:	8b 15 14 63 94 00    	mov    0x946314,%edx
  803a43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a46:	89 50 06             	mov    %edx,0x6(%eax)
  803a49:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a4c:	8b 40 06             	mov    0x6(%eax),%eax
  803a4f:	85 c0                	test   %eax,%eax
  803a51:	74 0d                	je     803a60 <free_block+0x2ba>
  803a53:	a1 14 63 94 00       	mov    0x946314,%eax
  803a58:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803a5b:	89 50 02             	mov    %edx,0x2(%eax)
  803a5e:	eb 08                	jmp    803a68 <free_block+0x2c2>
  803a60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a63:	a3 10 63 94 00       	mov    %eax,0x946310
  803a68:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a6b:	a3 14 63 94 00       	mov    %eax,0x946314
  803a70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a73:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803a7a:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803a7f:	40                   	inc    %eax
  803a80:	a3 1c 63 94 00       	mov    %eax,0x94631c
  803a85:	e9 9e 00 00 00       	jmp    803b28 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  803a8a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803a8e:	75 17                	jne    803aa7 <free_block+0x301>
  803a90:	83 ec 04             	sub    $0x4,%esp
  803a93:	68 64 50 80 00       	push   $0x805064
  803a98:	68 c5 00 00 00       	push   $0xc5
  803a9d:	68 2b 50 80 00       	push   $0x80502b
  803aa2:	e8 27 e1 ff ff       	call   801bce <_panic>
  803aa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803aaa:	c1 e0 04             	shl    $0x4,%eax
  803aad:	05 64 62 94 00       	add    $0x946264,%eax
  803ab2:	8b 10                	mov    (%eax),%edx
  803ab4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ab7:	89 50 06             	mov    %edx,0x6(%eax)
  803aba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803abd:	8b 40 06             	mov    0x6(%eax),%eax
  803ac0:	85 c0                	test   %eax,%eax
  803ac2:	74 15                	je     803ad9 <free_block+0x333>
  803ac4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ac7:	c1 e0 04             	shl    $0x4,%eax
  803aca:	05 64 62 94 00       	add    $0x946264,%eax
  803acf:	8b 00                	mov    (%eax),%eax
  803ad1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ad4:	89 50 02             	mov    %edx,0x2(%eax)
  803ad7:	eb 11                	jmp    803aea <free_block+0x344>
  803ad9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803adc:	c1 e0 04             	shl    $0x4,%eax
  803adf:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803ae5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ae8:	89 02                	mov    %eax,(%edx)
  803aea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803aed:	c1 e0 04             	shl    $0x4,%eax
  803af0:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803af6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803af9:	89 02                	mov    %eax,(%edx)
  803afb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803afe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803b05:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b08:	c1 e0 04             	shl    $0x4,%eax
  803b0b:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b10:	8b 00                	mov    (%eax),%eax
  803b12:	8d 50 01             	lea    0x1(%eax),%edx
  803b15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b18:	c1 e0 04             	shl    $0x4,%eax
  803b1b:	05 6c 62 94 00       	add    $0x94626c,%eax
  803b20:	89 10                	mov    %edx,(%eax)
  803b22:	eb 04                	jmp    803b28 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803b24:	90                   	nop
  803b25:	eb 01                	jmp    803b28 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803b27:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803b28:	c9                   	leave  
  803b29:	c3                   	ret    

00803b2a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803b2a:	55                   	push   %ebp
  803b2b:	89 e5                	mov    %esp,%ebp
  803b2d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803b30:	83 ec 04             	sub    $0x4,%esp
  803b33:	68 88 50 80 00       	push   $0x805088
  803b38:	68 d6 00 00 00       	push   $0xd6
  803b3d:	68 2b 50 80 00       	push   $0x80502b
  803b42:	e8 87 e0 ff ff       	call   801bce <_panic>
  803b47:	90                   	nop

00803b48 <__udivdi3>:
  803b48:	55                   	push   %ebp
  803b49:	57                   	push   %edi
  803b4a:	56                   	push   %esi
  803b4b:	53                   	push   %ebx
  803b4c:	83 ec 1c             	sub    $0x1c,%esp
  803b4f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803b53:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803b57:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803b5b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803b5f:	89 ca                	mov    %ecx,%edx
  803b61:	89 f8                	mov    %edi,%eax
  803b63:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803b67:	85 f6                	test   %esi,%esi
  803b69:	75 2d                	jne    803b98 <__udivdi3+0x50>
  803b6b:	39 cf                	cmp    %ecx,%edi
  803b6d:	77 65                	ja     803bd4 <__udivdi3+0x8c>
  803b6f:	89 fd                	mov    %edi,%ebp
  803b71:	85 ff                	test   %edi,%edi
  803b73:	75 0b                	jne    803b80 <__udivdi3+0x38>
  803b75:	b8 01 00 00 00       	mov    $0x1,%eax
  803b7a:	31 d2                	xor    %edx,%edx
  803b7c:	f7 f7                	div    %edi
  803b7e:	89 c5                	mov    %eax,%ebp
  803b80:	31 d2                	xor    %edx,%edx
  803b82:	89 c8                	mov    %ecx,%eax
  803b84:	f7 f5                	div    %ebp
  803b86:	89 c1                	mov    %eax,%ecx
  803b88:	89 d8                	mov    %ebx,%eax
  803b8a:	f7 f5                	div    %ebp
  803b8c:	89 cf                	mov    %ecx,%edi
  803b8e:	89 fa                	mov    %edi,%edx
  803b90:	83 c4 1c             	add    $0x1c,%esp
  803b93:	5b                   	pop    %ebx
  803b94:	5e                   	pop    %esi
  803b95:	5f                   	pop    %edi
  803b96:	5d                   	pop    %ebp
  803b97:	c3                   	ret    
  803b98:	39 ce                	cmp    %ecx,%esi
  803b9a:	77 28                	ja     803bc4 <__udivdi3+0x7c>
  803b9c:	0f bd fe             	bsr    %esi,%edi
  803b9f:	83 f7 1f             	xor    $0x1f,%edi
  803ba2:	75 40                	jne    803be4 <__udivdi3+0x9c>
  803ba4:	39 ce                	cmp    %ecx,%esi
  803ba6:	72 0a                	jb     803bb2 <__udivdi3+0x6a>
  803ba8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803bac:	0f 87 9e 00 00 00    	ja     803c50 <__udivdi3+0x108>
  803bb2:	b8 01 00 00 00       	mov    $0x1,%eax
  803bb7:	89 fa                	mov    %edi,%edx
  803bb9:	83 c4 1c             	add    $0x1c,%esp
  803bbc:	5b                   	pop    %ebx
  803bbd:	5e                   	pop    %esi
  803bbe:	5f                   	pop    %edi
  803bbf:	5d                   	pop    %ebp
  803bc0:	c3                   	ret    
  803bc1:	8d 76 00             	lea    0x0(%esi),%esi
  803bc4:	31 ff                	xor    %edi,%edi
  803bc6:	31 c0                	xor    %eax,%eax
  803bc8:	89 fa                	mov    %edi,%edx
  803bca:	83 c4 1c             	add    $0x1c,%esp
  803bcd:	5b                   	pop    %ebx
  803bce:	5e                   	pop    %esi
  803bcf:	5f                   	pop    %edi
  803bd0:	5d                   	pop    %ebp
  803bd1:	c3                   	ret    
  803bd2:	66 90                	xchg   %ax,%ax
  803bd4:	89 d8                	mov    %ebx,%eax
  803bd6:	f7 f7                	div    %edi
  803bd8:	31 ff                	xor    %edi,%edi
  803bda:	89 fa                	mov    %edi,%edx
  803bdc:	83 c4 1c             	add    $0x1c,%esp
  803bdf:	5b                   	pop    %ebx
  803be0:	5e                   	pop    %esi
  803be1:	5f                   	pop    %edi
  803be2:	5d                   	pop    %ebp
  803be3:	c3                   	ret    
  803be4:	bd 20 00 00 00       	mov    $0x20,%ebp
  803be9:	89 eb                	mov    %ebp,%ebx
  803beb:	29 fb                	sub    %edi,%ebx
  803bed:	89 f9                	mov    %edi,%ecx
  803bef:	d3 e6                	shl    %cl,%esi
  803bf1:	89 c5                	mov    %eax,%ebp
  803bf3:	88 d9                	mov    %bl,%cl
  803bf5:	d3 ed                	shr    %cl,%ebp
  803bf7:	89 e9                	mov    %ebp,%ecx
  803bf9:	09 f1                	or     %esi,%ecx
  803bfb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803bff:	89 f9                	mov    %edi,%ecx
  803c01:	d3 e0                	shl    %cl,%eax
  803c03:	89 c5                	mov    %eax,%ebp
  803c05:	89 d6                	mov    %edx,%esi
  803c07:	88 d9                	mov    %bl,%cl
  803c09:	d3 ee                	shr    %cl,%esi
  803c0b:	89 f9                	mov    %edi,%ecx
  803c0d:	d3 e2                	shl    %cl,%edx
  803c0f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803c13:	88 d9                	mov    %bl,%cl
  803c15:	d3 e8                	shr    %cl,%eax
  803c17:	09 c2                	or     %eax,%edx
  803c19:	89 d0                	mov    %edx,%eax
  803c1b:	89 f2                	mov    %esi,%edx
  803c1d:	f7 74 24 0c          	divl   0xc(%esp)
  803c21:	89 d6                	mov    %edx,%esi
  803c23:	89 c3                	mov    %eax,%ebx
  803c25:	f7 e5                	mul    %ebp
  803c27:	39 d6                	cmp    %edx,%esi
  803c29:	72 19                	jb     803c44 <__udivdi3+0xfc>
  803c2b:	74 0b                	je     803c38 <__udivdi3+0xf0>
  803c2d:	89 d8                	mov    %ebx,%eax
  803c2f:	31 ff                	xor    %edi,%edi
  803c31:	e9 58 ff ff ff       	jmp    803b8e <__udivdi3+0x46>
  803c36:	66 90                	xchg   %ax,%ax
  803c38:	8b 54 24 08          	mov    0x8(%esp),%edx
  803c3c:	89 f9                	mov    %edi,%ecx
  803c3e:	d3 e2                	shl    %cl,%edx
  803c40:	39 c2                	cmp    %eax,%edx
  803c42:	73 e9                	jae    803c2d <__udivdi3+0xe5>
  803c44:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803c47:	31 ff                	xor    %edi,%edi
  803c49:	e9 40 ff ff ff       	jmp    803b8e <__udivdi3+0x46>
  803c4e:	66 90                	xchg   %ax,%ax
  803c50:	31 c0                	xor    %eax,%eax
  803c52:	e9 37 ff ff ff       	jmp    803b8e <__udivdi3+0x46>
  803c57:	90                   	nop

00803c58 <__umoddi3>:
  803c58:	55                   	push   %ebp
  803c59:	57                   	push   %edi
  803c5a:	56                   	push   %esi
  803c5b:	53                   	push   %ebx
  803c5c:	83 ec 1c             	sub    $0x1c,%esp
  803c5f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803c63:	8b 74 24 34          	mov    0x34(%esp),%esi
  803c67:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803c6b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803c6f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803c73:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803c77:	89 f3                	mov    %esi,%ebx
  803c79:	89 fa                	mov    %edi,%edx
  803c7b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803c7f:	89 34 24             	mov    %esi,(%esp)
  803c82:	85 c0                	test   %eax,%eax
  803c84:	75 1a                	jne    803ca0 <__umoddi3+0x48>
  803c86:	39 f7                	cmp    %esi,%edi
  803c88:	0f 86 a2 00 00 00    	jbe    803d30 <__umoddi3+0xd8>
  803c8e:	89 c8                	mov    %ecx,%eax
  803c90:	89 f2                	mov    %esi,%edx
  803c92:	f7 f7                	div    %edi
  803c94:	89 d0                	mov    %edx,%eax
  803c96:	31 d2                	xor    %edx,%edx
  803c98:	83 c4 1c             	add    $0x1c,%esp
  803c9b:	5b                   	pop    %ebx
  803c9c:	5e                   	pop    %esi
  803c9d:	5f                   	pop    %edi
  803c9e:	5d                   	pop    %ebp
  803c9f:	c3                   	ret    
  803ca0:	39 f0                	cmp    %esi,%eax
  803ca2:	0f 87 ac 00 00 00    	ja     803d54 <__umoddi3+0xfc>
  803ca8:	0f bd e8             	bsr    %eax,%ebp
  803cab:	83 f5 1f             	xor    $0x1f,%ebp
  803cae:	0f 84 ac 00 00 00    	je     803d60 <__umoddi3+0x108>
  803cb4:	bf 20 00 00 00       	mov    $0x20,%edi
  803cb9:	29 ef                	sub    %ebp,%edi
  803cbb:	89 fe                	mov    %edi,%esi
  803cbd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803cc1:	89 e9                	mov    %ebp,%ecx
  803cc3:	d3 e0                	shl    %cl,%eax
  803cc5:	89 d7                	mov    %edx,%edi
  803cc7:	89 f1                	mov    %esi,%ecx
  803cc9:	d3 ef                	shr    %cl,%edi
  803ccb:	09 c7                	or     %eax,%edi
  803ccd:	89 e9                	mov    %ebp,%ecx
  803ccf:	d3 e2                	shl    %cl,%edx
  803cd1:	89 14 24             	mov    %edx,(%esp)
  803cd4:	89 d8                	mov    %ebx,%eax
  803cd6:	d3 e0                	shl    %cl,%eax
  803cd8:	89 c2                	mov    %eax,%edx
  803cda:	8b 44 24 08          	mov    0x8(%esp),%eax
  803cde:	d3 e0                	shl    %cl,%eax
  803ce0:	89 44 24 04          	mov    %eax,0x4(%esp)
  803ce4:	8b 44 24 08          	mov    0x8(%esp),%eax
  803ce8:	89 f1                	mov    %esi,%ecx
  803cea:	d3 e8                	shr    %cl,%eax
  803cec:	09 d0                	or     %edx,%eax
  803cee:	d3 eb                	shr    %cl,%ebx
  803cf0:	89 da                	mov    %ebx,%edx
  803cf2:	f7 f7                	div    %edi
  803cf4:	89 d3                	mov    %edx,%ebx
  803cf6:	f7 24 24             	mull   (%esp)
  803cf9:	89 c6                	mov    %eax,%esi
  803cfb:	89 d1                	mov    %edx,%ecx
  803cfd:	39 d3                	cmp    %edx,%ebx
  803cff:	0f 82 87 00 00 00    	jb     803d8c <__umoddi3+0x134>
  803d05:	0f 84 91 00 00 00    	je     803d9c <__umoddi3+0x144>
  803d0b:	8b 54 24 04          	mov    0x4(%esp),%edx
  803d0f:	29 f2                	sub    %esi,%edx
  803d11:	19 cb                	sbb    %ecx,%ebx
  803d13:	89 d8                	mov    %ebx,%eax
  803d15:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803d19:	d3 e0                	shl    %cl,%eax
  803d1b:	89 e9                	mov    %ebp,%ecx
  803d1d:	d3 ea                	shr    %cl,%edx
  803d1f:	09 d0                	or     %edx,%eax
  803d21:	89 e9                	mov    %ebp,%ecx
  803d23:	d3 eb                	shr    %cl,%ebx
  803d25:	89 da                	mov    %ebx,%edx
  803d27:	83 c4 1c             	add    $0x1c,%esp
  803d2a:	5b                   	pop    %ebx
  803d2b:	5e                   	pop    %esi
  803d2c:	5f                   	pop    %edi
  803d2d:	5d                   	pop    %ebp
  803d2e:	c3                   	ret    
  803d2f:	90                   	nop
  803d30:	89 fd                	mov    %edi,%ebp
  803d32:	85 ff                	test   %edi,%edi
  803d34:	75 0b                	jne    803d41 <__umoddi3+0xe9>
  803d36:	b8 01 00 00 00       	mov    $0x1,%eax
  803d3b:	31 d2                	xor    %edx,%edx
  803d3d:	f7 f7                	div    %edi
  803d3f:	89 c5                	mov    %eax,%ebp
  803d41:	89 f0                	mov    %esi,%eax
  803d43:	31 d2                	xor    %edx,%edx
  803d45:	f7 f5                	div    %ebp
  803d47:	89 c8                	mov    %ecx,%eax
  803d49:	f7 f5                	div    %ebp
  803d4b:	89 d0                	mov    %edx,%eax
  803d4d:	e9 44 ff ff ff       	jmp    803c96 <__umoddi3+0x3e>
  803d52:	66 90                	xchg   %ax,%ax
  803d54:	89 c8                	mov    %ecx,%eax
  803d56:	89 f2                	mov    %esi,%edx
  803d58:	83 c4 1c             	add    $0x1c,%esp
  803d5b:	5b                   	pop    %ebx
  803d5c:	5e                   	pop    %esi
  803d5d:	5f                   	pop    %edi
  803d5e:	5d                   	pop    %ebp
  803d5f:	c3                   	ret    
  803d60:	3b 04 24             	cmp    (%esp),%eax
  803d63:	72 06                	jb     803d6b <__umoddi3+0x113>
  803d65:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803d69:	77 0f                	ja     803d7a <__umoddi3+0x122>
  803d6b:	89 f2                	mov    %esi,%edx
  803d6d:	29 f9                	sub    %edi,%ecx
  803d6f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803d73:	89 14 24             	mov    %edx,(%esp)
  803d76:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803d7a:	8b 44 24 04          	mov    0x4(%esp),%eax
  803d7e:	8b 14 24             	mov    (%esp),%edx
  803d81:	83 c4 1c             	add    $0x1c,%esp
  803d84:	5b                   	pop    %ebx
  803d85:	5e                   	pop    %esi
  803d86:	5f                   	pop    %edi
  803d87:	5d                   	pop    %ebp
  803d88:	c3                   	ret    
  803d89:	8d 76 00             	lea    0x0(%esi),%esi
  803d8c:	2b 04 24             	sub    (%esp),%eax
  803d8f:	19 fa                	sbb    %edi,%edx
  803d91:	89 d1                	mov    %edx,%ecx
  803d93:	89 c6                	mov    %eax,%esi
  803d95:	e9 71 ff ff ff       	jmp    803d0b <__umoddi3+0xb3>
  803d9a:	66 90                	xchg   %ax,%ax
  803d9c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803da0:	72 ea                	jb     803d8c <__umoddi3+0x134>
  803da2:	89 d9                	mov    %ebx,%ecx
  803da4:	e9 62 ff ff ff       	jmp    803d0b <__umoddi3+0xb3>
