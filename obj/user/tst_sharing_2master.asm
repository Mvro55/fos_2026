
obj/user/tst_sharing_2master:     file format elf32-i386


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
  800031:	e8 76 1c 00 00       	call   801cac <libmain>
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
  800067:	e8 b6 32 00 00       	call   803322 <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 f9 32 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 87 30 00 00       	call   80314e <malloc>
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
  8000df:	e8 3e 32 00 00       	call   803322 <sys_calculate_free_frames>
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
  800125:	68 20 41 80 00       	push   $0x804120
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 f2 20 00 00       	call   802223 <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 34 32 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 9c 41 80 00       	push   $0x80419c
  800150:	6a 0c                	push   $0xc
  800152:	e8 cc 20 00 00       	call   802223 <cprintf_colored>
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
  800174:	e8 a9 31 00 00       	call   803322 <sys_calculate_free_frames>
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
  8001b9:	e8 64 31 00 00       	call   803322 <sys_calculate_free_frames>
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
  8001f8:	68 14 42 80 00       	push   $0x804214
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 1f 20 00 00       	call   802223 <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 61 31 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 a0 42 80 00       	push   $0x8042a0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 f2 1f 00 00       	call   802223 <cprintf_colored>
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
  800270:	e8 38 34 00 00       	call   8036ad <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 18 43 80 00       	push   $0x804318
  80028f:	6a 0c                	push   $0xc
  800291:	e8 8d 1f 00 00       	call   802223 <cprintf_colored>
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
  8002ae:	e8 6f 30 00 00       	call   803322 <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 b2 30 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 ab 2e 00 00       	call   80317c <free>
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
  8002fc:	e8 6c 30 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 50 43 80 00       	push   $0x804350
  800318:	6a 0c                	push   $0xc
  80031a:	e8 04 1f 00 00       	call   802223 <cprintf_colored>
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
  8003b4:	68 9c 43 80 00       	push   $0x80439c
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 63 1e 00 00       	call   802223 <cprintf_colored>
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
  8003d8:	e8 d0 32 00 00       	call   8036ad <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 d8 43 80 00       	push   $0x8043d8
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 25 1e 00 00       	call   802223 <cprintf_colored>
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
  800414:	68 10 44 80 00       	push   $0x804410
  800419:	6a 03                	push   $0x3
  80041b:	e8 03 1e 00 00       	call   802223 <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 21 2d 00 00       	call   80314e <malloc>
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
  800479:	68 5c 44 80 00       	push   $0x80445c
  80047e:	6a 03                	push   $0x3
  800480:	e8 9e 1d 00 00       	call   802223 <cprintf_colored>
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
  800542:	68 8c 44 80 00       	push   $0x80448c
  800547:	6a 0c                	push   $0xc
  800549:	e8 d5 1c 00 00       	call   802223 <cprintf_colored>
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
  80061c:	68 8c 44 80 00       	push   $0x80448c
  800621:	6a 0c                	push   $0xc
  800623:	e8 fb 1b 00 00       	call   802223 <cprintf_colored>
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
  8006f6:	68 8c 44 80 00       	push   $0x80448c
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 21 1b 00 00       	call   802223 <cprintf_colored>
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
  8007d0:	68 8c 44 80 00       	push   $0x80448c
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 47 1a 00 00       	call   802223 <cprintf_colored>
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
  8008aa:	68 8c 44 80 00       	push   $0x80448c
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 6d 19 00 00       	call   802223 <cprintf_colored>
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
  800984:	68 8c 44 80 00       	push   $0x80448c
  800989:	6a 0c                	push   $0xc
  80098b:	e8 93 18 00 00       	call   802223 <cprintf_colored>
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
  800a82:	68 8c 44 80 00       	push   $0x80448c
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 95 17 00 00       	call   802223 <cprintf_colored>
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
  800b80:	68 8c 44 80 00       	push   $0x80448c
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 97 16 00 00       	call   802223 <cprintf_colored>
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
  800c7e:	68 8c 44 80 00       	push   $0x80448c
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 99 15 00 00       	call   802223 <cprintf_colored>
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
  800d7c:	68 8c 44 80 00       	push   $0x80448c
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 9b 14 00 00       	call   802223 <cprintf_colored>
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
  800e69:	68 8c 44 80 00       	push   $0x80448c
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 ae 13 00 00       	call   802223 <cprintf_colored>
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
  800f56:	68 8c 44 80 00       	push   $0x80448c
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 c1 12 00 00       	call   802223 <cprintf_colored>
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
  801043:	68 8c 44 80 00       	push   $0x80448c
  801048:	6a 0c                	push   $0xc
  80104a:	e8 d4 11 00 00       	call   802223 <cprintf_colored>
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
  801066:	68 de 44 80 00       	push   $0x8044de
  80106b:	6a 03                	push   $0x3
  80106d:	e8 b1 11 00 00       	call   802223 <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 97 22 00 00       	call   803322 <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 d7 22 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 88 20 00 00       	call   80314e <malloc>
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
  8010f0:	68 fc 44 80 00       	push   $0x8044fc
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 27 11 00 00       	call   802223 <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 69 22 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 38 45 80 00       	push   $0x804538
  801121:	6a 0c                	push   $0xc
  801123:	e8 fb 10 00 00       	call   802223 <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 f2 21 00 00       	call   803322 <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 a8 45 80 00       	push   $0x8045a8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 cf 10 00 00       	call   802223 <cprintf_colored>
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
  80117e:	e8 cb 1f 00 00       	call   80314e <malloc>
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
  801225:	68 f0 45 80 00       	push   $0x8045f0
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 f2 0f 00 00       	call   802223 <cprintf_colored>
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
  801256:	e8 52 24 00 00       	call   8036ad <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 50 46 80 00       	push   $0x804650
  801275:	6a 0c                	push   $0xc
  801277:	e8 a7 0f 00 00       	call   802223 <cprintf_colored>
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
  801297:	e8 21 18 00 00       	call   802abd <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 66 20 00 00       	call   803322 <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 a9 20 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 94 46 80 00       	push   $0x804694
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 31 0f 00 00       	call   802223 <cprintf_colored>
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
  801339:	68 cc 46 80 00       	push   $0x8046cc
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 eb 46 80 00       	push   $0x8046eb
  801348:	e8 db 0b 00 00       	call   801f28 <_panic>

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
  801391:	68 08 47 80 00       	push   $0x804708
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 eb 46 80 00       	push   $0x8046eb
  8013a0:	e8 83 0b 00 00       	call   801f28 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 28 47 80 00       	push   $0x804728
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 6f 0e 00 00       	call   802223 <cprintf_colored>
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
  8013e3:	68 80 47 80 00       	push   $0x804780
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 34 0e 00 00       	call   802223 <cprintf_colored>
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
  801420:	68 cc 47 80 00       	push   $0x8047cc
  801425:	6a 03                	push   $0x3
  801427:	e8 f7 0d 00 00       	call   802223 <cprintf_colored>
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
  80149f:	68 0c 48 80 00       	push   $0x80480c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 78 0d 00 00       	call   802223 <cprintf_colored>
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
  80155a:	68 64 48 80 00       	push   $0x804864
  80155f:	6a 03                	push   $0x3
  801561:	e8 bd 0c 00 00       	call   802223 <cprintf_colored>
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
  8015fe:	68 8b 48 80 00       	push   $0x80488b
  801603:	6a 0c                	push   $0xc
  801605:	e8 19 0c 00 00       	call   802223 <cprintf_colored>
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
  80162b:	68 a0 48 80 00       	push   $0x8048a0
  801630:	6a 03                	push   $0x3
  801632:	e8 ec 0b 00 00       	call   802223 <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 20 1d 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 cc 48 80 00       	push   $0x8048cc
  801667:	6a 0c                	push   $0xc
  801669:	e8 b5 0b 00 00       	call   802223 <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 a9 1c 00 00       	call   803322 <sys_calculate_free_frames>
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
  8016cd:	68 38 49 80 00       	push   $0x804938
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 4a 0b 00 00       	call   802223 <cprintf_colored>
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
	 * WE COMPARE THE DIFF IN FREE FRAMES BY "AT LEAST" RULE
	 * INSTEAD OF "EQUAL" RULE SINCE IT'S POSSIBLE THAT SOME
	 * PAGES ARE ALLOCATED IN KERNEL BLOCK ALLOCATOR OR USER
	 * BLOCK ALLOCATOR DUE TO DIFFERENT MANAGEMENT OF USER HEAP
	 *********************************************************/
	cprintf_colored(TEXT_yellow, "%~************************************************\n");
  801700:	83 ec 08             	sub    $0x8,%esp
  801703:	68 90 49 80 00       	push   $0x804990
  801708:	6a 0e                	push   $0xe
  80170a:	e8 14 0b 00 00       	call   802223 <cprintf_colored>
  80170f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~MAKE SURE to have a FRESH RUN for this test\n(i.e. don't run any program/test before it)\n");
  801712:	83 ec 08             	sub    $0x8,%esp
  801715:	68 c4 49 80 00       	push   $0x8049c4
  80171a:	6a 0e                	push   $0xe
  80171c:	e8 02 0b 00 00       	call   802223 <cprintf_colored>
  801721:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_yellow, "%~************************************************\n\n\n");
  801724:	83 ec 08             	sub    $0x8,%esp
  801727:	68 20 4a 80 00       	push   $0x804a20
  80172c:	6a 0e                	push   $0xe
  80172e:	e8 f0 0a 00 00       	call   802223 <cprintf_colored>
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
  801753:	68 58 4a 80 00       	push   $0x804a58
  801758:	6a 1b                	push   $0x1b
  80175a:	68 85 4a 80 00       	push   $0x804a85
  80175f:	e8 c4 07 00 00       	call   801f28 <_panic>
#else
	panic("make sure to enable the kernel heap: USE_KHEAP=1");
#endif
	/*=================================================*/

	int eval = 0;
  801764:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  80176b:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
	uint32 pagealloc_start = ACTUAL_PAGE_ALLOC_START; //UHS
  801772:	c7 45 e8 00 00 00 80 	movl   $0x80000000,-0x18(%ebp)
	uint32 *x, *y, *z ;
	int diff, expected;
	int freeFrames, usedDiskPages ;
	int extraPages = 2;
  801779:	c7 45 ec 02 00 00 00 	movl   $0x2,-0x14(%ebp)

	//x: Readonly
	freeFrames = sys_calculate_free_frames() ;
  801780:	e8 9d 1b 00 00       	call   803322 <sys_calculate_free_frames>
  801785:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801788:	e8 e0 1b 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  80178d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	x = smalloc("x", 4, 0);
  801790:	83 ec 04             	sub    $0x4,%esp
  801793:	6a 00                	push   $0x0
  801795:	6a 04                	push   $0x4
  801797:	68 a0 4a 80 00       	push   $0x804aa0
  80179c:	e8 f5 19 00 00       	call   803196 <smalloc>
  8017a1:	83 c4 10             	add    $0x10,%esp
  8017a4:	89 45 dc             	mov    %eax,-0x24(%ebp)
	if (x != (uint32*)pagealloc_start)
  8017a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8017aa:	39 45 dc             	cmp    %eax,-0x24(%ebp)
  8017ad:	74 19                	je     8017c8 <_main+0xda>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8017af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8017b6:	83 ec 08             	sub    $0x8,%esp
  8017b9:	68 a4 4a 80 00       	push   $0x804aa4
  8017be:	6a 0c                	push   $0xc
  8017c0:	e8 5e 0a 00 00       	call   802223 <cprintf_colored>
  8017c5:	83 c4 10             	add    $0x10,%esp
	expected = 1+1 ; /*1page +1table*/
  8017c8:	c7 45 d8 02 00 00 00 	movl   $0x2,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8017cf:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8017d2:	e8 4b 1b 00 00       	call   803322 <sys_calculate_free_frames>
  8017d7:	29 c3                	sub    %eax,%ebx
  8017d9:	89 d8                	mov    %ebx,%eax
  8017db:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages /*KH Block: 1 page for Buddy + UH Block: max of 1 page for Buddy (if any)*/ ))
  8017de:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8017e1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8017e4:	01 d0                	add    %edx,%eax
  8017e6:	83 ec 04             	sub    $0x4,%esp
  8017e9:	50                   	push   %eax
  8017ea:	ff 75 d8             	pushl  -0x28(%ebp)
  8017ed:	ff 75 d4             	pushl  -0x2c(%ebp)
  8017f0:	e8 43 e8 ff ff       	call   800038 <inRange>
  8017f5:	83 c4 10             	add    $0x10,%esp
  8017f8:	85 c0                	test   %eax,%eax
  8017fa:	75 30                	jne    80182c <_main+0x13e>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=[%d, %d]): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected, expected +1 +2);}
  8017fc:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801806:	8d 58 03             	lea    0x3(%eax),%ebx
  801809:	8b 75 e4             	mov    -0x1c(%ebp),%esi
  80180c:	e8 11 1b 00 00       	call   803322 <sys_calculate_free_frames>
  801811:	29 c6                	sub    %eax,%esi
  801813:	89 f0                	mov    %esi,%eax
  801815:	83 ec 0c             	sub    $0xc,%esp
  801818:	53                   	push   %ebx
  801819:	ff 75 d8             	pushl  -0x28(%ebp)
  80181c:	50                   	push   %eax
  80181d:	68 08 4b 80 00       	push   $0x804b08
  801822:	6a 0c                	push   $0xc
  801824:	e8 fa 09 00 00       	call   802223 <cprintf_colored>
  801829:	83 c4 20             	add    $0x20,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  80182c:	e8 3c 1b 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  801831:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801834:	74 19                	je     80184f <_main+0x161>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801836:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80183d:	83 ec 08             	sub    $0x8,%esp
  801840:	68 a7 4b 80 00       	push   $0x804ba7
  801845:	6a 0c                	push   $0xc
  801847:	e8 d7 09 00 00       	call   802223 <cprintf_colored>
  80184c:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  80184f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801852:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801855:	01 d0                	add    %edx,%eax
  801857:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80185a:	75 09                	jne    801865 <_main+0x177>
  80185c:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801863:	eb 15                	jmp    80187a <_main+0x18c>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801865:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801868:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80186b:	01 d0                	add    %edx,%eax
  80186d:	48                   	dec    %eax
  80186e:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801871:	75 07                	jne    80187a <_main+0x18c>
  801873:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	//y: Readonly
	freeFrames = sys_calculate_free_frames() ;
  80187a:	e8 a3 1a 00 00       	call   803322 <sys_calculate_free_frames>
  80187f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801882:	e8 e6 1a 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  801887:	89 45 e0             	mov    %eax,-0x20(%ebp)
	y = smalloc("y", 4, 0);
  80188a:	83 ec 04             	sub    $0x4,%esp
  80188d:	6a 00                	push   $0x0
  80188f:	6a 04                	push   $0x4
  801891:	68 c4 4b 80 00       	push   $0x804bc4
  801896:	e8 fb 18 00 00       	call   803196 <smalloc>
  80189b:	83 c4 10             	add    $0x10,%esp
  80189e:	89 45 d0             	mov    %eax,-0x30(%ebp)
	if (y != (uint32*)(pagealloc_start + 1 * PAGE_SIZE))
  8018a1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8018a4:	05 00 10 00 00       	add    $0x1000,%eax
  8018a9:	3b 45 d0             	cmp    -0x30(%ebp),%eax
  8018ac:	74 19                	je     8018c7 <_main+0x1d9>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  8018ae:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8018b5:	83 ec 08             	sub    $0x8,%esp
  8018b8:	68 a4 4a 80 00       	push   $0x804aa4
  8018bd:	6a 0c                	push   $0xc
  8018bf:	e8 5f 09 00 00       	call   802223 <cprintf_colored>
  8018c4:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8018c7:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8018ce:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8018d1:	e8 4c 1a 00 00       	call   803322 <sys_calculate_free_frames>
  8018d6:	29 c3                	sub    %eax,%ebx
  8018d8:	89 d8                	mov    %ebx,%eax
  8018da:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages))
  8018dd:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8018e0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8018e3:	01 d0                	add    %edx,%eax
  8018e5:	83 ec 04             	sub    $0x4,%esp
  8018e8:	50                   	push   %eax
  8018e9:	ff 75 d8             	pushl  -0x28(%ebp)
  8018ec:	ff 75 d4             	pushl  -0x2c(%ebp)
  8018ef:	e8 44 e7 ff ff       	call   800038 <inRange>
  8018f4:	83 c4 10             	add    $0x10,%esp
  8018f7:	85 c0                	test   %eax,%eax
  8018f9:	75 26                	jne    801921 <_main+0x233>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  8018fb:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801902:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  801905:	e8 18 1a 00 00       	call   803322 <sys_calculate_free_frames>
  80190a:	29 c3                	sub    %eax,%ebx
  80190c:	89 d8                	mov    %ebx,%eax
  80190e:	ff 75 d8             	pushl  -0x28(%ebp)
  801911:	50                   	push   %eax
  801912:	68 c8 4b 80 00       	push   $0x804bc8
  801917:	6a 0c                	push   $0xc
  801919:	e8 05 09 00 00       	call   802223 <cprintf_colored>
  80191e:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801921:	e8 47 1a 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  801926:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801929:	74 19                	je     801944 <_main+0x256>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  80192b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801932:	83 ec 08             	sub    $0x8,%esp
  801935:	68 a7 4b 80 00       	push   $0x804ba7
  80193a:	6a 0c                	push   $0xc
  80193c:	e8 e2 08 00 00       	call   802223 <cprintf_colored>
  801941:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801944:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801947:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80194a:	01 d0                	add    %edx,%eax
  80194c:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  80194f:	75 09                	jne    80195a <_main+0x26c>
  801951:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801958:	eb 15                	jmp    80196f <_main+0x281>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  80195a:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80195d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801960:	01 d0                	add    %edx,%eax
  801962:	48                   	dec    %eax
  801963:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801966:	75 07                	jne    80196f <_main+0x281>
  801968:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	//z: Writable
	freeFrames = sys_calculate_free_frames() ;
  80196f:	e8 ae 19 00 00       	call   803322 <sys_calculate_free_frames>
  801974:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	usedDiskPages = sys_pf_calculate_allocated_pages();
  801977:	e8 f1 19 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  80197c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	z = smalloc("z", 4, 1);
  80197f:	83 ec 04             	sub    $0x4,%esp
  801982:	6a 01                	push   $0x1
  801984:	6a 04                	push   $0x4
  801986:	68 61 4c 80 00       	push   $0x804c61
  80198b:	e8 06 18 00 00       	call   803196 <smalloc>
  801990:	83 c4 10             	add    $0x10,%esp
  801993:	89 45 cc             	mov    %eax,-0x34(%ebp)
	if (z != (uint32*)(pagealloc_start + 2 * PAGE_SIZE)) {is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nCreate(): Returned address is not correct. make sure that you align the allocation on 4KB boundary");}
  801996:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801999:	05 00 20 00 00       	add    $0x2000,%eax
  80199e:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  8019a1:	74 19                	je     8019bc <_main+0x2ce>
  8019a3:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019aa:	83 ec 08             	sub    $0x8,%esp
  8019ad:	68 a4 4a 80 00       	push   $0x804aa4
  8019b2:	6a 0c                	push   $0xc
  8019b4:	e8 6a 08 00 00       	call   802223 <cprintf_colored>
  8019b9:	83 c4 10             	add    $0x10,%esp
	expected = 1 ; /*1page*/
  8019bc:	c7 45 d8 01 00 00 00 	movl   $0x1,-0x28(%ebp)
	diff = (freeFrames - sys_calculate_free_frames());
  8019c3:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019c6:	e8 57 19 00 00       	call   803322 <sys_calculate_free_frames>
  8019cb:	29 c3                	sub    %eax,%ebx
  8019cd:	89 d8                	mov    %ebx,%eax
  8019cf:	89 45 d4             	mov    %eax,-0x2c(%ebp)
	if (!inRange(diff, expected, expected + extraPages))
  8019d2:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8019d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8019d8:	01 d0                	add    %edx,%eax
  8019da:	83 ec 04             	sub    $0x4,%esp
  8019dd:	50                   	push   %eax
  8019de:	ff 75 d8             	pushl  -0x28(%ebp)
  8019e1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8019e4:	e8 4f e6 ff ff       	call   800038 <inRange>
  8019e9:	83 c4 10             	add    $0x10,%esp
  8019ec:	85 c0                	test   %eax,%eax
  8019ee:	75 26                	jne    801a16 <_main+0x328>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nWrong allocation (current=%d, expected=%d): make sure that you allocate the required space in the user environment and add its frames to frames_storage", freeFrames - sys_calculate_free_frames(), expected);}
  8019f0:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8019f7:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
  8019fa:	e8 23 19 00 00       	call   803322 <sys_calculate_free_frames>
  8019ff:	29 c3                	sub    %eax,%ebx
  801a01:	89 d8                	mov    %ebx,%eax
  801a03:	ff 75 d8             	pushl  -0x28(%ebp)
  801a06:	50                   	push   %eax
  801a07:	68 c8 4b 80 00       	push   $0x804bc8
  801a0c:	6a 0c                	push   $0xc
  801a0e:	e8 10 08 00 00       	call   802223 <cprintf_colored>
  801a13:	83 c4 10             	add    $0x10,%esp
	if( (sys_pf_calculate_allocated_pages() - usedDiskPages) !=  0)
  801a16:	e8 52 19 00 00       	call   80336d <sys_pf_calculate_allocated_pages>
  801a1b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  801a1e:	74 19                	je     801a39 <_main+0x34b>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "Wrong page file allocation: ");}
  801a20:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801a27:	83 ec 08             	sub    $0x8,%esp
  801a2a:	68 a7 4b 80 00       	push   $0x804ba7
  801a2f:	6a 0c                	push   $0xc
  801a31:	e8 ed 07 00 00       	call   802223 <cprintf_colored>
  801a36:	83 c4 10             	add    $0x10,%esp
	if (diff == expected + extraPages) extraPages = 0; //if extraPage is allocated for KH & UH, then no extra will be expected since there'll be free blocks in Block Allo since last allocation
  801a39:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a3f:	01 d0                	add    %edx,%eax
  801a41:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a44:	75 09                	jne    801a4f <_main+0x361>
  801a46:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  801a4d:	eb 15                	jmp    801a64 <_main+0x376>
	else if (diff == expected + extraPages - 1) extraPages = 1; //if extraPages is allocated for either KH or UH, then max of one extra will be expected
  801a4f:	8b 55 d8             	mov    -0x28(%ebp),%edx
  801a52:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801a55:	01 d0                	add    %edx,%eax
  801a57:	48                   	dec    %eax
  801a58:	3b 45 d4             	cmp    -0x2c(%ebp),%eax
  801a5b:	75 07                	jne    801a64 <_main+0x376>
  801a5d:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)

	if (LIST_SIZE(&(myEnv->shareHandles.share_handles_list)) != 3)
  801a64:	a1 38 62 94 00       	mov    0x946238,%eax
  801a69:	8b 80 24 0f 00 00    	mov    0xf24(%eax),%eax
  801a6f:	83 f8 03             	cmp    $0x3,%eax
  801a72:	74 19                	je     801a8d <_main+0x39f>
	{
		is_correct = 0;
  801a74:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		cprintf_colored(TEXT_TESTERR_CLR, "%~Share handles are not stored in the env\n");
  801a7b:	83 ec 08             	sub    $0x8,%esp
  801a7e:	68 64 4c 80 00       	push   $0x804c64
  801a83:	6a 0c                	push   $0xc
  801a85:	e8 99 07 00 00       	call   802223 <cprintf_colored>
  801a8a:	83 c4 10             	add    $0x10,%esp
	}

	if (is_correct)	eval+=25;
  801a8d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801a91:	74 04                	je     801a97 <_main+0x3a9>
  801a93:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801a97:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	*x = 10 ;
  801a9e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801aa1:	c7 00 0a 00 00 00    	movl   $0xa,(%eax)
	*y = 20 ;
  801aa7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801aaa:	c7 00 14 00 00 00    	movl   $0x14,(%eax)

	int id1, id2, id3;
	id1 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801ab0:	a1 38 62 94 00       	mov    0x946238,%eax
  801ab5:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801abb:	a1 38 62 94 00       	mov    0x946238,%eax
  801ac0:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801ac6:	a1 38 62 94 00       	mov    0x946238,%eax
  801acb:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801ad1:	51                   	push   %ecx
  801ad2:	52                   	push   %edx
  801ad3:	50                   	push   %eax
  801ad4:	68 8f 4c 80 00       	push   $0x804c8f
  801ad9:	e8 9e 19 00 00       	call   80347c <sys_create_env>
  801ade:	83 c4 10             	add    $0x10,%esp
  801ae1:	89 45 c8             	mov    %eax,-0x38(%ebp)
	id2 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801ae4:	a1 38 62 94 00       	mov    0x946238,%eax
  801ae9:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801aef:	a1 38 62 94 00       	mov    0x946238,%eax
  801af4:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801afa:	a1 38 62 94 00       	mov    0x946238,%eax
  801aff:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801b05:	51                   	push   %ecx
  801b06:	52                   	push   %edx
  801b07:	50                   	push   %eax
  801b08:	68 8f 4c 80 00       	push   $0x804c8f
  801b0d:	e8 6a 19 00 00       	call   80347c <sys_create_env>
  801b12:	83 c4 10             	add    $0x10,%esp
  801b15:	89 45 c4             	mov    %eax,-0x3c(%ebp)
	id3 = sys_create_env("shr2Slave1", (myEnv->page_WS_max_size), (myEnv->page_2nd_WS_size),(myEnv->percentage_of_WS_pages_to_be_removed));
  801b18:	a1 38 62 94 00       	mov    0x946238,%eax
  801b1d:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801b23:	a1 38 62 94 00       	mov    0x946238,%eax
  801b28:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801b2e:	a1 38 62 94 00       	mov    0x946238,%eax
  801b33:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801b39:	51                   	push   %ecx
  801b3a:	52                   	push   %edx
  801b3b:	50                   	push   %eax
  801b3c:	68 8f 4c 80 00       	push   $0x804c8f
  801b41:	e8 36 19 00 00       	call   80347c <sys_create_env>
  801b46:	83 c4 10             	add    $0x10,%esp
  801b49:	89 45 c0             	mov    %eax,-0x40(%ebp)

	//to check that the slave environments completed successfully
	rsttst();
  801b4c:	e8 41 1a 00 00       	call   803592 <rsttst>

	sys_run_env(id1);
  801b51:	83 ec 0c             	sub    $0xc,%esp
  801b54:	ff 75 c8             	pushl  -0x38(%ebp)
  801b57:	e8 3e 19 00 00       	call   80349a <sys_run_env>
  801b5c:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id2);
  801b5f:	83 ec 0c             	sub    $0xc,%esp
  801b62:	ff 75 c4             	pushl  -0x3c(%ebp)
  801b65:	e8 30 19 00 00       	call   80349a <sys_run_env>
  801b6a:	83 c4 10             	add    $0x10,%esp
	sys_run_env(id3);
  801b6d:	83 ec 0c             	sub    $0xc,%esp
  801b70:	ff 75 c0             	pushl  -0x40(%ebp)
  801b73:	e8 22 19 00 00       	call   80349a <sys_run_env>
  801b78:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environments completed successfully
	while (gettst()!=3) ;// panic("test failed");
  801b7b:	90                   	nop
  801b7c:	e8 8b 1a 00 00       	call   80360c <gettst>
  801b81:	83 f8 03             	cmp    $0x3,%eax
  801b84:	75 f6                	jne    801b7c <_main+0x48e>

	if (*z != 30)
  801b86:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801b89:	8b 00                	mov    (%eax),%eax
  801b8b:	83 f8 1e             	cmp    $0x1e,%eax
  801b8e:	74 19                	je     801ba9 <_main+0x4bb>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801b90:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801b97:	83 ec 08             	sub    $0x8,%esp
  801b9a:	68 9c 4c 80 00       	push   $0x804c9c
  801b9f:	6a 0c                	push   $0xc
  801ba1:	e8 7d 06 00 00       	call   802223 <cprintf_colored>
  801ba6:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801ba9:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801bad:	74 04                	je     801bb3 <_main+0x4c5>
  801baf:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801bb3:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	atomic_cprintf("\n%@Now, attempting to write a ReadOnly variable\n\n\n");
  801bba:	83 ec 0c             	sub    $0xc,%esp
  801bbd:	68 ec 4c 80 00       	push   $0x804cec
  801bc2:	e8 a1 06 00 00       	call   802268 <atomic_cprintf>
  801bc7:	83 c4 10             	add    $0x10,%esp

	id1 = sys_create_env("shr2Slave2", (myEnv->page_WS_max_size),(myEnv->page_2nd_WS_size), (myEnv->percentage_of_WS_pages_to_be_removed));
  801bca:	a1 38 62 94 00       	mov    0x946238,%eax
  801bcf:	8b 88 80 05 00 00    	mov    0x580(%eax),%ecx
  801bd5:	a1 38 62 94 00       	mov    0x946238,%eax
  801bda:	8b 90 a8 00 00 00    	mov    0xa8(%eax),%edx
  801be0:	a1 38 62 94 00       	mov    0x946238,%eax
  801be5:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  801beb:	51                   	push   %ecx
  801bec:	52                   	push   %edx
  801bed:	50                   	push   %eax
  801bee:	68 1f 4d 80 00       	push   $0x804d1f
  801bf3:	e8 84 18 00 00       	call   80347c <sys_create_env>
  801bf8:	83 c4 10             	add    $0x10,%esp
  801bfb:	89 45 c8             	mov    %eax,-0x38(%ebp)

	sys_run_env(id1);
  801bfe:	83 ec 0c             	sub    $0xc,%esp
  801c01:	ff 75 c8             	pushl  -0x38(%ebp)
  801c04:	e8 91 18 00 00       	call   80349a <sys_run_env>
  801c09:	83 c4 10             	add    $0x10,%esp

	//to ensure that the slave environment edits the z variable
	while (gettst() != 4) ;
  801c0c:	90                   	nop
  801c0d:	e8 fa 19 00 00       	call   80360c <gettst>
  801c12:	83 f8 04             	cmp    $0x4,%eax
  801c15:	75 f6                	jne    801c0d <_main+0x51f>


	if (*z != 50)
  801c17:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801c1a:	8b 00                	mov    (%eax),%eax
  801c1c:	83 f8 32             	cmp    $0x32,%eax
  801c1f:	74 19                	je     801c3a <_main+0x54c>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801c21:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c28:	83 ec 08             	sub    $0x8,%esp
  801c2b:	68 9c 4c 80 00       	push   $0x804c9c
  801c30:	6a 0c                	push   $0xc
  801c32:	e8 ec 05 00 00       	call   802223 <cprintf_colored>
  801c37:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c3a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c3e:	74 04                	je     801c44 <_main+0x556>
  801c40:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c44:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	//Signal slave2
	inctst();
  801c4b:	e8 a2 19 00 00       	call   8035f2 <inctst>

	//to ensure that the slave environment attempt to edit the x variable
	while (gettst()!=6) ;// panic("test failed");
  801c50:	90                   	nop
  801c51:	e8 b6 19 00 00       	call   80360c <gettst>
  801c56:	83 f8 06             	cmp    $0x6,%eax
  801c59:	75 f6                	jne    801c51 <_main+0x563>

	if (*x != 10)
  801c5b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c5e:	8b 00                	mov    (%eax),%eax
  801c60:	83 f8 0a             	cmp    $0xa,%eax
  801c63:	74 19                	je     801c7e <_main+0x590>
	{is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR, "\nError!! Please check the creation (or the getting) of shared variables!!\n\n\n");}
  801c65:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801c6c:	83 ec 08             	sub    $0x8,%esp
  801c6f:	68 9c 4c 80 00       	push   $0x804c9c
  801c74:	6a 0c                	push   $0xc
  801c76:	e8 a8 05 00 00       	call   802223 <cprintf_colored>
  801c7b:	83 c4 10             	add    $0x10,%esp

	if (is_correct)	eval+=25;
  801c7e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801c82:	74 04                	je     801c88 <_main+0x59a>
  801c84:	83 45 f4 19          	addl   $0x19,-0xc(%ebp)
	is_correct = 1;
  801c88:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	cprintf_colored(TEXT_light_green, "\n\n%~Test of Shared Variables [Create & Get] completed. Eval = %d%%\n\n", eval);
  801c8f:	83 ec 04             	sub    $0x4,%esp
  801c92:	ff 75 f4             	pushl  -0xc(%ebp)
  801c95:	68 2c 4d 80 00       	push   $0x804d2c
  801c9a:	6a 0a                	push   $0xa
  801c9c:	e8 82 05 00 00       	call   802223 <cprintf_colored>
  801ca1:	83 c4 10             	add    $0x10,%esp
	return;
  801ca4:	90                   	nop
}
  801ca5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ca8:	5b                   	pop    %ebx
  801ca9:	5e                   	pop    %esi
  801caa:	5d                   	pop    %ebp
  801cab:	c3                   	ret    

00801cac <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801cac:	55                   	push   %ebp
  801cad:	89 e5                	mov    %esp,%ebp
  801caf:	57                   	push   %edi
  801cb0:	56                   	push   %esi
  801cb1:	53                   	push   %ebx
  801cb2:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801cb8:	e8 2d 18 00 00       	call   8034ea <sys_getenvindex>
  801cbd:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  801cc0:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801cc3:	89 d0                	mov    %edx,%eax
  801cc5:	c1 e0 03             	shl    $0x3,%eax
  801cc8:	01 d0                	add    %edx,%eax
  801cca:	c1 e0 06             	shl    $0x6,%eax
  801ccd:	01 d0                	add    %edx,%eax
  801ccf:	c1 e0 03             	shl    $0x3,%eax
  801cd2:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  801cd7:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  801cdc:	a1 38 62 94 00       	mov    0x946238,%eax
  801ce1:	8a 40 10             	mov    0x10(%eax),%al
  801ce4:	84 c0                	test   %al,%al
  801ce6:	74 0d                	je     801cf5 <libmain+0x49>
		binaryname = myEnv->prog_name;
  801ce8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ced:	83 c0 10             	add    $0x10,%eax
  801cf0:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  801cf5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801cf9:	7e 0a                	jle    801d05 <libmain+0x59>
		binaryname = argv[0];
  801cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfe:	8b 00                	mov    (%eax),%eax
  801d00:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  801d05:	83 ec 08             	sub    $0x8,%esp
  801d08:	ff 75 0c             	pushl  0xc(%ebp)
  801d0b:	ff 75 08             	pushl  0x8(%ebp)
  801d0e:	e8 db f9 ff ff       	call   8016ee <_main>
  801d13:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  801d16:	a1 00 60 80 00       	mov    0x806000,%eax
  801d1b:	85 c0                	test   %eax,%eax
  801d1d:	0f 84 d3 01 00 00    	je     801ef6 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  801d23:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d29:	bb ef 4e 80 00       	mov    $0x804eef,%ebx
  801d2e:	ba 0e 00 00 00       	mov    $0xe,%edx
  801d33:	89 c7                	mov    %eax,%edi
  801d35:	89 de                	mov    %ebx,%esi
  801d37:	89 d1                	mov    %edx,%ecx
  801d39:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801d3b:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  801d41:	b9 56 00 00 00       	mov    $0x56,%ecx
  801d46:	b0 00                	mov    $0x0,%al
  801d48:	89 d7                	mov    %edx,%edi
  801d4a:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801d4c:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  801d53:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801d56:	83 ec 08             	sub    $0x8,%esp
  801d59:	50                   	push   %eax
  801d5a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801d60:	50                   	push   %eax
  801d61:	e8 84 19 00 00       	call   8036ea <sys_utilities>
  801d66:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801d69:	e8 04 15 00 00       	call   803272 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801d6e:	83 ec 0c             	sub    $0xc,%esp
  801d71:	68 8c 4d 80 00       	push   $0x804d8c
  801d76:	e8 7b 04 00 00       	call   8021f6 <cprintf>
  801d7b:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801d7e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  801d81:	85 c0                	test   %eax,%eax
  801d83:	74 58                	je     801ddd <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801d85:	e8 7e 19 00 00       	call   803708 <sys_get_optimal_num_faults>
  801d8a:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801d8d:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801d93:	bb 53 4f 80 00       	mov    $0x804f53,%ebx
  801d98:	ba 11 00 00 00       	mov    $0x11,%edx
  801d9d:	89 c7                	mov    %eax,%edi
  801d9f:	89 de                	mov    %ebx,%esi
  801da1:	89 d1                	mov    %edx,%ecx
  801da3:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801da5:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801da8:	b9 53 00 00 00       	mov    $0x53,%ecx
  801dad:	b0 00                	mov    $0x0,%al
  801daf:	89 d7                	mov    %edx,%edi
  801db1:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  801db3:	83 ec 08             	sub    $0x8,%esp
  801db6:	ff 75 dc             	pushl  -0x24(%ebp)
  801db9:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  801dbf:	50                   	push   %eax
  801dc0:	e8 25 19 00 00       	call   8036ea <sys_utilities>
  801dc5:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  801dc8:	83 ec 08             	sub    $0x8,%esp
  801dcb:	ff 75 dc             	pushl  -0x24(%ebp)
  801dce:	68 b4 4d 80 00       	push   $0x804db4
  801dd3:	e8 1e 04 00 00       	call   8021f6 <cprintf>
  801dd8:	83 c4 10             	add    $0x10,%esp
  801ddb:	eb 59                	jmp    801e36 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  801ddd:	a1 38 62 94 00       	mov    0x946238,%eax
  801de2:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  801de8:	a1 38 62 94 00       	mov    0x946238,%eax
  801ded:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  801df3:	83 ec 04             	sub    $0x4,%esp
  801df6:	52                   	push   %edx
  801df7:	50                   	push   %eax
  801df8:	68 d8 4d 80 00       	push   $0x804dd8
  801dfd:	e8 f4 03 00 00       	call   8021f6 <cprintf>
  801e02:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  801e05:	a1 38 62 94 00       	mov    0x946238,%eax
  801e0a:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  801e10:	a1 38 62 94 00       	mov    0x946238,%eax
  801e15:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  801e1b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e20:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801e26:	51                   	push   %ecx
  801e27:	52                   	push   %edx
  801e28:	50                   	push   %eax
  801e29:	68 04 4e 80 00       	push   $0x804e04
  801e2e:	e8 c3 03 00 00       	call   8021f6 <cprintf>
  801e33:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801e36:	a1 38 62 94 00       	mov    0x946238,%eax
  801e3b:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801e41:	83 ec 08             	sub    $0x8,%esp
  801e44:	50                   	push   %eax
  801e45:	68 61 4e 80 00       	push   $0x804e61
  801e4a:	e8 a7 03 00 00       	call   8021f6 <cprintf>
  801e4f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801e52:	83 ec 0c             	sub    $0xc,%esp
  801e55:	68 7a 4e 80 00       	push   $0x804e7a
  801e5a:	e8 97 03 00 00       	call   8021f6 <cprintf>
  801e5f:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e62:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801e69:	eb 28                	jmp    801e93 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801e6b:	a1 38 62 94 00       	mov    0x946238,%eax
  801e70:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801e73:	81 c2 74 04 00 00    	add    $0x474,%edx
  801e79:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801e7c:	83 ec 04             	sub    $0x4,%esp
  801e7f:	50                   	push   %eax
  801e80:	ff 75 e4             	pushl  -0x1c(%ebp)
  801e83:	68 96 4e 80 00       	push   $0x804e96
  801e88:	e8 69 03 00 00       	call   8021f6 <cprintf>
  801e8d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801e90:	ff 45 e4             	incl   -0x1c(%ebp)
  801e93:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801e97:	7e d2                	jle    801e6b <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801e99:	83 ec 0c             	sub    $0xc,%esp
  801e9c:	68 a5 4e 80 00       	push   $0x804ea5
  801ea1:	e8 50 03 00 00       	call   8021f6 <cprintf>
  801ea6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801ea9:	a1 38 62 94 00       	mov    0x946238,%eax
  801eae:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801eb4:	83 ec 08             	sub    $0x8,%esp
  801eb7:	50                   	push   %eax
  801eb8:	68 ac 4e 80 00       	push   $0x804eac
  801ebd:	e8 34 03 00 00       	call   8021f6 <cprintf>
  801ec2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801ec5:	a1 38 62 94 00       	mov    0x946238,%eax
  801eca:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801ed0:	83 ec 08             	sub    $0x8,%esp
  801ed3:	50                   	push   %eax
  801ed4:	68 cc 4e 80 00       	push   $0x804ecc
  801ed9:	e8 18 03 00 00       	call   8021f6 <cprintf>
  801ede:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801ee1:	83 ec 0c             	sub    $0xc,%esp
  801ee4:	68 8c 4d 80 00       	push   $0x804d8c
  801ee9:	e8 08 03 00 00       	call   8021f6 <cprintf>
  801eee:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801ef1:	e8 96 13 00 00       	call   80328c <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ef6:	e8 1f 00 00 00       	call   801f1a <exit>
}
  801efb:	90                   	nop
  801efc:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801eff:	5b                   	pop    %ebx
  801f00:	5e                   	pop    %esi
  801f01:	5f                   	pop    %edi
  801f02:	5d                   	pop    %ebp
  801f03:	c3                   	ret    

00801f04 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801f04:	55                   	push   %ebp
  801f05:	89 e5                	mov    %esp,%ebp
  801f07:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801f0a:	83 ec 0c             	sub    $0xc,%esp
  801f0d:	6a 00                	push   $0x0
  801f0f:	e8 a2 15 00 00       	call   8034b6 <sys_destroy_env>
  801f14:	83 c4 10             	add    $0x10,%esp
}
  801f17:	90                   	nop
  801f18:	c9                   	leave  
  801f19:	c3                   	ret    

00801f1a <exit>:

void
exit(void)
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
  801f1d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801f20:	e8 f7 15 00 00       	call   80351c <sys_exit_env>
}
  801f25:	90                   	nop
  801f26:	c9                   	leave  
  801f27:	c3                   	ret    

00801f28 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801f28:	55                   	push   %ebp
  801f29:	89 e5                	mov    %esp,%ebp
  801f2b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801f2e:	8d 45 10             	lea    0x10(%ebp),%eax
  801f31:	83 c0 04             	add    $0x4,%eax
  801f34:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801f37:	a1 28 63 94 00       	mov    0x946328,%eax
  801f3c:	85 c0                	test   %eax,%eax
  801f3e:	74 16                	je     801f56 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801f40:	a1 28 63 94 00       	mov    0x946328,%eax
  801f45:	83 ec 08             	sub    $0x8,%esp
  801f48:	50                   	push   %eax
  801f49:	68 b8 4f 80 00       	push   $0x804fb8
  801f4e:	e8 a3 02 00 00       	call   8021f6 <cprintf>
  801f53:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801f56:	a1 04 60 80 00       	mov    0x806004,%eax
  801f5b:	83 ec 0c             	sub    $0xc,%esp
  801f5e:	ff 75 0c             	pushl  0xc(%ebp)
  801f61:	ff 75 08             	pushl  0x8(%ebp)
  801f64:	50                   	push   %eax
  801f65:	68 c0 4f 80 00       	push   $0x804fc0
  801f6a:	6a 74                	push   $0x74
  801f6c:	e8 b2 02 00 00       	call   802223 <cprintf_colored>
  801f71:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801f74:	8b 45 10             	mov    0x10(%ebp),%eax
  801f77:	83 ec 08             	sub    $0x8,%esp
  801f7a:	ff 75 f4             	pushl  -0xc(%ebp)
  801f7d:	50                   	push   %eax
  801f7e:	e8 04 02 00 00       	call   802187 <vcprintf>
  801f83:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801f86:	83 ec 08             	sub    $0x8,%esp
  801f89:	6a 00                	push   $0x0
  801f8b:	68 e8 4f 80 00       	push   $0x804fe8
  801f90:	e8 f2 01 00 00       	call   802187 <vcprintf>
  801f95:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801f98:	e8 7d ff ff ff       	call   801f1a <exit>

	// should not return here
	while (1) ;
  801f9d:	eb fe                	jmp    801f9d <_panic+0x75>

00801f9f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801f9f:	55                   	push   %ebp
  801fa0:	89 e5                	mov    %esp,%ebp
  801fa2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801fa5:	a1 38 62 94 00       	mov    0x946238,%eax
  801faa:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801fb0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fb3:	39 c2                	cmp    %eax,%edx
  801fb5:	74 14                	je     801fcb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801fb7:	83 ec 04             	sub    $0x4,%esp
  801fba:	68 ec 4f 80 00       	push   $0x804fec
  801fbf:	6a 26                	push   $0x26
  801fc1:	68 38 50 80 00       	push   $0x805038
  801fc6:	e8 5d ff ff ff       	call   801f28 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801fcb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801fd2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801fd9:	e9 c5 00 00 00       	jmp    8020a3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801fde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801fe8:	8b 45 08             	mov    0x8(%ebp),%eax
  801feb:	01 d0                	add    %edx,%eax
  801fed:	8b 00                	mov    (%eax),%eax
  801fef:	85 c0                	test   %eax,%eax
  801ff1:	75 08                	jne    801ffb <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801ff3:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801ff6:	e9 a5 00 00 00       	jmp    8020a0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801ffb:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802002:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802009:	eb 69                	jmp    802074 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80200b:	a1 38 62 94 00       	mov    0x946238,%eax
  802010:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802016:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802019:	89 d0                	mov    %edx,%eax
  80201b:	01 c0                	add    %eax,%eax
  80201d:	01 d0                	add    %edx,%eax
  80201f:	c1 e0 03             	shl    $0x3,%eax
  802022:	01 c8                	add    %ecx,%eax
  802024:	8a 40 04             	mov    0x4(%eax),%al
  802027:	84 c0                	test   %al,%al
  802029:	75 46                	jne    802071 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80202b:	a1 38 62 94 00       	mov    0x946238,%eax
  802030:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  802036:	8b 55 e8             	mov    -0x18(%ebp),%edx
  802039:	89 d0                	mov    %edx,%eax
  80203b:	01 c0                	add    %eax,%eax
  80203d:	01 d0                	add    %edx,%eax
  80203f:	c1 e0 03             	shl    $0x3,%eax
  802042:	01 c8                	add    %ecx,%eax
  802044:	8b 00                	mov    (%eax),%eax
  802046:	89 45 dc             	mov    %eax,-0x24(%ebp)
  802049:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80204c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802051:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  802053:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802056:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80205d:	8b 45 08             	mov    0x8(%ebp),%eax
  802060:	01 c8                	add    %ecx,%eax
  802062:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  802064:	39 c2                	cmp    %eax,%edx
  802066:	75 09                	jne    802071 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  802068:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80206f:	eb 15                	jmp    802086 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  802071:	ff 45 e8             	incl   -0x18(%ebp)
  802074:	a1 38 62 94 00       	mov    0x946238,%eax
  802079:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  80207f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802082:	39 c2                	cmp    %eax,%edx
  802084:	77 85                	ja     80200b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  802086:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80208a:	75 14                	jne    8020a0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  80208c:	83 ec 04             	sub    $0x4,%esp
  80208f:	68 44 50 80 00       	push   $0x805044
  802094:	6a 3a                	push   $0x3a
  802096:	68 38 50 80 00       	push   $0x805038
  80209b:	e8 88 fe ff ff       	call   801f28 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8020a0:	ff 45 f0             	incl   -0x10(%ebp)
  8020a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8020a9:	0f 8c 2f ff ff ff    	jl     801fde <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8020af:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020b6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8020bd:	eb 26                	jmp    8020e5 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8020bf:	a1 38 62 94 00       	mov    0x946238,%eax
  8020c4:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  8020ca:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8020cd:	89 d0                	mov    %edx,%eax
  8020cf:	01 c0                	add    %eax,%eax
  8020d1:	01 d0                	add    %edx,%eax
  8020d3:	c1 e0 03             	shl    $0x3,%eax
  8020d6:	01 c8                	add    %ecx,%eax
  8020d8:	8a 40 04             	mov    0x4(%eax),%al
  8020db:	3c 01                	cmp    $0x1,%al
  8020dd:	75 03                	jne    8020e2 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8020df:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8020e2:	ff 45 e0             	incl   -0x20(%ebp)
  8020e5:	a1 38 62 94 00       	mov    0x946238,%eax
  8020ea:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8020f0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020f3:	39 c2                	cmp    %eax,%edx
  8020f5:	77 c8                	ja     8020bf <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8020f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020fa:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8020fd:	74 14                	je     802113 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  8020ff:	83 ec 04             	sub    $0x4,%esp
  802102:	68 98 50 80 00       	push   $0x805098
  802107:	6a 44                	push   $0x44
  802109:	68 38 50 80 00       	push   $0x805038
  80210e:	e8 15 fe ff ff       	call   801f28 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  802113:	90                   	nop
  802114:	c9                   	leave  
  802115:	c3                   	ret    

00802116 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  802116:	55                   	push   %ebp
  802117:	89 e5                	mov    %esp,%ebp
  802119:	53                   	push   %ebx
  80211a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  80211d:	8b 45 0c             	mov    0xc(%ebp),%eax
  802120:	8b 00                	mov    (%eax),%eax
  802122:	8d 48 01             	lea    0x1(%eax),%ecx
  802125:	8b 55 0c             	mov    0xc(%ebp),%edx
  802128:	89 0a                	mov    %ecx,(%edx)
  80212a:	8b 55 08             	mov    0x8(%ebp),%edx
  80212d:	88 d1                	mov    %dl,%cl
  80212f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802132:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  802136:	8b 45 0c             	mov    0xc(%ebp),%eax
  802139:	8b 00                	mov    (%eax),%eax
  80213b:	3d ff 00 00 00       	cmp    $0xff,%eax
  802140:	75 30                	jne    802172 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  802142:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  802148:	a0 40 62 94 00       	mov    0x946240,%al
  80214d:	0f b6 c0             	movzbl %al,%eax
  802150:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  802153:	8b 09                	mov    (%ecx),%ecx
  802155:	89 cb                	mov    %ecx,%ebx
  802157:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80215a:	83 c1 08             	add    $0x8,%ecx
  80215d:	52                   	push   %edx
  80215e:	50                   	push   %eax
  80215f:	53                   	push   %ebx
  802160:	51                   	push   %ecx
  802161:	e8 c8 10 00 00       	call   80322e <sys_cputs>
  802166:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  802169:	8b 45 0c             	mov    0xc(%ebp),%eax
  80216c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  802172:	8b 45 0c             	mov    0xc(%ebp),%eax
  802175:	8b 40 04             	mov    0x4(%eax),%eax
  802178:	8d 50 01             	lea    0x1(%eax),%edx
  80217b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80217e:	89 50 04             	mov    %edx,0x4(%eax)
}
  802181:	90                   	nop
  802182:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802185:	c9                   	leave  
  802186:	c3                   	ret    

00802187 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  802187:	55                   	push   %ebp
  802188:	89 e5                	mov    %esp,%ebp
  80218a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  802190:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  802197:	00 00 00 
	b.cnt = 0;
  80219a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  8021a1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  8021a4:	ff 75 0c             	pushl  0xc(%ebp)
  8021a7:	ff 75 08             	pushl  0x8(%ebp)
  8021aa:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8021b0:	50                   	push   %eax
  8021b1:	68 16 21 80 00       	push   $0x802116
  8021b6:	e8 5a 02 00 00       	call   802415 <vprintfmt>
  8021bb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  8021be:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  8021c4:	a0 40 62 94 00       	mov    0x946240,%al
  8021c9:	0f b6 c0             	movzbl %al,%eax
  8021cc:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  8021d2:	52                   	push   %edx
  8021d3:	50                   	push   %eax
  8021d4:	51                   	push   %ecx
  8021d5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  8021db:	83 c0 08             	add    $0x8,%eax
  8021de:	50                   	push   %eax
  8021df:	e8 4a 10 00 00       	call   80322e <sys_cputs>
  8021e4:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  8021e7:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  8021ee:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  8021f4:	c9                   	leave  
  8021f5:	c3                   	ret    

008021f6 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  8021f6:	55                   	push   %ebp
  8021f7:	89 e5                	mov    %esp,%ebp
  8021f9:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  8021fc:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  802203:	8d 45 0c             	lea    0xc(%ebp),%eax
  802206:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802209:	8b 45 08             	mov    0x8(%ebp),%eax
  80220c:	83 ec 08             	sub    $0x8,%esp
  80220f:	ff 75 f4             	pushl  -0xc(%ebp)
  802212:	50                   	push   %eax
  802213:	e8 6f ff ff ff       	call   802187 <vcprintf>
  802218:	83 c4 10             	add    $0x10,%esp
  80221b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  80221e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802221:	c9                   	leave  
  802222:	c3                   	ret    

00802223 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  802223:	55                   	push   %ebp
  802224:	89 e5                	mov    %esp,%ebp
  802226:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  802229:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  802230:	8b 45 08             	mov    0x8(%ebp),%eax
  802233:	c1 e0 08             	shl    $0x8,%eax
  802236:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  80223b:	8d 45 0c             	lea    0xc(%ebp),%eax
  80223e:	83 c0 04             	add    $0x4,%eax
  802241:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  802244:	8b 45 0c             	mov    0xc(%ebp),%eax
  802247:	83 ec 08             	sub    $0x8,%esp
  80224a:	ff 75 f4             	pushl  -0xc(%ebp)
  80224d:	50                   	push   %eax
  80224e:	e8 34 ff ff ff       	call   802187 <vcprintf>
  802253:	83 c4 10             	add    $0x10,%esp
  802256:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  802259:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  802260:	07 00 00 

	return cnt;
  802263:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802266:	c9                   	leave  
  802267:	c3                   	ret    

00802268 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  802268:	55                   	push   %ebp
  802269:	89 e5                	mov    %esp,%ebp
  80226b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  80226e:	e8 ff 0f 00 00       	call   803272 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  802273:	8d 45 0c             	lea    0xc(%ebp),%eax
  802276:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  802279:	8b 45 08             	mov    0x8(%ebp),%eax
  80227c:	83 ec 08             	sub    $0x8,%esp
  80227f:	ff 75 f4             	pushl  -0xc(%ebp)
  802282:	50                   	push   %eax
  802283:	e8 ff fe ff ff       	call   802187 <vcprintf>
  802288:	83 c4 10             	add    $0x10,%esp
  80228b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  80228e:	e8 f9 0f 00 00       	call   80328c <sys_unlock_cons>
	return cnt;
  802293:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802296:	c9                   	leave  
  802297:	c3                   	ret    

00802298 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  802298:	55                   	push   %ebp
  802299:	89 e5                	mov    %esp,%ebp
  80229b:	53                   	push   %ebx
  80229c:	83 ec 14             	sub    $0x14,%esp
  80229f:	8b 45 10             	mov    0x10(%ebp),%eax
  8022a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8022a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  8022ab:	8b 45 18             	mov    0x18(%ebp),%eax
  8022ae:	ba 00 00 00 00       	mov    $0x0,%edx
  8022b3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8022b6:	77 55                	ja     80230d <printnum+0x75>
  8022b8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  8022bb:	72 05                	jb     8022c2 <printnum+0x2a>
  8022bd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8022c0:	77 4b                	ja     80230d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  8022c2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  8022c5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  8022c8:	8b 45 18             	mov    0x18(%ebp),%eax
  8022cb:	ba 00 00 00 00       	mov    $0x0,%edx
  8022d0:	52                   	push   %edx
  8022d1:	50                   	push   %eax
  8022d2:	ff 75 f4             	pushl  -0xc(%ebp)
  8022d5:	ff 75 f0             	pushl  -0x10(%ebp)
  8022d8:	e8 c7 1b 00 00       	call   803ea4 <__udivdi3>
  8022dd:	83 c4 10             	add    $0x10,%esp
  8022e0:	83 ec 04             	sub    $0x4,%esp
  8022e3:	ff 75 20             	pushl  0x20(%ebp)
  8022e6:	53                   	push   %ebx
  8022e7:	ff 75 18             	pushl  0x18(%ebp)
  8022ea:	52                   	push   %edx
  8022eb:	50                   	push   %eax
  8022ec:	ff 75 0c             	pushl  0xc(%ebp)
  8022ef:	ff 75 08             	pushl  0x8(%ebp)
  8022f2:	e8 a1 ff ff ff       	call   802298 <printnum>
  8022f7:	83 c4 20             	add    $0x20,%esp
  8022fa:	eb 1a                	jmp    802316 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  8022fc:	83 ec 08             	sub    $0x8,%esp
  8022ff:	ff 75 0c             	pushl  0xc(%ebp)
  802302:	ff 75 20             	pushl  0x20(%ebp)
  802305:	8b 45 08             	mov    0x8(%ebp),%eax
  802308:	ff d0                	call   *%eax
  80230a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  80230d:	ff 4d 1c             	decl   0x1c(%ebp)
  802310:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  802314:	7f e6                	jg     8022fc <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  802316:	8b 4d 18             	mov    0x18(%ebp),%ecx
  802319:	bb 00 00 00 00       	mov    $0x0,%ebx
  80231e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802321:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802324:	53                   	push   %ebx
  802325:	51                   	push   %ecx
  802326:	52                   	push   %edx
  802327:	50                   	push   %eax
  802328:	e8 87 1c 00 00       	call   803fb4 <__umoddi3>
  80232d:	83 c4 10             	add    $0x10,%esp
  802330:	05 14 53 80 00       	add    $0x805314,%eax
  802335:	8a 00                	mov    (%eax),%al
  802337:	0f be c0             	movsbl %al,%eax
  80233a:	83 ec 08             	sub    $0x8,%esp
  80233d:	ff 75 0c             	pushl  0xc(%ebp)
  802340:	50                   	push   %eax
  802341:	8b 45 08             	mov    0x8(%ebp),%eax
  802344:	ff d0                	call   *%eax
  802346:	83 c4 10             	add    $0x10,%esp
}
  802349:	90                   	nop
  80234a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80234d:	c9                   	leave  
  80234e:	c3                   	ret    

0080234f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  80234f:	55                   	push   %ebp
  802350:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  802352:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  802356:	7e 1c                	jle    802374 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  802358:	8b 45 08             	mov    0x8(%ebp),%eax
  80235b:	8b 00                	mov    (%eax),%eax
  80235d:	8d 50 08             	lea    0x8(%eax),%edx
  802360:	8b 45 08             	mov    0x8(%ebp),%eax
  802363:	89 10                	mov    %edx,(%eax)
  802365:	8b 45 08             	mov    0x8(%ebp),%eax
  802368:	8b 00                	mov    (%eax),%eax
  80236a:	83 e8 08             	sub    $0x8,%eax
  80236d:	8b 50 04             	mov    0x4(%eax),%edx
  802370:	8b 00                	mov    (%eax),%eax
  802372:	eb 40                	jmp    8023b4 <getuint+0x65>
	else if (lflag)
  802374:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802378:	74 1e                	je     802398 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  80237a:	8b 45 08             	mov    0x8(%ebp),%eax
  80237d:	8b 00                	mov    (%eax),%eax
  80237f:	8d 50 04             	lea    0x4(%eax),%edx
  802382:	8b 45 08             	mov    0x8(%ebp),%eax
  802385:	89 10                	mov    %edx,(%eax)
  802387:	8b 45 08             	mov    0x8(%ebp),%eax
  80238a:	8b 00                	mov    (%eax),%eax
  80238c:	83 e8 04             	sub    $0x4,%eax
  80238f:	8b 00                	mov    (%eax),%eax
  802391:	ba 00 00 00 00       	mov    $0x0,%edx
  802396:	eb 1c                	jmp    8023b4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  802398:	8b 45 08             	mov    0x8(%ebp),%eax
  80239b:	8b 00                	mov    (%eax),%eax
  80239d:	8d 50 04             	lea    0x4(%eax),%edx
  8023a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a3:	89 10                	mov    %edx,(%eax)
  8023a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a8:	8b 00                	mov    (%eax),%eax
  8023aa:	83 e8 04             	sub    $0x4,%eax
  8023ad:	8b 00                	mov    (%eax),%eax
  8023af:	ba 00 00 00 00       	mov    $0x0,%edx
}
  8023b4:	5d                   	pop    %ebp
  8023b5:	c3                   	ret    

008023b6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  8023b6:	55                   	push   %ebp
  8023b7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  8023b9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  8023bd:	7e 1c                	jle    8023db <getint+0x25>
		return va_arg(*ap, long long);
  8023bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c2:	8b 00                	mov    (%eax),%eax
  8023c4:	8d 50 08             	lea    0x8(%eax),%edx
  8023c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ca:	89 10                	mov    %edx,(%eax)
  8023cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8023cf:	8b 00                	mov    (%eax),%eax
  8023d1:	83 e8 08             	sub    $0x8,%eax
  8023d4:	8b 50 04             	mov    0x4(%eax),%edx
  8023d7:	8b 00                	mov    (%eax),%eax
  8023d9:	eb 38                	jmp    802413 <getint+0x5d>
	else if (lflag)
  8023db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8023df:	74 1a                	je     8023fb <getint+0x45>
		return va_arg(*ap, long);
  8023e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e4:	8b 00                	mov    (%eax),%eax
  8023e6:	8d 50 04             	lea    0x4(%eax),%edx
  8023e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ec:	89 10                	mov    %edx,(%eax)
  8023ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f1:	8b 00                	mov    (%eax),%eax
  8023f3:	83 e8 04             	sub    $0x4,%eax
  8023f6:	8b 00                	mov    (%eax),%eax
  8023f8:	99                   	cltd   
  8023f9:	eb 18                	jmp    802413 <getint+0x5d>
	else
		return va_arg(*ap, int);
  8023fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fe:	8b 00                	mov    (%eax),%eax
  802400:	8d 50 04             	lea    0x4(%eax),%edx
  802403:	8b 45 08             	mov    0x8(%ebp),%eax
  802406:	89 10                	mov    %edx,(%eax)
  802408:	8b 45 08             	mov    0x8(%ebp),%eax
  80240b:	8b 00                	mov    (%eax),%eax
  80240d:	83 e8 04             	sub    $0x4,%eax
  802410:	8b 00                	mov    (%eax),%eax
  802412:	99                   	cltd   
}
  802413:	5d                   	pop    %ebp
  802414:	c3                   	ret    

00802415 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  802415:	55                   	push   %ebp
  802416:	89 e5                	mov    %esp,%ebp
  802418:	56                   	push   %esi
  802419:	53                   	push   %ebx
  80241a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  80241d:	eb 17                	jmp    802436 <vprintfmt+0x21>
			if (ch == '\0')
  80241f:	85 db                	test   %ebx,%ebx
  802421:	0f 84 c1 03 00 00    	je     8027e8 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802427:	83 ec 08             	sub    $0x8,%esp
  80242a:	ff 75 0c             	pushl  0xc(%ebp)
  80242d:	53                   	push   %ebx
  80242e:	8b 45 08             	mov    0x8(%ebp),%eax
  802431:	ff d0                	call   *%eax
  802433:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802436:	8b 45 10             	mov    0x10(%ebp),%eax
  802439:	8d 50 01             	lea    0x1(%eax),%edx
  80243c:	89 55 10             	mov    %edx,0x10(%ebp)
  80243f:	8a 00                	mov    (%eax),%al
  802441:	0f b6 d8             	movzbl %al,%ebx
  802444:	83 fb 25             	cmp    $0x25,%ebx
  802447:	75 d6                	jne    80241f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802449:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  80244d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  802454:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  80245b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  802462:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802469:	8b 45 10             	mov    0x10(%ebp),%eax
  80246c:	8d 50 01             	lea    0x1(%eax),%edx
  80246f:	89 55 10             	mov    %edx,0x10(%ebp)
  802472:	8a 00                	mov    (%eax),%al
  802474:	0f b6 d8             	movzbl %al,%ebx
  802477:	8d 43 dd             	lea    -0x23(%ebx),%eax
  80247a:	83 f8 5b             	cmp    $0x5b,%eax
  80247d:	0f 87 3d 03 00 00    	ja     8027c0 <vprintfmt+0x3ab>
  802483:	8b 04 85 38 53 80 00 	mov    0x805338(,%eax,4),%eax
  80248a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  80248c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  802490:	eb d7                	jmp    802469 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  802492:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802496:	eb d1                	jmp    802469 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802498:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80249f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8024a2:	89 d0                	mov    %edx,%eax
  8024a4:	c1 e0 02             	shl    $0x2,%eax
  8024a7:	01 d0                	add    %edx,%eax
  8024a9:	01 c0                	add    %eax,%eax
  8024ab:	01 d8                	add    %ebx,%eax
  8024ad:	83 e8 30             	sub    $0x30,%eax
  8024b0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  8024b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8024b6:	8a 00                	mov    (%eax),%al
  8024b8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  8024bb:	83 fb 2f             	cmp    $0x2f,%ebx
  8024be:	7e 3e                	jle    8024fe <vprintfmt+0xe9>
  8024c0:	83 fb 39             	cmp    $0x39,%ebx
  8024c3:	7f 39                	jg     8024fe <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8024c5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8024c8:	eb d5                	jmp    80249f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8024ca:	8b 45 14             	mov    0x14(%ebp),%eax
  8024cd:	83 c0 04             	add    $0x4,%eax
  8024d0:	89 45 14             	mov    %eax,0x14(%ebp)
  8024d3:	8b 45 14             	mov    0x14(%ebp),%eax
  8024d6:	83 e8 04             	sub    $0x4,%eax
  8024d9:	8b 00                	mov    (%eax),%eax
  8024db:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8024de:	eb 1f                	jmp    8024ff <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8024e0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8024e4:	79 83                	jns    802469 <vprintfmt+0x54>
				width = 0;
  8024e6:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8024ed:	e9 77 ff ff ff       	jmp    802469 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8024f2:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8024f9:	e9 6b ff ff ff       	jmp    802469 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8024fe:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8024ff:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802503:	0f 89 60 ff ff ff    	jns    802469 <vprintfmt+0x54>
				width = precision, precision = -1;
  802509:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80250c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80250f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  802516:	e9 4e ff ff ff       	jmp    802469 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  80251b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80251e:	e9 46 ff ff ff       	jmp    802469 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  802523:	8b 45 14             	mov    0x14(%ebp),%eax
  802526:	83 c0 04             	add    $0x4,%eax
  802529:	89 45 14             	mov    %eax,0x14(%ebp)
  80252c:	8b 45 14             	mov    0x14(%ebp),%eax
  80252f:	83 e8 04             	sub    $0x4,%eax
  802532:	8b 00                	mov    (%eax),%eax
  802534:	83 ec 08             	sub    $0x8,%esp
  802537:	ff 75 0c             	pushl  0xc(%ebp)
  80253a:	50                   	push   %eax
  80253b:	8b 45 08             	mov    0x8(%ebp),%eax
  80253e:	ff d0                	call   *%eax
  802540:	83 c4 10             	add    $0x10,%esp
			break;
  802543:	e9 9b 02 00 00       	jmp    8027e3 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802548:	8b 45 14             	mov    0x14(%ebp),%eax
  80254b:	83 c0 04             	add    $0x4,%eax
  80254e:	89 45 14             	mov    %eax,0x14(%ebp)
  802551:	8b 45 14             	mov    0x14(%ebp),%eax
  802554:	83 e8 04             	sub    $0x4,%eax
  802557:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802559:	85 db                	test   %ebx,%ebx
  80255b:	79 02                	jns    80255f <vprintfmt+0x14a>
				err = -err;
  80255d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80255f:	83 fb 64             	cmp    $0x64,%ebx
  802562:	7f 0b                	jg     80256f <vprintfmt+0x15a>
  802564:	8b 34 9d 80 51 80 00 	mov    0x805180(,%ebx,4),%esi
  80256b:	85 f6                	test   %esi,%esi
  80256d:	75 19                	jne    802588 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80256f:	53                   	push   %ebx
  802570:	68 25 53 80 00       	push   $0x805325
  802575:	ff 75 0c             	pushl  0xc(%ebp)
  802578:	ff 75 08             	pushl  0x8(%ebp)
  80257b:	e8 70 02 00 00       	call   8027f0 <printfmt>
  802580:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  802583:	e9 5b 02 00 00       	jmp    8027e3 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802588:	56                   	push   %esi
  802589:	68 2e 53 80 00       	push   $0x80532e
  80258e:	ff 75 0c             	pushl  0xc(%ebp)
  802591:	ff 75 08             	pushl  0x8(%ebp)
  802594:	e8 57 02 00 00       	call   8027f0 <printfmt>
  802599:	83 c4 10             	add    $0x10,%esp
			break;
  80259c:	e9 42 02 00 00       	jmp    8027e3 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8025a1:	8b 45 14             	mov    0x14(%ebp),%eax
  8025a4:	83 c0 04             	add    $0x4,%eax
  8025a7:	89 45 14             	mov    %eax,0x14(%ebp)
  8025aa:	8b 45 14             	mov    0x14(%ebp),%eax
  8025ad:	83 e8 04             	sub    $0x4,%eax
  8025b0:	8b 30                	mov    (%eax),%esi
  8025b2:	85 f6                	test   %esi,%esi
  8025b4:	75 05                	jne    8025bb <vprintfmt+0x1a6>
				p = "(null)";
  8025b6:	be 31 53 80 00       	mov    $0x805331,%esi
			if (width > 0 && padc != '-')
  8025bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025bf:	7e 6d                	jle    80262e <vprintfmt+0x219>
  8025c1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8025c5:	74 67                	je     80262e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8025c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025ca:	83 ec 08             	sub    $0x8,%esp
  8025cd:	50                   	push   %eax
  8025ce:	56                   	push   %esi
  8025cf:	e8 1e 03 00 00       	call   8028f2 <strnlen>
  8025d4:	83 c4 10             	add    $0x10,%esp
  8025d7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8025da:	eb 16                	jmp    8025f2 <vprintfmt+0x1dd>
					putch(padc, putdat);
  8025dc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8025e0:	83 ec 08             	sub    $0x8,%esp
  8025e3:	ff 75 0c             	pushl  0xc(%ebp)
  8025e6:	50                   	push   %eax
  8025e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ea:	ff d0                	call   *%eax
  8025ec:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8025ef:	ff 4d e4             	decl   -0x1c(%ebp)
  8025f2:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025f6:	7f e4                	jg     8025dc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8025f8:	eb 34                	jmp    80262e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8025fa:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8025fe:	74 1c                	je     80261c <vprintfmt+0x207>
  802600:	83 fb 1f             	cmp    $0x1f,%ebx
  802603:	7e 05                	jle    80260a <vprintfmt+0x1f5>
  802605:	83 fb 7e             	cmp    $0x7e,%ebx
  802608:	7e 12                	jle    80261c <vprintfmt+0x207>
					putch('?', putdat);
  80260a:	83 ec 08             	sub    $0x8,%esp
  80260d:	ff 75 0c             	pushl  0xc(%ebp)
  802610:	6a 3f                	push   $0x3f
  802612:	8b 45 08             	mov    0x8(%ebp),%eax
  802615:	ff d0                	call   *%eax
  802617:	83 c4 10             	add    $0x10,%esp
  80261a:	eb 0f                	jmp    80262b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80261c:	83 ec 08             	sub    $0x8,%esp
  80261f:	ff 75 0c             	pushl  0xc(%ebp)
  802622:	53                   	push   %ebx
  802623:	8b 45 08             	mov    0x8(%ebp),%eax
  802626:	ff d0                	call   *%eax
  802628:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80262b:	ff 4d e4             	decl   -0x1c(%ebp)
  80262e:	89 f0                	mov    %esi,%eax
  802630:	8d 70 01             	lea    0x1(%eax),%esi
  802633:	8a 00                	mov    (%eax),%al
  802635:	0f be d8             	movsbl %al,%ebx
  802638:	85 db                	test   %ebx,%ebx
  80263a:	74 24                	je     802660 <vprintfmt+0x24b>
  80263c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802640:	78 b8                	js     8025fa <vprintfmt+0x1e5>
  802642:	ff 4d e0             	decl   -0x20(%ebp)
  802645:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802649:	79 af                	jns    8025fa <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80264b:	eb 13                	jmp    802660 <vprintfmt+0x24b>
				putch(' ', putdat);
  80264d:	83 ec 08             	sub    $0x8,%esp
  802650:	ff 75 0c             	pushl  0xc(%ebp)
  802653:	6a 20                	push   $0x20
  802655:	8b 45 08             	mov    0x8(%ebp),%eax
  802658:	ff d0                	call   *%eax
  80265a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80265d:	ff 4d e4             	decl   -0x1c(%ebp)
  802660:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802664:	7f e7                	jg     80264d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802666:	e9 78 01 00 00       	jmp    8027e3 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  80266b:	83 ec 08             	sub    $0x8,%esp
  80266e:	ff 75 e8             	pushl  -0x18(%ebp)
  802671:	8d 45 14             	lea    0x14(%ebp),%eax
  802674:	50                   	push   %eax
  802675:	e8 3c fd ff ff       	call   8023b6 <getint>
  80267a:	83 c4 10             	add    $0x10,%esp
  80267d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802680:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  802683:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802686:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802689:	85 d2                	test   %edx,%edx
  80268b:	79 23                	jns    8026b0 <vprintfmt+0x29b>
				putch('-', putdat);
  80268d:	83 ec 08             	sub    $0x8,%esp
  802690:	ff 75 0c             	pushl  0xc(%ebp)
  802693:	6a 2d                	push   $0x2d
  802695:	8b 45 08             	mov    0x8(%ebp),%eax
  802698:	ff d0                	call   *%eax
  80269a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80269d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026a0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026a3:	f7 d8                	neg    %eax
  8026a5:	83 d2 00             	adc    $0x0,%edx
  8026a8:	f7 da                	neg    %edx
  8026aa:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026ad:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8026b0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8026b7:	e9 bc 00 00 00       	jmp    802778 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8026bc:	83 ec 08             	sub    $0x8,%esp
  8026bf:	ff 75 e8             	pushl  -0x18(%ebp)
  8026c2:	8d 45 14             	lea    0x14(%ebp),%eax
  8026c5:	50                   	push   %eax
  8026c6:	e8 84 fc ff ff       	call   80234f <getuint>
  8026cb:	83 c4 10             	add    $0x10,%esp
  8026ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026d1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8026d4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8026db:	e9 98 00 00 00       	jmp    802778 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8026e0:	83 ec 08             	sub    $0x8,%esp
  8026e3:	ff 75 0c             	pushl  0xc(%ebp)
  8026e6:	6a 58                	push   $0x58
  8026e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026eb:	ff d0                	call   *%eax
  8026ed:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8026f0:	83 ec 08             	sub    $0x8,%esp
  8026f3:	ff 75 0c             	pushl  0xc(%ebp)
  8026f6:	6a 58                	push   $0x58
  8026f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8026fb:	ff d0                	call   *%eax
  8026fd:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  802700:	83 ec 08             	sub    $0x8,%esp
  802703:	ff 75 0c             	pushl  0xc(%ebp)
  802706:	6a 58                	push   $0x58
  802708:	8b 45 08             	mov    0x8(%ebp),%eax
  80270b:	ff d0                	call   *%eax
  80270d:	83 c4 10             	add    $0x10,%esp
			break;
  802710:	e9 ce 00 00 00       	jmp    8027e3 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  802715:	83 ec 08             	sub    $0x8,%esp
  802718:	ff 75 0c             	pushl  0xc(%ebp)
  80271b:	6a 30                	push   $0x30
  80271d:	8b 45 08             	mov    0x8(%ebp),%eax
  802720:	ff d0                	call   *%eax
  802722:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802725:	83 ec 08             	sub    $0x8,%esp
  802728:	ff 75 0c             	pushl  0xc(%ebp)
  80272b:	6a 78                	push   $0x78
  80272d:	8b 45 08             	mov    0x8(%ebp),%eax
  802730:	ff d0                	call   *%eax
  802732:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802735:	8b 45 14             	mov    0x14(%ebp),%eax
  802738:	83 c0 04             	add    $0x4,%eax
  80273b:	89 45 14             	mov    %eax,0x14(%ebp)
  80273e:	8b 45 14             	mov    0x14(%ebp),%eax
  802741:	83 e8 04             	sub    $0x4,%eax
  802744:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802746:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802749:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  802750:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802757:	eb 1f                	jmp    802778 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802759:	83 ec 08             	sub    $0x8,%esp
  80275c:	ff 75 e8             	pushl  -0x18(%ebp)
  80275f:	8d 45 14             	lea    0x14(%ebp),%eax
  802762:	50                   	push   %eax
  802763:	e8 e7 fb ff ff       	call   80234f <getuint>
  802768:	83 c4 10             	add    $0x10,%esp
  80276b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80276e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  802771:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802778:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80277c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80277f:	83 ec 04             	sub    $0x4,%esp
  802782:	52                   	push   %edx
  802783:	ff 75 e4             	pushl  -0x1c(%ebp)
  802786:	50                   	push   %eax
  802787:	ff 75 f4             	pushl  -0xc(%ebp)
  80278a:	ff 75 f0             	pushl  -0x10(%ebp)
  80278d:	ff 75 0c             	pushl  0xc(%ebp)
  802790:	ff 75 08             	pushl  0x8(%ebp)
  802793:	e8 00 fb ff ff       	call   802298 <printnum>
  802798:	83 c4 20             	add    $0x20,%esp
			break;
  80279b:	eb 46                	jmp    8027e3 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80279d:	83 ec 08             	sub    $0x8,%esp
  8027a0:	ff 75 0c             	pushl  0xc(%ebp)
  8027a3:	53                   	push   %ebx
  8027a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a7:	ff d0                	call   *%eax
  8027a9:	83 c4 10             	add    $0x10,%esp
			break;
  8027ac:	eb 35                	jmp    8027e3 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8027ae:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  8027b5:	eb 2c                	jmp    8027e3 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8027b7:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  8027be:	eb 23                	jmp    8027e3 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8027c0:	83 ec 08             	sub    $0x8,%esp
  8027c3:	ff 75 0c             	pushl  0xc(%ebp)
  8027c6:	6a 25                	push   $0x25
  8027c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8027cb:	ff d0                	call   *%eax
  8027cd:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8027d0:	ff 4d 10             	decl   0x10(%ebp)
  8027d3:	eb 03                	jmp    8027d8 <vprintfmt+0x3c3>
  8027d5:	ff 4d 10             	decl   0x10(%ebp)
  8027d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027db:	48                   	dec    %eax
  8027dc:	8a 00                	mov    (%eax),%al
  8027de:	3c 25                	cmp    $0x25,%al
  8027e0:	75 f3                	jne    8027d5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8027e2:	90                   	nop
		}
	}
  8027e3:	e9 35 fc ff ff       	jmp    80241d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8027e8:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8027e9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8027ec:	5b                   	pop    %ebx
  8027ed:	5e                   	pop    %esi
  8027ee:	5d                   	pop    %ebp
  8027ef:	c3                   	ret    

008027f0 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8027f0:	55                   	push   %ebp
  8027f1:	89 e5                	mov    %esp,%ebp
  8027f3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8027f6:	8d 45 10             	lea    0x10(%ebp),%eax
  8027f9:	83 c0 04             	add    $0x4,%eax
  8027fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8027ff:	8b 45 10             	mov    0x10(%ebp),%eax
  802802:	ff 75 f4             	pushl  -0xc(%ebp)
  802805:	50                   	push   %eax
  802806:	ff 75 0c             	pushl  0xc(%ebp)
  802809:	ff 75 08             	pushl  0x8(%ebp)
  80280c:	e8 04 fc ff ff       	call   802415 <vprintfmt>
  802811:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  802814:	90                   	nop
  802815:	c9                   	leave  
  802816:	c3                   	ret    

00802817 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  802817:	55                   	push   %ebp
  802818:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80281a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80281d:	8b 40 08             	mov    0x8(%eax),%eax
  802820:	8d 50 01             	lea    0x1(%eax),%edx
  802823:	8b 45 0c             	mov    0xc(%ebp),%eax
  802826:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802829:	8b 45 0c             	mov    0xc(%ebp),%eax
  80282c:	8b 10                	mov    (%eax),%edx
  80282e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802831:	8b 40 04             	mov    0x4(%eax),%eax
  802834:	39 c2                	cmp    %eax,%edx
  802836:	73 12                	jae    80284a <sprintputch+0x33>
		*b->buf++ = ch;
  802838:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283b:	8b 00                	mov    (%eax),%eax
  80283d:	8d 48 01             	lea    0x1(%eax),%ecx
  802840:	8b 55 0c             	mov    0xc(%ebp),%edx
  802843:	89 0a                	mov    %ecx,(%edx)
  802845:	8b 55 08             	mov    0x8(%ebp),%edx
  802848:	88 10                	mov    %dl,(%eax)
}
  80284a:	90                   	nop
  80284b:	5d                   	pop    %ebp
  80284c:	c3                   	ret    

0080284d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80284d:	55                   	push   %ebp
  80284e:	89 e5                	mov    %esp,%ebp
  802850:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  802853:	8b 45 08             	mov    0x8(%ebp),%eax
  802856:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802859:	8b 45 0c             	mov    0xc(%ebp),%eax
  80285c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80285f:	8b 45 08             	mov    0x8(%ebp),%eax
  802862:	01 d0                	add    %edx,%eax
  802864:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802867:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80286e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802872:	74 06                	je     80287a <vsnprintf+0x2d>
  802874:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802878:	7f 07                	jg     802881 <vsnprintf+0x34>
		return -E_INVAL;
  80287a:	b8 03 00 00 00       	mov    $0x3,%eax
  80287f:	eb 20                	jmp    8028a1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  802881:	ff 75 14             	pushl  0x14(%ebp)
  802884:	ff 75 10             	pushl  0x10(%ebp)
  802887:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80288a:	50                   	push   %eax
  80288b:	68 17 28 80 00       	push   $0x802817
  802890:	e8 80 fb ff ff       	call   802415 <vprintfmt>
  802895:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802898:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80289b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80289e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8028a1:	c9                   	leave  
  8028a2:	c3                   	ret    

008028a3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8028a3:	55                   	push   %ebp
  8028a4:	89 e5                	mov    %esp,%ebp
  8028a6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8028a9:	8d 45 10             	lea    0x10(%ebp),%eax
  8028ac:	83 c0 04             	add    $0x4,%eax
  8028af:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8028b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8028b5:	ff 75 f4             	pushl  -0xc(%ebp)
  8028b8:	50                   	push   %eax
  8028b9:	ff 75 0c             	pushl  0xc(%ebp)
  8028bc:	ff 75 08             	pushl  0x8(%ebp)
  8028bf:	e8 89 ff ff ff       	call   80284d <vsnprintf>
  8028c4:	83 c4 10             	add    $0x10,%esp
  8028c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8028ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8028cd:	c9                   	leave  
  8028ce:	c3                   	ret    

008028cf <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8028cf:	55                   	push   %ebp
  8028d0:	89 e5                	mov    %esp,%ebp
  8028d2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8028d5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028dc:	eb 06                	jmp    8028e4 <strlen+0x15>
		n++;
  8028de:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8028e1:	ff 45 08             	incl   0x8(%ebp)
  8028e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e7:	8a 00                	mov    (%eax),%al
  8028e9:	84 c0                	test   %al,%al
  8028eb:	75 f1                	jne    8028de <strlen+0xf>
		n++;
	return n;
  8028ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8028f0:	c9                   	leave  
  8028f1:	c3                   	ret    

008028f2 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8028f2:	55                   	push   %ebp
  8028f3:	89 e5                	mov    %esp,%ebp
  8028f5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8028f8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8028ff:	eb 09                	jmp    80290a <strnlen+0x18>
		n++;
  802901:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  802904:	ff 45 08             	incl   0x8(%ebp)
  802907:	ff 4d 0c             	decl   0xc(%ebp)
  80290a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80290e:	74 09                	je     802919 <strnlen+0x27>
  802910:	8b 45 08             	mov    0x8(%ebp),%eax
  802913:	8a 00                	mov    (%eax),%al
  802915:	84 c0                	test   %al,%al
  802917:	75 e8                	jne    802901 <strnlen+0xf>
		n++;
	return n;
  802919:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80291c:	c9                   	leave  
  80291d:	c3                   	ret    

0080291e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80291e:	55                   	push   %ebp
  80291f:	89 e5                	mov    %esp,%ebp
  802921:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  802924:	8b 45 08             	mov    0x8(%ebp),%eax
  802927:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80292a:	90                   	nop
  80292b:	8b 45 08             	mov    0x8(%ebp),%eax
  80292e:	8d 50 01             	lea    0x1(%eax),%edx
  802931:	89 55 08             	mov    %edx,0x8(%ebp)
  802934:	8b 55 0c             	mov    0xc(%ebp),%edx
  802937:	8d 4a 01             	lea    0x1(%edx),%ecx
  80293a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80293d:	8a 12                	mov    (%edx),%dl
  80293f:	88 10                	mov    %dl,(%eax)
  802941:	8a 00                	mov    (%eax),%al
  802943:	84 c0                	test   %al,%al
  802945:	75 e4                	jne    80292b <strcpy+0xd>
		/* do nothing */;
	return ret;
  802947:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
  80294f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  802952:	8b 45 08             	mov    0x8(%ebp),%eax
  802955:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802958:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80295f:	eb 1f                	jmp    802980 <strncpy+0x34>
		*dst++ = *src;
  802961:	8b 45 08             	mov    0x8(%ebp),%eax
  802964:	8d 50 01             	lea    0x1(%eax),%edx
  802967:	89 55 08             	mov    %edx,0x8(%ebp)
  80296a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80296d:	8a 12                	mov    (%edx),%dl
  80296f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  802971:	8b 45 0c             	mov    0xc(%ebp),%eax
  802974:	8a 00                	mov    (%eax),%al
  802976:	84 c0                	test   %al,%al
  802978:	74 03                	je     80297d <strncpy+0x31>
			src++;
  80297a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80297d:	ff 45 fc             	incl   -0x4(%ebp)
  802980:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802983:	3b 45 10             	cmp    0x10(%ebp),%eax
  802986:	72 d9                	jb     802961 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802988:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80298b:	c9                   	leave  
  80298c:	c3                   	ret    

0080298d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80298d:	55                   	push   %ebp
  80298e:	89 e5                	mov    %esp,%ebp
  802990:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  802993:	8b 45 08             	mov    0x8(%ebp),%eax
  802996:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802999:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80299d:	74 30                	je     8029cf <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80299f:	eb 16                	jmp    8029b7 <strlcpy+0x2a>
			*dst++ = *src++;
  8029a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a4:	8d 50 01             	lea    0x1(%eax),%edx
  8029a7:	89 55 08             	mov    %edx,0x8(%ebp)
  8029aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029ad:	8d 4a 01             	lea    0x1(%edx),%ecx
  8029b0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8029b3:	8a 12                	mov    (%edx),%dl
  8029b5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8029b7:	ff 4d 10             	decl   0x10(%ebp)
  8029ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8029be:	74 09                	je     8029c9 <strlcpy+0x3c>
  8029c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029c3:	8a 00                	mov    (%eax),%al
  8029c5:	84 c0                	test   %al,%al
  8029c7:	75 d8                	jne    8029a1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8029c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8029cc:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8029cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8029d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029d5:	29 c2                	sub    %eax,%edx
  8029d7:	89 d0                	mov    %edx,%eax
}
  8029d9:	c9                   	leave  
  8029da:	c3                   	ret    

008029db <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8029db:	55                   	push   %ebp
  8029dc:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8029de:	eb 06                	jmp    8029e6 <strcmp+0xb>
		p++, q++;
  8029e0:	ff 45 08             	incl   0x8(%ebp)
  8029e3:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8029e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029e9:	8a 00                	mov    (%eax),%al
  8029eb:	84 c0                	test   %al,%al
  8029ed:	74 0e                	je     8029fd <strcmp+0x22>
  8029ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f2:	8a 10                	mov    (%eax),%dl
  8029f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029f7:	8a 00                	mov    (%eax),%al
  8029f9:	38 c2                	cmp    %al,%dl
  8029fb:	74 e3                	je     8029e0 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8029fd:	8b 45 08             	mov    0x8(%ebp),%eax
  802a00:	8a 00                	mov    (%eax),%al
  802a02:	0f b6 d0             	movzbl %al,%edx
  802a05:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a08:	8a 00                	mov    (%eax),%al
  802a0a:	0f b6 c0             	movzbl %al,%eax
  802a0d:	29 c2                	sub    %eax,%edx
  802a0f:	89 d0                	mov    %edx,%eax
}
  802a11:	5d                   	pop    %ebp
  802a12:	c3                   	ret    

00802a13 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  802a13:	55                   	push   %ebp
  802a14:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  802a16:	eb 09                	jmp    802a21 <strncmp+0xe>
		n--, p++, q++;
  802a18:	ff 4d 10             	decl   0x10(%ebp)
  802a1b:	ff 45 08             	incl   0x8(%ebp)
  802a1e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  802a21:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a25:	74 17                	je     802a3e <strncmp+0x2b>
  802a27:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2a:	8a 00                	mov    (%eax),%al
  802a2c:	84 c0                	test   %al,%al
  802a2e:	74 0e                	je     802a3e <strncmp+0x2b>
  802a30:	8b 45 08             	mov    0x8(%ebp),%eax
  802a33:	8a 10                	mov    (%eax),%dl
  802a35:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a38:	8a 00                	mov    (%eax),%al
  802a3a:	38 c2                	cmp    %al,%dl
  802a3c:	74 da                	je     802a18 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802a3e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802a42:	75 07                	jne    802a4b <strncmp+0x38>
		return 0;
  802a44:	b8 00 00 00 00       	mov    $0x0,%eax
  802a49:	eb 14                	jmp    802a5f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a4e:	8a 00                	mov    (%eax),%al
  802a50:	0f b6 d0             	movzbl %al,%edx
  802a53:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a56:	8a 00                	mov    (%eax),%al
  802a58:	0f b6 c0             	movzbl %al,%eax
  802a5b:	29 c2                	sub    %eax,%edx
  802a5d:	89 d0                	mov    %edx,%eax
}
  802a5f:	5d                   	pop    %ebp
  802a60:	c3                   	ret    

00802a61 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  802a61:	55                   	push   %ebp
  802a62:	89 e5                	mov    %esp,%ebp
  802a64:	83 ec 04             	sub    $0x4,%esp
  802a67:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a6a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a6d:	eb 12                	jmp    802a81 <strchr+0x20>
		if (*s == c)
  802a6f:	8b 45 08             	mov    0x8(%ebp),%eax
  802a72:	8a 00                	mov    (%eax),%al
  802a74:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802a77:	75 05                	jne    802a7e <strchr+0x1d>
			return (char *) s;
  802a79:	8b 45 08             	mov    0x8(%ebp),%eax
  802a7c:	eb 11                	jmp    802a8f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802a7e:	ff 45 08             	incl   0x8(%ebp)
  802a81:	8b 45 08             	mov    0x8(%ebp),%eax
  802a84:	8a 00                	mov    (%eax),%al
  802a86:	84 c0                	test   %al,%al
  802a88:	75 e5                	jne    802a6f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802a8a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802a8f:	c9                   	leave  
  802a90:	c3                   	ret    

00802a91 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  802a91:	55                   	push   %ebp
  802a92:	89 e5                	mov    %esp,%ebp
  802a94:	83 ec 04             	sub    $0x4,%esp
  802a97:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a9a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802a9d:	eb 0d                	jmp    802aac <strfind+0x1b>
		if (*s == c)
  802a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802aa2:	8a 00                	mov    (%eax),%al
  802aa4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802aa7:	74 0e                	je     802ab7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802aa9:	ff 45 08             	incl   0x8(%ebp)
  802aac:	8b 45 08             	mov    0x8(%ebp),%eax
  802aaf:	8a 00                	mov    (%eax),%al
  802ab1:	84 c0                	test   %al,%al
  802ab3:	75 ea                	jne    802a9f <strfind+0xe>
  802ab5:	eb 01                	jmp    802ab8 <strfind+0x27>
		if (*s == c)
			break;
  802ab7:	90                   	nop
	return (char *) s;
  802ab8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802abb:	c9                   	leave  
  802abc:	c3                   	ret    

00802abd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802abd:	55                   	push   %ebp
  802abe:	89 e5                	mov    %esp,%ebp
  802ac0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  802ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  802ac9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802acd:	76 63                	jbe    802b32 <memset+0x75>
		uint64 data_block = c;
  802acf:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad2:	99                   	cltd   
  802ad3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802ad6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  802ad9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802adc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802adf:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  802ae3:	c1 e0 08             	shl    $0x8,%eax
  802ae6:	09 45 f0             	or     %eax,-0x10(%ebp)
  802ae9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  802aec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802aef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802af2:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  802af6:	c1 e0 10             	shl    $0x10,%eax
  802af9:	09 45 f0             	or     %eax,-0x10(%ebp)
  802afc:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  802aff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b02:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b05:	89 c2                	mov    %eax,%edx
  802b07:	b8 00 00 00 00       	mov    $0x0,%eax
  802b0c:	09 45 f0             	or     %eax,-0x10(%ebp)
  802b0f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  802b12:	eb 18                	jmp    802b2c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  802b14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b17:	8d 41 08             	lea    0x8(%ecx),%eax
  802b1a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  802b1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802b23:	89 01                	mov    %eax,(%ecx)
  802b25:	89 51 04             	mov    %edx,0x4(%ecx)
  802b28:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802b2c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b30:	77 e2                	ja     802b14 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  802b32:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802b36:	74 23                	je     802b5b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802b38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b3b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802b3e:	eb 0e                	jmp    802b4e <memset+0x91>
			*p8++ = (uint8)c;
  802b40:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b43:	8d 50 01             	lea    0x1(%eax),%edx
  802b46:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802b49:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b4c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802b4e:	8b 45 10             	mov    0x10(%ebp),%eax
  802b51:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b54:	89 55 10             	mov    %edx,0x10(%ebp)
  802b57:	85 c0                	test   %eax,%eax
  802b59:	75 e5                	jne    802b40 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802b5b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802b5e:	c9                   	leave  
  802b5f:	c3                   	ret    

00802b60 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  802b60:	55                   	push   %ebp
  802b61:	89 e5                	mov    %esp,%ebp
  802b63:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802b66:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b69:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  802b6f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  802b72:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b76:	76 24                	jbe    802b9c <memcpy+0x3c>
		while(n >= 8){
  802b78:	eb 1c                	jmp    802b96 <memcpy+0x36>
			*d64 = *s64;
  802b7a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b7d:	8b 50 04             	mov    0x4(%eax),%edx
  802b80:	8b 00                	mov    (%eax),%eax
  802b82:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b85:	89 01                	mov    %eax,(%ecx)
  802b87:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802b8a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802b8e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  802b92:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802b96:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802b9a:	77 de                	ja     802b7a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802b9c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802ba0:	74 31                	je     802bd3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  802ba2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ba5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802ba8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802bae:	eb 16                	jmp    802bc6 <memcpy+0x66>
			*d8++ = *s8++;
  802bb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802bb3:	8d 50 01             	lea    0x1(%eax),%edx
  802bb6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802bb9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802bbc:	8d 4a 01             	lea    0x1(%edx),%ecx
  802bbf:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  802bc2:	8a 12                	mov    (%edx),%dl
  802bc4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  802bc6:	8b 45 10             	mov    0x10(%ebp),%eax
  802bc9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bcc:	89 55 10             	mov    %edx,0x10(%ebp)
  802bcf:	85 c0                	test   %eax,%eax
  802bd1:	75 dd                	jne    802bb0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  802bd3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802bd6:	c9                   	leave  
  802bd7:	c3                   	ret    

00802bd8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  802bd8:	55                   	push   %ebp
  802bd9:	89 e5                	mov    %esp,%ebp
  802bdb:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  802bde:	8b 45 0c             	mov    0xc(%ebp),%eax
  802be1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  802be4:	8b 45 08             	mov    0x8(%ebp),%eax
  802be7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  802bea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802bed:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802bf0:	73 50                	jae    802c42 <memmove+0x6a>
  802bf2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802bf5:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf8:	01 d0                	add    %edx,%eax
  802bfa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  802bfd:	76 43                	jbe    802c42 <memmove+0x6a>
		s += n;
  802bff:	8b 45 10             	mov    0x10(%ebp),%eax
  802c02:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  802c05:	8b 45 10             	mov    0x10(%ebp),%eax
  802c08:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  802c0b:	eb 10                	jmp    802c1d <memmove+0x45>
			*--d = *--s;
  802c0d:	ff 4d f8             	decl   -0x8(%ebp)
  802c10:	ff 4d fc             	decl   -0x4(%ebp)
  802c13:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c16:	8a 10                	mov    (%eax),%dl
  802c18:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c1b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  802c1d:	8b 45 10             	mov    0x10(%ebp),%eax
  802c20:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c23:	89 55 10             	mov    %edx,0x10(%ebp)
  802c26:	85 c0                	test   %eax,%eax
  802c28:	75 e3                	jne    802c0d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802c2a:	eb 23                	jmp    802c4f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802c2c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c2f:	8d 50 01             	lea    0x1(%eax),%edx
  802c32:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802c35:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c38:	8d 4a 01             	lea    0x1(%edx),%ecx
  802c3b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802c3e:	8a 12                	mov    (%edx),%dl
  802c40:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  802c42:	8b 45 10             	mov    0x10(%ebp),%eax
  802c45:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c48:	89 55 10             	mov    %edx,0x10(%ebp)
  802c4b:	85 c0                	test   %eax,%eax
  802c4d:	75 dd                	jne    802c2c <memmove+0x54>
			*d++ = *s++;

	return dst;
  802c4f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802c52:	c9                   	leave  
  802c53:	c3                   	ret    

00802c54 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  802c54:	55                   	push   %ebp
  802c55:	89 e5                	mov    %esp,%ebp
  802c57:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  802c60:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c63:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802c66:	eb 2a                	jmp    802c92 <memcmp+0x3e>
		if (*s1 != *s2)
  802c68:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c6b:	8a 10                	mov    (%eax),%dl
  802c6d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c70:	8a 00                	mov    (%eax),%al
  802c72:	38 c2                	cmp    %al,%dl
  802c74:	74 16                	je     802c8c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802c76:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c79:	8a 00                	mov    (%eax),%al
  802c7b:	0f b6 d0             	movzbl %al,%edx
  802c7e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802c81:	8a 00                	mov    (%eax),%al
  802c83:	0f b6 c0             	movzbl %al,%eax
  802c86:	29 c2                	sub    %eax,%edx
  802c88:	89 d0                	mov    %edx,%eax
  802c8a:	eb 18                	jmp    802ca4 <memcmp+0x50>
		s1++, s2++;
  802c8c:	ff 45 fc             	incl   -0x4(%ebp)
  802c8f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  802c92:	8b 45 10             	mov    0x10(%ebp),%eax
  802c95:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c98:	89 55 10             	mov    %edx,0x10(%ebp)
  802c9b:	85 c0                	test   %eax,%eax
  802c9d:	75 c9                	jne    802c68 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  802c9f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802ca4:	c9                   	leave  
  802ca5:	c3                   	ret    

00802ca6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802ca6:	55                   	push   %ebp
  802ca7:	89 e5                	mov    %esp,%ebp
  802ca9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802cac:	8b 55 08             	mov    0x8(%ebp),%edx
  802caf:	8b 45 10             	mov    0x10(%ebp),%eax
  802cb2:	01 d0                	add    %edx,%eax
  802cb4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802cb7:	eb 15                	jmp    802cce <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  802cbc:	8a 00                	mov    (%eax),%al
  802cbe:	0f b6 d0             	movzbl %al,%edx
  802cc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  802cc4:	0f b6 c0             	movzbl %al,%eax
  802cc7:	39 c2                	cmp    %eax,%edx
  802cc9:	74 0d                	je     802cd8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  802ccb:	ff 45 08             	incl   0x8(%ebp)
  802cce:	8b 45 08             	mov    0x8(%ebp),%eax
  802cd1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802cd4:	72 e3                	jb     802cb9 <memfind+0x13>
  802cd6:	eb 01                	jmp    802cd9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  802cd8:	90                   	nop
	return (void *) s;
  802cd9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802cdc:	c9                   	leave  
  802cdd:	c3                   	ret    

00802cde <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  802cde:	55                   	push   %ebp
  802cdf:	89 e5                	mov    %esp,%ebp
  802ce1:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  802ce4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  802ceb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cf2:	eb 03                	jmp    802cf7 <strtol+0x19>
		s++;
  802cf4:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  802cf7:	8b 45 08             	mov    0x8(%ebp),%eax
  802cfa:	8a 00                	mov    (%eax),%al
  802cfc:	3c 20                	cmp    $0x20,%al
  802cfe:	74 f4                	je     802cf4 <strtol+0x16>
  802d00:	8b 45 08             	mov    0x8(%ebp),%eax
  802d03:	8a 00                	mov    (%eax),%al
  802d05:	3c 09                	cmp    $0x9,%al
  802d07:	74 eb                	je     802cf4 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  802d09:	8b 45 08             	mov    0x8(%ebp),%eax
  802d0c:	8a 00                	mov    (%eax),%al
  802d0e:	3c 2b                	cmp    $0x2b,%al
  802d10:	75 05                	jne    802d17 <strtol+0x39>
		s++;
  802d12:	ff 45 08             	incl   0x8(%ebp)
  802d15:	eb 13                	jmp    802d2a <strtol+0x4c>
	else if (*s == '-')
  802d17:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1a:	8a 00                	mov    (%eax),%al
  802d1c:	3c 2d                	cmp    $0x2d,%al
  802d1e:	75 0a                	jne    802d2a <strtol+0x4c>
		s++, neg = 1;
  802d20:	ff 45 08             	incl   0x8(%ebp)
  802d23:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802d2a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d2e:	74 06                	je     802d36 <strtol+0x58>
  802d30:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  802d34:	75 20                	jne    802d56 <strtol+0x78>
  802d36:	8b 45 08             	mov    0x8(%ebp),%eax
  802d39:	8a 00                	mov    (%eax),%al
  802d3b:	3c 30                	cmp    $0x30,%al
  802d3d:	75 17                	jne    802d56 <strtol+0x78>
  802d3f:	8b 45 08             	mov    0x8(%ebp),%eax
  802d42:	40                   	inc    %eax
  802d43:	8a 00                	mov    (%eax),%al
  802d45:	3c 78                	cmp    $0x78,%al
  802d47:	75 0d                	jne    802d56 <strtol+0x78>
		s += 2, base = 16;
  802d49:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802d4d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  802d54:	eb 28                	jmp    802d7e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802d56:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d5a:	75 15                	jne    802d71 <strtol+0x93>
  802d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  802d5f:	8a 00                	mov    (%eax),%al
  802d61:	3c 30                	cmp    $0x30,%al
  802d63:	75 0c                	jne    802d71 <strtol+0x93>
		s++, base = 8;
  802d65:	ff 45 08             	incl   0x8(%ebp)
  802d68:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  802d6f:	eb 0d                	jmp    802d7e <strtol+0xa0>
	else if (base == 0)
  802d71:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802d75:	75 07                	jne    802d7e <strtol+0xa0>
		base = 10;
  802d77:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802d7e:	8b 45 08             	mov    0x8(%ebp),%eax
  802d81:	8a 00                	mov    (%eax),%al
  802d83:	3c 2f                	cmp    $0x2f,%al
  802d85:	7e 19                	jle    802da0 <strtol+0xc2>
  802d87:	8b 45 08             	mov    0x8(%ebp),%eax
  802d8a:	8a 00                	mov    (%eax),%al
  802d8c:	3c 39                	cmp    $0x39,%al
  802d8e:	7f 10                	jg     802da0 <strtol+0xc2>
			dig = *s - '0';
  802d90:	8b 45 08             	mov    0x8(%ebp),%eax
  802d93:	8a 00                	mov    (%eax),%al
  802d95:	0f be c0             	movsbl %al,%eax
  802d98:	83 e8 30             	sub    $0x30,%eax
  802d9b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802d9e:	eb 42                	jmp    802de2 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  802da0:	8b 45 08             	mov    0x8(%ebp),%eax
  802da3:	8a 00                	mov    (%eax),%al
  802da5:	3c 60                	cmp    $0x60,%al
  802da7:	7e 19                	jle    802dc2 <strtol+0xe4>
  802da9:	8b 45 08             	mov    0x8(%ebp),%eax
  802dac:	8a 00                	mov    (%eax),%al
  802dae:	3c 7a                	cmp    $0x7a,%al
  802db0:	7f 10                	jg     802dc2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  802db2:	8b 45 08             	mov    0x8(%ebp),%eax
  802db5:	8a 00                	mov    (%eax),%al
  802db7:	0f be c0             	movsbl %al,%eax
  802dba:	83 e8 57             	sub    $0x57,%eax
  802dbd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802dc0:	eb 20                	jmp    802de2 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  802dc2:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc5:	8a 00                	mov    (%eax),%al
  802dc7:	3c 40                	cmp    $0x40,%al
  802dc9:	7e 39                	jle    802e04 <strtol+0x126>
  802dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  802dce:	8a 00                	mov    (%eax),%al
  802dd0:	3c 5a                	cmp    $0x5a,%al
  802dd2:	7f 30                	jg     802e04 <strtol+0x126>
			dig = *s - 'A' + 10;
  802dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  802dd7:	8a 00                	mov    (%eax),%al
  802dd9:	0f be c0             	movsbl %al,%eax
  802ddc:	83 e8 37             	sub    $0x37,%eax
  802ddf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  802de2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de5:	3b 45 10             	cmp    0x10(%ebp),%eax
  802de8:	7d 19                	jge    802e03 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  802dea:	ff 45 08             	incl   0x8(%ebp)
  802ded:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802df0:	0f af 45 10          	imul   0x10(%ebp),%eax
  802df4:	89 c2                	mov    %eax,%edx
  802df6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802df9:	01 d0                	add    %edx,%eax
  802dfb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  802dfe:	e9 7b ff ff ff       	jmp    802d7e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  802e03:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  802e04:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802e08:	74 08                	je     802e12 <strtol+0x134>
		*endptr = (char *) s;
  802e0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e0d:	8b 55 08             	mov    0x8(%ebp),%edx
  802e10:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  802e12:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802e16:	74 07                	je     802e1f <strtol+0x141>
  802e18:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e1b:	f7 d8                	neg    %eax
  802e1d:	eb 03                	jmp    802e22 <strtol+0x144>
  802e1f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802e22:	c9                   	leave  
  802e23:	c3                   	ret    

00802e24 <ltostr>:

void
ltostr(long value, char *str)
{
  802e24:	55                   	push   %ebp
  802e25:	89 e5                	mov    %esp,%ebp
  802e27:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802e2a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802e31:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802e38:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e3c:	79 13                	jns    802e51 <ltostr+0x2d>
	{
		neg = 1;
  802e3e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802e45:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e48:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802e4b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802e4e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802e51:	8b 45 08             	mov    0x8(%ebp),%eax
  802e54:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802e59:	99                   	cltd   
  802e5a:	f7 f9                	idiv   %ecx
  802e5c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802e5f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802e62:	8d 50 01             	lea    0x1(%eax),%edx
  802e65:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802e68:	89 c2                	mov    %eax,%edx
  802e6a:	8b 45 0c             	mov    0xc(%ebp),%eax
  802e6d:	01 d0                	add    %edx,%eax
  802e6f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e72:	83 c2 30             	add    $0x30,%edx
  802e75:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802e77:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802e7a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802e7f:	f7 e9                	imul   %ecx
  802e81:	c1 fa 02             	sar    $0x2,%edx
  802e84:	89 c8                	mov    %ecx,%eax
  802e86:	c1 f8 1f             	sar    $0x1f,%eax
  802e89:	29 c2                	sub    %eax,%edx
  802e8b:	89 d0                	mov    %edx,%eax
  802e8d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802e90:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e94:	75 bb                	jne    802e51 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802e96:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802e9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ea0:	48                   	dec    %eax
  802ea1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802ea4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802ea8:	74 3d                	je     802ee7 <ltostr+0xc3>
		start = 1 ;
  802eaa:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802eb1:	eb 34                	jmp    802ee7 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802eb3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802eb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eb9:	01 d0                	add    %edx,%eax
  802ebb:	8a 00                	mov    (%eax),%al
  802ebd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802ec0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ec3:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ec6:	01 c2                	add    %eax,%edx
  802ec8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802ecb:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ece:	01 c8                	add    %ecx,%eax
  802ed0:	8a 00                	mov    (%eax),%al
  802ed2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802ed4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ed7:	8b 45 0c             	mov    0xc(%ebp),%eax
  802eda:	01 c2                	add    %eax,%edx
  802edc:	8a 45 eb             	mov    -0x15(%ebp),%al
  802edf:	88 02                	mov    %al,(%edx)
		start++ ;
  802ee1:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802ee4:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ee7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802eed:	7c c4                	jl     802eb3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802eef:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802ef2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ef5:	01 d0                	add    %edx,%eax
  802ef7:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802efa:	90                   	nop
  802efb:	c9                   	leave  
  802efc:	c3                   	ret    

00802efd <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802efd:	55                   	push   %ebp
  802efe:	89 e5                	mov    %esp,%ebp
  802f00:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802f03:	ff 75 08             	pushl  0x8(%ebp)
  802f06:	e8 c4 f9 ff ff       	call   8028cf <strlen>
  802f0b:	83 c4 04             	add    $0x4,%esp
  802f0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802f11:	ff 75 0c             	pushl  0xc(%ebp)
  802f14:	e8 b6 f9 ff ff       	call   8028cf <strlen>
  802f19:	83 c4 04             	add    $0x4,%esp
  802f1c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802f1f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802f26:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802f2d:	eb 17                	jmp    802f46 <strcconcat+0x49>
		final[s] = str1[s] ;
  802f2f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f32:	8b 45 10             	mov    0x10(%ebp),%eax
  802f35:	01 c2                	add    %eax,%edx
  802f37:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802f3a:	8b 45 08             	mov    0x8(%ebp),%eax
  802f3d:	01 c8                	add    %ecx,%eax
  802f3f:	8a 00                	mov    (%eax),%al
  802f41:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802f43:	ff 45 fc             	incl   -0x4(%ebp)
  802f46:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f49:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f4c:	7c e1                	jl     802f2f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802f4e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802f55:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802f5c:	eb 1f                	jmp    802f7d <strcconcat+0x80>
		final[s++] = str2[i] ;
  802f5e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802f61:	8d 50 01             	lea    0x1(%eax),%edx
  802f64:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802f67:	89 c2                	mov    %eax,%edx
  802f69:	8b 45 10             	mov    0x10(%ebp),%eax
  802f6c:	01 c2                	add    %eax,%edx
  802f6e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802f71:	8b 45 0c             	mov    0xc(%ebp),%eax
  802f74:	01 c8                	add    %ecx,%eax
  802f76:	8a 00                	mov    (%eax),%al
  802f78:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802f7a:	ff 45 f8             	incl   -0x8(%ebp)
  802f7d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802f80:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802f83:	7c d9                	jl     802f5e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802f85:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802f88:	8b 45 10             	mov    0x10(%ebp),%eax
  802f8b:	01 d0                	add    %edx,%eax
  802f8d:	c6 00 00             	movb   $0x0,(%eax)
}
  802f90:	90                   	nop
  802f91:	c9                   	leave  
  802f92:	c3                   	ret    

00802f93 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802f93:	55                   	push   %ebp
  802f94:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802f96:	8b 45 14             	mov    0x14(%ebp),%eax
  802f99:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802f9f:	8b 45 14             	mov    0x14(%ebp),%eax
  802fa2:	8b 00                	mov    (%eax),%eax
  802fa4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802fab:	8b 45 10             	mov    0x10(%ebp),%eax
  802fae:	01 d0                	add    %edx,%eax
  802fb0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802fb6:	eb 0c                	jmp    802fc4 <strsplit+0x31>
			*string++ = 0;
  802fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  802fbb:	8d 50 01             	lea    0x1(%eax),%edx
  802fbe:	89 55 08             	mov    %edx,0x8(%ebp)
  802fc1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  802fc7:	8a 00                	mov    (%eax),%al
  802fc9:	84 c0                	test   %al,%al
  802fcb:	74 18                	je     802fe5 <strsplit+0x52>
  802fcd:	8b 45 08             	mov    0x8(%ebp),%eax
  802fd0:	8a 00                	mov    (%eax),%al
  802fd2:	0f be c0             	movsbl %al,%eax
  802fd5:	50                   	push   %eax
  802fd6:	ff 75 0c             	pushl  0xc(%ebp)
  802fd9:	e8 83 fa ff ff       	call   802a61 <strchr>
  802fde:	83 c4 08             	add    $0x8,%esp
  802fe1:	85 c0                	test   %eax,%eax
  802fe3:	75 d3                	jne    802fb8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802fe5:	8b 45 08             	mov    0x8(%ebp),%eax
  802fe8:	8a 00                	mov    (%eax),%al
  802fea:	84 c0                	test   %al,%al
  802fec:	74 5a                	je     803048 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802fee:	8b 45 14             	mov    0x14(%ebp),%eax
  802ff1:	8b 00                	mov    (%eax),%eax
  802ff3:	83 f8 0f             	cmp    $0xf,%eax
  802ff6:	75 07                	jne    802fff <strsplit+0x6c>
		{
			return 0;
  802ff8:	b8 00 00 00 00       	mov    $0x0,%eax
  802ffd:	eb 66                	jmp    803065 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802fff:	8b 45 14             	mov    0x14(%ebp),%eax
  803002:	8b 00                	mov    (%eax),%eax
  803004:	8d 48 01             	lea    0x1(%eax),%ecx
  803007:	8b 55 14             	mov    0x14(%ebp),%edx
  80300a:	89 0a                	mov    %ecx,(%edx)
  80300c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803013:	8b 45 10             	mov    0x10(%ebp),%eax
  803016:	01 c2                	add    %eax,%edx
  803018:	8b 45 08             	mov    0x8(%ebp),%eax
  80301b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80301d:	eb 03                	jmp    803022 <strsplit+0x8f>
			string++;
  80301f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  803022:	8b 45 08             	mov    0x8(%ebp),%eax
  803025:	8a 00                	mov    (%eax),%al
  803027:	84 c0                	test   %al,%al
  803029:	74 8b                	je     802fb6 <strsplit+0x23>
  80302b:	8b 45 08             	mov    0x8(%ebp),%eax
  80302e:	8a 00                	mov    (%eax),%al
  803030:	0f be c0             	movsbl %al,%eax
  803033:	50                   	push   %eax
  803034:	ff 75 0c             	pushl  0xc(%ebp)
  803037:	e8 25 fa ff ff       	call   802a61 <strchr>
  80303c:	83 c4 08             	add    $0x8,%esp
  80303f:	85 c0                	test   %eax,%eax
  803041:	74 dc                	je     80301f <strsplit+0x8c>
			string++;
	}
  803043:	e9 6e ff ff ff       	jmp    802fb6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  803048:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  803049:	8b 45 14             	mov    0x14(%ebp),%eax
  80304c:	8b 00                	mov    (%eax),%eax
  80304e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  803055:	8b 45 10             	mov    0x10(%ebp),%eax
  803058:	01 d0                	add    %edx,%eax
  80305a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  803060:	b8 01 00 00 00       	mov    $0x1,%eax
}
  803065:	c9                   	leave  
  803066:	c3                   	ret    

00803067 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  803067:	55                   	push   %ebp
  803068:	89 e5                	mov    %esp,%ebp
  80306a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80306d:	8b 45 08             	mov    0x8(%ebp),%eax
  803070:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  803073:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80307a:	eb 4a                	jmp    8030c6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80307c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80307f:	8b 45 08             	mov    0x8(%ebp),%eax
  803082:	01 c2                	add    %eax,%edx
  803084:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  803087:	8b 45 0c             	mov    0xc(%ebp),%eax
  80308a:	01 c8                	add    %ecx,%eax
  80308c:	8a 00                	mov    (%eax),%al
  80308e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  803090:	8b 55 fc             	mov    -0x4(%ebp),%edx
  803093:	8b 45 0c             	mov    0xc(%ebp),%eax
  803096:	01 d0                	add    %edx,%eax
  803098:	8a 00                	mov    (%eax),%al
  80309a:	3c 40                	cmp    $0x40,%al
  80309c:	7e 25                	jle    8030c3 <str2lower+0x5c>
  80309e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8030a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030a4:	01 d0                	add    %edx,%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	3c 5a                	cmp    $0x5a,%al
  8030aa:	7f 17                	jg     8030c3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8030ac:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8030af:	8b 45 08             	mov    0x8(%ebp),%eax
  8030b2:	01 d0                	add    %edx,%eax
  8030b4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8030b7:	8b 55 08             	mov    0x8(%ebp),%edx
  8030ba:	01 ca                	add    %ecx,%edx
  8030bc:	8a 12                	mov    (%edx),%dl
  8030be:	83 c2 20             	add    $0x20,%edx
  8030c1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8030c3:	ff 45 fc             	incl   -0x4(%ebp)
  8030c6:	ff 75 0c             	pushl  0xc(%ebp)
  8030c9:	e8 01 f8 ff ff       	call   8028cf <strlen>
  8030ce:	83 c4 04             	add    $0x4,%esp
  8030d1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8030d4:	7f a6                	jg     80307c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8030d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8030d9:	c9                   	leave  
  8030da:	c3                   	ret    

008030db <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  8030db:	55                   	push   %ebp
  8030dc:	89 e5                	mov    %esp,%ebp
  8030de:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  8030e1:	a1 08 60 80 00       	mov    0x806008,%eax
  8030e6:	85 c0                	test   %eax,%eax
  8030e8:	74 2d                	je     803117 <uheap_init+0x3c>
	{
		buddy_init();
  8030ea:	e8 87 06 00 00       	call   803776 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  8030ef:	e8 31 05 00 00       	call   803625 <sys_get_uheap_strategy>
  8030f4:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  8030f9:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  803100:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  803103:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  80310a:	00 00 80 
		__firstTimeFlag = 0;
  80310d:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  803114:	00 00 00 
	}
}
  803117:	90                   	nop
  803118:	c9                   	leave  
  803119:	c3                   	ret    

0080311a <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  80311a:	55                   	push   %ebp
  80311b:	89 e5                	mov    %esp,%ebp
  80311d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	panic("create_buddy_space() is not implemented yet...!!");
  803120:	83 ec 04             	sub    $0x4,%esp
  803123:	68 a8 54 80 00       	push   $0x8054a8
  803128:	6a 25                	push   $0x25
  80312a:	68 d9 54 80 00       	push   $0x8054d9
  80312f:	e8 f4 ed ff ff       	call   801f28 <_panic>

00803134 <delete_buddy_space>:
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  803134:	55                   	push   %ebp
  803135:	89 e5                	mov    %esp,%ebp
  803137:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	panic("delete_buddy_space() is not implemented yet...!!");
  80313a:	83 ec 04             	sub    $0x4,%esp
  80313d:	68 e8 54 80 00       	push   $0x8054e8
  803142:	6a 2f                	push   $0x2f
  803144:	68 d9 54 80 00       	push   $0x8054d9
  803149:	e8 da ed ff ff       	call   801f28 <_panic>

0080314e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80314e:	55                   	push   %ebp
  80314f:	89 e5                	mov    %esp,%ebp
  803151:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803154:	e8 82 ff ff ff       	call   8030db <uheap_init>
	if (size == 0) return NULL ;
  803159:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80315d:	75 07                	jne    803166 <malloc+0x18>
  80315f:	b8 00 00 00 00       	mov    $0x0,%eax
  803164:	eb 14                	jmp    80317a <malloc+0x2c>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	panic("malloc() is not implemented yet...!!");
  803166:	83 ec 04             	sub    $0x4,%esp
  803169:	68 1c 55 80 00       	push   $0x80551c
  80316e:	6a 43                	push   $0x43
  803170:	68 d9 54 80 00       	push   $0x8054d9
  803175:	e8 ae ed ff ff       	call   801f28 <_panic>
}
  80317a:	c9                   	leave  
  80317b:	c3                   	ret    

0080317c <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80317c:	55                   	push   %ebp
  80317d:	89 e5                	mov    %esp,%ebp
  80317f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	panic("free() is not implemented yet...!!");
  803182:	83 ec 04             	sub    $0x4,%esp
  803185:	68 44 55 80 00       	push   $0x805544
  80318a:	6a 4e                	push   $0x4e
  80318c:	68 d9 54 80 00       	push   $0x8054d9
  803191:	e8 92 ed ff ff       	call   801f28 <_panic>

00803196 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  803196:	55                   	push   %ebp
  803197:	89 e5                	mov    %esp,%ebp
  803199:	83 ec 18             	sub    $0x18,%esp
  80319c:	8b 45 10             	mov    0x10(%ebp),%eax
  80319f:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8031a2:	e8 34 ff ff ff       	call   8030db <uheap_init>
	if (size == 0) return NULL ;
  8031a7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8031ab:	75 07                	jne    8031b4 <smalloc+0x1e>
  8031ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8031b2:	eb 14                	jmp    8031c8 <smalloc+0x32>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8031b4:	83 ec 04             	sub    $0x4,%esp
  8031b7:	68 68 55 80 00       	push   $0x805568
  8031bc:	6a 5f                	push   $0x5f
  8031be:	68 d9 54 80 00       	push   $0x8054d9
  8031c3:	e8 60 ed ff ff       	call   801f28 <_panic>
}
  8031c8:	c9                   	leave  
  8031c9:	c3                   	ret    

008031ca <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8031ca:	55                   	push   %ebp
  8031cb:	89 e5                	mov    %esp,%ebp
  8031cd:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8031d0:	e8 06 ff ff ff       	call   8030db <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8031d5:	83 ec 04             	sub    $0x4,%esp
  8031d8:	68 90 55 80 00       	push   $0x805590
  8031dd:	6a 6f                	push   $0x6f
  8031df:	68 d9 54 80 00       	push   $0x8054d9
  8031e4:	e8 3f ed ff ff       	call   801f28 <_panic>

008031e9 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8031e9:	55                   	push   %ebp
  8031ea:	89 e5                	mov    %esp,%ebp
  8031ec:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8031ef:	83 ec 04             	sub    $0x4,%esp
  8031f2:	68 b4 55 80 00       	push   $0x8055b4
  8031f7:	6a 7e                	push   $0x7e
  8031f9:	68 d9 54 80 00       	push   $0x8054d9
  8031fe:	e8 25 ed ff ff       	call   801f28 <_panic>

00803203 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  803203:	55                   	push   %ebp
  803204:	89 e5                	mov    %esp,%ebp
  803206:	57                   	push   %edi
  803207:	56                   	push   %esi
  803208:	53                   	push   %ebx
  803209:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80320c:	8b 45 08             	mov    0x8(%ebp),%eax
  80320f:	8b 55 0c             	mov    0xc(%ebp),%edx
  803212:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803215:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803218:	8b 7d 18             	mov    0x18(%ebp),%edi
  80321b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80321e:	cd 30                	int    $0x30
  803220:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  803223:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803226:	83 c4 10             	add    $0x10,%esp
  803229:	5b                   	pop    %ebx
  80322a:	5e                   	pop    %esi
  80322b:	5f                   	pop    %edi
  80322c:	5d                   	pop    %ebp
  80322d:	c3                   	ret    

0080322e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80322e:	55                   	push   %ebp
  80322f:	89 e5                	mov    %esp,%ebp
  803231:	83 ec 04             	sub    $0x4,%esp
  803234:	8b 45 10             	mov    0x10(%ebp),%eax
  803237:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80323a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80323d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803241:	8b 45 08             	mov    0x8(%ebp),%eax
  803244:	6a 00                	push   $0x0
  803246:	51                   	push   %ecx
  803247:	52                   	push   %edx
  803248:	ff 75 0c             	pushl  0xc(%ebp)
  80324b:	50                   	push   %eax
  80324c:	6a 00                	push   $0x0
  80324e:	e8 b0 ff ff ff       	call   803203 <syscall>
  803253:	83 c4 18             	add    $0x18,%esp
}
  803256:	90                   	nop
  803257:	c9                   	leave  
  803258:	c3                   	ret    

00803259 <sys_cgetc>:

int
sys_cgetc(void)
{
  803259:	55                   	push   %ebp
  80325a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80325c:	6a 00                	push   $0x0
  80325e:	6a 00                	push   $0x0
  803260:	6a 00                	push   $0x0
  803262:	6a 00                	push   $0x0
  803264:	6a 00                	push   $0x0
  803266:	6a 02                	push   $0x2
  803268:	e8 96 ff ff ff       	call   803203 <syscall>
  80326d:	83 c4 18             	add    $0x18,%esp
}
  803270:	c9                   	leave  
  803271:	c3                   	ret    

00803272 <sys_lock_cons>:

void sys_lock_cons(void)
{
  803272:	55                   	push   %ebp
  803273:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  803275:	6a 00                	push   $0x0
  803277:	6a 00                	push   $0x0
  803279:	6a 00                	push   $0x0
  80327b:	6a 00                	push   $0x0
  80327d:	6a 00                	push   $0x0
  80327f:	6a 03                	push   $0x3
  803281:	e8 7d ff ff ff       	call   803203 <syscall>
  803286:	83 c4 18             	add    $0x18,%esp
}
  803289:	90                   	nop
  80328a:	c9                   	leave  
  80328b:	c3                   	ret    

0080328c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80328c:	55                   	push   %ebp
  80328d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80328f:	6a 00                	push   $0x0
  803291:	6a 00                	push   $0x0
  803293:	6a 00                	push   $0x0
  803295:	6a 00                	push   $0x0
  803297:	6a 00                	push   $0x0
  803299:	6a 04                	push   $0x4
  80329b:	e8 63 ff ff ff       	call   803203 <syscall>
  8032a0:	83 c4 18             	add    $0x18,%esp
}
  8032a3:	90                   	nop
  8032a4:	c9                   	leave  
  8032a5:	c3                   	ret    

008032a6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8032a6:	55                   	push   %ebp
  8032a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8032a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8032af:	6a 00                	push   $0x0
  8032b1:	6a 00                	push   $0x0
  8032b3:	6a 00                	push   $0x0
  8032b5:	52                   	push   %edx
  8032b6:	50                   	push   %eax
  8032b7:	6a 08                	push   $0x8
  8032b9:	e8 45 ff ff ff       	call   803203 <syscall>
  8032be:	83 c4 18             	add    $0x18,%esp
}
  8032c1:	c9                   	leave  
  8032c2:	c3                   	ret    

008032c3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8032c3:	55                   	push   %ebp
  8032c4:	89 e5                	mov    %esp,%ebp
  8032c6:	56                   	push   %esi
  8032c7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8032c8:	8b 75 18             	mov    0x18(%ebp),%esi
  8032cb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8032ce:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8032d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8032d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8032d7:	56                   	push   %esi
  8032d8:	53                   	push   %ebx
  8032d9:	51                   	push   %ecx
  8032da:	52                   	push   %edx
  8032db:	50                   	push   %eax
  8032dc:	6a 09                	push   $0x9
  8032de:	e8 20 ff ff ff       	call   803203 <syscall>
  8032e3:	83 c4 18             	add    $0x18,%esp
}
  8032e6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8032e9:	5b                   	pop    %ebx
  8032ea:	5e                   	pop    %esi
  8032eb:	5d                   	pop    %ebp
  8032ec:	c3                   	ret    

008032ed <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8032ed:	55                   	push   %ebp
  8032ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8032f0:	6a 00                	push   $0x0
  8032f2:	6a 00                	push   $0x0
  8032f4:	6a 00                	push   $0x0
  8032f6:	6a 00                	push   $0x0
  8032f8:	ff 75 08             	pushl  0x8(%ebp)
  8032fb:	6a 0a                	push   $0xa
  8032fd:	e8 01 ff ff ff       	call   803203 <syscall>
  803302:	83 c4 18             	add    $0x18,%esp
}
  803305:	c9                   	leave  
  803306:	c3                   	ret    

00803307 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803307:	55                   	push   %ebp
  803308:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80330a:	6a 00                	push   $0x0
  80330c:	6a 00                	push   $0x0
  80330e:	6a 00                	push   $0x0
  803310:	ff 75 0c             	pushl  0xc(%ebp)
  803313:	ff 75 08             	pushl  0x8(%ebp)
  803316:	6a 0b                	push   $0xb
  803318:	e8 e6 fe ff ff       	call   803203 <syscall>
  80331d:	83 c4 18             	add    $0x18,%esp
}
  803320:	c9                   	leave  
  803321:	c3                   	ret    

00803322 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  803322:	55                   	push   %ebp
  803323:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803325:	6a 00                	push   $0x0
  803327:	6a 00                	push   $0x0
  803329:	6a 00                	push   $0x0
  80332b:	6a 00                	push   $0x0
  80332d:	6a 00                	push   $0x0
  80332f:	6a 0c                	push   $0xc
  803331:	e8 cd fe ff ff       	call   803203 <syscall>
  803336:	83 c4 18             	add    $0x18,%esp
}
  803339:	c9                   	leave  
  80333a:	c3                   	ret    

0080333b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80333b:	55                   	push   %ebp
  80333c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80333e:	6a 00                	push   $0x0
  803340:	6a 00                	push   $0x0
  803342:	6a 00                	push   $0x0
  803344:	6a 00                	push   $0x0
  803346:	6a 00                	push   $0x0
  803348:	6a 0d                	push   $0xd
  80334a:	e8 b4 fe ff ff       	call   803203 <syscall>
  80334f:	83 c4 18             	add    $0x18,%esp
}
  803352:	c9                   	leave  
  803353:	c3                   	ret    

00803354 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803354:	55                   	push   %ebp
  803355:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803357:	6a 00                	push   $0x0
  803359:	6a 00                	push   $0x0
  80335b:	6a 00                	push   $0x0
  80335d:	6a 00                	push   $0x0
  80335f:	6a 00                	push   $0x0
  803361:	6a 0e                	push   $0xe
  803363:	e8 9b fe ff ff       	call   803203 <syscall>
  803368:	83 c4 18             	add    $0x18,%esp
}
  80336b:	c9                   	leave  
  80336c:	c3                   	ret    

0080336d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80336d:	55                   	push   %ebp
  80336e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  803370:	6a 00                	push   $0x0
  803372:	6a 00                	push   $0x0
  803374:	6a 00                	push   $0x0
  803376:	6a 00                	push   $0x0
  803378:	6a 00                	push   $0x0
  80337a:	6a 0f                	push   $0xf
  80337c:	e8 82 fe ff ff       	call   803203 <syscall>
  803381:	83 c4 18             	add    $0x18,%esp
}
  803384:	c9                   	leave  
  803385:	c3                   	ret    

00803386 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  803386:	55                   	push   %ebp
  803387:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  803389:	6a 00                	push   $0x0
  80338b:	6a 00                	push   $0x0
  80338d:	6a 00                	push   $0x0
  80338f:	6a 00                	push   $0x0
  803391:	ff 75 08             	pushl  0x8(%ebp)
  803394:	6a 10                	push   $0x10
  803396:	e8 68 fe ff ff       	call   803203 <syscall>
  80339b:	83 c4 18             	add    $0x18,%esp
}
  80339e:	c9                   	leave  
  80339f:	c3                   	ret    

008033a0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8033a0:	55                   	push   %ebp
  8033a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8033a3:	6a 00                	push   $0x0
  8033a5:	6a 00                	push   $0x0
  8033a7:	6a 00                	push   $0x0
  8033a9:	6a 00                	push   $0x0
  8033ab:	6a 00                	push   $0x0
  8033ad:	6a 11                	push   $0x11
  8033af:	e8 4f fe ff ff       	call   803203 <syscall>
  8033b4:	83 c4 18             	add    $0x18,%esp
}
  8033b7:	90                   	nop
  8033b8:	c9                   	leave  
  8033b9:	c3                   	ret    

008033ba <sys_cputc>:

void
sys_cputc(const char c)
{
  8033ba:	55                   	push   %ebp
  8033bb:	89 e5                	mov    %esp,%ebp
  8033bd:	83 ec 04             	sub    $0x4,%esp
  8033c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8033c6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8033ca:	6a 00                	push   $0x0
  8033cc:	6a 00                	push   $0x0
  8033ce:	6a 00                	push   $0x0
  8033d0:	6a 00                	push   $0x0
  8033d2:	50                   	push   %eax
  8033d3:	6a 01                	push   $0x1
  8033d5:	e8 29 fe ff ff       	call   803203 <syscall>
  8033da:	83 c4 18             	add    $0x18,%esp
}
  8033dd:	90                   	nop
  8033de:	c9                   	leave  
  8033df:	c3                   	ret    

008033e0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8033e0:	55                   	push   %ebp
  8033e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8033e3:	6a 00                	push   $0x0
  8033e5:	6a 00                	push   $0x0
  8033e7:	6a 00                	push   $0x0
  8033e9:	6a 00                	push   $0x0
  8033eb:	6a 00                	push   $0x0
  8033ed:	6a 14                	push   $0x14
  8033ef:	e8 0f fe ff ff       	call   803203 <syscall>
  8033f4:	83 c4 18             	add    $0x18,%esp
}
  8033f7:	90                   	nop
  8033f8:	c9                   	leave  
  8033f9:	c3                   	ret    

008033fa <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8033fa:	55                   	push   %ebp
  8033fb:	89 e5                	mov    %esp,%ebp
  8033fd:	83 ec 04             	sub    $0x4,%esp
  803400:	8b 45 10             	mov    0x10(%ebp),%eax
  803403:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803406:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803409:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80340d:	8b 45 08             	mov    0x8(%ebp),%eax
  803410:	6a 00                	push   $0x0
  803412:	51                   	push   %ecx
  803413:	52                   	push   %edx
  803414:	ff 75 0c             	pushl  0xc(%ebp)
  803417:	50                   	push   %eax
  803418:	6a 15                	push   $0x15
  80341a:	e8 e4 fd ff ff       	call   803203 <syscall>
  80341f:	83 c4 18             	add    $0x18,%esp
}
  803422:	c9                   	leave  
  803423:	c3                   	ret    

00803424 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803424:	55                   	push   %ebp
  803425:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803427:	8b 55 10             	mov    0x10(%ebp),%edx
  80342a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80342d:	6a 00                	push   $0x0
  80342f:	6a 00                	push   $0x0
  803431:	52                   	push   %edx
  803432:	50                   	push   %eax
  803433:	ff 75 08             	pushl  0x8(%ebp)
  803436:	6a 16                	push   $0x16
  803438:	e8 c6 fd ff ff       	call   803203 <syscall>
  80343d:	83 c4 18             	add    $0x18,%esp
}
  803440:	c9                   	leave  
  803441:	c3                   	ret    

00803442 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  803442:	55                   	push   %ebp
  803443:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803445:	8b 55 0c             	mov    0xc(%ebp),%edx
  803448:	8b 45 08             	mov    0x8(%ebp),%eax
  80344b:	6a 00                	push   $0x0
  80344d:	6a 00                	push   $0x0
  80344f:	6a 00                	push   $0x0
  803451:	52                   	push   %edx
  803452:	50                   	push   %eax
  803453:	6a 17                	push   $0x17
  803455:	e8 a9 fd ff ff       	call   803203 <syscall>
  80345a:	83 c4 18             	add    $0x18,%esp
}
  80345d:	c9                   	leave  
  80345e:	c3                   	ret    

0080345f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80345f:	55                   	push   %ebp
  803460:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803462:	8b 55 0c             	mov    0xc(%ebp),%edx
  803465:	8b 45 08             	mov    0x8(%ebp),%eax
  803468:	6a 00                	push   $0x0
  80346a:	6a 00                	push   $0x0
  80346c:	6a 00                	push   $0x0
  80346e:	52                   	push   %edx
  80346f:	50                   	push   %eax
  803470:	6a 18                	push   $0x18
  803472:	e8 8c fd ff ff       	call   803203 <syscall>
  803477:	83 c4 18             	add    $0x18,%esp
}
  80347a:	c9                   	leave  
  80347b:	c3                   	ret    

0080347c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80347c:	55                   	push   %ebp
  80347d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80347f:	8b 45 08             	mov    0x8(%ebp),%eax
  803482:	6a 00                	push   $0x0
  803484:	ff 75 14             	pushl  0x14(%ebp)
  803487:	ff 75 10             	pushl  0x10(%ebp)
  80348a:	ff 75 0c             	pushl  0xc(%ebp)
  80348d:	50                   	push   %eax
  80348e:	6a 19                	push   $0x19
  803490:	e8 6e fd ff ff       	call   803203 <syscall>
  803495:	83 c4 18             	add    $0x18,%esp
}
  803498:	c9                   	leave  
  803499:	c3                   	ret    

0080349a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80349a:	55                   	push   %ebp
  80349b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80349d:	8b 45 08             	mov    0x8(%ebp),%eax
  8034a0:	6a 00                	push   $0x0
  8034a2:	6a 00                	push   $0x0
  8034a4:	6a 00                	push   $0x0
  8034a6:	6a 00                	push   $0x0
  8034a8:	50                   	push   %eax
  8034a9:	6a 1a                	push   $0x1a
  8034ab:	e8 53 fd ff ff       	call   803203 <syscall>
  8034b0:	83 c4 18             	add    $0x18,%esp
}
  8034b3:	90                   	nop
  8034b4:	c9                   	leave  
  8034b5:	c3                   	ret    

008034b6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8034b6:	55                   	push   %ebp
  8034b7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8034b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8034bc:	6a 00                	push   $0x0
  8034be:	6a 00                	push   $0x0
  8034c0:	6a 00                	push   $0x0
  8034c2:	6a 00                	push   $0x0
  8034c4:	50                   	push   %eax
  8034c5:	6a 1b                	push   $0x1b
  8034c7:	e8 37 fd ff ff       	call   803203 <syscall>
  8034cc:	83 c4 18             	add    $0x18,%esp
}
  8034cf:	c9                   	leave  
  8034d0:	c3                   	ret    

008034d1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8034d1:	55                   	push   %ebp
  8034d2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8034d4:	6a 00                	push   $0x0
  8034d6:	6a 00                	push   $0x0
  8034d8:	6a 00                	push   $0x0
  8034da:	6a 00                	push   $0x0
  8034dc:	6a 00                	push   $0x0
  8034de:	6a 05                	push   $0x5
  8034e0:	e8 1e fd ff ff       	call   803203 <syscall>
  8034e5:	83 c4 18             	add    $0x18,%esp
}
  8034e8:	c9                   	leave  
  8034e9:	c3                   	ret    

008034ea <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8034ea:	55                   	push   %ebp
  8034eb:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8034ed:	6a 00                	push   $0x0
  8034ef:	6a 00                	push   $0x0
  8034f1:	6a 00                	push   $0x0
  8034f3:	6a 00                	push   $0x0
  8034f5:	6a 00                	push   $0x0
  8034f7:	6a 06                	push   $0x6
  8034f9:	e8 05 fd ff ff       	call   803203 <syscall>
  8034fe:	83 c4 18             	add    $0x18,%esp
}
  803501:	c9                   	leave  
  803502:	c3                   	ret    

00803503 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  803503:	55                   	push   %ebp
  803504:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803506:	6a 00                	push   $0x0
  803508:	6a 00                	push   $0x0
  80350a:	6a 00                	push   $0x0
  80350c:	6a 00                	push   $0x0
  80350e:	6a 00                	push   $0x0
  803510:	6a 07                	push   $0x7
  803512:	e8 ec fc ff ff       	call   803203 <syscall>
  803517:	83 c4 18             	add    $0x18,%esp
}
  80351a:	c9                   	leave  
  80351b:	c3                   	ret    

0080351c <sys_exit_env>:


void sys_exit_env(void)
{
  80351c:	55                   	push   %ebp
  80351d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80351f:	6a 00                	push   $0x0
  803521:	6a 00                	push   $0x0
  803523:	6a 00                	push   $0x0
  803525:	6a 00                	push   $0x0
  803527:	6a 00                	push   $0x0
  803529:	6a 1c                	push   $0x1c
  80352b:	e8 d3 fc ff ff       	call   803203 <syscall>
  803530:	83 c4 18             	add    $0x18,%esp
}
  803533:	90                   	nop
  803534:	c9                   	leave  
  803535:	c3                   	ret    

00803536 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803536:	55                   	push   %ebp
  803537:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803539:	6a 00                	push   $0x0
  80353b:	6a 00                	push   $0x0
  80353d:	ff 75 10             	pushl  0x10(%ebp)
  803540:	ff 75 0c             	pushl  0xc(%ebp)
  803543:	ff 75 08             	pushl  0x8(%ebp)
  803546:	6a 13                	push   $0x13
  803548:	e8 b6 fc ff ff       	call   803203 <syscall>
  80354d:	83 c4 18             	add    $0x18,%esp
	return ;
  803550:	90                   	nop
}
  803551:	c9                   	leave  
  803552:	c3                   	ret    

00803553 <sys_rcr2>:
uint32 sys_rcr2()
{
  803553:	55                   	push   %ebp
  803554:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803556:	6a 00                	push   $0x0
  803558:	6a 00                	push   $0x0
  80355a:	6a 00                	push   $0x0
  80355c:	6a 00                	push   $0x0
  80355e:	6a 00                	push   $0x0
  803560:	6a 1e                	push   $0x1e
  803562:	e8 9c fc ff ff       	call   803203 <syscall>
  803567:	83 c4 18             	add    $0x18,%esp
}
  80356a:	c9                   	leave  
  80356b:	c3                   	ret    

0080356c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80356c:	55                   	push   %ebp
  80356d:	89 e5                	mov    %esp,%ebp
  80356f:	83 ec 04             	sub    $0x4,%esp
  803572:	8b 45 08             	mov    0x8(%ebp),%eax
  803575:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  803578:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80357c:	6a 00                	push   $0x0
  80357e:	6a 00                	push   $0x0
  803580:	6a 00                	push   $0x0
  803582:	6a 00                	push   $0x0
  803584:	50                   	push   %eax
  803585:	6a 1f                	push   $0x1f
  803587:	e8 77 fc ff ff       	call   803203 <syscall>
  80358c:	83 c4 18             	add    $0x18,%esp
	return ;
  80358f:	90                   	nop
}
  803590:	c9                   	leave  
  803591:	c3                   	ret    

00803592 <rsttst>:
void rsttst()
{
  803592:	55                   	push   %ebp
  803593:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  803595:	6a 00                	push   $0x0
  803597:	6a 00                	push   $0x0
  803599:	6a 00                	push   $0x0
  80359b:	6a 00                	push   $0x0
  80359d:	6a 00                	push   $0x0
  80359f:	6a 21                	push   $0x21
  8035a1:	e8 5d fc ff ff       	call   803203 <syscall>
  8035a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8035a9:	90                   	nop
}
  8035aa:	c9                   	leave  
  8035ab:	c3                   	ret    

008035ac <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8035ac:	55                   	push   %ebp
  8035ad:	89 e5                	mov    %esp,%ebp
  8035af:	83 ec 04             	sub    $0x4,%esp
  8035b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8035b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8035b8:	8b 55 18             	mov    0x18(%ebp),%edx
  8035bb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8035bf:	52                   	push   %edx
  8035c0:	50                   	push   %eax
  8035c1:	ff 75 10             	pushl  0x10(%ebp)
  8035c4:	ff 75 0c             	pushl  0xc(%ebp)
  8035c7:	ff 75 08             	pushl  0x8(%ebp)
  8035ca:	6a 20                	push   $0x20
  8035cc:	e8 32 fc ff ff       	call   803203 <syscall>
  8035d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8035d4:	90                   	nop
}
  8035d5:	c9                   	leave  
  8035d6:	c3                   	ret    

008035d7 <chktst>:
void chktst(uint32 n)
{
  8035d7:	55                   	push   %ebp
  8035d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8035da:	6a 00                	push   $0x0
  8035dc:	6a 00                	push   $0x0
  8035de:	6a 00                	push   $0x0
  8035e0:	6a 00                	push   $0x0
  8035e2:	ff 75 08             	pushl  0x8(%ebp)
  8035e5:	6a 22                	push   $0x22
  8035e7:	e8 17 fc ff ff       	call   803203 <syscall>
  8035ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8035ef:	90                   	nop
}
  8035f0:	c9                   	leave  
  8035f1:	c3                   	ret    

008035f2 <inctst>:

void inctst()
{
  8035f2:	55                   	push   %ebp
  8035f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8035f5:	6a 00                	push   $0x0
  8035f7:	6a 00                	push   $0x0
  8035f9:	6a 00                	push   $0x0
  8035fb:	6a 00                	push   $0x0
  8035fd:	6a 00                	push   $0x0
  8035ff:	6a 23                	push   $0x23
  803601:	e8 fd fb ff ff       	call   803203 <syscall>
  803606:	83 c4 18             	add    $0x18,%esp
	return ;
  803609:	90                   	nop
}
  80360a:	c9                   	leave  
  80360b:	c3                   	ret    

0080360c <gettst>:
uint32 gettst()
{
  80360c:	55                   	push   %ebp
  80360d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80360f:	6a 00                	push   $0x0
  803611:	6a 00                	push   $0x0
  803613:	6a 00                	push   $0x0
  803615:	6a 00                	push   $0x0
  803617:	6a 00                	push   $0x0
  803619:	6a 24                	push   $0x24
  80361b:	e8 e3 fb ff ff       	call   803203 <syscall>
  803620:	83 c4 18             	add    $0x18,%esp
}
  803623:	c9                   	leave  
  803624:	c3                   	ret    

00803625 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803625:	55                   	push   %ebp
  803626:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803628:	6a 00                	push   $0x0
  80362a:	6a 00                	push   $0x0
  80362c:	6a 00                	push   $0x0
  80362e:	6a 00                	push   $0x0
  803630:	6a 00                	push   $0x0
  803632:	6a 25                	push   $0x25
  803634:	e8 ca fb ff ff       	call   803203 <syscall>
  803639:	83 c4 18             	add    $0x18,%esp
  80363c:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  803641:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803646:	c9                   	leave  
  803647:	c3                   	ret    

00803648 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803648:	55                   	push   %ebp
  803649:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80364b:	8b 45 08             	mov    0x8(%ebp),%eax
  80364e:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  803653:	6a 00                	push   $0x0
  803655:	6a 00                	push   $0x0
  803657:	6a 00                	push   $0x0
  803659:	6a 00                	push   $0x0
  80365b:	ff 75 08             	pushl  0x8(%ebp)
  80365e:	6a 26                	push   $0x26
  803660:	e8 9e fb ff ff       	call   803203 <syscall>
  803665:	83 c4 18             	add    $0x18,%esp
	return ;
  803668:	90                   	nop
}
  803669:	c9                   	leave  
  80366a:	c3                   	ret    

0080366b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80366b:	55                   	push   %ebp
  80366c:	89 e5                	mov    %esp,%ebp
  80366e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80366f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803672:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803675:	8b 55 0c             	mov    0xc(%ebp),%edx
  803678:	8b 45 08             	mov    0x8(%ebp),%eax
  80367b:	6a 00                	push   $0x0
  80367d:	53                   	push   %ebx
  80367e:	51                   	push   %ecx
  80367f:	52                   	push   %edx
  803680:	50                   	push   %eax
  803681:	6a 27                	push   $0x27
  803683:	e8 7b fb ff ff       	call   803203 <syscall>
  803688:	83 c4 18             	add    $0x18,%esp
}
  80368b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80368e:	c9                   	leave  
  80368f:	c3                   	ret    

00803690 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  803690:	55                   	push   %ebp
  803691:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  803693:	8b 55 0c             	mov    0xc(%ebp),%edx
  803696:	8b 45 08             	mov    0x8(%ebp),%eax
  803699:	6a 00                	push   $0x0
  80369b:	6a 00                	push   $0x0
  80369d:	6a 00                	push   $0x0
  80369f:	52                   	push   %edx
  8036a0:	50                   	push   %eax
  8036a1:	6a 28                	push   $0x28
  8036a3:	e8 5b fb ff ff       	call   803203 <syscall>
  8036a8:	83 c4 18             	add    $0x18,%esp
}
  8036ab:	c9                   	leave  
  8036ac:	c3                   	ret    

008036ad <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8036ad:	55                   	push   %ebp
  8036ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8036b0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8036b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8036b9:	6a 00                	push   $0x0
  8036bb:	51                   	push   %ecx
  8036bc:	ff 75 10             	pushl  0x10(%ebp)
  8036bf:	52                   	push   %edx
  8036c0:	50                   	push   %eax
  8036c1:	6a 29                	push   $0x29
  8036c3:	e8 3b fb ff ff       	call   803203 <syscall>
  8036c8:	83 c4 18             	add    $0x18,%esp
}
  8036cb:	c9                   	leave  
  8036cc:	c3                   	ret    

008036cd <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8036cd:	55                   	push   %ebp
  8036ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8036d0:	6a 00                	push   $0x0
  8036d2:	6a 00                	push   $0x0
  8036d4:	ff 75 10             	pushl  0x10(%ebp)
  8036d7:	ff 75 0c             	pushl  0xc(%ebp)
  8036da:	ff 75 08             	pushl  0x8(%ebp)
  8036dd:	6a 12                	push   $0x12
  8036df:	e8 1f fb ff ff       	call   803203 <syscall>
  8036e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8036e7:	90                   	nop
}
  8036e8:	c9                   	leave  
  8036e9:	c3                   	ret    

008036ea <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8036ea:	55                   	push   %ebp
  8036eb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8036ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f3:	6a 00                	push   $0x0
  8036f5:	6a 00                	push   $0x0
  8036f7:	6a 00                	push   $0x0
  8036f9:	52                   	push   %edx
  8036fa:	50                   	push   %eax
  8036fb:	6a 2a                	push   $0x2a
  8036fd:	e8 01 fb ff ff       	call   803203 <syscall>
  803702:	83 c4 18             	add    $0x18,%esp
	return;
  803705:	90                   	nop
}
  803706:	c9                   	leave  
  803707:	c3                   	ret    

00803708 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803708:	55                   	push   %ebp
  803709:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80370b:	6a 00                	push   $0x0
  80370d:	6a 00                	push   $0x0
  80370f:	6a 00                	push   $0x0
  803711:	6a 00                	push   $0x0
  803713:	6a 00                	push   $0x0
  803715:	6a 2b                	push   $0x2b
  803717:	e8 e7 fa ff ff       	call   803203 <syscall>
  80371c:	83 c4 18             	add    $0x18,%esp
}
  80371f:	c9                   	leave  
  803720:	c3                   	ret    

00803721 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  803721:	55                   	push   %ebp
  803722:	89 e5                	mov    %esp,%ebp
  803724:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803727:	83 ec 04             	sub    $0x4,%esp
  80372a:	68 d8 55 80 00       	push   $0x8055d8
  80372f:	68 0a 01 00 00       	push   $0x10a
  803734:	68 e8 55 80 00       	push   $0x8055e8
  803739:	e8 ea e7 ff ff       	call   801f28 <_panic>

0080373e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80373e:	55                   	push   %ebp
  80373f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  803741:	6a 00                	push   $0x0
  803743:	6a 00                	push   $0x0
  803745:	6a 00                	push   $0x0
  803747:	ff 75 0c             	pushl  0xc(%ebp)
  80374a:	ff 75 08             	pushl  0x8(%ebp)
  80374d:	6a 33                	push   $0x33
  80374f:	e8 af fa ff ff       	call   803203 <syscall>
  803754:	83 c4 18             	add    $0x18,%esp
	return;
  803757:	90                   	nop
}
  803758:	c9                   	leave  
  803759:	c3                   	ret    

0080375a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80375a:	55                   	push   %ebp
  80375b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80375d:	6a 00                	push   $0x0
  80375f:	6a 00                	push   $0x0
  803761:	6a 00                	push   $0x0
  803763:	ff 75 0c             	pushl  0xc(%ebp)
  803766:	ff 75 08             	pushl  0x8(%ebp)
  803769:	6a 34                	push   $0x34
  80376b:	e8 93 fa ff ff       	call   803203 <syscall>
  803770:	83 c4 18             	add    $0x18,%esp
	return ;
  803773:	90                   	nop
}
  803774:	c9                   	leave  
  803775:	c3                   	ret    

00803776 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  803776:	55                   	push   %ebp
  803777:	89 e5                	mov    %esp,%ebp
  803779:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80377c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  803783:	eb 36                	jmp    8037bb <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  803785:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803788:	c1 e0 04             	shl    $0x4,%eax
  80378b:	05 60 62 94 00       	add    $0x946260,%eax
  803790:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  803796:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803799:	c1 e0 04             	shl    $0x4,%eax
  80379c:	05 64 62 94 00       	add    $0x946264,%eax
  8037a1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8037a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8037aa:	c1 e0 04             	shl    $0x4,%eax
  8037ad:	05 6c 62 94 00       	add    $0x94626c,%eax
  8037b2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8037b8:	ff 45 fc             	incl   -0x4(%ebp)
  8037bb:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8037bf:	7e c4                	jle    803785 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8037c1:	90                   	nop
  8037c2:	c9                   	leave  
  8037c3:	c3                   	ret    

008037c4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8037c4:	55                   	push   %ebp
  8037c5:	89 e5                	mov    %esp,%ebp
  8037c7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8037ca:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8037d1:	eb 24                	jmp    8037f7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8037d3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8037d6:	c1 e0 04             	shl    $0x4,%eax
  8037d9:	05 6c 62 94 00       	add    $0x94626c,%eax
  8037de:	8b 00                	mov    (%eax),%eax
  8037e0:	83 ec 04             	sub    $0x4,%esp
  8037e3:	50                   	push   %eax
  8037e4:	ff 75 f4             	pushl  -0xc(%ebp)
  8037e7:	68 f8 55 80 00       	push   $0x8055f8
  8037ec:	e8 05 ea ff ff       	call   8021f6 <cprintf>
  8037f1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8037f4:	ff 45 f4             	incl   -0xc(%ebp)
  8037f7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8037fb:	7e d6                	jle    8037d3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8037fd:	90                   	nop
  8037fe:	c9                   	leave  
  8037ff:	c3                   	ret    

00803800 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803800:	55                   	push   %ebp
  803801:	89 e5                	mov    %esp,%ebp
  803803:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803806:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80380a:	75 07                	jne    803813 <get_block_size+0x13>
			return 0;
  80380c:	b8 00 00 00 00       	mov    $0x0,%eax
  803811:	eb 1c                	jmp    80382f <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803813:	8b 45 08             	mov    0x8(%ebp),%eax
  803816:	83 e8 0a             	sub    $0xa,%eax
  803819:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  80381c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80381f:	8a 00                	mov    (%eax),%al
  803821:	0f b6 c0             	movzbl %al,%eax
  803824:	ba 01 00 00 00       	mov    $0x1,%edx
  803829:	88 c1                	mov    %al,%cl
  80382b:	d3 e2                	shl    %cl,%edx
  80382d:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  80382f:	c9                   	leave  
  803830:	c3                   	ret    

00803831 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803831:	55                   	push   %ebp
  803832:	89 e5                	mov    %esp,%ebp
  803834:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  803837:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80383b:	75 0a                	jne    803847 <alloc_block+0x16>
			return NULL;
  80383d:	b8 00 00 00 00       	mov    $0x0,%eax
  803842:	e9 b7 02 00 00       	jmp    803afe <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  803847:	8b 45 08             	mov    0x8(%ebp),%eax
  80384a:	83 c0 0a             	add    $0xa,%eax
  80384d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803850:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803857:	eb 03                	jmp    80385c <alloc_block+0x2b>
		{
			target_level++;
  803859:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  80385c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80385f:	ba 01 00 00 00       	mov    $0x1,%edx
  803864:	88 c1                	mov    %al,%cl
  803866:	d3 e2                	shl    %cl,%edx
  803868:	89 d0                	mov    %edx,%eax
  80386a:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  80386d:	72 ea                	jb     803859 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  80386f:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803873:	7e 0a                	jle    80387f <alloc_block+0x4e>
			return NULL;
  803875:	b8 00 00 00 00       	mov    $0x0,%eax
  80387a:	e9 7f 02 00 00       	jmp    803afe <alloc_block+0x2cd>

		int current_level = target_level;
  80387f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803882:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803885:	eb 03                	jmp    80388a <alloc_block+0x59>
		{
			current_level++;
  803887:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  80388a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80388e:	7f 11                	jg     8038a1 <alloc_block+0x70>
  803890:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803893:	c1 e0 04             	shl    $0x4,%eax
  803896:	05 60 62 94 00       	add    $0x946260,%eax
  80389b:	8b 00                	mov    (%eax),%eax
  80389d:	85 c0                	test   %eax,%eax
  80389f:	74 e6                	je     803887 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  8038a1:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8038a5:	0f 8e 94 00 00 00    	jle    80393f <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  8038ab:	e8 6a f8 ff ff       	call   80311a <create_buddy_space>
  8038b0:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  8038b3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8038b7:	75 0a                	jne    8038c3 <alloc_block+0x92>
				return NULL;
  8038b9:	b8 00 00 00 00       	mov    $0x0,%eax
  8038be:	e9 3b 02 00 00       	jmp    803afe <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  8038c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8038c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  8038c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8038cc:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  8038cf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8038d2:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  8038d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8038da:	75 14                	jne    8038f0 <alloc_block+0xbf>
  8038dc:	83 ec 04             	sub    $0x4,%esp
  8038df:	68 08 56 80 00       	push   $0x805608
  8038e4:	6a 5b                	push   $0x5b
  8038e6:	68 2b 56 80 00       	push   $0x80562b
  8038eb:	e8 38 e6 ff ff       	call   801f28 <_panic>
  8038f0:	8b 15 10 63 94 00    	mov    0x946310,%edx
  8038f6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8038f9:	89 50 02             	mov    %edx,0x2(%eax)
  8038fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8038ff:	8b 40 02             	mov    0x2(%eax),%eax
  803902:	85 c0                	test   %eax,%eax
  803904:	74 0d                	je     803913 <alloc_block+0xe2>
  803906:	a1 10 63 94 00       	mov    0x946310,%eax
  80390b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80390e:	89 50 06             	mov    %edx,0x6(%eax)
  803911:	eb 08                	jmp    80391b <alloc_block+0xea>
  803913:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803916:	a3 14 63 94 00       	mov    %eax,0x946314
  80391b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80391e:	a3 10 63 94 00       	mov    %eax,0x946310
  803923:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803926:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80392d:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803932:	40                   	inc    %eax
  803933:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  803938:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  80393f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803942:	c1 e0 04             	shl    $0x4,%eax
  803945:	05 60 62 94 00       	add    $0x946260,%eax
  80394a:	8b 00                	mov    (%eax),%eax
  80394c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  80394f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803953:	75 14                	jne    803969 <alloc_block+0x138>
  803955:	83 ec 04             	sub    $0x4,%esp
  803958:	68 43 56 80 00       	push   $0x805643
  80395d:	6a 60                	push   $0x60
  80395f:	68 2b 56 80 00       	push   $0x80562b
  803964:	e8 bf e5 ff ff       	call   801f28 <_panic>
  803969:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80396c:	8b 40 02             	mov    0x2(%eax),%eax
  80396f:	85 c0                	test   %eax,%eax
  803971:	74 11                	je     803984 <alloc_block+0x153>
  803973:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803976:	8b 40 02             	mov    0x2(%eax),%eax
  803979:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80397c:	8b 52 06             	mov    0x6(%edx),%edx
  80397f:	89 50 06             	mov    %edx,0x6(%eax)
  803982:	eb 14                	jmp    803998 <alloc_block+0x167>
  803984:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803987:	8b 40 06             	mov    0x6(%eax),%eax
  80398a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80398d:	c1 e2 04             	shl    $0x4,%edx
  803990:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803996:	89 02                	mov    %eax,(%edx)
  803998:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80399b:	8b 40 06             	mov    0x6(%eax),%eax
  80399e:	85 c0                	test   %eax,%eax
  8039a0:	74 11                	je     8039b3 <alloc_block+0x182>
  8039a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039a5:	8b 40 06             	mov    0x6(%eax),%eax
  8039a8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8039ab:	8b 52 02             	mov    0x2(%edx),%edx
  8039ae:	89 50 02             	mov    %edx,0x2(%eax)
  8039b1:	eb 14                	jmp    8039c7 <alloc_block+0x196>
  8039b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039b6:	8b 40 02             	mov    0x2(%eax),%eax
  8039b9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8039bc:	c1 e2 04             	shl    $0x4,%edx
  8039bf:	81 c2 60 62 94 00    	add    $0x946260,%edx
  8039c5:	89 02                	mov    %eax,(%edx)
  8039c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039ca:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8039d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8039d4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8039db:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039de:	c1 e0 04             	shl    $0x4,%eax
  8039e1:	05 6c 62 94 00       	add    $0x94626c,%eax
  8039e6:	8b 00                	mov    (%eax),%eax
  8039e8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8039eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8039ee:	c1 e0 04             	shl    $0x4,%eax
  8039f1:	05 6c 62 94 00       	add    $0x94626c,%eax
  8039f6:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  8039f8:	e9 de 00 00 00       	jmp    803adb <alloc_block+0x2aa>
		{
			current_level--;
  8039fd:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  803a00:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a03:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  803a06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a09:	ba 01 00 00 00       	mov    $0x1,%edx
  803a0e:	88 c1                	mov    %al,%cl
  803a10:	d3 e2                	shl    %cl,%edx
  803a12:	89 d0                	mov    %edx,%eax
  803a14:	89 c2                	mov    %eax,%edx
  803a16:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803a19:	01 d0                	add    %edx,%eax
  803a1b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803a1e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803a21:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  803a24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a27:	88 c2                	mov    %al,%dl
  803a29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a2c:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803a2e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803a31:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  803a35:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a38:	88 c2                	mov    %al,%dl
  803a3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a3d:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803a3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a42:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  803a46:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803a4a:	75 14                	jne    803a60 <alloc_block+0x22f>
  803a4c:	83 ec 04             	sub    $0x4,%esp
  803a4f:	68 08 56 80 00       	push   $0x805608
  803a54:	6a 70                	push   $0x70
  803a56:	68 2b 56 80 00       	push   $0x80562b
  803a5b:	e8 c8 e4 ff ff       	call   801f28 <_panic>
  803a60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a63:	c1 e0 04             	shl    $0x4,%eax
  803a66:	05 60 62 94 00       	add    $0x946260,%eax
  803a6b:	8b 10                	mov    (%eax),%edx
  803a6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a70:	89 50 02             	mov    %edx,0x2(%eax)
  803a73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803a76:	8b 40 02             	mov    0x2(%eax),%eax
  803a79:	85 c0                	test   %eax,%eax
  803a7b:	74 15                	je     803a92 <alloc_block+0x261>
  803a7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a80:	c1 e0 04             	shl    $0x4,%eax
  803a83:	05 60 62 94 00       	add    $0x946260,%eax
  803a88:	8b 00                	mov    (%eax),%eax
  803a8a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803a8d:	89 50 06             	mov    %edx,0x6(%eax)
  803a90:	eb 11                	jmp    803aa3 <alloc_block+0x272>
  803a92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803a95:	c1 e0 04             	shl    $0x4,%eax
  803a98:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803a9e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803aa1:	89 02                	mov    %eax,(%edx)
  803aa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803aa6:	c1 e0 04             	shl    $0x4,%eax
  803aa9:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803aaf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ab2:	89 02                	mov    %eax,(%edx)
  803ab4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ab7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803abe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ac1:	c1 e0 04             	shl    $0x4,%eax
  803ac4:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ac9:	8b 00                	mov    (%eax),%eax
  803acb:	8d 50 01             	lea    0x1(%eax),%edx
  803ace:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ad1:	c1 e0 04             	shl    $0x4,%eax
  803ad4:	05 6c 62 94 00       	add    $0x94626c,%eax
  803ad9:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  803adb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ade:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803ae1:	0f 8f 16 ff ff ff    	jg     8039fd <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  803ae7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803aea:	88 c2                	mov    %al,%dl
  803aec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803aef:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  803af1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803af4:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  803af8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803afb:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  803afe:	c9                   	leave  
  803aff:	c3                   	ret    

00803b00 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803b00:	55                   	push   %ebp
  803b01:	89 e5                	mov    %esp,%ebp
  803b03:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803b06:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803b0a:	0f 84 6e 03 00 00    	je     803e7e <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803b10:	8b 45 08             	mov    0x8(%ebp),%eax
  803b13:	83 e8 0a             	sub    $0xa,%eax
  803b16:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  803b19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b1c:	8a 40 01             	mov    0x1(%eax),%al
  803b1f:	84 c0                	test   %al,%al
  803b21:	0f 85 5a 03 00 00    	jne    803e81 <free_block+0x381>
			return;

		int current_level = block->level;
  803b27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b2a:	8a 00                	mov    (%eax),%al
  803b2c:	0f b6 c0             	movzbl %al,%eax
  803b2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  803b32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b35:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  803b39:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803b3c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  803b3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803b42:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803b45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b48:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803b4d:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  803b50:	e9 34 01 00 00       	jmp    803c89 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  803b55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803b58:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803b5b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803b5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b61:	ba 01 00 00 00       	mov    $0x1,%edx
  803b66:	88 c1                	mov    %al,%cl
  803b68:	d3 e2                	shl    %cl,%edx
  803b6a:	89 d0                	mov    %edx,%eax
  803b6c:	33 45 e0             	xor    -0x20(%ebp),%eax
  803b6f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803b72:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803b75:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803b78:	01 d0                	add    %edx,%eax
  803b7a:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803b7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b80:	05 00 10 00 00       	add    $0x1000,%eax
  803b85:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803b88:	0f 86 07 01 00 00    	jbe    803c95 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803b8e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803b91:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  803b94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803b97:	8a 40 01             	mov    0x1(%eax),%al
  803b9a:	84 c0                	test   %al,%al
  803b9c:	0f 84 f4 00 00 00    	je     803c96 <free_block+0x196>
  803ba2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ba5:	8a 00                	mov    (%eax),%al
  803ba7:	0f b6 c0             	movzbl %al,%eax
  803baa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803bad:	0f 85 e3 00 00 00    	jne    803c96 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803bb3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803bb7:	75 17                	jne    803bd0 <free_block+0xd0>
  803bb9:	83 ec 04             	sub    $0x4,%esp
  803bbc:	68 43 56 80 00       	push   $0x805643
  803bc1:	68 9f 00 00 00       	push   $0x9f
  803bc6:	68 2b 56 80 00       	push   $0x80562b
  803bcb:	e8 58 e3 ff ff       	call   801f28 <_panic>
  803bd0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803bd3:	8b 40 02             	mov    0x2(%eax),%eax
  803bd6:	85 c0                	test   %eax,%eax
  803bd8:	74 11                	je     803beb <free_block+0xeb>
  803bda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803bdd:	8b 40 02             	mov    0x2(%eax),%eax
  803be0:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803be3:	8b 52 06             	mov    0x6(%edx),%edx
  803be6:	89 50 06             	mov    %edx,0x6(%eax)
  803be9:	eb 14                	jmp    803bff <free_block+0xff>
  803beb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803bee:	8b 40 06             	mov    0x6(%eax),%eax
  803bf1:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803bf4:	c1 e2 04             	shl    $0x4,%edx
  803bf7:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803bfd:	89 02                	mov    %eax,(%edx)
  803bff:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c02:	8b 40 06             	mov    0x6(%eax),%eax
  803c05:	85 c0                	test   %eax,%eax
  803c07:	74 11                	je     803c1a <free_block+0x11a>
  803c09:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c0c:	8b 40 06             	mov    0x6(%eax),%eax
  803c0f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c12:	8b 52 02             	mov    0x2(%edx),%edx
  803c15:	89 50 02             	mov    %edx,0x2(%eax)
  803c18:	eb 14                	jmp    803c2e <free_block+0x12e>
  803c1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c1d:	8b 40 02             	mov    0x2(%eax),%eax
  803c20:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803c23:	c1 e2 04             	shl    $0x4,%edx
  803c26:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803c2c:	89 02                	mov    %eax,(%edx)
  803c2e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c31:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803c38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c3b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c45:	c1 e0 04             	shl    $0x4,%eax
  803c48:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c4d:	8b 00                	mov    (%eax),%eax
  803c4f:	8d 50 ff             	lea    -0x1(%eax),%edx
  803c52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c55:	c1 e0 04             	shl    $0x4,%eax
  803c58:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c5d:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803c5f:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803c62:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c65:	39 c2                	cmp    %eax,%edx
  803c67:	73 06                	jae    803c6f <free_block+0x16f>
				{
					block = buddy;
  803c69:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803c6f:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803c72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c75:	88 c2                	mov    %al,%dl
  803c77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c7a:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803c7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c7f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803c83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803c86:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803c89:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803c8d:	0f 8e c2 fe ff ff    	jle    803b55 <free_block+0x55>
  803c93:	eb 01                	jmp    803c96 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  803c95:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  803c96:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803c9a:	0f 85 44 01 00 00    	jne    803de4 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803ca0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803ca3:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803ca6:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803ca9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803cac:	80 f4 08             	xor    $0x8,%ah
  803caf:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803cb2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803cb5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803cb8:	01 d0                	add    %edx,%eax
  803cba:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803cbd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803cc0:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803cc3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803cc6:	8a 40 01             	mov    0x1(%eax),%al
  803cc9:	84 c0                	test   %al,%al
  803ccb:	0f 84 a9 00 00 00    	je     803d7a <free_block+0x27a>
  803cd1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803cd4:	8a 00                	mov    (%eax),%al
  803cd6:	3c 0b                	cmp    $0xb,%al
  803cd8:	0f 85 9c 00 00 00    	jne    803d7a <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  803cde:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803ce2:	75 17                	jne    803cfb <free_block+0x1fb>
  803ce4:	83 ec 04             	sub    $0x4,%esp
  803ce7:	68 43 56 80 00       	push   $0x805643
  803cec:	68 bb 00 00 00       	push   $0xbb
  803cf1:	68 2b 56 80 00       	push   $0x80562b
  803cf6:	e8 2d e2 ff ff       	call   801f28 <_panic>
  803cfb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803cfe:	8b 40 02             	mov    0x2(%eax),%eax
  803d01:	85 c0                	test   %eax,%eax
  803d03:	74 11                	je     803d16 <free_block+0x216>
  803d05:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d08:	8b 40 02             	mov    0x2(%eax),%eax
  803d0b:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803d0e:	8b 52 06             	mov    0x6(%edx),%edx
  803d11:	89 50 06             	mov    %edx,0x6(%eax)
  803d14:	eb 0b                	jmp    803d21 <free_block+0x221>
  803d16:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d19:	8b 40 06             	mov    0x6(%eax),%eax
  803d1c:	a3 14 63 94 00       	mov    %eax,0x946314
  803d21:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d24:	8b 40 06             	mov    0x6(%eax),%eax
  803d27:	85 c0                	test   %eax,%eax
  803d29:	74 11                	je     803d3c <free_block+0x23c>
  803d2b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d2e:	8b 40 06             	mov    0x6(%eax),%eax
  803d31:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803d34:	8b 52 02             	mov    0x2(%edx),%edx
  803d37:	89 50 02             	mov    %edx,0x2(%eax)
  803d3a:	eb 0b                	jmp    803d47 <free_block+0x247>
  803d3c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d3f:	8b 40 02             	mov    0x2(%eax),%eax
  803d42:	a3 10 63 94 00       	mov    %eax,0x946310
  803d47:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d4a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803d51:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803d54:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803d5b:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803d60:	48                   	dec    %eax
  803d61:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  803d66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803d69:	83 ec 0c             	sub    $0xc,%esp
  803d6c:	50                   	push   %eax
  803d6d:	e8 c2 f3 ff ff       	call   803134 <delete_buddy_space>
  803d72:	83 c4 10             	add    $0x10,%esp
  803d75:	e9 08 01 00 00       	jmp    803e82 <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803d7a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803d7e:	75 17                	jne    803d97 <free_block+0x297>
  803d80:	83 ec 04             	sub    $0x4,%esp
  803d83:	68 64 56 80 00       	push   $0x805664
  803d88:	68 c0 00 00 00       	push   $0xc0
  803d8d:	68 2b 56 80 00       	push   $0x80562b
  803d92:	e8 91 e1 ff ff       	call   801f28 <_panic>
  803d97:	8b 15 14 63 94 00    	mov    0x946314,%edx
  803d9d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803da0:	89 50 06             	mov    %edx,0x6(%eax)
  803da3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803da6:	8b 40 06             	mov    0x6(%eax),%eax
  803da9:	85 c0                	test   %eax,%eax
  803dab:	74 0d                	je     803dba <free_block+0x2ba>
  803dad:	a1 14 63 94 00       	mov    0x946314,%eax
  803db2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803db5:	89 50 02             	mov    %edx,0x2(%eax)
  803db8:	eb 08                	jmp    803dc2 <free_block+0x2c2>
  803dba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dbd:	a3 10 63 94 00       	mov    %eax,0x946310
  803dc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dc5:	a3 14 63 94 00       	mov    %eax,0x946314
  803dca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803dcd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803dd4:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803dd9:	40                   	inc    %eax
  803dda:	a3 1c 63 94 00       	mov    %eax,0x94631c
  803ddf:	e9 9e 00 00 00       	jmp    803e82 <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  803de4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803de8:	75 17                	jne    803e01 <free_block+0x301>
  803dea:	83 ec 04             	sub    $0x4,%esp
  803ded:	68 64 56 80 00       	push   $0x805664
  803df2:	68 c5 00 00 00       	push   $0xc5
  803df7:	68 2b 56 80 00       	push   $0x80562b
  803dfc:	e8 27 e1 ff ff       	call   801f28 <_panic>
  803e01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e04:	c1 e0 04             	shl    $0x4,%eax
  803e07:	05 64 62 94 00       	add    $0x946264,%eax
  803e0c:	8b 10                	mov    (%eax),%edx
  803e0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e11:	89 50 06             	mov    %edx,0x6(%eax)
  803e14:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e17:	8b 40 06             	mov    0x6(%eax),%eax
  803e1a:	85 c0                	test   %eax,%eax
  803e1c:	74 15                	je     803e33 <free_block+0x333>
  803e1e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e21:	c1 e0 04             	shl    $0x4,%eax
  803e24:	05 64 62 94 00       	add    $0x946264,%eax
  803e29:	8b 00                	mov    (%eax),%eax
  803e2b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803e2e:	89 50 02             	mov    %edx,0x2(%eax)
  803e31:	eb 11                	jmp    803e44 <free_block+0x344>
  803e33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e36:	c1 e0 04             	shl    $0x4,%eax
  803e39:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803e3f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e42:	89 02                	mov    %eax,(%edx)
  803e44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e47:	c1 e0 04             	shl    $0x4,%eax
  803e4a:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803e50:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e53:	89 02                	mov    %eax,(%edx)
  803e55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803e58:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e62:	c1 e0 04             	shl    $0x4,%eax
  803e65:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e6a:	8b 00                	mov    (%eax),%eax
  803e6c:	8d 50 01             	lea    0x1(%eax),%edx
  803e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e72:	c1 e0 04             	shl    $0x4,%eax
  803e75:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e7a:	89 10                	mov    %edx,(%eax)
  803e7c:	eb 04                	jmp    803e82 <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  803e7e:	90                   	nop
  803e7f:	eb 01                	jmp    803e82 <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  803e81:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  803e82:	c9                   	leave  
  803e83:	c3                   	ret    

00803e84 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803e84:	55                   	push   %ebp
  803e85:	89 e5                	mov    %esp,%ebp
  803e87:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803e8a:	83 ec 04             	sub    $0x4,%esp
  803e8d:	68 88 56 80 00       	push   $0x805688
  803e92:	68 d6 00 00 00       	push   $0xd6
  803e97:	68 2b 56 80 00       	push   $0x80562b
  803e9c:	e8 87 e0 ff ff       	call   801f28 <_panic>
  803ea1:	66 90                	xchg   %ax,%ax
  803ea3:	90                   	nop

00803ea4 <__udivdi3>:
  803ea4:	55                   	push   %ebp
  803ea5:	57                   	push   %edi
  803ea6:	56                   	push   %esi
  803ea7:	53                   	push   %ebx
  803ea8:	83 ec 1c             	sub    $0x1c,%esp
  803eab:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803eaf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803eb3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803eb7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803ebb:	89 ca                	mov    %ecx,%edx
  803ebd:	89 f8                	mov    %edi,%eax
  803ebf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803ec3:	85 f6                	test   %esi,%esi
  803ec5:	75 2d                	jne    803ef4 <__udivdi3+0x50>
  803ec7:	39 cf                	cmp    %ecx,%edi
  803ec9:	77 65                	ja     803f30 <__udivdi3+0x8c>
  803ecb:	89 fd                	mov    %edi,%ebp
  803ecd:	85 ff                	test   %edi,%edi
  803ecf:	75 0b                	jne    803edc <__udivdi3+0x38>
  803ed1:	b8 01 00 00 00       	mov    $0x1,%eax
  803ed6:	31 d2                	xor    %edx,%edx
  803ed8:	f7 f7                	div    %edi
  803eda:	89 c5                	mov    %eax,%ebp
  803edc:	31 d2                	xor    %edx,%edx
  803ede:	89 c8                	mov    %ecx,%eax
  803ee0:	f7 f5                	div    %ebp
  803ee2:	89 c1                	mov    %eax,%ecx
  803ee4:	89 d8                	mov    %ebx,%eax
  803ee6:	f7 f5                	div    %ebp
  803ee8:	89 cf                	mov    %ecx,%edi
  803eea:	89 fa                	mov    %edi,%edx
  803eec:	83 c4 1c             	add    $0x1c,%esp
  803eef:	5b                   	pop    %ebx
  803ef0:	5e                   	pop    %esi
  803ef1:	5f                   	pop    %edi
  803ef2:	5d                   	pop    %ebp
  803ef3:	c3                   	ret    
  803ef4:	39 ce                	cmp    %ecx,%esi
  803ef6:	77 28                	ja     803f20 <__udivdi3+0x7c>
  803ef8:	0f bd fe             	bsr    %esi,%edi
  803efb:	83 f7 1f             	xor    $0x1f,%edi
  803efe:	75 40                	jne    803f40 <__udivdi3+0x9c>
  803f00:	39 ce                	cmp    %ecx,%esi
  803f02:	72 0a                	jb     803f0e <__udivdi3+0x6a>
  803f04:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803f08:	0f 87 9e 00 00 00    	ja     803fac <__udivdi3+0x108>
  803f0e:	b8 01 00 00 00       	mov    $0x1,%eax
  803f13:	89 fa                	mov    %edi,%edx
  803f15:	83 c4 1c             	add    $0x1c,%esp
  803f18:	5b                   	pop    %ebx
  803f19:	5e                   	pop    %esi
  803f1a:	5f                   	pop    %edi
  803f1b:	5d                   	pop    %ebp
  803f1c:	c3                   	ret    
  803f1d:	8d 76 00             	lea    0x0(%esi),%esi
  803f20:	31 ff                	xor    %edi,%edi
  803f22:	31 c0                	xor    %eax,%eax
  803f24:	89 fa                	mov    %edi,%edx
  803f26:	83 c4 1c             	add    $0x1c,%esp
  803f29:	5b                   	pop    %ebx
  803f2a:	5e                   	pop    %esi
  803f2b:	5f                   	pop    %edi
  803f2c:	5d                   	pop    %ebp
  803f2d:	c3                   	ret    
  803f2e:	66 90                	xchg   %ax,%ax
  803f30:	89 d8                	mov    %ebx,%eax
  803f32:	f7 f7                	div    %edi
  803f34:	31 ff                	xor    %edi,%edi
  803f36:	89 fa                	mov    %edi,%edx
  803f38:	83 c4 1c             	add    $0x1c,%esp
  803f3b:	5b                   	pop    %ebx
  803f3c:	5e                   	pop    %esi
  803f3d:	5f                   	pop    %edi
  803f3e:	5d                   	pop    %ebp
  803f3f:	c3                   	ret    
  803f40:	bd 20 00 00 00       	mov    $0x20,%ebp
  803f45:	89 eb                	mov    %ebp,%ebx
  803f47:	29 fb                	sub    %edi,%ebx
  803f49:	89 f9                	mov    %edi,%ecx
  803f4b:	d3 e6                	shl    %cl,%esi
  803f4d:	89 c5                	mov    %eax,%ebp
  803f4f:	88 d9                	mov    %bl,%cl
  803f51:	d3 ed                	shr    %cl,%ebp
  803f53:	89 e9                	mov    %ebp,%ecx
  803f55:	09 f1                	or     %esi,%ecx
  803f57:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803f5b:	89 f9                	mov    %edi,%ecx
  803f5d:	d3 e0                	shl    %cl,%eax
  803f5f:	89 c5                	mov    %eax,%ebp
  803f61:	89 d6                	mov    %edx,%esi
  803f63:	88 d9                	mov    %bl,%cl
  803f65:	d3 ee                	shr    %cl,%esi
  803f67:	89 f9                	mov    %edi,%ecx
  803f69:	d3 e2                	shl    %cl,%edx
  803f6b:	8b 44 24 08          	mov    0x8(%esp),%eax
  803f6f:	88 d9                	mov    %bl,%cl
  803f71:	d3 e8                	shr    %cl,%eax
  803f73:	09 c2                	or     %eax,%edx
  803f75:	89 d0                	mov    %edx,%eax
  803f77:	89 f2                	mov    %esi,%edx
  803f79:	f7 74 24 0c          	divl   0xc(%esp)
  803f7d:	89 d6                	mov    %edx,%esi
  803f7f:	89 c3                	mov    %eax,%ebx
  803f81:	f7 e5                	mul    %ebp
  803f83:	39 d6                	cmp    %edx,%esi
  803f85:	72 19                	jb     803fa0 <__udivdi3+0xfc>
  803f87:	74 0b                	je     803f94 <__udivdi3+0xf0>
  803f89:	89 d8                	mov    %ebx,%eax
  803f8b:	31 ff                	xor    %edi,%edi
  803f8d:	e9 58 ff ff ff       	jmp    803eea <__udivdi3+0x46>
  803f92:	66 90                	xchg   %ax,%ax
  803f94:	8b 54 24 08          	mov    0x8(%esp),%edx
  803f98:	89 f9                	mov    %edi,%ecx
  803f9a:	d3 e2                	shl    %cl,%edx
  803f9c:	39 c2                	cmp    %eax,%edx
  803f9e:	73 e9                	jae    803f89 <__udivdi3+0xe5>
  803fa0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803fa3:	31 ff                	xor    %edi,%edi
  803fa5:	e9 40 ff ff ff       	jmp    803eea <__udivdi3+0x46>
  803faa:	66 90                	xchg   %ax,%ax
  803fac:	31 c0                	xor    %eax,%eax
  803fae:	e9 37 ff ff ff       	jmp    803eea <__udivdi3+0x46>
  803fb3:	90                   	nop

00803fb4 <__umoddi3>:
  803fb4:	55                   	push   %ebp
  803fb5:	57                   	push   %edi
  803fb6:	56                   	push   %esi
  803fb7:	53                   	push   %ebx
  803fb8:	83 ec 1c             	sub    $0x1c,%esp
  803fbb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803fbf:	8b 74 24 34          	mov    0x34(%esp),%esi
  803fc3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803fc7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803fcb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803fcf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803fd3:	89 f3                	mov    %esi,%ebx
  803fd5:	89 fa                	mov    %edi,%edx
  803fd7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803fdb:	89 34 24             	mov    %esi,(%esp)
  803fde:	85 c0                	test   %eax,%eax
  803fe0:	75 1a                	jne    803ffc <__umoddi3+0x48>
  803fe2:	39 f7                	cmp    %esi,%edi
  803fe4:	0f 86 a2 00 00 00    	jbe    80408c <__umoddi3+0xd8>
  803fea:	89 c8                	mov    %ecx,%eax
  803fec:	89 f2                	mov    %esi,%edx
  803fee:	f7 f7                	div    %edi
  803ff0:	89 d0                	mov    %edx,%eax
  803ff2:	31 d2                	xor    %edx,%edx
  803ff4:	83 c4 1c             	add    $0x1c,%esp
  803ff7:	5b                   	pop    %ebx
  803ff8:	5e                   	pop    %esi
  803ff9:	5f                   	pop    %edi
  803ffa:	5d                   	pop    %ebp
  803ffb:	c3                   	ret    
  803ffc:	39 f0                	cmp    %esi,%eax
  803ffe:	0f 87 ac 00 00 00    	ja     8040b0 <__umoddi3+0xfc>
  804004:	0f bd e8             	bsr    %eax,%ebp
  804007:	83 f5 1f             	xor    $0x1f,%ebp
  80400a:	0f 84 ac 00 00 00    	je     8040bc <__umoddi3+0x108>
  804010:	bf 20 00 00 00       	mov    $0x20,%edi
  804015:	29 ef                	sub    %ebp,%edi
  804017:	89 fe                	mov    %edi,%esi
  804019:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80401d:	89 e9                	mov    %ebp,%ecx
  80401f:	d3 e0                	shl    %cl,%eax
  804021:	89 d7                	mov    %edx,%edi
  804023:	89 f1                	mov    %esi,%ecx
  804025:	d3 ef                	shr    %cl,%edi
  804027:	09 c7                	or     %eax,%edi
  804029:	89 e9                	mov    %ebp,%ecx
  80402b:	d3 e2                	shl    %cl,%edx
  80402d:	89 14 24             	mov    %edx,(%esp)
  804030:	89 d8                	mov    %ebx,%eax
  804032:	d3 e0                	shl    %cl,%eax
  804034:	89 c2                	mov    %eax,%edx
  804036:	8b 44 24 08          	mov    0x8(%esp),%eax
  80403a:	d3 e0                	shl    %cl,%eax
  80403c:	89 44 24 04          	mov    %eax,0x4(%esp)
  804040:	8b 44 24 08          	mov    0x8(%esp),%eax
  804044:	89 f1                	mov    %esi,%ecx
  804046:	d3 e8                	shr    %cl,%eax
  804048:	09 d0                	or     %edx,%eax
  80404a:	d3 eb                	shr    %cl,%ebx
  80404c:	89 da                	mov    %ebx,%edx
  80404e:	f7 f7                	div    %edi
  804050:	89 d3                	mov    %edx,%ebx
  804052:	f7 24 24             	mull   (%esp)
  804055:	89 c6                	mov    %eax,%esi
  804057:	89 d1                	mov    %edx,%ecx
  804059:	39 d3                	cmp    %edx,%ebx
  80405b:	0f 82 87 00 00 00    	jb     8040e8 <__umoddi3+0x134>
  804061:	0f 84 91 00 00 00    	je     8040f8 <__umoddi3+0x144>
  804067:	8b 54 24 04          	mov    0x4(%esp),%edx
  80406b:	29 f2                	sub    %esi,%edx
  80406d:	19 cb                	sbb    %ecx,%ebx
  80406f:	89 d8                	mov    %ebx,%eax
  804071:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  804075:	d3 e0                	shl    %cl,%eax
  804077:	89 e9                	mov    %ebp,%ecx
  804079:	d3 ea                	shr    %cl,%edx
  80407b:	09 d0                	or     %edx,%eax
  80407d:	89 e9                	mov    %ebp,%ecx
  80407f:	d3 eb                	shr    %cl,%ebx
  804081:	89 da                	mov    %ebx,%edx
  804083:	83 c4 1c             	add    $0x1c,%esp
  804086:	5b                   	pop    %ebx
  804087:	5e                   	pop    %esi
  804088:	5f                   	pop    %edi
  804089:	5d                   	pop    %ebp
  80408a:	c3                   	ret    
  80408b:	90                   	nop
  80408c:	89 fd                	mov    %edi,%ebp
  80408e:	85 ff                	test   %edi,%edi
  804090:	75 0b                	jne    80409d <__umoddi3+0xe9>
  804092:	b8 01 00 00 00       	mov    $0x1,%eax
  804097:	31 d2                	xor    %edx,%edx
  804099:	f7 f7                	div    %edi
  80409b:	89 c5                	mov    %eax,%ebp
  80409d:	89 f0                	mov    %esi,%eax
  80409f:	31 d2                	xor    %edx,%edx
  8040a1:	f7 f5                	div    %ebp
  8040a3:	89 c8                	mov    %ecx,%eax
  8040a5:	f7 f5                	div    %ebp
  8040a7:	89 d0                	mov    %edx,%eax
  8040a9:	e9 44 ff ff ff       	jmp    803ff2 <__umoddi3+0x3e>
  8040ae:	66 90                	xchg   %ax,%ax
  8040b0:	89 c8                	mov    %ecx,%eax
  8040b2:	89 f2                	mov    %esi,%edx
  8040b4:	83 c4 1c             	add    $0x1c,%esp
  8040b7:	5b                   	pop    %ebx
  8040b8:	5e                   	pop    %esi
  8040b9:	5f                   	pop    %edi
  8040ba:	5d                   	pop    %ebp
  8040bb:	c3                   	ret    
  8040bc:	3b 04 24             	cmp    (%esp),%eax
  8040bf:	72 06                	jb     8040c7 <__umoddi3+0x113>
  8040c1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8040c5:	77 0f                	ja     8040d6 <__umoddi3+0x122>
  8040c7:	89 f2                	mov    %esi,%edx
  8040c9:	29 f9                	sub    %edi,%ecx
  8040cb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8040cf:	89 14 24             	mov    %edx,(%esp)
  8040d2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8040d6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8040da:	8b 14 24             	mov    (%esp),%edx
  8040dd:	83 c4 1c             	add    $0x1c,%esp
  8040e0:	5b                   	pop    %ebx
  8040e1:	5e                   	pop    %esi
  8040e2:	5f                   	pop    %edi
  8040e3:	5d                   	pop    %ebp
  8040e4:	c3                   	ret    
  8040e5:	8d 76 00             	lea    0x0(%esi),%esi
  8040e8:	2b 04 24             	sub    (%esp),%eax
  8040eb:	19 fa                	sbb    %edi,%edx
  8040ed:	89 d1                	mov    %edx,%ecx
  8040ef:	89 c6                	mov    %eax,%esi
  8040f1:	e9 71 ff ff ff       	jmp    804067 <__umoddi3+0xb3>
  8040f6:	66 90                	xchg   %ax,%ax
  8040f8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8040fc:	72 ea                	jb     8040e8 <__umoddi3+0x134>
  8040fe:	89 d9                	mov    %ebx,%ecx
  804100:	e9 62 ff ff ff       	jmp    804067 <__umoddi3+0xb3>
