
obj/user/tst_free_1_slave1:     file format elf32-i386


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
  800031:	e8 51 18 00 00       	call   801887 <libmain>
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
  800067:	e8 f2 34 00 00       	call   80355e <sys_calculate_free_frames>
  80006c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int usedDiskPages = sys_pf_calculate_allocated_pages() ;
  80006f:	e8 35 35 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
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
  8000c2:	e8 93 2d 00 00       	call   802e5a <malloc>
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
  8000df:	e8 7a 34 00 00       	call   80355e <sys_calculate_free_frames>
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
  800125:	68 60 43 80 00       	push   $0x804360
  80012a:	6a 0c                	push   $0xc
  80012c:	e8 cd 1c 00 00       	call   801dfe <cprintf_colored>
  800131:	83 c4 20             	add    $0x20,%esp
	if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800134:	e8 70 34 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
  800139:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80013c:	74 1c                	je     80015a <allocSpaceInPageAlloc+0x101>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"2 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  80013e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800145:	83 ec 04             	sub    $0x4,%esp
  800148:	ff 75 08             	pushl  0x8(%ebp)
  80014b:	68 dc 43 80 00       	push   $0x8043dc
  800150:	6a 0c                	push   $0xc
  800152:	e8 a7 1c 00 00       	call   801dfe <cprintf_colored>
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
  800174:	e8 e5 33 00 00       	call   80355e <sys_calculate_free_frames>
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
  8001b9:	e8 a0 33 00 00       	call   80355e <sys_calculate_free_frames>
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
  8001f8:	68 54 44 80 00       	push   $0x804454
  8001fd:	6a 0c                	push   $0xc
  8001ff:	e8 fa 1b 00 00       	call   801dfe <cprintf_colored>
  800204:	83 c4 20             	add    $0x20,%esp
		if ((sys_pf_calculate_allocated_pages() - usedDiskPages) != 0)
  800207:	e8 9d 33 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
  80020c:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80020f:	74 23                	je     800234 <allocSpaceInPageAlloc+0x1db>
		{ correct = 0; correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"4 in alloc#%d: Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", index); }
  800211:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800218:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80021f:	83 ec 04             	sub    $0x4,%esp
  800222:	ff 75 08             	pushl  0x8(%ebp)
  800225:	68 e0 44 80 00       	push   $0x8044e0
  80022a:	6a 0c                	push   $0xc
  80022c:	e8 cd 1b 00 00       	call   801dfe <cprintf_colored>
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
  800270:	e8 74 36 00 00       	call   8038e9 <sys_check_WS_list>
  800275:	83 c4 10             	add    $0x10,%esp
  800278:	83 f8 01             	cmp    $0x1,%eax
  80027b:	74 1c                	je     800299 <allocSpaceInPageAlloc+0x240>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"5 Wrong malloc in alloc#%d: page is not added to WS\n", index);}
  80027d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800284:	83 ec 04             	sub    $0x4,%esp
  800287:	ff 75 08             	pushl  0x8(%ebp)
  80028a:	68 58 45 80 00       	push   $0x804558
  80028f:	6a 0c                	push   $0xc
  800291:	e8 68 1b 00 00       	call   801dfe <cprintf_colored>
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
  8002ae:	e8 ab 32 00 00       	call   80355e <sys_calculate_free_frames>
  8002b3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	int usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  8002b6:	e8 ee 32 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
  8002bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	{
		free(ptr_allocations[index]);
  8002be:	8b 45 08             	mov    0x8(%ebp),%eax
  8002c1:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8002c8:	83 ec 0c             	sub    $0xc,%esp
  8002cb:	50                   	push   %eax
  8002cc:	e8 11 2e 00 00       	call   8030e2 <free>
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
  8002fc:	e8 a8 32 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
  800301:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800304:	74 1c                	je     800322 <freeSpaceInPageAlloc+0x81>
	{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"1 Wrong free in alloc#%d: Extra or less pages are removed from PageFile\n", index);}
  800306:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80030d:	83 ec 04             	sub    $0x4,%esp
  800310:	ff 75 08             	pushl  0x8(%ebp)
  800313:	68 90 45 80 00       	push   $0x804590
  800318:	6a 0c                	push   $0xc
  80031a:	e8 df 1a 00 00       	call   801dfe <cprintf_colored>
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
  8003b4:	68 dc 45 80 00       	push   $0x8045dc
  8003b9:	6a 0c                	push   $0xc
  8003bb:	e8 3e 1a 00 00       	call   801dfe <cprintf_colored>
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
  8003d8:	e8 0c 35 00 00       	call   8038e9 <sys_check_WS_list>
  8003dd:	83 c4 10             	add    $0x10,%esp
  8003e0:	83 f8 01             	cmp    $0x1,%eax
  8003e3:	74 1c                	je     800401 <freeSpaceInPageAlloc+0x160>
		{ correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"3 Wrong free in alloc#%d: page is not removed from WS\n", index);}
  8003e5:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8003ec:	83 ec 04             	sub    $0x4,%esp
  8003ef:	ff 75 08             	pushl  0x8(%ebp)
  8003f2:	68 18 46 80 00       	push   $0x804618
  8003f7:	6a 0c                	push   $0xc
  8003f9:	e8 00 1a 00 00       	call   801dfe <cprintf_colored>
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
  800414:	68 50 46 80 00       	push   $0x804650
  800419:	6a 03                	push   $0x3
  80041b:	e8 de 19 00 00       	call   801dfe <cprintf_colored>
  800420:	83 c4 10             	add    $0x10,%esp
	{
		int* dummy = malloc(4);
  800423:	83 ec 0c             	sub    $0xc,%esp
  800426:	6a 04                	push   $0x4
  800428:	e8 2d 2a 00 00       	call   802e5a <malloc>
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
  800479:	68 9c 46 80 00       	push   $0x80469c
  80047e:	6a 03                	push   $0x3
  800480:	e8 79 19 00 00       	call   801dfe <cprintf_colored>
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
  800542:	68 cc 46 80 00       	push   $0x8046cc
  800547:	6a 0c                	push   $0xc
  800549:	e8 b0 18 00 00       	call   801dfe <cprintf_colored>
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
  80061c:	68 cc 46 80 00       	push   $0x8046cc
  800621:	6a 0c                	push   $0xc
  800623:	e8 d6 17 00 00       	call   801dfe <cprintf_colored>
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
  8006f6:	68 cc 46 80 00       	push   $0x8046cc
  8006fb:	6a 0c                	push   $0xc
  8006fd:	e8 fc 16 00 00       	call   801dfe <cprintf_colored>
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
  8007d0:	68 cc 46 80 00       	push   $0x8046cc
  8007d5:	6a 0c                	push   $0xc
  8007d7:	e8 22 16 00 00       	call   801dfe <cprintf_colored>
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
  8008aa:	68 cc 46 80 00       	push   $0x8046cc
  8008af:	6a 0c                	push   $0xc
  8008b1:	e8 48 15 00 00       	call   801dfe <cprintf_colored>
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
  800984:	68 cc 46 80 00       	push   $0x8046cc
  800989:	6a 0c                	push   $0xc
  80098b:	e8 6e 14 00 00       	call   801dfe <cprintf_colored>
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
  800a82:	68 cc 46 80 00       	push   $0x8046cc
  800a87:	6a 0c                	push   $0xc
  800a89:	e8 70 13 00 00       	call   801dfe <cprintf_colored>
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
  800b80:	68 cc 46 80 00       	push   $0x8046cc
  800b85:	6a 0c                	push   $0xc
  800b87:	e8 72 12 00 00       	call   801dfe <cprintf_colored>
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
  800c7e:	68 cc 46 80 00       	push   $0x8046cc
  800c83:	6a 0c                	push   $0xc
  800c85:	e8 74 11 00 00       	call   801dfe <cprintf_colored>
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
  800d7c:	68 cc 46 80 00       	push   $0x8046cc
  800d81:	6a 0c                	push   $0xc
  800d83:	e8 76 10 00 00       	call   801dfe <cprintf_colored>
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
  800e69:	68 cc 46 80 00       	push   $0x8046cc
  800e6e:	6a 0c                	push   $0xc
  800e70:	e8 89 0f 00 00       	call   801dfe <cprintf_colored>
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
  800f56:	68 cc 46 80 00       	push   $0x8046cc
  800f5b:	6a 0c                	push   $0xc
  800f5d:	e8 9c 0e 00 00       	call   801dfe <cprintf_colored>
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
  801043:	68 cc 46 80 00       	push   $0x8046cc
  801048:	6a 0c                	push   $0xc
  80104a:	e8 af 0d 00 00       	call   801dfe <cprintf_colored>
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
  801066:	68 1e 47 80 00       	push   $0x80471e
  80106b:	6a 03                	push   $0x3
  80106d:	e8 8c 0d 00 00       	call   801dfe <cprintf_colored>
  801072:	83 c4 10             	add    $0x10,%esp
	{
		allocIndex = 13;
  801075:	c7 05 50 62 94 00 0d 	movl   $0xd,0x946250
  80107c:	00 00 00 
		expectedVA = 0;
  80107f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		freeFrames = (int)sys_calculate_free_frames() ;
  801086:	e8 d3 24 00 00       	call   80355e <sys_calculate_free_frames>
  80108b:	89 85 0c ff ff ff    	mov    %eax,-0xf4(%ebp)
		usedDiskPages = (int)sys_pf_calculate_allocated_pages() ;
  801091:	e8 13 25 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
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
  8010c1:	e8 94 1d 00 00       	call   802e5a <malloc>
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
  8010f0:	68 3c 47 80 00       	push   $0x80473c
  8010f5:	6a 0c                	push   $0xc
  8010f7:	e8 02 0d 00 00       	call   801dfe <cprintf_colored>
  8010fc:	83 c4 10             	add    $0x10,%esp
		if (((int)sys_pf_calculate_allocated_pages() - usedDiskPages) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.2 Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n", allocIndex); }
  8010ff:	e8 a5 24 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
  801104:	3b 85 08 ff ff ff    	cmp    -0xf8(%ebp),%eax
  80110a:	74 1f                	je     80112b <initial_page_allocations+0xd25>
  80110c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801113:	a1 50 62 94 00       	mov    0x946250,%eax
  801118:	83 ec 04             	sub    $0x4,%esp
  80111b:	50                   	push   %eax
  80111c:	68 78 47 80 00       	push   $0x804778
  801121:	6a 0c                	push   $0xc
  801123:	e8 d6 0c 00 00       	call   801dfe <cprintf_colored>
  801128:	83 c4 10             	add    $0x10,%esp
		if ((freeFrames - (int)sys_calculate_free_frames()) != 0) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong allocation: pages are not loaded successfully into memory\n", allocIndex); }
  80112b:	e8 2e 24 00 00       	call   80355e <sys_calculate_free_frames>
  801130:	3b 85 0c ff ff ff    	cmp    -0xf4(%ebp),%eax
  801136:	74 1f                	je     801157 <initial_page_allocations+0xd51>
  801138:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80113f:	a1 50 62 94 00       	mov    0x946250,%eax
  801144:	83 ec 04             	sub    $0x4,%esp
  801147:	50                   	push   %eax
  801148:	68 e8 47 80 00       	push   $0x8047e8
  80114d:	6a 0c                	push   $0xc
  80114f:	e8 aa 0c 00 00       	call   801dfe <cprintf_colored>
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
  80117e:	e8 d7 1c 00 00       	call   802e5a <malloc>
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
  801225:	68 30 48 80 00       	push   $0x804830
  80122a:	6a 0c                	push   $0xc
  80122c:	e8 cd 0b 00 00       	call   801dfe <cprintf_colored>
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
  801256:	e8 8e 26 00 00       	call   8038e9 <sys_check_WS_list>
  80125b:	83 c4 10             	add    $0x10,%esp
  80125e:	83 f8 01             	cmp    $0x1,%eax
  801261:	74 1c                	je     80127f <allocSpaceInBlockAlloc+0x114>
	{ is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~allocSpaceInBlockAlloc() alloc%d: WRONG! page is not added to WS\n", index);}
  801263:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80126a:	83 ec 04             	sub    $0x4,%esp
  80126d:	ff 75 08             	pushl  0x8(%ebp)
  801270:	68 90 48 80 00       	push   $0x804890
  801275:	6a 0c                	push   $0xc
  801277:	e8 82 0b 00 00       	call   801dfe <cprintf_colored>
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
  801297:	e8 fc 13 00 00       	call   802698 <memset>
  80129c:	83 c4 10             	add    $0x10,%esp
	numOfAllocPages = 0;
  80129f:	c7 05 30 62 94 00 00 	movl   $0x0,0x946230
  8012a6:	00 00 00 

	int eval = 0;
  8012a9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	bool is_correct = 1;
  8012b0:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)

	int freeFramesBefore = (int)sys_calculate_free_frames();
  8012b7:	e8 a2 22 00 00       	call   80355e <sys_calculate_free_frames>
  8012bc:	89 45 cc             	mov    %eax,-0x34(%ebp)
	int usedDiskPagesBefore = (int)sys_pf_calculate_allocated_pages() ;
  8012bf:	e8 e5 22 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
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
  8012e6:	68 d4 48 80 00       	push   $0x8048d4
  8012eb:	6a 03                	push   $0x3
  8012ed:	e8 0c 0b 00 00       	call   801dfe <cprintf_colored>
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
  801339:	68 0c 49 80 00       	push   $0x80490c
  80133e:	68 88 01 00 00       	push   $0x188
  801343:	68 2b 49 80 00       	push   $0x80492b
  801348:	e8 b6 07 00 00       	call   801b03 <_panic>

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
  801391:	68 48 49 80 00       	push   $0x804948
  801396:	68 8d 01 00 00       	push   $0x18d
  80139b:	68 2b 49 80 00       	push   $0x80492b
  8013a0:	e8 5e 07 00 00       	call   801b03 <_panic>
	//====================================================================//
	/*1: Check initial allocations (two blocks should be allocated 16B & 32B)*/
	cprintf_colored(TEXT_cyan, "%~\n	1.1: Check initial BLOCK allocations (two blocks should be allocated 16B & 32B)\n\n") ;
  8013a5:	83 ec 08             	sub    $0x8,%esp
  8013a8:	68 68 49 80 00       	push   $0x804968
  8013ad:	6a 03                	push   $0x3
  8013af:	e8 4a 0a 00 00       	call   801dfe <cprintf_colored>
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
  8013e3:	68 c0 49 80 00       	push   $0x8049c0
  8013e8:	6a 0c                	push   $0xc
  8013ea:	e8 0f 0a 00 00       	call   801dfe <cprintf_colored>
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
  801420:	68 0c 4a 80 00       	push   $0x804a0c
  801425:	6a 03                	push   $0x3
  801427:	e8 d2 09 00 00       	call   801dfe <cprintf_colored>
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
  80149f:	68 4c 4a 80 00       	push   $0x804a4c
  8014a4:	6a 03                	push   $0x3
  8014a6:	e8 53 09 00 00       	call   801dfe <cprintf_colored>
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
  80155a:	68 a4 4a 80 00       	push   $0x804aa4
  80155f:	6a 03                	push   $0x3
  801561:	e8 98 08 00 00       	call   801dfe <cprintf_colored>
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
  8015fe:	68 cb 4a 80 00       	push   $0x804acb
  801603:	6a 0c                	push   $0xc
  801605:	e8 f4 07 00 00       	call   801dfe <cprintf_colored>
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
  80162b:	68 e0 4a 80 00       	push   $0x804ae0
  801630:	6a 03                	push   $0x3
  801632:	e8 c7 07 00 00       	call   801dfe <cprintf_colored>
  801637:	83 c4 10             	add    $0x10,%esp
	{
		uint32 expectedNumOfTables = 1;
  80163a:	c7 45 9c 01 00 00 00 	movl   $0x1,-0x64(%ebp)
		is_correct = 1;
  801641:	c7 45 f0 01 00 00 00 	movl   $0x1,-0x10(%ebp)
		int usedDiskPagesAfter = (int)sys_pf_calculate_allocated_pages() ;
  801648:	e8 5c 1f 00 00       	call   8035a9 <sys_pf_calculate_allocated_pages>
  80164d:	89 45 98             	mov    %eax,-0x68(%ebp)
		if ((usedDiskPagesAfter - usedDiskPagesBefore) != 0) { is_correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"Page file is changed while it's not expected to. (pages are wrongly allocated/de-allocated in PageFile)\n"); }
  801650:	8b 45 98             	mov    -0x68(%ebp),%eax
  801653:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  801656:	74 19                	je     801671 <initial_block_allocations+0x3ed>
  801658:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  80165f:	83 ec 08             	sub    $0x8,%esp
  801662:	68 0c 4b 80 00       	push   $0x804b0c
  801667:	6a 0c                	push   $0xc
  801669:	e8 90 07 00 00       	call   801dfe <cprintf_colored>
  80166e:	83 c4 10             	add    $0x10,%esp
		int diff = (freeFramesBefore - sys_calculate_free_frames()) ;
  801671:	8b 5d cc             	mov    -0x34(%ebp),%ebx
  801674:	e8 e5 1e 00 00       	call   80355e <sys_calculate_free_frames>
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
  8016cd:	68 78 4b 80 00       	push   $0x804b78
  8016d2:	6a 0c                	push   $0xc
  8016d4:	e8 25 07 00 00       	call   801dfe <cprintf_colored>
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
	 *********************************************************/
#if USE_KHEAP
	//cprintf("1\n");
	//Initial test to ensure it works on "PLACEMENT" not "REPLACEMENT"
	{
		if (LIST_SIZE(&(myEnv->page_WS_active_list)) >= myEnv->page_WS_max_size)
  8016f8:	a1 38 62 94 00       	mov    0x946238,%eax
  8016fd:	8b 90 90 00 00 00    	mov    0x90(%eax),%edx
  801703:	a1 38 62 94 00       	mov    0x946238,%eax
  801708:	8b 80 a4 00 00 00    	mov    0xa4(%eax),%eax
  80170e:	39 c2                	cmp    %eax,%edx
  801710:	72 14                	jb     801726 <_main+0x38>
			panic("InitialWSError1: Please increase the WS size");
  801712:	83 ec 04             	sub    $0x4,%esp
  801715:	68 d0 4b 80 00       	push   $0x804bd0
  80171a:	6a 12                	push   $0x12
  80171c:	68 fd 4b 80 00       	push   $0x804bfd
  801721:	e8 dd 03 00 00       	call   801b03 <_panic>
	//	malloc(0);
	/*=================================================*/
#else
	panic("not handled!");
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
  801745:	c7 05 48 62 94 00 00 	movl   $0x0,0x946248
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
  80175d:	c7 05 50 62 94 00 00 	movl   $0x0,0x946250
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
  8017b9:	a1 48 62 94 00       	mov    0x946248,%eax
  8017be:	01 d0                	add    %edx,%eax
  8017c0:	a3 48 62 94 00       	mov    %eax,0x946248
			expectedNumOfTables = 1;
  8017c5:	c7 45 d4 01 00 00 00 	movl   $0x1,-0x2c(%ebp)
			correct = allocSpaceInPageAlloc(allocIndex, size, 1, expectedNumOfTables);
  8017cc:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8017cf:	a1 50 62 94 00       	mov    0x946250,%eax
  8017d4:	52                   	push   %edx
  8017d5:	6a 01                	push   $0x1
  8017d7:	ff 75 f0             	pushl  -0x10(%ebp)
  8017da:	50                   	push   %eax
  8017db:	e8 79 e8 ff ff       	call   800059 <allocSpaceInPageAlloc>
  8017e0:	83 c4 10             	add    $0x10,%esp
  8017e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if ((uint32) ptr_allocations[allocIndex] != (expectedVA)) { correct = 0; cprintf_colored(TEXT_TESTERR_CLR,"%~%d.3 Wrong start address for the allocated space... Expected = %x, Actual = %x\n", allocIndex, expectedVA, ptr_allocations[allocIndex]); }
  8017e6:	a1 50 62 94 00       	mov    0x946250,%eax
  8017eb:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  8017f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8017f5:	74 2f                	je     801826 <_main+0x138>
  8017f7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8017fe:	a1 50 62 94 00       	mov    0x946250,%eax
  801803:	8b 14 85 20 60 80 00 	mov    0x806020(,%eax,4),%edx
  80180a:	a1 50 62 94 00       	mov    0x946250,%eax
  80180f:	83 ec 0c             	sub    $0xc,%esp
  801812:	52                   	push   %edx
  801813:	ff 75 f4             	pushl  -0xc(%ebp)
  801816:	50                   	push   %eax
  801817:	68 cc 46 80 00       	push   $0x8046cc
  80181c:	6a 0c                	push   $0xc
  80181e:	e8 db 05 00 00       	call   801dfe <cprintf_colored>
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
  80183c:	74 43                	je     801881 <_main+0x193>
	{
		return;
	}

	inctst(); //to ensure that it reached here
  80183e:	e8 eb 1f 00 00       	call   80382e <inctst>

	//wait until receiving a signal from the master
	while (gettst() != 3) ;
  801843:	90                   	nop
  801844:	e8 ff 1f 00 00       	call   803848 <gettst>
  801849:	83 f8 03             	cmp    $0x3,%eax
  80184c:	75 f6                	jne    801844 <_main+0x156>

	//Test accessing a freed area but NOT ACCESSED Before (processes should be killed by the validation of the fault handler)
	{
		char* byteArr = (char *) ptr_allocations[allocIndex];
  80184e:	a1 50 62 94 00       	mov    0x946250,%eax
  801853:	8b 04 85 20 60 80 00 	mov    0x806020(,%eax,4),%eax
  80185a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		byteArr[8*kilo] = maxByte ;
  80185d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801860:	05 00 20 00 00       	add    $0x2000,%eax
  801865:	c6 00 7f             	movb   $0x7f,(%eax)
		inctst();
  801868:	e8 c1 1f 00 00       	call   80382e <inctst>
		panic("tst_free_1_slave1 failed: The env must be killed and shouldn't return here.");
  80186d:	83 ec 04             	sub    $0x4,%esp
  801870:	68 18 4c 80 00       	push   $0x804c18
  801875:	6a 4c                	push   $0x4c
  801877:	68 fd 4b 80 00       	push   $0x804bfd
  80187c:	e8 82 02 00 00       	call   801b03 <_panic>
			correct = freeSpaceInPageAlloc(0, 1);
		}
	}
	if (!correct)
	{
		return;
  801881:	90                   	nop
		inctst();
		panic("tst_free_1_slave1 failed: The env must be killed and shouldn't return here.");
	}

	return;
}
  801882:	8b 7d fc             	mov    -0x4(%ebp),%edi
  801885:	c9                   	leave  
  801886:	c3                   	ret    

00801887 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  801887:	55                   	push   %ebp
  801888:	89 e5                	mov    %esp,%ebp
  80188a:	57                   	push   %edi
  80188b:	56                   	push   %esi
  80188c:	53                   	push   %ebx
  80188d:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  801893:	e8 8e 1e 00 00       	call   803726 <sys_getenvindex>
  801898:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80189b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80189e:	89 d0                	mov    %edx,%eax
  8018a0:	c1 e0 03             	shl    $0x3,%eax
  8018a3:	01 d0                	add    %edx,%eax
  8018a5:	c1 e0 06             	shl    $0x6,%eax
  8018a8:	01 d0                	add    %edx,%eax
  8018aa:	c1 e0 03             	shl    $0x3,%eax
  8018ad:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8018b2:	a3 38 62 94 00       	mov    %eax,0x946238

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8018b7:	a1 38 62 94 00       	mov    0x946238,%eax
  8018bc:	8a 40 10             	mov    0x10(%eax),%al
  8018bf:	84 c0                	test   %al,%al
  8018c1:	74 0d                	je     8018d0 <libmain+0x49>
		binaryname = myEnv->prog_name;
  8018c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8018c8:	83 c0 10             	add    $0x10,%eax
  8018cb:	a3 04 60 80 00       	mov    %eax,0x806004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8018d0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018d4:	7e 0a                	jle    8018e0 <libmain+0x59>
		binaryname = argv[0];
  8018d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d9:	8b 00                	mov    (%eax),%eax
  8018db:	a3 04 60 80 00       	mov    %eax,0x806004

	// call user main routine
	_main(argc, argv);
  8018e0:	83 ec 08             	sub    $0x8,%esp
  8018e3:	ff 75 0c             	pushl  0xc(%ebp)
  8018e6:	ff 75 08             	pushl  0x8(%ebp)
  8018e9:	e8 00 fe ff ff       	call   8016ee <_main>
  8018ee:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8018f1:	a1 00 60 80 00       	mov    0x806000,%eax
  8018f6:	85 c0                	test   %eax,%eax
  8018f8:	0f 84 d3 01 00 00    	je     801ad1 <libmain+0x24a>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8018fe:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  801904:	bb df 4d 80 00       	mov    $0x804ddf,%ebx
  801909:	ba 0e 00 00 00       	mov    $0xe,%edx
  80190e:	89 c7                	mov    %eax,%edi
  801910:	89 de                	mov    %ebx,%esi
  801912:	89 d1                	mov    %edx,%ecx
  801914:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801916:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  80191c:	b9 56 00 00 00       	mov    $0x56,%ecx
  801921:	b0 00                	mov    $0x0,%al
  801923:	89 d7                	mov    %edx,%edi
  801925:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  801927:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80192e:	8d 45 d8             	lea    -0x28(%ebp),%eax
  801931:	83 ec 08             	sub    $0x8,%esp
  801934:	50                   	push   %eax
  801935:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80193b:	50                   	push   %eax
  80193c:	e8 e5 1f 00 00       	call   803926 <sys_utilities>
  801941:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  801944:	e8 65 1b 00 00       	call   8034ae <sys_lock_cons>
		{
			cprintf("**************************************\n");
  801949:	83 ec 0c             	sub    $0xc,%esp
  80194c:	68 7c 4c 80 00       	push   $0x804c7c
  801951:	e8 7b 04 00 00       	call   801dd1 <cprintf>
  801956:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  801959:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80195c:	85 c0                	test   %eax,%eax
  80195e:	74 58                	je     8019b8 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  801960:	e8 df 1f 00 00       	call   803944 <sys_get_optimal_num_faults>
  801965:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  801968:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80196e:	bb 43 4e 80 00       	mov    $0x804e43,%ebx
  801973:	ba 11 00 00 00       	mov    $0x11,%edx
  801978:	89 c7                	mov    %eax,%edi
  80197a:	89 de                	mov    %ebx,%esi
  80197c:	89 d1                	mov    %edx,%ecx
  80197e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  801980:	8d 55 85             	lea    -0x7b(%ebp),%edx
  801983:	b9 53 00 00 00       	mov    $0x53,%ecx
  801988:	b0 00                	mov    $0x0,%al
  80198a:	89 d7                	mov    %edx,%edi
  80198c:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80198e:	83 ec 08             	sub    $0x8,%esp
  801991:	ff 75 dc             	pushl  -0x24(%ebp)
  801994:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80199a:	50                   	push   %eax
  80199b:	e8 86 1f 00 00       	call   803926 <sys_utilities>
  8019a0:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8019a3:	83 ec 08             	sub    $0x8,%esp
  8019a6:	ff 75 dc             	pushl  -0x24(%ebp)
  8019a9:	68 a4 4c 80 00       	push   $0x804ca4
  8019ae:	e8 1e 04 00 00       	call   801dd1 <cprintf>
  8019b3:	83 c4 10             	add    $0x10,%esp
  8019b6:	eb 59                	jmp    801a11 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8019b8:	a1 38 62 94 00       	mov    0x946238,%eax
  8019bd:	8b 90 00 12 00 00    	mov    0x1200(%eax),%edx
  8019c3:	a1 38 62 94 00       	mov    0x946238,%eax
  8019c8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8019ce:	83 ec 04             	sub    $0x4,%esp
  8019d1:	52                   	push   %edx
  8019d2:	50                   	push   %eax
  8019d3:	68 c8 4c 80 00       	push   $0x804cc8
  8019d8:	e8 f4 03 00 00       	call   801dd1 <cprintf>
  8019dd:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8019e0:	a1 38 62 94 00       	mov    0x946238,%eax
  8019e5:	8b 88 f0 11 00 00    	mov    0x11f0(%eax),%ecx
  8019eb:	a1 38 62 94 00       	mov    0x946238,%eax
  8019f0:	8b 90 ec 11 00 00    	mov    0x11ec(%eax),%edx
  8019f6:	a1 38 62 94 00       	mov    0x946238,%eax
  8019fb:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  801a01:	51                   	push   %ecx
  801a02:	52                   	push   %edx
  801a03:	50                   	push   %eax
  801a04:	68 f4 4c 80 00       	push   $0x804cf4
  801a09:	e8 c3 03 00 00       	call   801dd1 <cprintf>
  801a0e:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  801a11:	a1 38 62 94 00       	mov    0x946238,%eax
  801a16:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  801a1c:	83 ec 08             	sub    $0x8,%esp
  801a1f:	50                   	push   %eax
  801a20:	68 51 4d 80 00       	push   $0x804d51
  801a25:	e8 a7 03 00 00       	call   801dd1 <cprintf>
  801a2a:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  801a2d:	83 ec 0c             	sub    $0xc,%esp
  801a30:	68 6a 4d 80 00       	push   $0x804d6a
  801a35:	e8 97 03 00 00       	call   801dd1 <cprintf>
  801a3a:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a3d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  801a44:	eb 28                	jmp    801a6e <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  801a46:	a1 38 62 94 00       	mov    0x946238,%eax
  801a4b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  801a4e:	81 c2 74 04 00 00    	add    $0x474,%edx
  801a54:	8b 04 90             	mov    (%eax,%edx,4),%eax
  801a57:	83 ec 04             	sub    $0x4,%esp
  801a5a:	50                   	push   %eax
  801a5b:	ff 75 e4             	pushl  -0x1c(%ebp)
  801a5e:	68 86 4d 80 00       	push   $0x804d86
  801a63:	e8 69 03 00 00       	call   801dd1 <cprintf>
  801a68:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  801a6b:	ff 45 e4             	incl   -0x1c(%ebp)
  801a6e:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  801a72:	7e d2                	jle    801a46 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  801a74:	83 ec 0c             	sub    $0xc,%esp
  801a77:	68 95 4d 80 00       	push   $0x804d95
  801a7c:	e8 50 03 00 00       	call   801dd1 <cprintf>
  801a81:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  801a84:	a1 38 62 94 00       	mov    0x946238,%eax
  801a89:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  801a8f:	83 ec 08             	sub    $0x8,%esp
  801a92:	50                   	push   %eax
  801a93:	68 9c 4d 80 00       	push   $0x804d9c
  801a98:	e8 34 03 00 00       	call   801dd1 <cprintf>
  801a9d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  801aa0:	a1 38 62 94 00       	mov    0x946238,%eax
  801aa5:	8b 80 84 05 00 00    	mov    0x584(%eax),%eax
  801aab:	83 ec 08             	sub    $0x8,%esp
  801aae:	50                   	push   %eax
  801aaf:	68 bc 4d 80 00       	push   $0x804dbc
  801ab4:	e8 18 03 00 00       	call   801dd1 <cprintf>
  801ab9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  801abc:	83 ec 0c             	sub    $0xc,%esp
  801abf:	68 7c 4c 80 00       	push   $0x804c7c
  801ac4:	e8 08 03 00 00       	call   801dd1 <cprintf>
  801ac9:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  801acc:	e8 f7 19 00 00       	call   8034c8 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  801ad1:	e8 1f 00 00 00       	call   801af5 <exit>
}
  801ad6:	90                   	nop
  801ad7:	8d 65 f4             	lea    -0xc(%ebp),%esp
  801ada:	5b                   	pop    %ebx
  801adb:	5e                   	pop    %esi
  801adc:	5f                   	pop    %edi
  801add:	5d                   	pop    %ebp
  801ade:	c3                   	ret    

00801adf <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  801adf:	55                   	push   %ebp
  801ae0:	89 e5                	mov    %esp,%ebp
  801ae2:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  801ae5:	83 ec 0c             	sub    $0xc,%esp
  801ae8:	6a 00                	push   $0x0
  801aea:	e8 03 1c 00 00       	call   8036f2 <sys_destroy_env>
  801aef:	83 c4 10             	add    $0x10,%esp
}
  801af2:	90                   	nop
  801af3:	c9                   	leave  
  801af4:	c3                   	ret    

00801af5 <exit>:

void
exit(void)
{
  801af5:	55                   	push   %ebp
  801af6:	89 e5                	mov    %esp,%ebp
  801af8:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  801afb:	e8 58 1c 00 00       	call   803758 <sys_exit_env>
}
  801b00:	90                   	nop
  801b01:	c9                   	leave  
  801b02:	c3                   	ret    

00801b03 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  801b03:	55                   	push   %ebp
  801b04:	89 e5                	mov    %esp,%ebp
  801b06:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  801b09:	8d 45 10             	lea    0x10(%ebp),%eax
  801b0c:	83 c0 04             	add    $0x4,%eax
  801b0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  801b12:	a1 28 63 94 00       	mov    0x946328,%eax
  801b17:	85 c0                	test   %eax,%eax
  801b19:	74 16                	je     801b31 <_panic+0x2e>
		cprintf("%s: ", argv0);
  801b1b:	a1 28 63 94 00       	mov    0x946328,%eax
  801b20:	83 ec 08             	sub    $0x8,%esp
  801b23:	50                   	push   %eax
  801b24:	68 a8 4e 80 00       	push   $0x804ea8
  801b29:	e8 a3 02 00 00       	call   801dd1 <cprintf>
  801b2e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  801b31:	a1 04 60 80 00       	mov    0x806004,%eax
  801b36:	83 ec 0c             	sub    $0xc,%esp
  801b39:	ff 75 0c             	pushl  0xc(%ebp)
  801b3c:	ff 75 08             	pushl  0x8(%ebp)
  801b3f:	50                   	push   %eax
  801b40:	68 b0 4e 80 00       	push   $0x804eb0
  801b45:	6a 74                	push   $0x74
  801b47:	e8 b2 02 00 00       	call   801dfe <cprintf_colored>
  801b4c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  801b4f:	8b 45 10             	mov    0x10(%ebp),%eax
  801b52:	83 ec 08             	sub    $0x8,%esp
  801b55:	ff 75 f4             	pushl  -0xc(%ebp)
  801b58:	50                   	push   %eax
  801b59:	e8 04 02 00 00       	call   801d62 <vcprintf>
  801b5e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  801b61:	83 ec 08             	sub    $0x8,%esp
  801b64:	6a 00                	push   $0x0
  801b66:	68 d8 4e 80 00       	push   $0x804ed8
  801b6b:	e8 f2 01 00 00       	call   801d62 <vcprintf>
  801b70:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  801b73:	e8 7d ff ff ff       	call   801af5 <exit>

	// should not return here
	while (1) ;
  801b78:	eb fe                	jmp    801b78 <_panic+0x75>

00801b7a <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  801b7a:	55                   	push   %ebp
  801b7b:	89 e5                	mov    %esp,%ebp
  801b7d:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  801b80:	a1 38 62 94 00       	mov    0x946238,%eax
  801b85:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801b8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b8e:	39 c2                	cmp    %eax,%edx
  801b90:	74 14                	je     801ba6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  801b92:	83 ec 04             	sub    $0x4,%esp
  801b95:	68 dc 4e 80 00       	push   $0x804edc
  801b9a:	6a 26                	push   $0x26
  801b9c:	68 28 4f 80 00       	push   $0x804f28
  801ba1:	e8 5d ff ff ff       	call   801b03 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  801ba6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  801bad:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  801bb4:	e9 c5 00 00 00       	jmp    801c7e <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  801bb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801bbc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc6:	01 d0                	add    %edx,%eax
  801bc8:	8b 00                	mov    (%eax),%eax
  801bca:	85 c0                	test   %eax,%eax
  801bcc:	75 08                	jne    801bd6 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  801bce:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  801bd1:	e9 a5 00 00 00       	jmp    801c7b <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  801bd6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801bdd:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  801be4:	eb 69                	jmp    801c4f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  801be6:	a1 38 62 94 00       	mov    0x946238,%eax
  801beb:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801bf1:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801bf4:	89 d0                	mov    %edx,%eax
  801bf6:	01 c0                	add    %eax,%eax
  801bf8:	01 d0                	add    %edx,%eax
  801bfa:	c1 e0 03             	shl    $0x3,%eax
  801bfd:	01 c8                	add    %ecx,%eax
  801bff:	8a 40 04             	mov    0x4(%eax),%al
  801c02:	84 c0                	test   %al,%al
  801c04:	75 46                	jne    801c4c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c06:	a1 38 62 94 00       	mov    0x946238,%eax
  801c0b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801c11:	8b 55 e8             	mov    -0x18(%ebp),%edx
  801c14:	89 d0                	mov    %edx,%eax
  801c16:	01 c0                	add    %eax,%eax
  801c18:	01 d0                	add    %edx,%eax
  801c1a:	c1 e0 03             	shl    $0x3,%eax
  801c1d:	01 c8                	add    %ecx,%eax
  801c1f:	8b 00                	mov    (%eax),%eax
  801c21:	89 45 dc             	mov    %eax,-0x24(%ebp)
  801c24:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801c27:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801c2c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  801c2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c31:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  801c38:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3b:	01 c8                	add    %ecx,%eax
  801c3d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  801c3f:	39 c2                	cmp    %eax,%edx
  801c41:	75 09                	jne    801c4c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  801c43:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  801c4a:	eb 15                	jmp    801c61 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c4c:	ff 45 e8             	incl   -0x18(%ebp)
  801c4f:	a1 38 62 94 00       	mov    0x946238,%eax
  801c54:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801c5a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801c5d:	39 c2                	cmp    %eax,%edx
  801c5f:	77 85                	ja     801be6 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  801c61:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801c65:	75 14                	jne    801c7b <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  801c67:	83 ec 04             	sub    $0x4,%esp
  801c6a:	68 34 4f 80 00       	push   $0x804f34
  801c6f:	6a 3a                	push   $0x3a
  801c71:	68 28 4f 80 00       	push   $0x804f28
  801c76:	e8 88 fe ff ff       	call   801b03 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  801c7b:	ff 45 f0             	incl   -0x10(%ebp)
  801c7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801c81:	3b 45 0c             	cmp    0xc(%ebp),%eax
  801c84:	0f 8c 2f ff ff ff    	jl     801bb9 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  801c8a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801c91:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  801c98:	eb 26                	jmp    801cc0 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  801c9a:	a1 38 62 94 00       	mov    0x946238,%eax
  801c9f:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  801ca5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ca8:	89 d0                	mov    %edx,%eax
  801caa:	01 c0                	add    %eax,%eax
  801cac:	01 d0                	add    %edx,%eax
  801cae:	c1 e0 03             	shl    $0x3,%eax
  801cb1:	01 c8                	add    %ecx,%eax
  801cb3:	8a 40 04             	mov    0x4(%eax),%al
  801cb6:	3c 01                	cmp    $0x1,%al
  801cb8:	75 03                	jne    801cbd <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  801cba:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  801cbd:	ff 45 e0             	incl   -0x20(%ebp)
  801cc0:	a1 38 62 94 00       	mov    0x946238,%eax
  801cc5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  801ccb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801cce:	39 c2                	cmp    %eax,%edx
  801cd0:	77 c8                	ja     801c9a <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  801cd2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801cd5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  801cd8:	74 14                	je     801cee <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  801cda:	83 ec 04             	sub    $0x4,%esp
  801cdd:	68 88 4f 80 00       	push   $0x804f88
  801ce2:	6a 44                	push   $0x44
  801ce4:	68 28 4f 80 00       	push   $0x804f28
  801ce9:	e8 15 fe ff ff       	call   801b03 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  801cee:	90                   	nop
  801cef:	c9                   	leave  
  801cf0:	c3                   	ret    

00801cf1 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  801cf1:	55                   	push   %ebp
  801cf2:	89 e5                	mov    %esp,%ebp
  801cf4:	53                   	push   %ebx
  801cf5:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  801cf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfb:	8b 00                	mov    (%eax),%eax
  801cfd:	8d 48 01             	lea    0x1(%eax),%ecx
  801d00:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d03:	89 0a                	mov    %ecx,(%edx)
  801d05:	8b 55 08             	mov    0x8(%ebp),%edx
  801d08:	88 d1                	mov    %dl,%cl
  801d0a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d0d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  801d11:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d14:	8b 00                	mov    (%eax),%eax
  801d16:	3d ff 00 00 00       	cmp    $0xff,%eax
  801d1b:	75 30                	jne    801d4d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  801d1d:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801d23:	a0 40 62 94 00       	mov    0x946240,%al
  801d28:	0f b6 c0             	movzbl %al,%eax
  801d2b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d2e:	8b 09                	mov    (%ecx),%ecx
  801d30:	89 cb                	mov    %ecx,%ebx
  801d32:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  801d35:	83 c1 08             	add    $0x8,%ecx
  801d38:	52                   	push   %edx
  801d39:	50                   	push   %eax
  801d3a:	53                   	push   %ebx
  801d3b:	51                   	push   %ecx
  801d3c:	e8 29 17 00 00       	call   80346a <sys_cputs>
  801d41:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  801d44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d47:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  801d4d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d50:	8b 40 04             	mov    0x4(%eax),%eax
  801d53:	8d 50 01             	lea    0x1(%eax),%edx
  801d56:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d59:	89 50 04             	mov    %edx,0x4(%eax)
}
  801d5c:	90                   	nop
  801d5d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801d60:	c9                   	leave  
  801d61:	c3                   	ret    

00801d62 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  801d62:	55                   	push   %ebp
  801d63:	89 e5                	mov    %esp,%ebp
  801d65:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  801d6b:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  801d72:	00 00 00 
	b.cnt = 0;
  801d75:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  801d7c:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  801d7f:	ff 75 0c             	pushl  0xc(%ebp)
  801d82:	ff 75 08             	pushl  0x8(%ebp)
  801d85:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801d8b:	50                   	push   %eax
  801d8c:	68 f1 1c 80 00       	push   $0x801cf1
  801d91:	e8 5a 02 00 00       	call   801ff0 <vprintfmt>
  801d96:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  801d99:	8b 15 2c 63 94 00    	mov    0x94632c,%edx
  801d9f:	a0 40 62 94 00       	mov    0x946240,%al
  801da4:	0f b6 c0             	movzbl %al,%eax
  801da7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  801dad:	52                   	push   %edx
  801dae:	50                   	push   %eax
  801daf:	51                   	push   %ecx
  801db0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  801db6:	83 c0 08             	add    $0x8,%eax
  801db9:	50                   	push   %eax
  801dba:	e8 ab 16 00 00       	call   80346a <sys_cputs>
  801dbf:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  801dc2:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
	return b.cnt;
  801dc9:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  801dcf:	c9                   	leave  
  801dd0:	c3                   	ret    

00801dd1 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  801dd1:	55                   	push   %ebp
  801dd2:	89 e5                	mov    %esp,%ebp
  801dd4:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801dd7:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	va_start(ap, fmt);
  801dde:	8d 45 0c             	lea    0xc(%ebp),%eax
  801de1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801de4:	8b 45 08             	mov    0x8(%ebp),%eax
  801de7:	83 ec 08             	sub    $0x8,%esp
  801dea:	ff 75 f4             	pushl  -0xc(%ebp)
  801ded:	50                   	push   %eax
  801dee:	e8 6f ff ff ff       	call   801d62 <vcprintf>
  801df3:	83 c4 10             	add    $0x10,%esp
  801df6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  801df9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801dfc:	c9                   	leave  
  801dfd:	c3                   	ret    

00801dfe <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  801dfe:	55                   	push   %ebp
  801dff:	89 e5                	mov    %esp,%ebp
  801e01:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  801e04:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
	curTextClr = (textClr << 8) ; //set text color by the given value
  801e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801e0e:	c1 e0 08             	shl    $0x8,%eax
  801e11:	a3 2c 63 94 00       	mov    %eax,0x94632c
	va_start(ap, fmt);
  801e16:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e19:	83 c0 04             	add    $0x4,%eax
  801e1c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  801e1f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801e22:	83 ec 08             	sub    $0x8,%esp
  801e25:	ff 75 f4             	pushl  -0xc(%ebp)
  801e28:	50                   	push   %eax
  801e29:	e8 34 ff ff ff       	call   801d62 <vcprintf>
  801e2e:	83 c4 10             	add    $0x10,%esp
  801e31:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  801e34:	c7 05 2c 63 94 00 00 	movl   $0x700,0x94632c
  801e3b:	07 00 00 

	return cnt;
  801e3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e41:	c9                   	leave  
  801e42:	c3                   	ret    

00801e43 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  801e43:	55                   	push   %ebp
  801e44:	89 e5                	mov    %esp,%ebp
  801e46:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  801e49:	e8 60 16 00 00       	call   8034ae <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  801e4e:	8d 45 0c             	lea    0xc(%ebp),%eax
  801e51:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  801e54:	8b 45 08             	mov    0x8(%ebp),%eax
  801e57:	83 ec 08             	sub    $0x8,%esp
  801e5a:	ff 75 f4             	pushl  -0xc(%ebp)
  801e5d:	50                   	push   %eax
  801e5e:	e8 ff fe ff ff       	call   801d62 <vcprintf>
  801e63:	83 c4 10             	add    $0x10,%esp
  801e66:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  801e69:	e8 5a 16 00 00       	call   8034c8 <sys_unlock_cons>
	return cnt;
  801e6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801e71:	c9                   	leave  
  801e72:	c3                   	ret    

00801e73 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  801e73:	55                   	push   %ebp
  801e74:	89 e5                	mov    %esp,%ebp
  801e76:	53                   	push   %ebx
  801e77:	83 ec 14             	sub    $0x14,%esp
  801e7a:	8b 45 10             	mov    0x10(%ebp),%eax
  801e7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801e80:	8b 45 14             	mov    0x14(%ebp),%eax
  801e83:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  801e86:	8b 45 18             	mov    0x18(%ebp),%eax
  801e89:	ba 00 00 00 00       	mov    $0x0,%edx
  801e8e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e91:	77 55                	ja     801ee8 <printnum+0x75>
  801e93:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  801e96:	72 05                	jb     801e9d <printnum+0x2a>
  801e98:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801e9b:	77 4b                	ja     801ee8 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  801e9d:	8b 45 1c             	mov    0x1c(%ebp),%eax
  801ea0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  801ea3:	8b 45 18             	mov    0x18(%ebp),%eax
  801ea6:	ba 00 00 00 00       	mov    $0x0,%edx
  801eab:	52                   	push   %edx
  801eac:	50                   	push   %eax
  801ead:	ff 75 f4             	pushl  -0xc(%ebp)
  801eb0:	ff 75 f0             	pushl  -0x10(%ebp)
  801eb3:	e8 28 22 00 00       	call   8040e0 <__udivdi3>
  801eb8:	83 c4 10             	add    $0x10,%esp
  801ebb:	83 ec 04             	sub    $0x4,%esp
  801ebe:	ff 75 20             	pushl  0x20(%ebp)
  801ec1:	53                   	push   %ebx
  801ec2:	ff 75 18             	pushl  0x18(%ebp)
  801ec5:	52                   	push   %edx
  801ec6:	50                   	push   %eax
  801ec7:	ff 75 0c             	pushl  0xc(%ebp)
  801eca:	ff 75 08             	pushl  0x8(%ebp)
  801ecd:	e8 a1 ff ff ff       	call   801e73 <printnum>
  801ed2:	83 c4 20             	add    $0x20,%esp
  801ed5:	eb 1a                	jmp    801ef1 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  801ed7:	83 ec 08             	sub    $0x8,%esp
  801eda:	ff 75 0c             	pushl  0xc(%ebp)
  801edd:	ff 75 20             	pushl  0x20(%ebp)
  801ee0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ee3:	ff d0                	call   *%eax
  801ee5:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  801ee8:	ff 4d 1c             	decl   0x1c(%ebp)
  801eeb:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  801eef:	7f e6                	jg     801ed7 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  801ef1:	8b 4d 18             	mov    0x18(%ebp),%ecx
  801ef4:	bb 00 00 00 00       	mov    $0x0,%ebx
  801ef9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801efc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801eff:	53                   	push   %ebx
  801f00:	51                   	push   %ecx
  801f01:	52                   	push   %edx
  801f02:	50                   	push   %eax
  801f03:	e8 e8 22 00 00       	call   8041f0 <__umoddi3>
  801f08:	83 c4 10             	add    $0x10,%esp
  801f0b:	05 f4 51 80 00       	add    $0x8051f4,%eax
  801f10:	8a 00                	mov    (%eax),%al
  801f12:	0f be c0             	movsbl %al,%eax
  801f15:	83 ec 08             	sub    $0x8,%esp
  801f18:	ff 75 0c             	pushl  0xc(%ebp)
  801f1b:	50                   	push   %eax
  801f1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f1f:	ff d0                	call   *%eax
  801f21:	83 c4 10             	add    $0x10,%esp
}
  801f24:	90                   	nop
  801f25:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801f28:	c9                   	leave  
  801f29:	c3                   	ret    

00801f2a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  801f2a:	55                   	push   %ebp
  801f2b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f2d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f31:	7e 1c                	jle    801f4f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  801f33:	8b 45 08             	mov    0x8(%ebp),%eax
  801f36:	8b 00                	mov    (%eax),%eax
  801f38:	8d 50 08             	lea    0x8(%eax),%edx
  801f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3e:	89 10                	mov    %edx,(%eax)
  801f40:	8b 45 08             	mov    0x8(%ebp),%eax
  801f43:	8b 00                	mov    (%eax),%eax
  801f45:	83 e8 08             	sub    $0x8,%eax
  801f48:	8b 50 04             	mov    0x4(%eax),%edx
  801f4b:	8b 00                	mov    (%eax),%eax
  801f4d:	eb 40                	jmp    801f8f <getuint+0x65>
	else if (lflag)
  801f4f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801f53:	74 1e                	je     801f73 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  801f55:	8b 45 08             	mov    0x8(%ebp),%eax
  801f58:	8b 00                	mov    (%eax),%eax
  801f5a:	8d 50 04             	lea    0x4(%eax),%edx
  801f5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f60:	89 10                	mov    %edx,(%eax)
  801f62:	8b 45 08             	mov    0x8(%ebp),%eax
  801f65:	8b 00                	mov    (%eax),%eax
  801f67:	83 e8 04             	sub    $0x4,%eax
  801f6a:	8b 00                	mov    (%eax),%eax
  801f6c:	ba 00 00 00 00       	mov    $0x0,%edx
  801f71:	eb 1c                	jmp    801f8f <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  801f73:	8b 45 08             	mov    0x8(%ebp),%eax
  801f76:	8b 00                	mov    (%eax),%eax
  801f78:	8d 50 04             	lea    0x4(%eax),%edx
  801f7b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7e:	89 10                	mov    %edx,(%eax)
  801f80:	8b 45 08             	mov    0x8(%ebp),%eax
  801f83:	8b 00                	mov    (%eax),%eax
  801f85:	83 e8 04             	sub    $0x4,%eax
  801f88:	8b 00                	mov    (%eax),%eax
  801f8a:	ba 00 00 00 00       	mov    $0x0,%edx
}
  801f8f:	5d                   	pop    %ebp
  801f90:	c3                   	ret    

00801f91 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  801f91:	55                   	push   %ebp
  801f92:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  801f94:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  801f98:	7e 1c                	jle    801fb6 <getint+0x25>
		return va_arg(*ap, long long);
  801f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9d:	8b 00                	mov    (%eax),%eax
  801f9f:	8d 50 08             	lea    0x8(%eax),%edx
  801fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa5:	89 10                	mov    %edx,(%eax)
  801fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801faa:	8b 00                	mov    (%eax),%eax
  801fac:	83 e8 08             	sub    $0x8,%eax
  801faf:	8b 50 04             	mov    0x4(%eax),%edx
  801fb2:	8b 00                	mov    (%eax),%eax
  801fb4:	eb 38                	jmp    801fee <getint+0x5d>
	else if (lflag)
  801fb6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801fba:	74 1a                	je     801fd6 <getint+0x45>
		return va_arg(*ap, long);
  801fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbf:	8b 00                	mov    (%eax),%eax
  801fc1:	8d 50 04             	lea    0x4(%eax),%edx
  801fc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fc7:	89 10                	mov    %edx,(%eax)
  801fc9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcc:	8b 00                	mov    (%eax),%eax
  801fce:	83 e8 04             	sub    $0x4,%eax
  801fd1:	8b 00                	mov    (%eax),%eax
  801fd3:	99                   	cltd   
  801fd4:	eb 18                	jmp    801fee <getint+0x5d>
	else
		return va_arg(*ap, int);
  801fd6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd9:	8b 00                	mov    (%eax),%eax
  801fdb:	8d 50 04             	lea    0x4(%eax),%edx
  801fde:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe1:	89 10                	mov    %edx,(%eax)
  801fe3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fe6:	8b 00                	mov    (%eax),%eax
  801fe8:	83 e8 04             	sub    $0x4,%eax
  801feb:	8b 00                	mov    (%eax),%eax
  801fed:	99                   	cltd   
}
  801fee:	5d                   	pop    %ebp
  801fef:	c3                   	ret    

00801ff0 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  801ff0:	55                   	push   %ebp
  801ff1:	89 e5                	mov    %esp,%ebp
  801ff3:	56                   	push   %esi
  801ff4:	53                   	push   %ebx
  801ff5:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  801ff8:	eb 17                	jmp    802011 <vprintfmt+0x21>
			if (ch == '\0')
  801ffa:	85 db                	test   %ebx,%ebx
  801ffc:	0f 84 c1 03 00 00    	je     8023c3 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  802002:	83 ec 08             	sub    $0x8,%esp
  802005:	ff 75 0c             	pushl  0xc(%ebp)
  802008:	53                   	push   %ebx
  802009:	8b 45 08             	mov    0x8(%ebp),%eax
  80200c:	ff d0                	call   *%eax
  80200e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  802011:	8b 45 10             	mov    0x10(%ebp),%eax
  802014:	8d 50 01             	lea    0x1(%eax),%edx
  802017:	89 55 10             	mov    %edx,0x10(%ebp)
  80201a:	8a 00                	mov    (%eax),%al
  80201c:	0f b6 d8             	movzbl %al,%ebx
  80201f:	83 fb 25             	cmp    $0x25,%ebx
  802022:	75 d6                	jne    801ffa <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  802024:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  802028:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  80202f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  802036:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  80203d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  802044:	8b 45 10             	mov    0x10(%ebp),%eax
  802047:	8d 50 01             	lea    0x1(%eax),%edx
  80204a:	89 55 10             	mov    %edx,0x10(%ebp)
  80204d:	8a 00                	mov    (%eax),%al
  80204f:	0f b6 d8             	movzbl %al,%ebx
  802052:	8d 43 dd             	lea    -0x23(%ebx),%eax
  802055:	83 f8 5b             	cmp    $0x5b,%eax
  802058:	0f 87 3d 03 00 00    	ja     80239b <vprintfmt+0x3ab>
  80205e:	8b 04 85 18 52 80 00 	mov    0x805218(,%eax,4),%eax
  802065:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  802067:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  80206b:	eb d7                	jmp    802044 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  80206d:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  802071:	eb d1                	jmp    802044 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  802073:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  80207a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80207d:	89 d0                	mov    %edx,%eax
  80207f:	c1 e0 02             	shl    $0x2,%eax
  802082:	01 d0                	add    %edx,%eax
  802084:	01 c0                	add    %eax,%eax
  802086:	01 d8                	add    %ebx,%eax
  802088:	83 e8 30             	sub    $0x30,%eax
  80208b:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  80208e:	8b 45 10             	mov    0x10(%ebp),%eax
  802091:	8a 00                	mov    (%eax),%al
  802093:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  802096:	83 fb 2f             	cmp    $0x2f,%ebx
  802099:	7e 3e                	jle    8020d9 <vprintfmt+0xe9>
  80209b:	83 fb 39             	cmp    $0x39,%ebx
  80209e:	7f 39                	jg     8020d9 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  8020a0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  8020a3:	eb d5                	jmp    80207a <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  8020a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8020a8:	83 c0 04             	add    $0x4,%eax
  8020ab:	89 45 14             	mov    %eax,0x14(%ebp)
  8020ae:	8b 45 14             	mov    0x14(%ebp),%eax
  8020b1:	83 e8 04             	sub    $0x4,%eax
  8020b4:	8b 00                	mov    (%eax),%eax
  8020b6:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  8020b9:	eb 1f                	jmp    8020da <vprintfmt+0xea>

		case '.':
			if (width < 0)
  8020bb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020bf:	79 83                	jns    802044 <vprintfmt+0x54>
				width = 0;
  8020c1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  8020c8:	e9 77 ff ff ff       	jmp    802044 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  8020cd:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  8020d4:	e9 6b ff ff ff       	jmp    802044 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  8020d9:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  8020da:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8020de:	0f 89 60 ff ff ff    	jns    802044 <vprintfmt+0x54>
				width = precision, precision = -1;
  8020e4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8020ea:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  8020f1:	e9 4e ff ff ff       	jmp    802044 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  8020f6:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  8020f9:	e9 46 ff ff ff       	jmp    802044 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  8020fe:	8b 45 14             	mov    0x14(%ebp),%eax
  802101:	83 c0 04             	add    $0x4,%eax
  802104:	89 45 14             	mov    %eax,0x14(%ebp)
  802107:	8b 45 14             	mov    0x14(%ebp),%eax
  80210a:	83 e8 04             	sub    $0x4,%eax
  80210d:	8b 00                	mov    (%eax),%eax
  80210f:	83 ec 08             	sub    $0x8,%esp
  802112:	ff 75 0c             	pushl  0xc(%ebp)
  802115:	50                   	push   %eax
  802116:	8b 45 08             	mov    0x8(%ebp),%eax
  802119:	ff d0                	call   *%eax
  80211b:	83 c4 10             	add    $0x10,%esp
			break;
  80211e:	e9 9b 02 00 00       	jmp    8023be <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  802123:	8b 45 14             	mov    0x14(%ebp),%eax
  802126:	83 c0 04             	add    $0x4,%eax
  802129:	89 45 14             	mov    %eax,0x14(%ebp)
  80212c:	8b 45 14             	mov    0x14(%ebp),%eax
  80212f:	83 e8 04             	sub    $0x4,%eax
  802132:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  802134:	85 db                	test   %ebx,%ebx
  802136:	79 02                	jns    80213a <vprintfmt+0x14a>
				err = -err;
  802138:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80213a:	83 fb 64             	cmp    $0x64,%ebx
  80213d:	7f 0b                	jg     80214a <vprintfmt+0x15a>
  80213f:	8b 34 9d 60 50 80 00 	mov    0x805060(,%ebx,4),%esi
  802146:	85 f6                	test   %esi,%esi
  802148:	75 19                	jne    802163 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80214a:	53                   	push   %ebx
  80214b:	68 05 52 80 00       	push   $0x805205
  802150:	ff 75 0c             	pushl  0xc(%ebp)
  802153:	ff 75 08             	pushl  0x8(%ebp)
  802156:	e8 70 02 00 00       	call   8023cb <printfmt>
  80215b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80215e:	e9 5b 02 00 00       	jmp    8023be <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  802163:	56                   	push   %esi
  802164:	68 0e 52 80 00       	push   $0x80520e
  802169:	ff 75 0c             	pushl  0xc(%ebp)
  80216c:	ff 75 08             	pushl  0x8(%ebp)
  80216f:	e8 57 02 00 00       	call   8023cb <printfmt>
  802174:	83 c4 10             	add    $0x10,%esp
			break;
  802177:	e9 42 02 00 00       	jmp    8023be <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80217c:	8b 45 14             	mov    0x14(%ebp),%eax
  80217f:	83 c0 04             	add    $0x4,%eax
  802182:	89 45 14             	mov    %eax,0x14(%ebp)
  802185:	8b 45 14             	mov    0x14(%ebp),%eax
  802188:	83 e8 04             	sub    $0x4,%eax
  80218b:	8b 30                	mov    (%eax),%esi
  80218d:	85 f6                	test   %esi,%esi
  80218f:	75 05                	jne    802196 <vprintfmt+0x1a6>
				p = "(null)";
  802191:	be 11 52 80 00       	mov    $0x805211,%esi
			if (width > 0 && padc != '-')
  802196:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80219a:	7e 6d                	jle    802209 <vprintfmt+0x219>
  80219c:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8021a0:	74 67                	je     802209 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8021a2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021a5:	83 ec 08             	sub    $0x8,%esp
  8021a8:	50                   	push   %eax
  8021a9:	56                   	push   %esi
  8021aa:	e8 1e 03 00 00       	call   8024cd <strnlen>
  8021af:	83 c4 10             	add    $0x10,%esp
  8021b2:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8021b5:	eb 16                	jmp    8021cd <vprintfmt+0x1dd>
					putch(padc, putdat);
  8021b7:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8021bb:	83 ec 08             	sub    $0x8,%esp
  8021be:	ff 75 0c             	pushl  0xc(%ebp)
  8021c1:	50                   	push   %eax
  8021c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8021c5:	ff d0                	call   *%eax
  8021c7:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8021ca:	ff 4d e4             	decl   -0x1c(%ebp)
  8021cd:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8021d1:	7f e4                	jg     8021b7 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8021d3:	eb 34                	jmp    802209 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8021d5:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8021d9:	74 1c                	je     8021f7 <vprintfmt+0x207>
  8021db:	83 fb 1f             	cmp    $0x1f,%ebx
  8021de:	7e 05                	jle    8021e5 <vprintfmt+0x1f5>
  8021e0:	83 fb 7e             	cmp    $0x7e,%ebx
  8021e3:	7e 12                	jle    8021f7 <vprintfmt+0x207>
					putch('?', putdat);
  8021e5:	83 ec 08             	sub    $0x8,%esp
  8021e8:	ff 75 0c             	pushl  0xc(%ebp)
  8021eb:	6a 3f                	push   $0x3f
  8021ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8021f0:	ff d0                	call   *%eax
  8021f2:	83 c4 10             	add    $0x10,%esp
  8021f5:	eb 0f                	jmp    802206 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8021f7:	83 ec 08             	sub    $0x8,%esp
  8021fa:	ff 75 0c             	pushl  0xc(%ebp)
  8021fd:	53                   	push   %ebx
  8021fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802201:	ff d0                	call   *%eax
  802203:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  802206:	ff 4d e4             	decl   -0x1c(%ebp)
  802209:	89 f0                	mov    %esi,%eax
  80220b:	8d 70 01             	lea    0x1(%eax),%esi
  80220e:	8a 00                	mov    (%eax),%al
  802210:	0f be d8             	movsbl %al,%ebx
  802213:	85 db                	test   %ebx,%ebx
  802215:	74 24                	je     80223b <vprintfmt+0x24b>
  802217:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80221b:	78 b8                	js     8021d5 <vprintfmt+0x1e5>
  80221d:	ff 4d e0             	decl   -0x20(%ebp)
  802220:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  802224:	79 af                	jns    8021d5 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802226:	eb 13                	jmp    80223b <vprintfmt+0x24b>
				putch(' ', putdat);
  802228:	83 ec 08             	sub    $0x8,%esp
  80222b:	ff 75 0c             	pushl  0xc(%ebp)
  80222e:	6a 20                	push   $0x20
  802230:	8b 45 08             	mov    0x8(%ebp),%eax
  802233:	ff d0                	call   *%eax
  802235:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  802238:	ff 4d e4             	decl   -0x1c(%ebp)
  80223b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80223f:	7f e7                	jg     802228 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  802241:	e9 78 01 00 00       	jmp    8023be <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  802246:	83 ec 08             	sub    $0x8,%esp
  802249:	ff 75 e8             	pushl  -0x18(%ebp)
  80224c:	8d 45 14             	lea    0x14(%ebp),%eax
  80224f:	50                   	push   %eax
  802250:	e8 3c fd ff ff       	call   801f91 <getint>
  802255:	83 c4 10             	add    $0x10,%esp
  802258:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80225b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80225e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802261:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802264:	85 d2                	test   %edx,%edx
  802266:	79 23                	jns    80228b <vprintfmt+0x29b>
				putch('-', putdat);
  802268:	83 ec 08             	sub    $0x8,%esp
  80226b:	ff 75 0c             	pushl  0xc(%ebp)
  80226e:	6a 2d                	push   $0x2d
  802270:	8b 45 08             	mov    0x8(%ebp),%eax
  802273:	ff d0                	call   *%eax
  802275:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  802278:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80227b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80227e:	f7 d8                	neg    %eax
  802280:	83 d2 00             	adc    $0x0,%edx
  802283:	f7 da                	neg    %edx
  802285:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802288:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80228b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  802292:	e9 bc 00 00 00       	jmp    802353 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  802297:	83 ec 08             	sub    $0x8,%esp
  80229a:	ff 75 e8             	pushl  -0x18(%ebp)
  80229d:	8d 45 14             	lea    0x14(%ebp),%eax
  8022a0:	50                   	push   %eax
  8022a1:	e8 84 fc ff ff       	call   801f2a <getuint>
  8022a6:	83 c4 10             	add    $0x10,%esp
  8022a9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022ac:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8022af:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8022b6:	e9 98 00 00 00       	jmp    802353 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8022bb:	83 ec 08             	sub    $0x8,%esp
  8022be:	ff 75 0c             	pushl  0xc(%ebp)
  8022c1:	6a 58                	push   $0x58
  8022c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c6:	ff d0                	call   *%eax
  8022c8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022cb:	83 ec 08             	sub    $0x8,%esp
  8022ce:	ff 75 0c             	pushl  0xc(%ebp)
  8022d1:	6a 58                	push   $0x58
  8022d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022d6:	ff d0                	call   *%eax
  8022d8:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8022db:	83 ec 08             	sub    $0x8,%esp
  8022de:	ff 75 0c             	pushl  0xc(%ebp)
  8022e1:	6a 58                	push   $0x58
  8022e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e6:	ff d0                	call   *%eax
  8022e8:	83 c4 10             	add    $0x10,%esp
			break;
  8022eb:	e9 ce 00 00 00       	jmp    8023be <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8022f0:	83 ec 08             	sub    $0x8,%esp
  8022f3:	ff 75 0c             	pushl  0xc(%ebp)
  8022f6:	6a 30                	push   $0x30
  8022f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022fb:	ff d0                	call   *%eax
  8022fd:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  802300:	83 ec 08             	sub    $0x8,%esp
  802303:	ff 75 0c             	pushl  0xc(%ebp)
  802306:	6a 78                	push   $0x78
  802308:	8b 45 08             	mov    0x8(%ebp),%eax
  80230b:	ff d0                	call   *%eax
  80230d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  802310:	8b 45 14             	mov    0x14(%ebp),%eax
  802313:	83 c0 04             	add    $0x4,%eax
  802316:	89 45 14             	mov    %eax,0x14(%ebp)
  802319:	8b 45 14             	mov    0x14(%ebp),%eax
  80231c:	83 e8 04             	sub    $0x4,%eax
  80231f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  802321:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802324:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80232b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  802332:	eb 1f                	jmp    802353 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  802334:	83 ec 08             	sub    $0x8,%esp
  802337:	ff 75 e8             	pushl  -0x18(%ebp)
  80233a:	8d 45 14             	lea    0x14(%ebp),%eax
  80233d:	50                   	push   %eax
  80233e:	e8 e7 fb ff ff       	call   801f2a <getuint>
  802343:	83 c4 10             	add    $0x10,%esp
  802346:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802349:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80234c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  802353:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  802357:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80235a:	83 ec 04             	sub    $0x4,%esp
  80235d:	52                   	push   %edx
  80235e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802361:	50                   	push   %eax
  802362:	ff 75 f4             	pushl  -0xc(%ebp)
  802365:	ff 75 f0             	pushl  -0x10(%ebp)
  802368:	ff 75 0c             	pushl  0xc(%ebp)
  80236b:	ff 75 08             	pushl  0x8(%ebp)
  80236e:	e8 00 fb ff ff       	call   801e73 <printnum>
  802373:	83 c4 20             	add    $0x20,%esp
			break;
  802376:	eb 46                	jmp    8023be <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  802378:	83 ec 08             	sub    $0x8,%esp
  80237b:	ff 75 0c             	pushl  0xc(%ebp)
  80237e:	53                   	push   %ebx
  80237f:	8b 45 08             	mov    0x8(%ebp),%eax
  802382:	ff d0                	call   *%eax
  802384:	83 c4 10             	add    $0x10,%esp
			break;
  802387:	eb 35                	jmp    8023be <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  802389:	c6 05 40 62 94 00 00 	movb   $0x0,0x946240
			break;
  802390:	eb 2c                	jmp    8023be <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  802392:	c6 05 40 62 94 00 01 	movb   $0x1,0x946240
			break;
  802399:	eb 23                	jmp    8023be <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80239b:	83 ec 08             	sub    $0x8,%esp
  80239e:	ff 75 0c             	pushl  0xc(%ebp)
  8023a1:	6a 25                	push   $0x25
  8023a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023a6:	ff d0                	call   *%eax
  8023a8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8023ab:	ff 4d 10             	decl   0x10(%ebp)
  8023ae:	eb 03                	jmp    8023b3 <vprintfmt+0x3c3>
  8023b0:	ff 4d 10             	decl   0x10(%ebp)
  8023b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8023b6:	48                   	dec    %eax
  8023b7:	8a 00                	mov    (%eax),%al
  8023b9:	3c 25                	cmp    $0x25,%al
  8023bb:	75 f3                	jne    8023b0 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8023bd:	90                   	nop
		}
	}
  8023be:	e9 35 fc ff ff       	jmp    801ff8 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8023c3:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8023c4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8023c7:	5b                   	pop    %ebx
  8023c8:	5e                   	pop    %esi
  8023c9:	5d                   	pop    %ebp
  8023ca:	c3                   	ret    

008023cb <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
  8023ce:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8023d1:	8d 45 10             	lea    0x10(%ebp),%eax
  8023d4:	83 c0 04             	add    $0x4,%eax
  8023d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8023da:	8b 45 10             	mov    0x10(%ebp),%eax
  8023dd:	ff 75 f4             	pushl  -0xc(%ebp)
  8023e0:	50                   	push   %eax
  8023e1:	ff 75 0c             	pushl  0xc(%ebp)
  8023e4:	ff 75 08             	pushl  0x8(%ebp)
  8023e7:	e8 04 fc ff ff       	call   801ff0 <vprintfmt>
  8023ec:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8023ef:	90                   	nop
  8023f0:	c9                   	leave  
  8023f1:	c3                   	ret    

008023f2 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8023f2:	55                   	push   %ebp
  8023f3:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8023f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8023f8:	8b 40 08             	mov    0x8(%eax),%eax
  8023fb:	8d 50 01             	lea    0x1(%eax),%edx
  8023fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  802401:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  802404:	8b 45 0c             	mov    0xc(%ebp),%eax
  802407:	8b 10                	mov    (%eax),%edx
  802409:	8b 45 0c             	mov    0xc(%ebp),%eax
  80240c:	8b 40 04             	mov    0x4(%eax),%eax
  80240f:	39 c2                	cmp    %eax,%edx
  802411:	73 12                	jae    802425 <sprintputch+0x33>
		*b->buf++ = ch;
  802413:	8b 45 0c             	mov    0xc(%ebp),%eax
  802416:	8b 00                	mov    (%eax),%eax
  802418:	8d 48 01             	lea    0x1(%eax),%ecx
  80241b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241e:	89 0a                	mov    %ecx,(%edx)
  802420:	8b 55 08             	mov    0x8(%ebp),%edx
  802423:	88 10                	mov    %dl,(%eax)
}
  802425:	90                   	nop
  802426:	5d                   	pop    %ebp
  802427:	c3                   	ret    

00802428 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  802428:	55                   	push   %ebp
  802429:	89 e5                	mov    %esp,%ebp
  80242b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80242e:	8b 45 08             	mov    0x8(%ebp),%eax
  802431:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802434:	8b 45 0c             	mov    0xc(%ebp),%eax
  802437:	8d 50 ff             	lea    -0x1(%eax),%edx
  80243a:	8b 45 08             	mov    0x8(%ebp),%eax
  80243d:	01 d0                	add    %edx,%eax
  80243f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802442:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  802449:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80244d:	74 06                	je     802455 <vsnprintf+0x2d>
  80244f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802453:	7f 07                	jg     80245c <vsnprintf+0x34>
		return -E_INVAL;
  802455:	b8 03 00 00 00       	mov    $0x3,%eax
  80245a:	eb 20                	jmp    80247c <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80245c:	ff 75 14             	pushl  0x14(%ebp)
  80245f:	ff 75 10             	pushl  0x10(%ebp)
  802462:	8d 45 ec             	lea    -0x14(%ebp),%eax
  802465:	50                   	push   %eax
  802466:	68 f2 23 80 00       	push   $0x8023f2
  80246b:	e8 80 fb ff ff       	call   801ff0 <vprintfmt>
  802470:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  802473:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802476:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  802479:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80247c:	c9                   	leave  
  80247d:	c3                   	ret    

0080247e <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80247e:	55                   	push   %ebp
  80247f:	89 e5                	mov    %esp,%ebp
  802481:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  802484:	8d 45 10             	lea    0x10(%ebp),%eax
  802487:	83 c0 04             	add    $0x4,%eax
  80248a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80248d:	8b 45 10             	mov    0x10(%ebp),%eax
  802490:	ff 75 f4             	pushl  -0xc(%ebp)
  802493:	50                   	push   %eax
  802494:	ff 75 0c             	pushl  0xc(%ebp)
  802497:	ff 75 08             	pushl  0x8(%ebp)
  80249a:	e8 89 ff ff ff       	call   802428 <vsnprintf>
  80249f:	83 c4 10             	add    $0x10,%esp
  8024a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8024a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024a8:	c9                   	leave  
  8024a9:	c3                   	ret    

008024aa <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8024aa:	55                   	push   %ebp
  8024ab:	89 e5                	mov    %esp,%ebp
  8024ad:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8024b0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024b7:	eb 06                	jmp    8024bf <strlen+0x15>
		n++;
  8024b9:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8024bc:	ff 45 08             	incl   0x8(%ebp)
  8024bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c2:	8a 00                	mov    (%eax),%al
  8024c4:	84 c0                	test   %al,%al
  8024c6:	75 f1                	jne    8024b9 <strlen+0xf>
		n++;
	return n;
  8024c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024cb:	c9                   	leave  
  8024cc:	c3                   	ret    

008024cd <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8024cd:	55                   	push   %ebp
  8024ce:	89 e5                	mov    %esp,%ebp
  8024d0:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024d3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8024da:	eb 09                	jmp    8024e5 <strnlen+0x18>
		n++;
  8024dc:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8024df:	ff 45 08             	incl   0x8(%ebp)
  8024e2:	ff 4d 0c             	decl   0xc(%ebp)
  8024e5:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024e9:	74 09                	je     8024f4 <strnlen+0x27>
  8024eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ee:	8a 00                	mov    (%eax),%al
  8024f0:	84 c0                	test   %al,%al
  8024f2:	75 e8                	jne    8024dc <strnlen+0xf>
		n++;
	return n;
  8024f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8024f7:	c9                   	leave  
  8024f8:	c3                   	ret    

008024f9 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8024f9:	55                   	push   %ebp
  8024fa:	89 e5                	mov    %esp,%ebp
  8024fc:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8024ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802502:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  802505:	90                   	nop
  802506:	8b 45 08             	mov    0x8(%ebp),%eax
  802509:	8d 50 01             	lea    0x1(%eax),%edx
  80250c:	89 55 08             	mov    %edx,0x8(%ebp)
  80250f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802512:	8d 4a 01             	lea    0x1(%edx),%ecx
  802515:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  802518:	8a 12                	mov    (%edx),%dl
  80251a:	88 10                	mov    %dl,(%eax)
  80251c:	8a 00                	mov    (%eax),%al
  80251e:	84 c0                	test   %al,%al
  802520:	75 e4                	jne    802506 <strcpy+0xd>
		/* do nothing */;
	return ret;
  802522:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  802525:	c9                   	leave  
  802526:	c3                   	ret    

00802527 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  802527:	55                   	push   %ebp
  802528:	89 e5                	mov    %esp,%ebp
  80252a:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80252d:	8b 45 08             	mov    0x8(%ebp),%eax
  802530:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  802533:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80253a:	eb 1f                	jmp    80255b <strncpy+0x34>
		*dst++ = *src;
  80253c:	8b 45 08             	mov    0x8(%ebp),%eax
  80253f:	8d 50 01             	lea    0x1(%eax),%edx
  802542:	89 55 08             	mov    %edx,0x8(%ebp)
  802545:	8b 55 0c             	mov    0xc(%ebp),%edx
  802548:	8a 12                	mov    (%edx),%dl
  80254a:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80254c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80254f:	8a 00                	mov    (%eax),%al
  802551:	84 c0                	test   %al,%al
  802553:	74 03                	je     802558 <strncpy+0x31>
			src++;
  802555:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  802558:	ff 45 fc             	incl   -0x4(%ebp)
  80255b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80255e:	3b 45 10             	cmp    0x10(%ebp),%eax
  802561:	72 d9                	jb     80253c <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  802563:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802566:	c9                   	leave  
  802567:	c3                   	ret    

00802568 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  802568:	55                   	push   %ebp
  802569:	89 e5                	mov    %esp,%ebp
  80256b:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80256e:	8b 45 08             	mov    0x8(%ebp),%eax
  802571:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  802574:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802578:	74 30                	je     8025aa <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80257a:	eb 16                	jmp    802592 <strlcpy+0x2a>
			*dst++ = *src++;
  80257c:	8b 45 08             	mov    0x8(%ebp),%eax
  80257f:	8d 50 01             	lea    0x1(%eax),%edx
  802582:	89 55 08             	mov    %edx,0x8(%ebp)
  802585:	8b 55 0c             	mov    0xc(%ebp),%edx
  802588:	8d 4a 01             	lea    0x1(%edx),%ecx
  80258b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80258e:	8a 12                	mov    (%edx),%dl
  802590:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  802592:	ff 4d 10             	decl   0x10(%ebp)
  802595:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802599:	74 09                	je     8025a4 <strlcpy+0x3c>
  80259b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259e:	8a 00                	mov    (%eax),%al
  8025a0:	84 c0                	test   %al,%al
  8025a2:	75 d8                	jne    80257c <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8025a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a7:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8025aa:	8b 55 08             	mov    0x8(%ebp),%edx
  8025ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8025b0:	29 c2                	sub    %eax,%edx
  8025b2:	89 d0                	mov    %edx,%eax
}
  8025b4:	c9                   	leave  
  8025b5:	c3                   	ret    

008025b6 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8025b6:	55                   	push   %ebp
  8025b7:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8025b9:	eb 06                	jmp    8025c1 <strcmp+0xb>
		p++, q++;
  8025bb:	ff 45 08             	incl   0x8(%ebp)
  8025be:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8025c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c4:	8a 00                	mov    (%eax),%al
  8025c6:	84 c0                	test   %al,%al
  8025c8:	74 0e                	je     8025d8 <strcmp+0x22>
  8025ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8025cd:	8a 10                	mov    (%eax),%dl
  8025cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025d2:	8a 00                	mov    (%eax),%al
  8025d4:	38 c2                	cmp    %al,%dl
  8025d6:	74 e3                	je     8025bb <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8025d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025db:	8a 00                	mov    (%eax),%al
  8025dd:	0f b6 d0             	movzbl %al,%edx
  8025e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025e3:	8a 00                	mov    (%eax),%al
  8025e5:	0f b6 c0             	movzbl %al,%eax
  8025e8:	29 c2                	sub    %eax,%edx
  8025ea:	89 d0                	mov    %edx,%eax
}
  8025ec:	5d                   	pop    %ebp
  8025ed:	c3                   	ret    

008025ee <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8025ee:	55                   	push   %ebp
  8025ef:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8025f1:	eb 09                	jmp    8025fc <strncmp+0xe>
		n--, p++, q++;
  8025f3:	ff 4d 10             	decl   0x10(%ebp)
  8025f6:	ff 45 08             	incl   0x8(%ebp)
  8025f9:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8025fc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802600:	74 17                	je     802619 <strncmp+0x2b>
  802602:	8b 45 08             	mov    0x8(%ebp),%eax
  802605:	8a 00                	mov    (%eax),%al
  802607:	84 c0                	test   %al,%al
  802609:	74 0e                	je     802619 <strncmp+0x2b>
  80260b:	8b 45 08             	mov    0x8(%ebp),%eax
  80260e:	8a 10                	mov    (%eax),%dl
  802610:	8b 45 0c             	mov    0xc(%ebp),%eax
  802613:	8a 00                	mov    (%eax),%al
  802615:	38 c2                	cmp    %al,%dl
  802617:	74 da                	je     8025f3 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  802619:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80261d:	75 07                	jne    802626 <strncmp+0x38>
		return 0;
  80261f:	b8 00 00 00 00       	mov    $0x0,%eax
  802624:	eb 14                	jmp    80263a <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  802626:	8b 45 08             	mov    0x8(%ebp),%eax
  802629:	8a 00                	mov    (%eax),%al
  80262b:	0f b6 d0             	movzbl %al,%edx
  80262e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802631:	8a 00                	mov    (%eax),%al
  802633:	0f b6 c0             	movzbl %al,%eax
  802636:	29 c2                	sub    %eax,%edx
  802638:	89 d0                	mov    %edx,%eax
}
  80263a:	5d                   	pop    %ebp
  80263b:	c3                   	ret    

0080263c <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80263c:	55                   	push   %ebp
  80263d:	89 e5                	mov    %esp,%ebp
  80263f:	83 ec 04             	sub    $0x4,%esp
  802642:	8b 45 0c             	mov    0xc(%ebp),%eax
  802645:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802648:	eb 12                	jmp    80265c <strchr+0x20>
		if (*s == c)
  80264a:	8b 45 08             	mov    0x8(%ebp),%eax
  80264d:	8a 00                	mov    (%eax),%al
  80264f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802652:	75 05                	jne    802659 <strchr+0x1d>
			return (char *) s;
  802654:	8b 45 08             	mov    0x8(%ebp),%eax
  802657:	eb 11                	jmp    80266a <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  802659:	ff 45 08             	incl   0x8(%ebp)
  80265c:	8b 45 08             	mov    0x8(%ebp),%eax
  80265f:	8a 00                	mov    (%eax),%al
  802661:	84 c0                	test   %al,%al
  802663:	75 e5                	jne    80264a <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  802665:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80266a:	c9                   	leave  
  80266b:	c3                   	ret    

0080266c <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80266c:	55                   	push   %ebp
  80266d:	89 e5                	mov    %esp,%ebp
  80266f:	83 ec 04             	sub    $0x4,%esp
  802672:	8b 45 0c             	mov    0xc(%ebp),%eax
  802675:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  802678:	eb 0d                	jmp    802687 <strfind+0x1b>
		if (*s == c)
  80267a:	8b 45 08             	mov    0x8(%ebp),%eax
  80267d:	8a 00                	mov    (%eax),%al
  80267f:	3a 45 fc             	cmp    -0x4(%ebp),%al
  802682:	74 0e                	je     802692 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  802684:	ff 45 08             	incl   0x8(%ebp)
  802687:	8b 45 08             	mov    0x8(%ebp),%eax
  80268a:	8a 00                	mov    (%eax),%al
  80268c:	84 c0                	test   %al,%al
  80268e:	75 ea                	jne    80267a <strfind+0xe>
  802690:	eb 01                	jmp    802693 <strfind+0x27>
		if (*s == c)
			break;
  802692:	90                   	nop
	return (char *) s;
  802693:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802696:	c9                   	leave  
  802697:	c3                   	ret    

00802698 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  802698:	55                   	push   %ebp
  802699:	89 e5                	mov    %esp,%ebp
  80269b:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80269e:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8026a4:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8026a8:	76 63                	jbe    80270d <memset+0x75>
		uint64 data_block = c;
  8026aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026ad:	99                   	cltd   
  8026ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8026b1:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8026b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026ba:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8026be:	c1 e0 08             	shl    $0x8,%eax
  8026c1:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026c4:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8026c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026ca:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026cd:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8026d1:	c1 e0 10             	shl    $0x10,%eax
  8026d4:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026d7:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8026da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026e0:	89 c2                	mov    %eax,%edx
  8026e2:	b8 00 00 00 00       	mov    $0x0,%eax
  8026e7:	09 45 f0             	or     %eax,-0x10(%ebp)
  8026ea:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8026ed:	eb 18                	jmp    802707 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8026ef:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8026f2:	8d 41 08             	lea    0x8(%ecx),%eax
  8026f5:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8026f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8026fb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8026fe:	89 01                	mov    %eax,(%ecx)
  802700:	89 51 04             	mov    %edx,0x4(%ecx)
  802703:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  802707:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80270b:	77 e2                	ja     8026ef <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80270d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802711:	74 23                	je     802736 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  802713:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802716:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  802719:	eb 0e                	jmp    802729 <memset+0x91>
			*p8++ = (uint8)c;
  80271b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80271e:	8d 50 01             	lea    0x1(%eax),%edx
  802721:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802724:	8b 55 0c             	mov    0xc(%ebp),%edx
  802727:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  802729:	8b 45 10             	mov    0x10(%ebp),%eax
  80272c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80272f:	89 55 10             	mov    %edx,0x10(%ebp)
  802732:	85 c0                	test   %eax,%eax
  802734:	75 e5                	jne    80271b <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  802736:	8b 45 08             	mov    0x8(%ebp),%eax
}
  802739:	c9                   	leave  
  80273a:	c3                   	ret    

0080273b <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80273b:	55                   	push   %ebp
  80273c:	89 e5                	mov    %esp,%ebp
  80273e:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  802741:	8b 45 0c             	mov    0xc(%ebp),%eax
  802744:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  802747:	8b 45 08             	mov    0x8(%ebp),%eax
  80274a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80274d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802751:	76 24                	jbe    802777 <memcpy+0x3c>
		while(n >= 8){
  802753:	eb 1c                	jmp    802771 <memcpy+0x36>
			*d64 = *s64;
  802755:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802758:	8b 50 04             	mov    0x4(%eax),%edx
  80275b:	8b 00                	mov    (%eax),%eax
  80275d:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802760:	89 01                	mov    %eax,(%ecx)
  802762:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  802765:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  802769:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80276d:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  802771:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  802775:	77 de                	ja     802755 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  802777:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80277b:	74 31                	je     8027ae <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80277d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802780:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  802783:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802786:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  802789:	eb 16                	jmp    8027a1 <memcpy+0x66>
			*d8++ = *s8++;
  80278b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80278e:	8d 50 01             	lea    0x1(%eax),%edx
  802791:	89 55 f0             	mov    %edx,-0x10(%ebp)
  802794:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802797:	8d 4a 01             	lea    0x1(%edx),%ecx
  80279a:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80279d:	8a 12                	mov    (%edx),%dl
  80279f:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8027a1:	8b 45 10             	mov    0x10(%ebp),%eax
  8027a4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027a7:	89 55 10             	mov    %edx,0x10(%ebp)
  8027aa:	85 c0                	test   %eax,%eax
  8027ac:	75 dd                	jne    80278b <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8027ae:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8027b1:	c9                   	leave  
  8027b2:	c3                   	ret    

008027b3 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8027b3:	55                   	push   %ebp
  8027b4:	89 e5                	mov    %esp,%ebp
  8027b6:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8027b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8027bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8027bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8027c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027cb:	73 50                	jae    80281d <memmove+0x6a>
  8027cd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8027d0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d3:	01 d0                	add    %edx,%eax
  8027d5:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8027d8:	76 43                	jbe    80281d <memmove+0x6a>
		s += n;
  8027da:	8b 45 10             	mov    0x10(%ebp),%eax
  8027dd:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8027e0:	8b 45 10             	mov    0x10(%ebp),%eax
  8027e3:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8027e6:	eb 10                	jmp    8027f8 <memmove+0x45>
			*--d = *--s;
  8027e8:	ff 4d f8             	decl   -0x8(%ebp)
  8027eb:	ff 4d fc             	decl   -0x4(%ebp)
  8027ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027f1:	8a 10                	mov    (%eax),%dl
  8027f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8027f6:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8027f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8027fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8027fe:	89 55 10             	mov    %edx,0x10(%ebp)
  802801:	85 c0                	test   %eax,%eax
  802803:	75 e3                	jne    8027e8 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  802805:	eb 23                	jmp    80282a <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  802807:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80280a:	8d 50 01             	lea    0x1(%eax),%edx
  80280d:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802810:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802813:	8d 4a 01             	lea    0x1(%edx),%ecx
  802816:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  802819:	8a 12                	mov    (%edx),%dl
  80281b:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80281d:	8b 45 10             	mov    0x10(%ebp),%eax
  802820:	8d 50 ff             	lea    -0x1(%eax),%edx
  802823:	89 55 10             	mov    %edx,0x10(%ebp)
  802826:	85 c0                	test   %eax,%eax
  802828:	75 dd                	jne    802807 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80282a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80282d:	c9                   	leave  
  80282e:	c3                   	ret    

0080282f <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80282f:	55                   	push   %ebp
  802830:	89 e5                	mov    %esp,%ebp
  802832:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  802835:	8b 45 08             	mov    0x8(%ebp),%eax
  802838:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80283b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80283e:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  802841:	eb 2a                	jmp    80286d <memcmp+0x3e>
		if (*s1 != *s2)
  802843:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802846:	8a 10                	mov    (%eax),%dl
  802848:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80284b:	8a 00                	mov    (%eax),%al
  80284d:	38 c2                	cmp    %al,%dl
  80284f:	74 16                	je     802867 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  802851:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802854:	8a 00                	mov    (%eax),%al
  802856:	0f b6 d0             	movzbl %al,%edx
  802859:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80285c:	8a 00                	mov    (%eax),%al
  80285e:	0f b6 c0             	movzbl %al,%eax
  802861:	29 c2                	sub    %eax,%edx
  802863:	89 d0                	mov    %edx,%eax
  802865:	eb 18                	jmp    80287f <memcmp+0x50>
		s1++, s2++;
  802867:	ff 45 fc             	incl   -0x4(%ebp)
  80286a:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80286d:	8b 45 10             	mov    0x10(%ebp),%eax
  802870:	8d 50 ff             	lea    -0x1(%eax),%edx
  802873:	89 55 10             	mov    %edx,0x10(%ebp)
  802876:	85 c0                	test   %eax,%eax
  802878:	75 c9                	jne    802843 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80287a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80287f:	c9                   	leave  
  802880:	c3                   	ret    

00802881 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  802881:	55                   	push   %ebp
  802882:	89 e5                	mov    %esp,%ebp
  802884:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  802887:	8b 55 08             	mov    0x8(%ebp),%edx
  80288a:	8b 45 10             	mov    0x10(%ebp),%eax
  80288d:	01 d0                	add    %edx,%eax
  80288f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  802892:	eb 15                	jmp    8028a9 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  802894:	8b 45 08             	mov    0x8(%ebp),%eax
  802897:	8a 00                	mov    (%eax),%al
  802899:	0f b6 d0             	movzbl %al,%edx
  80289c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80289f:	0f b6 c0             	movzbl %al,%eax
  8028a2:	39 c2                	cmp    %eax,%edx
  8028a4:	74 0d                	je     8028b3 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8028a6:	ff 45 08             	incl   0x8(%ebp)
  8028a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ac:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8028af:	72 e3                	jb     802894 <memfind+0x13>
  8028b1:	eb 01                	jmp    8028b4 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8028b3:	90                   	nop
	return (void *) s;
  8028b4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8028b7:	c9                   	leave  
  8028b8:	c3                   	ret    

008028b9 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8028b9:	55                   	push   %ebp
  8028ba:	89 e5                	mov    %esp,%ebp
  8028bc:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8028bf:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8028c6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028cd:	eb 03                	jmp    8028d2 <strtol+0x19>
		s++;
  8028cf:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8028d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d5:	8a 00                	mov    (%eax),%al
  8028d7:	3c 20                	cmp    $0x20,%al
  8028d9:	74 f4                	je     8028cf <strtol+0x16>
  8028db:	8b 45 08             	mov    0x8(%ebp),%eax
  8028de:	8a 00                	mov    (%eax),%al
  8028e0:	3c 09                	cmp    $0x9,%al
  8028e2:	74 eb                	je     8028cf <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8028e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e7:	8a 00                	mov    (%eax),%al
  8028e9:	3c 2b                	cmp    $0x2b,%al
  8028eb:	75 05                	jne    8028f2 <strtol+0x39>
		s++;
  8028ed:	ff 45 08             	incl   0x8(%ebp)
  8028f0:	eb 13                	jmp    802905 <strtol+0x4c>
	else if (*s == '-')
  8028f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028f5:	8a 00                	mov    (%eax),%al
  8028f7:	3c 2d                	cmp    $0x2d,%al
  8028f9:	75 0a                	jne    802905 <strtol+0x4c>
		s++, neg = 1;
  8028fb:	ff 45 08             	incl   0x8(%ebp)
  8028fe:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  802905:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802909:	74 06                	je     802911 <strtol+0x58>
  80290b:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80290f:	75 20                	jne    802931 <strtol+0x78>
  802911:	8b 45 08             	mov    0x8(%ebp),%eax
  802914:	8a 00                	mov    (%eax),%al
  802916:	3c 30                	cmp    $0x30,%al
  802918:	75 17                	jne    802931 <strtol+0x78>
  80291a:	8b 45 08             	mov    0x8(%ebp),%eax
  80291d:	40                   	inc    %eax
  80291e:	8a 00                	mov    (%eax),%al
  802920:	3c 78                	cmp    $0x78,%al
  802922:	75 0d                	jne    802931 <strtol+0x78>
		s += 2, base = 16;
  802924:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  802928:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80292f:	eb 28                	jmp    802959 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  802931:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802935:	75 15                	jne    80294c <strtol+0x93>
  802937:	8b 45 08             	mov    0x8(%ebp),%eax
  80293a:	8a 00                	mov    (%eax),%al
  80293c:	3c 30                	cmp    $0x30,%al
  80293e:	75 0c                	jne    80294c <strtol+0x93>
		s++, base = 8;
  802940:	ff 45 08             	incl   0x8(%ebp)
  802943:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80294a:	eb 0d                	jmp    802959 <strtol+0xa0>
	else if (base == 0)
  80294c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  802950:	75 07                	jne    802959 <strtol+0xa0>
		base = 10;
  802952:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  802959:	8b 45 08             	mov    0x8(%ebp),%eax
  80295c:	8a 00                	mov    (%eax),%al
  80295e:	3c 2f                	cmp    $0x2f,%al
  802960:	7e 19                	jle    80297b <strtol+0xc2>
  802962:	8b 45 08             	mov    0x8(%ebp),%eax
  802965:	8a 00                	mov    (%eax),%al
  802967:	3c 39                	cmp    $0x39,%al
  802969:	7f 10                	jg     80297b <strtol+0xc2>
			dig = *s - '0';
  80296b:	8b 45 08             	mov    0x8(%ebp),%eax
  80296e:	8a 00                	mov    (%eax),%al
  802970:	0f be c0             	movsbl %al,%eax
  802973:	83 e8 30             	sub    $0x30,%eax
  802976:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802979:	eb 42                	jmp    8029bd <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80297b:	8b 45 08             	mov    0x8(%ebp),%eax
  80297e:	8a 00                	mov    (%eax),%al
  802980:	3c 60                	cmp    $0x60,%al
  802982:	7e 19                	jle    80299d <strtol+0xe4>
  802984:	8b 45 08             	mov    0x8(%ebp),%eax
  802987:	8a 00                	mov    (%eax),%al
  802989:	3c 7a                	cmp    $0x7a,%al
  80298b:	7f 10                	jg     80299d <strtol+0xe4>
			dig = *s - 'a' + 10;
  80298d:	8b 45 08             	mov    0x8(%ebp),%eax
  802990:	8a 00                	mov    (%eax),%al
  802992:	0f be c0             	movsbl %al,%eax
  802995:	83 e8 57             	sub    $0x57,%eax
  802998:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80299b:	eb 20                	jmp    8029bd <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80299d:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a0:	8a 00                	mov    (%eax),%al
  8029a2:	3c 40                	cmp    $0x40,%al
  8029a4:	7e 39                	jle    8029df <strtol+0x126>
  8029a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8029a9:	8a 00                	mov    (%eax),%al
  8029ab:	3c 5a                	cmp    $0x5a,%al
  8029ad:	7f 30                	jg     8029df <strtol+0x126>
			dig = *s - 'A' + 10;
  8029af:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b2:	8a 00                	mov    (%eax),%al
  8029b4:	0f be c0             	movsbl %al,%eax
  8029b7:	83 e8 37             	sub    $0x37,%eax
  8029ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8029bd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c0:	3b 45 10             	cmp    0x10(%ebp),%eax
  8029c3:	7d 19                	jge    8029de <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8029c5:	ff 45 08             	incl   0x8(%ebp)
  8029c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029cb:	0f af 45 10          	imul   0x10(%ebp),%eax
  8029cf:	89 c2                	mov    %eax,%edx
  8029d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029d4:	01 d0                	add    %edx,%eax
  8029d6:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8029d9:	e9 7b ff ff ff       	jmp    802959 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8029de:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8029df:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8029e3:	74 08                	je     8029ed <strtol+0x134>
		*endptr = (char *) s;
  8029e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8029e8:	8b 55 08             	mov    0x8(%ebp),%edx
  8029eb:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8029ed:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8029f1:	74 07                	je     8029fa <strtol+0x141>
  8029f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f6:	f7 d8                	neg    %eax
  8029f8:	eb 03                	jmp    8029fd <strtol+0x144>
  8029fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8029fd:	c9                   	leave  
  8029fe:	c3                   	ret    

008029ff <ltostr>:

void
ltostr(long value, char *str)
{
  8029ff:	55                   	push   %ebp
  802a00:	89 e5                	mov    %esp,%ebp
  802a02:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  802a05:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  802a0c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  802a13:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a17:	79 13                	jns    802a2c <ltostr+0x2d>
	{
		neg = 1;
  802a19:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  802a20:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a23:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  802a26:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  802a29:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  802a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2f:	b9 0a 00 00 00       	mov    $0xa,%ecx
  802a34:	99                   	cltd   
  802a35:	f7 f9                	idiv   %ecx
  802a37:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  802a3a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a3d:	8d 50 01             	lea    0x1(%eax),%edx
  802a40:	89 55 f8             	mov    %edx,-0x8(%ebp)
  802a43:	89 c2                	mov    %eax,%edx
  802a45:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a48:	01 d0                	add    %edx,%eax
  802a4a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a4d:	83 c2 30             	add    $0x30,%edx
  802a50:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  802a52:	8b 4d 08             	mov    0x8(%ebp),%ecx
  802a55:	b8 67 66 66 66       	mov    $0x66666667,%eax
  802a5a:	f7 e9                	imul   %ecx
  802a5c:	c1 fa 02             	sar    $0x2,%edx
  802a5f:	89 c8                	mov    %ecx,%eax
  802a61:	c1 f8 1f             	sar    $0x1f,%eax
  802a64:	29 c2                	sub    %eax,%edx
  802a66:	89 d0                	mov    %edx,%eax
  802a68:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  802a6b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a6f:	75 bb                	jne    802a2c <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  802a71:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  802a78:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a7b:	48                   	dec    %eax
  802a7c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  802a7f:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  802a83:	74 3d                	je     802ac2 <ltostr+0xc3>
		start = 1 ;
  802a85:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  802a8c:	eb 34                	jmp    802ac2 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  802a8e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a91:	8b 45 0c             	mov    0xc(%ebp),%eax
  802a94:	01 d0                	add    %edx,%eax
  802a96:	8a 00                	mov    (%eax),%al
  802a98:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  802a9b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802a9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa1:	01 c2                	add    %eax,%edx
  802aa3:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  802aa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  802aa9:	01 c8                	add    %ecx,%eax
  802aab:	8a 00                	mov    (%eax),%al
  802aad:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  802aaf:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ab2:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ab5:	01 c2                	add    %eax,%edx
  802ab7:	8a 45 eb             	mov    -0x15(%ebp),%al
  802aba:	88 02                	mov    %al,(%edx)
		start++ ;
  802abc:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  802abf:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  802ac2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ac5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802ac8:	7c c4                	jl     802a8e <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  802aca:	8b 55 f8             	mov    -0x8(%ebp),%edx
  802acd:	8b 45 0c             	mov    0xc(%ebp),%eax
  802ad0:	01 d0                	add    %edx,%eax
  802ad2:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  802ad5:	90                   	nop
  802ad6:	c9                   	leave  
  802ad7:	c3                   	ret    

00802ad8 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  802ad8:	55                   	push   %ebp
  802ad9:	89 e5                	mov    %esp,%ebp
  802adb:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  802ade:	ff 75 08             	pushl  0x8(%ebp)
  802ae1:	e8 c4 f9 ff ff       	call   8024aa <strlen>
  802ae6:	83 c4 04             	add    $0x4,%esp
  802ae9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  802aec:	ff 75 0c             	pushl  0xc(%ebp)
  802aef:	e8 b6 f9 ff ff       	call   8024aa <strlen>
  802af4:	83 c4 04             	add    $0x4,%esp
  802af7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  802afa:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  802b01:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802b08:	eb 17                	jmp    802b21 <strcconcat+0x49>
		final[s] = str1[s] ;
  802b0a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b0d:	8b 45 10             	mov    0x10(%ebp),%eax
  802b10:	01 c2                	add    %eax,%edx
  802b12:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802b15:	8b 45 08             	mov    0x8(%ebp),%eax
  802b18:	01 c8                	add    %ecx,%eax
  802b1a:	8a 00                	mov    (%eax),%al
  802b1c:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  802b1e:	ff 45 fc             	incl   -0x4(%ebp)
  802b21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b24:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802b27:	7c e1                	jl     802b0a <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  802b29:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  802b30:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  802b37:	eb 1f                	jmp    802b58 <strcconcat+0x80>
		final[s++] = str2[i] ;
  802b39:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b3c:	8d 50 01             	lea    0x1(%eax),%edx
  802b3f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  802b42:	89 c2                	mov    %eax,%edx
  802b44:	8b 45 10             	mov    0x10(%ebp),%eax
  802b47:	01 c2                	add    %eax,%edx
  802b49:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  802b4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802b4f:	01 c8                	add    %ecx,%eax
  802b51:	8a 00                	mov    (%eax),%al
  802b53:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  802b55:	ff 45 f8             	incl   -0x8(%ebp)
  802b58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802b5b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  802b5e:	7c d9                	jl     802b39 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  802b60:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802b63:	8b 45 10             	mov    0x10(%ebp),%eax
  802b66:	01 d0                	add    %edx,%eax
  802b68:	c6 00 00             	movb   $0x0,(%eax)
}
  802b6b:	90                   	nop
  802b6c:	c9                   	leave  
  802b6d:	c3                   	ret    

00802b6e <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  802b6e:	55                   	push   %ebp
  802b6f:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  802b71:	8b 45 14             	mov    0x14(%ebp),%eax
  802b74:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  802b7a:	8b 45 14             	mov    0x14(%ebp),%eax
  802b7d:	8b 00                	mov    (%eax),%eax
  802b7f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802b86:	8b 45 10             	mov    0x10(%ebp),%eax
  802b89:	01 d0                	add    %edx,%eax
  802b8b:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b91:	eb 0c                	jmp    802b9f <strsplit+0x31>
			*string++ = 0;
  802b93:	8b 45 08             	mov    0x8(%ebp),%eax
  802b96:	8d 50 01             	lea    0x1(%eax),%edx
  802b99:	89 55 08             	mov    %edx,0x8(%ebp)
  802b9c:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  802b9f:	8b 45 08             	mov    0x8(%ebp),%eax
  802ba2:	8a 00                	mov    (%eax),%al
  802ba4:	84 c0                	test   %al,%al
  802ba6:	74 18                	je     802bc0 <strsplit+0x52>
  802ba8:	8b 45 08             	mov    0x8(%ebp),%eax
  802bab:	8a 00                	mov    (%eax),%al
  802bad:	0f be c0             	movsbl %al,%eax
  802bb0:	50                   	push   %eax
  802bb1:	ff 75 0c             	pushl  0xc(%ebp)
  802bb4:	e8 83 fa ff ff       	call   80263c <strchr>
  802bb9:	83 c4 08             	add    $0x8,%esp
  802bbc:	85 c0                	test   %eax,%eax
  802bbe:	75 d3                	jne    802b93 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  802bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  802bc3:	8a 00                	mov    (%eax),%al
  802bc5:	84 c0                	test   %al,%al
  802bc7:	74 5a                	je     802c23 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  802bc9:	8b 45 14             	mov    0x14(%ebp),%eax
  802bcc:	8b 00                	mov    (%eax),%eax
  802bce:	83 f8 0f             	cmp    $0xf,%eax
  802bd1:	75 07                	jne    802bda <strsplit+0x6c>
		{
			return 0;
  802bd3:	b8 00 00 00 00       	mov    $0x0,%eax
  802bd8:	eb 66                	jmp    802c40 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  802bda:	8b 45 14             	mov    0x14(%ebp),%eax
  802bdd:	8b 00                	mov    (%eax),%eax
  802bdf:	8d 48 01             	lea    0x1(%eax),%ecx
  802be2:	8b 55 14             	mov    0x14(%ebp),%edx
  802be5:	89 0a                	mov    %ecx,(%edx)
  802be7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802bee:	8b 45 10             	mov    0x10(%ebp),%eax
  802bf1:	01 c2                	add    %eax,%edx
  802bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  802bf6:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bf8:	eb 03                	jmp    802bfd <strsplit+0x8f>
			string++;
  802bfa:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  802bfd:	8b 45 08             	mov    0x8(%ebp),%eax
  802c00:	8a 00                	mov    (%eax),%al
  802c02:	84 c0                	test   %al,%al
  802c04:	74 8b                	je     802b91 <strsplit+0x23>
  802c06:	8b 45 08             	mov    0x8(%ebp),%eax
  802c09:	8a 00                	mov    (%eax),%al
  802c0b:	0f be c0             	movsbl %al,%eax
  802c0e:	50                   	push   %eax
  802c0f:	ff 75 0c             	pushl  0xc(%ebp)
  802c12:	e8 25 fa ff ff       	call   80263c <strchr>
  802c17:	83 c4 08             	add    $0x8,%esp
  802c1a:	85 c0                	test   %eax,%eax
  802c1c:	74 dc                	je     802bfa <strsplit+0x8c>
			string++;
	}
  802c1e:	e9 6e ff ff ff       	jmp    802b91 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  802c23:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  802c24:	8b 45 14             	mov    0x14(%ebp),%eax
  802c27:	8b 00                	mov    (%eax),%eax
  802c29:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  802c30:	8b 45 10             	mov    0x10(%ebp),%eax
  802c33:	01 d0                	add    %edx,%eax
  802c35:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  802c3b:	b8 01 00 00 00       	mov    $0x1,%eax
}
  802c40:	c9                   	leave  
  802c41:	c3                   	ret    

00802c42 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  802c42:	55                   	push   %ebp
  802c43:	89 e5                	mov    %esp,%ebp
  802c45:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  802c48:	8b 45 08             	mov    0x8(%ebp),%eax
  802c4b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  802c4e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  802c55:	eb 4a                	jmp    802ca1 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  802c57:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c5d:	01 c2                	add    %eax,%edx
  802c5f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c62:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c65:	01 c8                	add    %ecx,%eax
  802c67:	8a 00                	mov    (%eax),%al
  802c69:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  802c6b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c71:	01 d0                	add    %edx,%eax
  802c73:	8a 00                	mov    (%eax),%al
  802c75:	3c 40                	cmp    $0x40,%al
  802c77:	7e 25                	jle    802c9e <str2lower+0x5c>
  802c79:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  802c7f:	01 d0                	add    %edx,%eax
  802c81:	8a 00                	mov    (%eax),%al
  802c83:	3c 5a                	cmp    $0x5a,%al
  802c85:	7f 17                	jg     802c9e <str2lower+0x5c>
		{
			dst[i] += 32 ;
  802c87:	8b 55 fc             	mov    -0x4(%ebp),%edx
  802c8a:	8b 45 08             	mov    0x8(%ebp),%eax
  802c8d:	01 d0                	add    %edx,%eax
  802c8f:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  802c92:	8b 55 08             	mov    0x8(%ebp),%edx
  802c95:	01 ca                	add    %ecx,%edx
  802c97:	8a 12                	mov    (%edx),%dl
  802c99:	83 c2 20             	add    $0x20,%edx
  802c9c:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  802c9e:	ff 45 fc             	incl   -0x4(%ebp)
  802ca1:	ff 75 0c             	pushl  0xc(%ebp)
  802ca4:	e8 01 f8 ff ff       	call   8024aa <strlen>
  802ca9:	83 c4 04             	add    $0x4,%esp
  802cac:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  802caf:	7f a6                	jg     802c57 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  802cb1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  802cb4:	c9                   	leave  
  802cb5:	c3                   	ret    

00802cb6 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  802cb6:	55                   	push   %ebp
  802cb7:	89 e5                	mov    %esp,%ebp
  802cb9:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  802cbc:	a1 08 60 80 00       	mov    0x806008,%eax
  802cc1:	85 c0                	test   %eax,%eax
  802cc3:	74 2d                	je     802cf2 <uheap_init+0x3c>
	{
		buddy_init();
  802cc5:	e8 e8 0c 00 00       	call   8039b2 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  802cca:	e8 92 0b 00 00       	call   803861 <sys_get_uheap_strategy>
  802ccf:	a3 4c 62 94 00       	mov    %eax,0x94624c
		uheapPageAllocStart = USER_HEAP_START;
  802cd4:	c7 05 20 63 94 00 00 	movl   $0x80000000,0x946320
  802cdb:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  802cde:	c7 05 54 62 94 00 00 	movl   $0x80000000,0x946254
  802ce5:	00 00 80 
		__firstTimeFlag = 0;
  802ce8:	c7 05 08 60 80 00 00 	movl   $0x0,0x806008
  802cef:	00 00 00 
	}
}
  802cf2:	90                   	nop
  802cf3:	c9                   	leave  
  802cf4:	c3                   	ret    

00802cf5 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  802cf5:	55                   	push   %ebp
  802cf6:	89 e5                	mov    %esp,%ebp
  802cf8:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
  802cfb:	83 ec 0c             	sub    $0xc,%esp
  802cfe:	68 00 10 00 00       	push   $0x1000
  802d03:	e8 52 01 00 00       	call   802e5a <malloc>
  802d08:	83 c4 10             	add    $0x10,%esp
  802d0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (p == NULL)
  802d0e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802d12:	75 0a                	jne    802d1e <create_buddy_space+0x29>
			return NULL;
  802d14:	b8 00 00 00 00       	mov    $0x0,%eax
  802d19:	e9 9f 00 00 00       	jmp    802dbd <create_buddy_space+0xc8>
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
  802d1e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d21:	a1 20 63 94 00       	mov    0x946320,%eax
  802d26:	29 c2                	sub    %eax,%edx
  802d28:	89 d0                	mov    %edx,%eax
  802d2a:	c1 e8 0c             	shr    $0xc,%eax
  802d2d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		__uhm[2 * idx] = 1 | (2u << 28);
  802d30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d33:	01 c0                	add    %eax,%eax
  802d35:	c7 04 85 40 63 94 00 	movl   $0x20000001,0x946340(,%eax,4)
  802d3c:	01 00 00 20 
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
  802d40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d43:	05 00 08 00 00       	add    $0x800,%eax
  802d48:	89 45 ec             	mov    %eax,-0x14(%ebp)
		rb->level = BUDDY_UPPER_LEVEL;
  802d4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4e:	c6 00 0b             	movb   $0xb,(%eax)
		rb->is_free = 1;
  802d51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d54:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
  802d58:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802d5c:	75 14                	jne    802d72 <create_buddy_space+0x7d>
  802d5e:	83 ec 04             	sub    $0x4,%esp
  802d61:	68 88 53 80 00       	push   $0x805388
  802d66:	6a 2f                	push   $0x2f
  802d68:	68 ab 53 80 00       	push   $0x8053ab
  802d6d:	e8 91 ed ff ff       	call   801b03 <_panic>
  802d72:	8b 15 10 63 94 00    	mov    0x946310,%edx
  802d78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d7b:	89 50 02             	mov    %edx,0x2(%eax)
  802d7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d81:	8b 40 02             	mov    0x2(%eax),%eax
  802d84:	85 c0                	test   %eax,%eax
  802d86:	74 0d                	je     802d95 <create_buddy_space+0xa0>
  802d88:	a1 10 63 94 00       	mov    0x946310,%eax
  802d8d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d90:	89 50 06             	mov    %edx,0x6(%eax)
  802d93:	eb 08                	jmp    802d9d <create_buddy_space+0xa8>
  802d95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d98:	a3 14 63 94 00       	mov    %eax,0x946314
  802d9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da0:	a3 10 63 94 00       	mov    %eax,0x946310
  802da5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802daf:	a1 1c 63 94 00       	mov    0x94631c,%eax
  802db4:	40                   	inc    %eax
  802db5:	a3 1c 63 94 00       	mov    %eax,0x94631c
		return p;
  802dba:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  802dbd:	c9                   	leave  
  802dbe:	c3                   	ret    

00802dbf <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  802dbf:	55                   	push   %ebp
  802dc0:	89 e5                	mov    %esp,%ebp
  802dc2:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
  802dc5:	8b 45 08             	mov    0x8(%ebp),%eax
  802dc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
  802dcb:	a1 20 63 94 00       	mov    0x946320,%eax
  802dd0:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802dd3:	72 16                	jb     802deb <delete_buddy_space+0x2c>
  802dd5:	a1 54 62 94 00       	mov    0x946254,%eax
  802dda:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802ddd:	73 0c                	jae    802deb <delete_buddy_space+0x2c>
  802ddf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de2:	25 ff 0f 00 00       	and    $0xfff,%eax
  802de7:	85 c0                	test   %eax,%eax
  802de9:	74 14                	je     802dff <delete_buddy_space+0x40>
			panic("delete_buddy_space(): invalid address %x", addr);
  802deb:	ff 75 f4             	pushl  -0xc(%ebp)
  802dee:	68 b8 53 80 00       	push   $0x8053b8
  802df3:	6a 3e                	push   $0x3e
  802df5:	68 ab 53 80 00       	push   $0x8053ab
  802dfa:	e8 04 ed ff ff       	call   801b03 <_panic>
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
  802dff:	a1 20 63 94 00       	mov    0x946320,%eax
  802e04:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e07:	29 c2                	sub    %eax,%edx
  802e09:	89 d0                	mov    %edx,%eax
  802e0b:	c1 e8 0c             	shr    $0xc,%eax
  802e0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		if ((__uhm[2 * idx] >> 28) != 2)
  802e11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e14:	01 c0                	add    %eax,%eax
  802e16:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802e1d:	c1 e8 1c             	shr    $0x1c,%eax
  802e20:	83 f8 02             	cmp    $0x2,%eax
  802e23:	74 14                	je     802e39 <delete_buddy_space+0x7a>
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
  802e25:	ff 75 f4             	pushl  -0xc(%ebp)
  802e28:	68 e4 53 80 00       	push   $0x8053e4
  802e2d:	6a 41                	push   $0x41
  802e2f:	68 ab 53 80 00       	push   $0x8053ab
  802e34:	e8 ca ec ff ff       	call   801b03 <_panic>
		__uhm[2 * idx] = 1 | (1u << 28);
  802e39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e3c:	01 c0                	add    %eax,%eax
  802e3e:	c7 04 85 40 63 94 00 	movl   $0x10000001,0x946340(,%eax,4)
  802e45:	01 00 00 10 
		free(va);
  802e49:	83 ec 0c             	sub    $0xc,%esp
  802e4c:	ff 75 08             	pushl  0x8(%ebp)
  802e4f:	e8 8e 02 00 00       	call   8030e2 <free>
  802e54:	83 c4 10             	add    $0x10,%esp
}
  802e57:	90                   	nop
  802e58:	c9                   	leave  
  802e59:	c3                   	ret    

00802e5a <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802e5a:	55                   	push   %ebp
  802e5b:	89 e5                	mov    %esp,%ebp
  802e5d:	83 ec 48             	sub    $0x48,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802e60:	e8 51 fe ff ff       	call   802cb6 <uheap_init>
	if (size == 0) return NULL ;
  802e65:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802e69:	75 0a                	jne    802e75 <malloc+0x1b>
  802e6b:	b8 00 00 00 00       	mov    $0x0,%eax
  802e70:	e9 6b 02 00 00       	jmp    8030e0 <malloc+0x286>
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
  802e75:	81 7d 08 f6 07 00 00 	cmpl   $0x7f6,0x8(%ebp)
  802e7c:	77 13                	ja     802e91 <malloc+0x37>
			return alloc_block(size);
  802e7e:	83 ec 0c             	sub    $0xc,%esp
  802e81:	ff 75 08             	pushl  0x8(%ebp)
  802e84:	e8 e4 0b 00 00       	call   803a6d <alloc_block>
  802e89:	83 c4 10             	add    $0x10,%esp
  802e8c:	e9 4f 02 00 00       	jmp    8030e0 <malloc+0x286>
		if (size > USER_HEAP_MAX - USER_HEAP_START)
  802e91:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802e98:	76 0a                	jbe    802ea4 <malloc+0x4a>
			return NULL;
  802e9a:	b8 00 00 00 00       	mov    $0x0,%eax
  802e9f:	e9 3c 02 00 00       	jmp    8030e0 <malloc+0x286>

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
  802ea4:	c7 45 d4 00 10 00 00 	movl   $0x1000,-0x2c(%ebp)
  802eab:	8b 55 08             	mov    0x8(%ebp),%edx
  802eae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802eb1:	01 d0                	add    %edx,%eax
  802eb3:	48                   	dec    %eax
  802eb4:	89 45 d0             	mov    %eax,-0x30(%ebp)
  802eb7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802eba:	ba 00 00 00 00       	mov    $0x0,%edx
  802ebf:	f7 75 d4             	divl   -0x2c(%ebp)
  802ec2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ec5:	29 d0                	sub    %edx,%eax
  802ec7:	c1 e8 0c             	shr    $0xc,%eax
  802eca:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  802ecd:	c7 45 c8 00 00 02 00 	movl   $0x20000,-0x38(%ebp)
		uint32 head = 2 * total;
  802ed4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ed7:	01 c0                	add    %eax,%eax
  802ed9:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		uint32 cur = __uhm[head], prv = 0;
  802edc:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802edf:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802ee6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802ee9:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;
  802ef0:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  802ef7:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  802efe:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  802f05:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  802f0c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)

		while (cur != 0)
  802f13:	eb 64                	jmp    802f79 <malloc+0x11f>
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  802f15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f18:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802f1d:	01 c0                	add    %eax,%eax
  802f1f:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802f26:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  802f2b:	89 45 c0             	mov    %eax,-0x40(%ebp)
			if (len == need)
  802f2e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f31:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802f34:	75 0e                	jne    802f44 <malloc+0xea>
			{
				exLink = cur;
  802f36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f39:	89 45 ec             	mov    %eax,-0x14(%ebp)
				exPrv = prv;
  802f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3f:	89 45 e8             	mov    %eax,-0x18(%ebp)
				break;
  802f42:	eb 3b                	jmp    802f7f <malloc+0x125>
			}
			if (len > wLen)
  802f44:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f47:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802f4a:	76 12                	jbe    802f5e <malloc+0x104>
			{
				wLen = len;
  802f4c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f4f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				wLink = cur;
  802f52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f55:	89 45 e4             	mov    %eax,-0x1c(%ebp)
				wPrv = prv;
  802f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			}
			prv = cur;
  802f5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f61:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  802f64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f67:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802f6c:	01 c0                	add    %eax,%eax
  802f6e:	40                   	inc    %eax
  802f6f:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802f76:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
  802f79:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802f7d:	75 96                	jne    802f15 <malloc+0xbb>
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
  802f7f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802f83:	74 4f                	je     802fd4 <malloc+0x17a>
		{
			idx = exLink - 1;
  802f85:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f88:	48                   	dec    %eax
  802f89:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (exPrv == 0)
  802f8c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802f90:	75 1c                	jne    802fae <malloc+0x154>
				__uhm[head] = __uhm[2 * idx + 1];
  802f92:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802f95:	01 c0                	add    %eax,%eax
  802f97:	40                   	inc    %eax
  802f98:	8b 14 85 40 63 94 00 	mov    0x946340(,%eax,4),%edx
  802f9f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802fa2:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  802fa9:	e9 e2 00 00 00       	jmp    803090 <malloc+0x236>
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
  802fae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fb1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  802fb6:	01 c0                	add    %eax,%eax
  802fb8:	8d 50 01             	lea    0x1(%eax),%edx
  802fbb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802fbe:	01 c0                	add    %eax,%eax
  802fc0:	40                   	inc    %eax
  802fc1:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  802fc8:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
  802fcf:	e9 bc 00 00 00       	jmp    803090 <malloc+0x236>
		}
		else if (wLen > need)
  802fd4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802fd7:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  802fda:	76 77                	jbe    803053 <malloc+0x1f9>
		{
			idx = wLink - 1;
  802fdc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fdf:	48                   	dec    %eax
  802fe0:	89 45 d8             	mov    %eax,-0x28(%ebp)
			uint32 r = idx + need;
  802fe3:	8b 55 d8             	mov    -0x28(%ebp),%edx
  802fe6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802fe9:	01 d0                	add    %edx,%eax
  802feb:	89 45 bc             	mov    %eax,-0x44(%ebp)
			__uhm[2 * r] = (wLen - need) | (3u << 28);
  802fee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ff1:	01 c0                	add    %eax,%eax
  802ff3:	89 c2                	mov    %eax,%edx
  802ff5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ff8:	2b 45 cc             	sub    -0x34(%ebp),%eax
  802ffb:	0d 00 00 00 30       	or     $0x30000000,%eax
  803000:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
  803007:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80300a:	01 c0                	add    %eax,%eax
  80300c:	8d 50 01             	lea    0x1(%eax),%edx
  80300f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803012:	01 c0                	add    %eax,%eax
  803014:	40                   	inc    %eax
  803015:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80301c:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			if (wPrv == 0)
  803023:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803027:	75 12                	jne    80303b <malloc+0x1e1>
				__uhm[head] = r + 1;
  803029:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80302c:	8d 50 01             	lea    0x1(%eax),%edx
  80302f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803032:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803039:	eb 55                	jmp    803090 <malloc+0x236>
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
  80303b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80303e:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803043:	01 c0                	add    %eax,%eax
  803045:	40                   	inc    %eax
  803046:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803049:	42                   	inc    %edx
  80304a:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  803051:	eb 3d                	jmp    803090 <malloc+0x236>
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  803053:	8b 15 54 62 94 00    	mov    0x946254,%edx
  803059:	a1 20 63 94 00       	mov    0x946320,%eax
  80305e:	29 c2                	sub    %eax,%edx
  803060:	89 d0                	mov    %edx,%eax
  803062:	c1 e8 0c             	shr    $0xc,%eax
  803065:	89 45 d8             	mov    %eax,-0x28(%ebp)
			if (idx + need > total)
  803068:	8b 55 d8             	mov    -0x28(%ebp),%edx
  80306b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80306e:	01 d0                	add    %edx,%eax
  803070:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  803073:	76 07                	jbe    80307c <malloc+0x222>
				return NULL;
  803075:	b8 00 00 00 00       	mov    $0x0,%eax
  80307a:	eb 64                	jmp    8030e0 <malloc+0x286>
			uheapPageAllocBreak += need * PAGE_SIZE;
  80307c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80307f:	c1 e0 0c             	shl    $0xc,%eax
  803082:	89 c2                	mov    %eax,%edx
  803084:	a1 54 62 94 00       	mov    0x946254,%eax
  803089:	01 d0                	add    %edx,%eax
  80308b:	a3 54 62 94 00       	mov    %eax,0x946254
		}

		__uhm[2 * idx] = need | (1u << 28);
  803090:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803093:	01 c0                	add    %eax,%eax
  803095:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803098:	81 ca 00 00 00 10    	or     $0x10000000,%edx
  80309e:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
		__uhm[2 * idx + 1] = 0;
  8030a5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030a8:	01 c0                	add    %eax,%eax
  8030aa:	40                   	inc    %eax
  8030ab:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8030b2:	00 00 00 00 
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
  8030b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030b9:	c1 e0 0c             	shl    $0xc,%eax
  8030bc:	89 c2                	mov    %eax,%edx
  8030be:	a1 20 63 94 00       	mov    0x946320,%eax
  8030c3:	01 d0                	add    %edx,%eax
  8030c5:	89 45 b8             	mov    %eax,-0x48(%ebp)
		sys_allocate_user_mem(va, need * PAGE_SIZE);
  8030c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8030cb:	c1 e0 0c             	shl    $0xc,%eax
  8030ce:	83 ec 08             	sub    $0x8,%esp
  8030d1:	50                   	push   %eax
  8030d2:	ff 75 b8             	pushl  -0x48(%ebp)
  8030d5:	e8 bc 08 00 00       	call   803996 <sys_allocate_user_mem>
  8030da:	83 c4 10             	add    $0x10,%esp
		return (void *)va;
  8030dd:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8030e0:	c9                   	leave  
  8030e1:	c3                   	ret    

008030e2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8030e2:	55                   	push   %ebp
  8030e3:	89 e5                	mov    %esp,%ebp
  8030e5:	83 ec 58             	sub    $0x58,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
  8030e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8030eb:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
  8030ee:	a1 20 63 94 00       	mov    0x946320,%eax
  8030f3:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  8030f6:	72 0a                	jb     803102 <free+0x20>
  8030f8:	a1 54 62 94 00       	mov    0x946254,%eax
  8030fd:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
  803100:	72 17                	jb     803119 <free+0x37>
			panic("free(): invalid virtual address %x", va);
  803102:	ff 75 d4             	pushl  -0x2c(%ebp)
  803105:	68 18 54 80 00       	push   $0x805418
  80310a:	68 a8 00 00 00       	push   $0xa8
  80310f:	68 ab 53 80 00       	push   $0x8053ab
  803114:	e8 ea e9 ff ff       	call   801b03 <_panic>

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
  803119:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80311c:	89 45 d0             	mov    %eax,-0x30(%ebp)
  80311f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803122:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803127:	89 45 cc             	mov    %eax,-0x34(%ebp)
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
  80312a:	a1 20 63 94 00       	mov    0x946320,%eax
  80312f:	8b 55 cc             	mov    -0x34(%ebp),%edx
  803132:	29 c2                	sub    %eax,%edx
  803134:	89 d0                	mov    %edx,%eax
  803136:	c1 e8 0c             	shr    $0xc,%eax
  803139:	89 45 c8             	mov    %eax,-0x38(%ebp)
		uint32 type = __uhm[2 * idx] >> 28;
  80313c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80313f:	01 c0                	add    %eax,%eax
  803141:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803148:	c1 e8 1c             	shr    $0x1c,%eax
  80314b:	89 45 c4             	mov    %eax,-0x3c(%ebp)

		if (type == 2 && va != pageVA)
  80314e:	83 7d c4 02          	cmpl   $0x2,-0x3c(%ebp)
  803152:	75 1b                	jne    80316f <free+0x8d>
  803154:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803157:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80315a:	74 13                	je     80316f <free+0x8d>
		{
			free_block(virtual_address);
  80315c:	83 ec 0c             	sub    $0xc,%esp
  80315f:	ff 75 08             	pushl  0x8(%ebp)
  803162:	e8 d5 0b 00 00       	call   803d3c <free_block>
  803167:	83 c4 10             	add    $0x10,%esp
			return;
  80316a:	e9 58 02 00 00       	jmp    8033c7 <free+0x2e5>
		}
		if (type != 1 || va != pageVA)
  80316f:	83 7d c4 01          	cmpl   $0x1,-0x3c(%ebp)
  803173:	75 08                	jne    80317d <free+0x9b>
  803175:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803178:	3b 45 cc             	cmp    -0x34(%ebp),%eax
  80317b:	74 17                	je     803194 <free+0xb2>
			panic("free(): invalid virtual address %x", va);
  80317d:	ff 75 d4             	pushl  -0x2c(%ebp)
  803180:	68 18 54 80 00       	push   $0x805418
  803185:	68 b4 00 00 00       	push   $0xb4
  80318a:	68 ab 53 80 00       	push   $0x8053ab
  80318f:	e8 6f e9 ff ff       	call   801b03 <_panic>

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
  803194:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803197:	01 c0                	add    %eax,%eax
  803199:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8031a0:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8031a5:	89 45 c0             	mov    %eax,-0x40(%ebp)
		sys_free_user_mem(va, npages * PAGE_SIZE);
  8031a8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  8031ab:	c1 e0 0c             	shl    $0xc,%eax
  8031ae:	83 ec 08             	sub    $0x8,%esp
  8031b1:	50                   	push   %eax
  8031b2:	ff 75 d4             	pushl  -0x2c(%ebp)
  8031b5:	e8 c0 07 00 00       	call   80397a <sys_free_user_mem>
  8031ba:	83 c4 10             	add    $0x10,%esp

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
  8031bd:	c7 45 bc 00 00 02 00 	movl   $0x20000,-0x44(%ebp)
		uint32 head = 2 * total;
  8031c4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8031c7:	01 c0                	add    %eax,%eax
  8031c9:	89 45 b8             	mov    %eax,-0x48(%ebp)
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
  8031cc:	8b 15 54 62 94 00    	mov    0x946254,%edx
  8031d2:	a1 20 63 94 00       	mov    0x946320,%eax
  8031d7:	29 c2                	sub    %eax,%edx
  8031d9:	89 d0                	mov    %edx,%eax
  8031db:	c1 e8 0c             	shr    $0xc,%eax
  8031de:	89 45 b4             	mov    %eax,-0x4c(%ebp)
		uint32 pp = 0, prv = 0, cur = __uhm[head];
  8031e1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8031e8:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8031ef:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8031f2:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8031f9:	89 45 ec             	mov    %eax,-0x14(%ebp)

		while (cur != 0 && (cur - 1) < idx)
  8031fc:	eb 21                	jmp    80321f <free+0x13d>
		{
			pp = prv;
  8031fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803201:	89 45 f4             	mov    %eax,-0xc(%ebp)
			prv = cur;
  803204:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803207:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur = __uhm[2 * (cur - 1) + 1];
  80320a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80320d:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803212:	01 c0                	add    %eax,%eax
  803214:	40                   	inc    %eax
  803215:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  80321c:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
  80321f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  803223:	74 09                	je     80322e <free+0x14c>
  803225:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803228:	48                   	dec    %eax
  803229:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  80322c:	72 d0                	jb     8031fe <free+0x11c>
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
  80322e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803231:	01 c0                	add    %eax,%eax
  803233:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80323a:	00 00 00 00 
		__uhm[2 * idx + 1] = 0;
  80323e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803241:	01 c0                	add    %eax,%eax
  803243:	40                   	inc    %eax
  803244:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80324b:	00 00 00 00 

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;
  80324f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803252:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803255:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803258:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80325b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80325e:	89 45 e0             	mov    %eax,-0x20(%ebp)
  803261:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803264:	89 45 dc             	mov    %eax,-0x24(%ebp)

		if (cur != 0 && (cur - 1) == idx + npages)
  803267:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80326b:	74 6b                	je     8032d8 <free+0x1f6>
  80326d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803270:	8d 48 ff             	lea    -0x1(%eax),%ecx
  803273:	8b 55 c8             	mov    -0x38(%ebp),%edx
  803276:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803279:	01 d0                	add    %edx,%eax
  80327b:	39 c1                	cmp    %eax,%ecx
  80327d:	75 59                	jne    8032d8 <free+0x1f6>
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
  80327f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803282:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  803287:	01 c0                	add    %eax,%eax
  803289:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803290:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803295:	01 45 e4             	add    %eax,-0x1c(%ebp)
			nxt = __uhm[2 * (cur - 1) + 1];
  803298:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80329b:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8032a0:	01 c0                	add    %eax,%eax
  8032a2:	40                   	inc    %eax
  8032a3:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032aa:	89 45 e0             	mov    %eax,-0x20(%ebp)
			__uhm[2 * (cur - 1)] = 0;
  8032ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032b0:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8032b5:	01 c0                	add    %eax,%eax
  8032b7:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8032be:	00 00 00 00 
			__uhm[2 * (cur - 1) + 1] = 0;
  8032c2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8032c5:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8032ca:	01 c0                	add    %eax,%eax
  8032cc:	40                   	inc    %eax
  8032cd:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  8032d4:	00 00 00 00 
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
  8032d8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8032dc:	74 44                	je     803322 <free+0x240>
  8032de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032e1:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8032e6:	01 c0                	add    %eax,%eax
  8032e8:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  8032ef:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  8032f4:	89 c2                	mov    %eax,%edx
  8032f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032f9:	01 d0                	add    %edx,%eax
  8032fb:	48                   	dec    %eax
  8032fc:	3b 45 c8             	cmp    -0x38(%ebp),%eax
  8032ff:	75 21                	jne    803322 <free+0x240>
		{
			start = prv - 1;
  803301:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803304:	48                   	dec    %eax
  803305:	89 45 e8             	mov    %eax,-0x18(%ebp)
			len += __uhm[2 * start] & 0x0FFFFFFF;
  803308:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80330b:	01 c0                	add    %eax,%eax
  80330d:	8b 04 85 40 63 94 00 	mov    0x946340(,%eax,4),%eax
  803314:	25 ff ff ff 0f       	and    $0xfffffff,%eax
  803319:	01 45 e4             	add    %eax,-0x1c(%ebp)
			pred = pp;
  80331c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80331f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		}

		if (start + len == breakIdx)
  803322:	8b 55 e8             	mov    -0x18(%ebp),%edx
  803325:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803328:	01 d0                	add    %edx,%eax
  80332a:	3b 45 b4             	cmp    -0x4c(%ebp),%eax
  80332d:	75 3e                	jne    80336d <free+0x28b>
		{
			__uhm[2 * start] = 0;
  80332f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803332:	01 c0                	add    %eax,%eax
  803334:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80333b:	00 00 00 00 
			__uhm[2 * start + 1] = 0;
  80333f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803342:	01 c0                	add    %eax,%eax
  803344:	40                   	inc    %eax
  803345:	c7 04 85 40 63 94 00 	movl   $0x0,0x946340(,%eax,4)
  80334c:	00 00 00 00 
			link = 0;
  803350:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
  803357:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80335a:	c1 e0 0c             	shl    $0xc,%eax
  80335d:	89 c2                	mov    %eax,%edx
  80335f:	a1 20 63 94 00       	mov    0x946320,%eax
  803364:	01 d0                	add    %edx,%eax
  803366:	a3 54 62 94 00       	mov    %eax,0x946254
  80336b:	eb 2e                	jmp    80339b <free+0x2b9>
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
  80336d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803370:	01 c0                	add    %eax,%eax
  803372:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803375:	81 ca 00 00 00 30    	or     $0x30000000,%edx
  80337b:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
			__uhm[2 * start + 1] = nxt;
  803382:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803385:	01 c0                	add    %eax,%eax
  803387:	8d 50 01             	lea    0x1(%eax),%edx
  80338a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80338d:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
			link = start + 1;
  803394:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803397:	40                   	inc    %eax
  803398:	89 45 d8             	mov    %eax,-0x28(%ebp)
		}

		if (pred == 0)
  80339b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80339f:	75 0f                	jne    8033b0 <free+0x2ce>
			__uhm[head] = link;
  8033a1:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8033a4:	8b 55 d8             	mov    -0x28(%ebp),%edx
  8033a7:	89 14 85 40 63 94 00 	mov    %edx,0x946340(,%eax,4)
  8033ae:	eb 17                	jmp    8033c7 <free+0x2e5>
		else
			__uhm[2 * (pred - 1) + 1] = link;
  8033b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8033b3:	05 ff ff ff 7f       	add    $0x7fffffff,%eax
  8033b8:	01 c0                	add    %eax,%eax
  8033ba:	8d 50 01             	lea    0x1(%eax),%edx
  8033bd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8033c0:	89 04 95 40 63 94 00 	mov    %eax,0x946340(,%edx,4)
}
  8033c7:	c9                   	leave  
  8033c8:	c3                   	ret    

008033c9 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8033c9:	55                   	push   %ebp
  8033ca:	89 e5                	mov    %esp,%ebp
  8033cc:	83 ec 18             	sub    $0x18,%esp
  8033cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8033d2:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8033d5:	e8 dc f8 ff ff       	call   802cb6 <uheap_init>
	if (size == 0) return NULL ;
  8033da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033de:	75 07                	jne    8033e7 <smalloc+0x1e>
  8033e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8033e5:	eb 17                	jmp    8033fe <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8033e7:	83 ec 04             	sub    $0x4,%esp
  8033ea:	68 3c 54 80 00       	push   $0x80543c
  8033ef:	68 fa 00 00 00       	push   $0xfa
  8033f4:	68 ab 53 80 00       	push   $0x8053ab
  8033f9:	e8 05 e7 ff ff       	call   801b03 <_panic>
}
  8033fe:	c9                   	leave  
  8033ff:	c3                   	ret    

00803400 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  803400:	55                   	push   %ebp
  803401:	89 e5                	mov    %esp,%ebp
  803403:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  803406:	e8 ab f8 ff ff       	call   802cb6 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  80340b:	83 ec 04             	sub    $0x4,%esp
  80340e:	68 64 54 80 00       	push   $0x805464
  803413:	68 0a 01 00 00       	push   $0x10a
  803418:	68 ab 53 80 00       	push   $0x8053ab
  80341d:	e8 e1 e6 ff ff       	call   801b03 <_panic>

00803422 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  803422:	55                   	push   %ebp
  803423:	89 e5                	mov    %esp,%ebp
  803425:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  803428:	83 ec 04             	sub    $0x4,%esp
  80342b:	68 88 54 80 00       	push   $0x805488
  803430:	68 19 01 00 00       	push   $0x119
  803435:	68 ab 53 80 00       	push   $0x8053ab
  80343a:	e8 c4 e6 ff ff       	call   801b03 <_panic>

0080343f <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80343f:	55                   	push   %ebp
  803440:	89 e5                	mov    %esp,%ebp
  803442:	57                   	push   %edi
  803443:	56                   	push   %esi
  803444:	53                   	push   %ebx
  803445:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  803448:	8b 45 08             	mov    0x8(%ebp),%eax
  80344b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80344e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  803451:	8b 5d 14             	mov    0x14(%ebp),%ebx
  803454:	8b 7d 18             	mov    0x18(%ebp),%edi
  803457:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80345a:	cd 30                	int    $0x30
  80345c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80345f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  803462:	83 c4 10             	add    $0x10,%esp
  803465:	5b                   	pop    %ebx
  803466:	5e                   	pop    %esi
  803467:	5f                   	pop    %edi
  803468:	5d                   	pop    %ebp
  803469:	c3                   	ret    

0080346a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80346a:	55                   	push   %ebp
  80346b:	89 e5                	mov    %esp,%ebp
  80346d:	83 ec 04             	sub    $0x4,%esp
  803470:	8b 45 10             	mov    0x10(%ebp),%eax
  803473:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  803476:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803479:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80347d:	8b 45 08             	mov    0x8(%ebp),%eax
  803480:	6a 00                	push   $0x0
  803482:	51                   	push   %ecx
  803483:	52                   	push   %edx
  803484:	ff 75 0c             	pushl  0xc(%ebp)
  803487:	50                   	push   %eax
  803488:	6a 00                	push   $0x0
  80348a:	e8 b0 ff ff ff       	call   80343f <syscall>
  80348f:	83 c4 18             	add    $0x18,%esp
}
  803492:	90                   	nop
  803493:	c9                   	leave  
  803494:	c3                   	ret    

00803495 <sys_cgetc>:

int
sys_cgetc(void)
{
  803495:	55                   	push   %ebp
  803496:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  803498:	6a 00                	push   $0x0
  80349a:	6a 00                	push   $0x0
  80349c:	6a 00                	push   $0x0
  80349e:	6a 00                	push   $0x0
  8034a0:	6a 00                	push   $0x0
  8034a2:	6a 02                	push   $0x2
  8034a4:	e8 96 ff ff ff       	call   80343f <syscall>
  8034a9:	83 c4 18             	add    $0x18,%esp
}
  8034ac:	c9                   	leave  
  8034ad:	c3                   	ret    

008034ae <sys_lock_cons>:

void sys_lock_cons(void)
{
  8034ae:	55                   	push   %ebp
  8034af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8034b1:	6a 00                	push   $0x0
  8034b3:	6a 00                	push   $0x0
  8034b5:	6a 00                	push   $0x0
  8034b7:	6a 00                	push   $0x0
  8034b9:	6a 00                	push   $0x0
  8034bb:	6a 03                	push   $0x3
  8034bd:	e8 7d ff ff ff       	call   80343f <syscall>
  8034c2:	83 c4 18             	add    $0x18,%esp
}
  8034c5:	90                   	nop
  8034c6:	c9                   	leave  
  8034c7:	c3                   	ret    

008034c8 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8034c8:	55                   	push   %ebp
  8034c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8034cb:	6a 00                	push   $0x0
  8034cd:	6a 00                	push   $0x0
  8034cf:	6a 00                	push   $0x0
  8034d1:	6a 00                	push   $0x0
  8034d3:	6a 00                	push   $0x0
  8034d5:	6a 04                	push   $0x4
  8034d7:	e8 63 ff ff ff       	call   80343f <syscall>
  8034dc:	83 c4 18             	add    $0x18,%esp
}
  8034df:	90                   	nop
  8034e0:	c9                   	leave  
  8034e1:	c3                   	ret    

008034e2 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8034e2:	55                   	push   %ebp
  8034e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8034e5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8034e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8034eb:	6a 00                	push   $0x0
  8034ed:	6a 00                	push   $0x0
  8034ef:	6a 00                	push   $0x0
  8034f1:	52                   	push   %edx
  8034f2:	50                   	push   %eax
  8034f3:	6a 08                	push   $0x8
  8034f5:	e8 45 ff ff ff       	call   80343f <syscall>
  8034fa:	83 c4 18             	add    $0x18,%esp
}
  8034fd:	c9                   	leave  
  8034fe:	c3                   	ret    

008034ff <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8034ff:	55                   	push   %ebp
  803500:	89 e5                	mov    %esp,%ebp
  803502:	56                   	push   %esi
  803503:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  803504:	8b 75 18             	mov    0x18(%ebp),%esi
  803507:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80350a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80350d:	8b 55 0c             	mov    0xc(%ebp),%edx
  803510:	8b 45 08             	mov    0x8(%ebp),%eax
  803513:	56                   	push   %esi
  803514:	53                   	push   %ebx
  803515:	51                   	push   %ecx
  803516:	52                   	push   %edx
  803517:	50                   	push   %eax
  803518:	6a 09                	push   $0x9
  80351a:	e8 20 ff ff ff       	call   80343f <syscall>
  80351f:	83 c4 18             	add    $0x18,%esp
}
  803522:	8d 65 f8             	lea    -0x8(%ebp),%esp
  803525:	5b                   	pop    %ebx
  803526:	5e                   	pop    %esi
  803527:	5d                   	pop    %ebp
  803528:	c3                   	ret    

00803529 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  803529:	55                   	push   %ebp
  80352a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80352c:	6a 00                	push   $0x0
  80352e:	6a 00                	push   $0x0
  803530:	6a 00                	push   $0x0
  803532:	6a 00                	push   $0x0
  803534:	ff 75 08             	pushl  0x8(%ebp)
  803537:	6a 0a                	push   $0xa
  803539:	e8 01 ff ff ff       	call   80343f <syscall>
  80353e:	83 c4 18             	add    $0x18,%esp
}
  803541:	c9                   	leave  
  803542:	c3                   	ret    

00803543 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  803543:	55                   	push   %ebp
  803544:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  803546:	6a 00                	push   $0x0
  803548:	6a 00                	push   $0x0
  80354a:	6a 00                	push   $0x0
  80354c:	ff 75 0c             	pushl  0xc(%ebp)
  80354f:	ff 75 08             	pushl  0x8(%ebp)
  803552:	6a 0b                	push   $0xb
  803554:	e8 e6 fe ff ff       	call   80343f <syscall>
  803559:	83 c4 18             	add    $0x18,%esp
}
  80355c:	c9                   	leave  
  80355d:	c3                   	ret    

0080355e <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80355e:	55                   	push   %ebp
  80355f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  803561:	6a 00                	push   $0x0
  803563:	6a 00                	push   $0x0
  803565:	6a 00                	push   $0x0
  803567:	6a 00                	push   $0x0
  803569:	6a 00                	push   $0x0
  80356b:	6a 0c                	push   $0xc
  80356d:	e8 cd fe ff ff       	call   80343f <syscall>
  803572:	83 c4 18             	add    $0x18,%esp
}
  803575:	c9                   	leave  
  803576:	c3                   	ret    

00803577 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  803577:	55                   	push   %ebp
  803578:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80357a:	6a 00                	push   $0x0
  80357c:	6a 00                	push   $0x0
  80357e:	6a 00                	push   $0x0
  803580:	6a 00                	push   $0x0
  803582:	6a 00                	push   $0x0
  803584:	6a 0d                	push   $0xd
  803586:	e8 b4 fe ff ff       	call   80343f <syscall>
  80358b:	83 c4 18             	add    $0x18,%esp
}
  80358e:	c9                   	leave  
  80358f:	c3                   	ret    

00803590 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  803590:	55                   	push   %ebp
  803591:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  803593:	6a 00                	push   $0x0
  803595:	6a 00                	push   $0x0
  803597:	6a 00                	push   $0x0
  803599:	6a 00                	push   $0x0
  80359b:	6a 00                	push   $0x0
  80359d:	6a 0e                	push   $0xe
  80359f:	e8 9b fe ff ff       	call   80343f <syscall>
  8035a4:	83 c4 18             	add    $0x18,%esp
}
  8035a7:	c9                   	leave  
  8035a8:	c3                   	ret    

008035a9 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8035a9:	55                   	push   %ebp
  8035aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8035ac:	6a 00                	push   $0x0
  8035ae:	6a 00                	push   $0x0
  8035b0:	6a 00                	push   $0x0
  8035b2:	6a 00                	push   $0x0
  8035b4:	6a 00                	push   $0x0
  8035b6:	6a 0f                	push   $0xf
  8035b8:	e8 82 fe ff ff       	call   80343f <syscall>
  8035bd:	83 c4 18             	add    $0x18,%esp
}
  8035c0:	c9                   	leave  
  8035c1:	c3                   	ret    

008035c2 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8035c2:	55                   	push   %ebp
  8035c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8035c5:	6a 00                	push   $0x0
  8035c7:	6a 00                	push   $0x0
  8035c9:	6a 00                	push   $0x0
  8035cb:	6a 00                	push   $0x0
  8035cd:	ff 75 08             	pushl  0x8(%ebp)
  8035d0:	6a 10                	push   $0x10
  8035d2:	e8 68 fe ff ff       	call   80343f <syscall>
  8035d7:	83 c4 18             	add    $0x18,%esp
}
  8035da:	c9                   	leave  
  8035db:	c3                   	ret    

008035dc <sys_scarce_memory>:

void sys_scarce_memory()
{
  8035dc:	55                   	push   %ebp
  8035dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8035df:	6a 00                	push   $0x0
  8035e1:	6a 00                	push   $0x0
  8035e3:	6a 00                	push   $0x0
  8035e5:	6a 00                	push   $0x0
  8035e7:	6a 00                	push   $0x0
  8035e9:	6a 11                	push   $0x11
  8035eb:	e8 4f fe ff ff       	call   80343f <syscall>
  8035f0:	83 c4 18             	add    $0x18,%esp
}
  8035f3:	90                   	nop
  8035f4:	c9                   	leave  
  8035f5:	c3                   	ret    

008035f6 <sys_cputc>:

void
sys_cputc(const char c)
{
  8035f6:	55                   	push   %ebp
  8035f7:	89 e5                	mov    %esp,%ebp
  8035f9:	83 ec 04             	sub    $0x4,%esp
  8035fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8035ff:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  803602:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  803606:	6a 00                	push   $0x0
  803608:	6a 00                	push   $0x0
  80360a:	6a 00                	push   $0x0
  80360c:	6a 00                	push   $0x0
  80360e:	50                   	push   %eax
  80360f:	6a 01                	push   $0x1
  803611:	e8 29 fe ff ff       	call   80343f <syscall>
  803616:	83 c4 18             	add    $0x18,%esp
}
  803619:	90                   	nop
  80361a:	c9                   	leave  
  80361b:	c3                   	ret    

0080361c <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80361c:	55                   	push   %ebp
  80361d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80361f:	6a 00                	push   $0x0
  803621:	6a 00                	push   $0x0
  803623:	6a 00                	push   $0x0
  803625:	6a 00                	push   $0x0
  803627:	6a 00                	push   $0x0
  803629:	6a 14                	push   $0x14
  80362b:	e8 0f fe ff ff       	call   80343f <syscall>
  803630:	83 c4 18             	add    $0x18,%esp
}
  803633:	90                   	nop
  803634:	c9                   	leave  
  803635:	c3                   	ret    

00803636 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  803636:	55                   	push   %ebp
  803637:	89 e5                	mov    %esp,%ebp
  803639:	83 ec 04             	sub    $0x4,%esp
  80363c:	8b 45 10             	mov    0x10(%ebp),%eax
  80363f:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  803642:	8b 4d 14             	mov    0x14(%ebp),%ecx
  803645:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  803649:	8b 45 08             	mov    0x8(%ebp),%eax
  80364c:	6a 00                	push   $0x0
  80364e:	51                   	push   %ecx
  80364f:	52                   	push   %edx
  803650:	ff 75 0c             	pushl  0xc(%ebp)
  803653:	50                   	push   %eax
  803654:	6a 15                	push   $0x15
  803656:	e8 e4 fd ff ff       	call   80343f <syscall>
  80365b:	83 c4 18             	add    $0x18,%esp
}
  80365e:	c9                   	leave  
  80365f:	c3                   	ret    

00803660 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  803660:	55                   	push   %ebp
  803661:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  803663:	8b 55 10             	mov    0x10(%ebp),%edx
  803666:	8b 45 0c             	mov    0xc(%ebp),%eax
  803669:	6a 00                	push   $0x0
  80366b:	6a 00                	push   $0x0
  80366d:	52                   	push   %edx
  80366e:	50                   	push   %eax
  80366f:	ff 75 08             	pushl  0x8(%ebp)
  803672:	6a 16                	push   $0x16
  803674:	e8 c6 fd ff ff       	call   80343f <syscall>
  803679:	83 c4 18             	add    $0x18,%esp
}
  80367c:	c9                   	leave  
  80367d:	c3                   	ret    

0080367e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80367e:	55                   	push   %ebp
  80367f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  803681:	8b 55 0c             	mov    0xc(%ebp),%edx
  803684:	8b 45 08             	mov    0x8(%ebp),%eax
  803687:	6a 00                	push   $0x0
  803689:	6a 00                	push   $0x0
  80368b:	6a 00                	push   $0x0
  80368d:	52                   	push   %edx
  80368e:	50                   	push   %eax
  80368f:	6a 17                	push   $0x17
  803691:	e8 a9 fd ff ff       	call   80343f <syscall>
  803696:	83 c4 18             	add    $0x18,%esp
}
  803699:	c9                   	leave  
  80369a:	c3                   	ret    

0080369b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80369b:	55                   	push   %ebp
  80369c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80369e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8036a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8036a4:	6a 00                	push   $0x0
  8036a6:	6a 00                	push   $0x0
  8036a8:	6a 00                	push   $0x0
  8036aa:	52                   	push   %edx
  8036ab:	50                   	push   %eax
  8036ac:	6a 18                	push   $0x18
  8036ae:	e8 8c fd ff ff       	call   80343f <syscall>
  8036b3:	83 c4 18             	add    $0x18,%esp
}
  8036b6:	c9                   	leave  
  8036b7:	c3                   	ret    

008036b8 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8036b8:	55                   	push   %ebp
  8036b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8036bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8036be:	6a 00                	push   $0x0
  8036c0:	ff 75 14             	pushl  0x14(%ebp)
  8036c3:	ff 75 10             	pushl  0x10(%ebp)
  8036c6:	ff 75 0c             	pushl  0xc(%ebp)
  8036c9:	50                   	push   %eax
  8036ca:	6a 19                	push   $0x19
  8036cc:	e8 6e fd ff ff       	call   80343f <syscall>
  8036d1:	83 c4 18             	add    $0x18,%esp
}
  8036d4:	c9                   	leave  
  8036d5:	c3                   	ret    

008036d6 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8036d6:	55                   	push   %ebp
  8036d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8036d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8036dc:	6a 00                	push   $0x0
  8036de:	6a 00                	push   $0x0
  8036e0:	6a 00                	push   $0x0
  8036e2:	6a 00                	push   $0x0
  8036e4:	50                   	push   %eax
  8036e5:	6a 1a                	push   $0x1a
  8036e7:	e8 53 fd ff ff       	call   80343f <syscall>
  8036ec:	83 c4 18             	add    $0x18,%esp
}
  8036ef:	90                   	nop
  8036f0:	c9                   	leave  
  8036f1:	c3                   	ret    

008036f2 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8036f2:	55                   	push   %ebp
  8036f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8036f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8036f8:	6a 00                	push   $0x0
  8036fa:	6a 00                	push   $0x0
  8036fc:	6a 00                	push   $0x0
  8036fe:	6a 00                	push   $0x0
  803700:	50                   	push   %eax
  803701:	6a 1b                	push   $0x1b
  803703:	e8 37 fd ff ff       	call   80343f <syscall>
  803708:	83 c4 18             	add    $0x18,%esp
}
  80370b:	c9                   	leave  
  80370c:	c3                   	ret    

0080370d <sys_getenvid>:

int32 sys_getenvid(void)
{
  80370d:	55                   	push   %ebp
  80370e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  803710:	6a 00                	push   $0x0
  803712:	6a 00                	push   $0x0
  803714:	6a 00                	push   $0x0
  803716:	6a 00                	push   $0x0
  803718:	6a 00                	push   $0x0
  80371a:	6a 05                	push   $0x5
  80371c:	e8 1e fd ff ff       	call   80343f <syscall>
  803721:	83 c4 18             	add    $0x18,%esp
}
  803724:	c9                   	leave  
  803725:	c3                   	ret    

00803726 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  803726:	55                   	push   %ebp
  803727:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  803729:	6a 00                	push   $0x0
  80372b:	6a 00                	push   $0x0
  80372d:	6a 00                	push   $0x0
  80372f:	6a 00                	push   $0x0
  803731:	6a 00                	push   $0x0
  803733:	6a 06                	push   $0x6
  803735:	e8 05 fd ff ff       	call   80343f <syscall>
  80373a:	83 c4 18             	add    $0x18,%esp
}
  80373d:	c9                   	leave  
  80373e:	c3                   	ret    

0080373f <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80373f:	55                   	push   %ebp
  803740:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  803742:	6a 00                	push   $0x0
  803744:	6a 00                	push   $0x0
  803746:	6a 00                	push   $0x0
  803748:	6a 00                	push   $0x0
  80374a:	6a 00                	push   $0x0
  80374c:	6a 07                	push   $0x7
  80374e:	e8 ec fc ff ff       	call   80343f <syscall>
  803753:	83 c4 18             	add    $0x18,%esp
}
  803756:	c9                   	leave  
  803757:	c3                   	ret    

00803758 <sys_exit_env>:


void sys_exit_env(void)
{
  803758:	55                   	push   %ebp
  803759:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80375b:	6a 00                	push   $0x0
  80375d:	6a 00                	push   $0x0
  80375f:	6a 00                	push   $0x0
  803761:	6a 00                	push   $0x0
  803763:	6a 00                	push   $0x0
  803765:	6a 1c                	push   $0x1c
  803767:	e8 d3 fc ff ff       	call   80343f <syscall>
  80376c:	83 c4 18             	add    $0x18,%esp
}
  80376f:	90                   	nop
  803770:	c9                   	leave  
  803771:	c3                   	ret    

00803772 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  803772:	55                   	push   %ebp
  803773:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  803775:	6a 00                	push   $0x0
  803777:	6a 00                	push   $0x0
  803779:	ff 75 10             	pushl  0x10(%ebp)
  80377c:	ff 75 0c             	pushl  0xc(%ebp)
  80377f:	ff 75 08             	pushl  0x8(%ebp)
  803782:	6a 13                	push   $0x13
  803784:	e8 b6 fc ff ff       	call   80343f <syscall>
  803789:	83 c4 18             	add    $0x18,%esp
	return ;
  80378c:	90                   	nop
}
  80378d:	c9                   	leave  
  80378e:	c3                   	ret    

0080378f <sys_rcr2>:
uint32 sys_rcr2()
{
  80378f:	55                   	push   %ebp
  803790:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  803792:	6a 00                	push   $0x0
  803794:	6a 00                	push   $0x0
  803796:	6a 00                	push   $0x0
  803798:	6a 00                	push   $0x0
  80379a:	6a 00                	push   $0x0
  80379c:	6a 1e                	push   $0x1e
  80379e:	e8 9c fc ff ff       	call   80343f <syscall>
  8037a3:	83 c4 18             	add    $0x18,%esp
}
  8037a6:	c9                   	leave  
  8037a7:	c3                   	ret    

008037a8 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8037a8:	55                   	push   %ebp
  8037a9:	89 e5                	mov    %esp,%ebp
  8037ab:	83 ec 04             	sub    $0x4,%esp
  8037ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8037b1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8037b4:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8037b8:	6a 00                	push   $0x0
  8037ba:	6a 00                	push   $0x0
  8037bc:	6a 00                	push   $0x0
  8037be:	6a 00                	push   $0x0
  8037c0:	50                   	push   %eax
  8037c1:	6a 1f                	push   $0x1f
  8037c3:	e8 77 fc ff ff       	call   80343f <syscall>
  8037c8:	83 c4 18             	add    $0x18,%esp
	return ;
  8037cb:	90                   	nop
}
  8037cc:	c9                   	leave  
  8037cd:	c3                   	ret    

008037ce <rsttst>:
void rsttst()
{
  8037ce:	55                   	push   %ebp
  8037cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8037d1:	6a 00                	push   $0x0
  8037d3:	6a 00                	push   $0x0
  8037d5:	6a 00                	push   $0x0
  8037d7:	6a 00                	push   $0x0
  8037d9:	6a 00                	push   $0x0
  8037db:	6a 21                	push   $0x21
  8037dd:	e8 5d fc ff ff       	call   80343f <syscall>
  8037e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8037e5:	90                   	nop
}
  8037e6:	c9                   	leave  
  8037e7:	c3                   	ret    

008037e8 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8037e8:	55                   	push   %ebp
  8037e9:	89 e5                	mov    %esp,%ebp
  8037eb:	83 ec 04             	sub    $0x4,%esp
  8037ee:	8b 45 14             	mov    0x14(%ebp),%eax
  8037f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8037f4:	8b 55 18             	mov    0x18(%ebp),%edx
  8037f7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8037fb:	52                   	push   %edx
  8037fc:	50                   	push   %eax
  8037fd:	ff 75 10             	pushl  0x10(%ebp)
  803800:	ff 75 0c             	pushl  0xc(%ebp)
  803803:	ff 75 08             	pushl  0x8(%ebp)
  803806:	6a 20                	push   $0x20
  803808:	e8 32 fc ff ff       	call   80343f <syscall>
  80380d:	83 c4 18             	add    $0x18,%esp
	return ;
  803810:	90                   	nop
}
  803811:	c9                   	leave  
  803812:	c3                   	ret    

00803813 <chktst>:
void chktst(uint32 n)
{
  803813:	55                   	push   %ebp
  803814:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  803816:	6a 00                	push   $0x0
  803818:	6a 00                	push   $0x0
  80381a:	6a 00                	push   $0x0
  80381c:	6a 00                	push   $0x0
  80381e:	ff 75 08             	pushl  0x8(%ebp)
  803821:	6a 22                	push   $0x22
  803823:	e8 17 fc ff ff       	call   80343f <syscall>
  803828:	83 c4 18             	add    $0x18,%esp
	return ;
  80382b:	90                   	nop
}
  80382c:	c9                   	leave  
  80382d:	c3                   	ret    

0080382e <inctst>:

void inctst()
{
  80382e:	55                   	push   %ebp
  80382f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  803831:	6a 00                	push   $0x0
  803833:	6a 00                	push   $0x0
  803835:	6a 00                	push   $0x0
  803837:	6a 00                	push   $0x0
  803839:	6a 00                	push   $0x0
  80383b:	6a 23                	push   $0x23
  80383d:	e8 fd fb ff ff       	call   80343f <syscall>
  803842:	83 c4 18             	add    $0x18,%esp
	return ;
  803845:	90                   	nop
}
  803846:	c9                   	leave  
  803847:	c3                   	ret    

00803848 <gettst>:
uint32 gettst()
{
  803848:	55                   	push   %ebp
  803849:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80384b:	6a 00                	push   $0x0
  80384d:	6a 00                	push   $0x0
  80384f:	6a 00                	push   $0x0
  803851:	6a 00                	push   $0x0
  803853:	6a 00                	push   $0x0
  803855:	6a 24                	push   $0x24
  803857:	e8 e3 fb ff ff       	call   80343f <syscall>
  80385c:	83 c4 18             	add    $0x18,%esp
}
  80385f:	c9                   	leave  
  803860:	c3                   	ret    

00803861 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  803861:	55                   	push   %ebp
  803862:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  803864:	6a 00                	push   $0x0
  803866:	6a 00                	push   $0x0
  803868:	6a 00                	push   $0x0
  80386a:	6a 00                	push   $0x0
  80386c:	6a 00                	push   $0x0
  80386e:	6a 25                	push   $0x25
  803870:	e8 ca fb ff ff       	call   80343f <syscall>
  803875:	83 c4 18             	add    $0x18,%esp
  803878:	a3 4c 62 94 00       	mov    %eax,0x94624c
	return uheapPlaceStrategy ;
  80387d:	a1 4c 62 94 00       	mov    0x94624c,%eax
}
  803882:	c9                   	leave  
  803883:	c3                   	ret    

00803884 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  803884:	55                   	push   %ebp
  803885:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  803887:	8b 45 08             	mov    0x8(%ebp),%eax
  80388a:	a3 4c 62 94 00       	mov    %eax,0x94624c
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80388f:	6a 00                	push   $0x0
  803891:	6a 00                	push   $0x0
  803893:	6a 00                	push   $0x0
  803895:	6a 00                	push   $0x0
  803897:	ff 75 08             	pushl  0x8(%ebp)
  80389a:	6a 26                	push   $0x26
  80389c:	e8 9e fb ff ff       	call   80343f <syscall>
  8038a1:	83 c4 18             	add    $0x18,%esp
	return ;
  8038a4:	90                   	nop
}
  8038a5:	c9                   	leave  
  8038a6:	c3                   	ret    

008038a7 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8038a7:	55                   	push   %ebp
  8038a8:	89 e5                	mov    %esp,%ebp
  8038aa:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8038ab:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8038ae:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8038b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8038b7:	6a 00                	push   $0x0
  8038b9:	53                   	push   %ebx
  8038ba:	51                   	push   %ecx
  8038bb:	52                   	push   %edx
  8038bc:	50                   	push   %eax
  8038bd:	6a 27                	push   $0x27
  8038bf:	e8 7b fb ff ff       	call   80343f <syscall>
  8038c4:	83 c4 18             	add    $0x18,%esp
}
  8038c7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8038ca:	c9                   	leave  
  8038cb:	c3                   	ret    

008038cc <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8038cc:	55                   	push   %ebp
  8038cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8038cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8038d5:	6a 00                	push   $0x0
  8038d7:	6a 00                	push   $0x0
  8038d9:	6a 00                	push   $0x0
  8038db:	52                   	push   %edx
  8038dc:	50                   	push   %eax
  8038dd:	6a 28                	push   $0x28
  8038df:	e8 5b fb ff ff       	call   80343f <syscall>
  8038e4:	83 c4 18             	add    $0x18,%esp
}
  8038e7:	c9                   	leave  
  8038e8:	c3                   	ret    

008038e9 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8038e9:	55                   	push   %ebp
  8038ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8038ec:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8038ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8038f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8038f5:	6a 00                	push   $0x0
  8038f7:	51                   	push   %ecx
  8038f8:	ff 75 10             	pushl  0x10(%ebp)
  8038fb:	52                   	push   %edx
  8038fc:	50                   	push   %eax
  8038fd:	6a 29                	push   $0x29
  8038ff:	e8 3b fb ff ff       	call   80343f <syscall>
  803904:	83 c4 18             	add    $0x18,%esp
}
  803907:	c9                   	leave  
  803908:	c3                   	ret    

00803909 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  803909:	55                   	push   %ebp
  80390a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80390c:	6a 00                	push   $0x0
  80390e:	6a 00                	push   $0x0
  803910:	ff 75 10             	pushl  0x10(%ebp)
  803913:	ff 75 0c             	pushl  0xc(%ebp)
  803916:	ff 75 08             	pushl  0x8(%ebp)
  803919:	6a 12                	push   $0x12
  80391b:	e8 1f fb ff ff       	call   80343f <syscall>
  803920:	83 c4 18             	add    $0x18,%esp
	return ;
  803923:	90                   	nop
}
  803924:	c9                   	leave  
  803925:	c3                   	ret    

00803926 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  803926:	55                   	push   %ebp
  803927:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  803929:	8b 55 0c             	mov    0xc(%ebp),%edx
  80392c:	8b 45 08             	mov    0x8(%ebp),%eax
  80392f:	6a 00                	push   $0x0
  803931:	6a 00                	push   $0x0
  803933:	6a 00                	push   $0x0
  803935:	52                   	push   %edx
  803936:	50                   	push   %eax
  803937:	6a 2a                	push   $0x2a
  803939:	e8 01 fb ff ff       	call   80343f <syscall>
  80393e:	83 c4 18             	add    $0x18,%esp
	return;
  803941:	90                   	nop
}
  803942:	c9                   	leave  
  803943:	c3                   	ret    

00803944 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  803944:	55                   	push   %ebp
  803945:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  803947:	6a 00                	push   $0x0
  803949:	6a 00                	push   $0x0
  80394b:	6a 00                	push   $0x0
  80394d:	6a 00                	push   $0x0
  80394f:	6a 00                	push   $0x0
  803951:	6a 2b                	push   $0x2b
  803953:	e8 e7 fa ff ff       	call   80343f <syscall>
  803958:	83 c4 18             	add    $0x18,%esp
}
  80395b:	c9                   	leave  
  80395c:	c3                   	ret    

0080395d <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80395d:	55                   	push   %ebp
  80395e:	89 e5                	mov    %esp,%ebp
  803960:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  803963:	83 ec 04             	sub    $0x4,%esp
  803966:	68 ac 54 80 00       	push   $0x8054ac
  80396b:	68 0a 01 00 00       	push   $0x10a
  803970:	68 bc 54 80 00       	push   $0x8054bc
  803975:	e8 89 e1 ff ff       	call   801b03 <_panic>

0080397a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80397a:	55                   	push   %ebp
  80397b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80397d:	6a 00                	push   $0x0
  80397f:	6a 00                	push   $0x0
  803981:	6a 00                	push   $0x0
  803983:	ff 75 0c             	pushl  0xc(%ebp)
  803986:	ff 75 08             	pushl  0x8(%ebp)
  803989:	6a 33                	push   $0x33
  80398b:	e8 af fa ff ff       	call   80343f <syscall>
  803990:	83 c4 18             	add    $0x18,%esp
	return;
  803993:	90                   	nop
}
  803994:	c9                   	leave  
  803995:	c3                   	ret    

00803996 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  803996:	55                   	push   %ebp
  803997:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  803999:	6a 00                	push   $0x0
  80399b:	6a 00                	push   $0x0
  80399d:	6a 00                	push   $0x0
  80399f:	ff 75 0c             	pushl  0xc(%ebp)
  8039a2:	ff 75 08             	pushl  0x8(%ebp)
  8039a5:	6a 34                	push   $0x34
  8039a7:	e8 93 fa ff ff       	call   80343f <syscall>
  8039ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8039af:	90                   	nop
}
  8039b0:	c9                   	leave  
  8039b1:	c3                   	ret    

008039b2 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8039b2:	55                   	push   %ebp
  8039b3:	89 e5                	mov    %esp,%ebp
  8039b5:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8039b8:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8039bf:	eb 36                	jmp    8039f7 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8039c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8039c4:	c1 e0 04             	shl    $0x4,%eax
  8039c7:	05 60 62 94 00       	add    $0x946260,%eax
  8039cc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8039d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8039d5:	c1 e0 04             	shl    $0x4,%eax
  8039d8:	05 64 62 94 00       	add    $0x946264,%eax
  8039dd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8039e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8039e6:	c1 e0 04             	shl    $0x4,%eax
  8039e9:	05 6c 62 94 00       	add    $0x94626c,%eax
  8039ee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8039f4:	ff 45 fc             	incl   -0x4(%ebp)
  8039f7:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8039fb:	7e c4                	jle    8039c1 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8039fd:	90                   	nop
  8039fe:	c9                   	leave  
  8039ff:	c3                   	ret    

00803a00 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  803a00:	55                   	push   %ebp
  803a01:	89 e5                	mov    %esp,%ebp
  803a03:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a06:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  803a0d:	eb 24                	jmp    803a33 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  803a0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a12:	c1 e0 04             	shl    $0x4,%eax
  803a15:	05 6c 62 94 00       	add    $0x94626c,%eax
  803a1a:	8b 00                	mov    (%eax),%eax
  803a1c:	83 ec 04             	sub    $0x4,%esp
  803a1f:	50                   	push   %eax
  803a20:	ff 75 f4             	pushl  -0xc(%ebp)
  803a23:	68 cc 54 80 00       	push   $0x8054cc
  803a28:	e8 a4 e3 ff ff       	call   801dd1 <cprintf>
  803a2d:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  803a30:	ff 45 f4             	incl   -0xc(%ebp)
  803a33:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803a37:	7e d6                	jle    803a0f <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  803a39:	90                   	nop
  803a3a:	c9                   	leave  
  803a3b:	c3                   	ret    

00803a3c <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  803a3c:	55                   	push   %ebp
  803a3d:	89 e5                	mov    %esp,%ebp
  803a3f:	83 ec 10             	sub    $0x10,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [1] get_block_size
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803a42:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803a46:	75 07                	jne    803a4f <get_block_size+0x13>
			return 0;
  803a48:	b8 00 00 00 00       	mov    $0x0,%eax
  803a4d:	eb 1c                	jmp    803a6b <get_block_size+0x2f>
		struct BlockMetaData *meta = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  803a52:	83 e8 0a             	sub    $0xa,%eax
  803a55:	89 45 fc             	mov    %eax,-0x4(%ebp)
		return BLOCK_SIZE(meta->level);
  803a58:	8b 45 fc             	mov    -0x4(%ebp),%eax
  803a5b:	8a 00                	mov    (%eax),%al
  803a5d:	0f b6 c0             	movzbl %al,%eax
  803a60:	ba 01 00 00 00       	mov    $0x1,%edx
  803a65:	88 c1                	mov    %al,%cl
  803a67:	d3 e2                	shl    %cl,%edx
  803a69:	89 d0                	mov    %edx,%eax
	//panic("get_block_size() not implemented");

}
  803a6b:	c9                   	leave  
  803a6c:	c3                   	ret    

00803a6d <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  803a6d:	55                   	push   %ebp
  803a6e:	89 e5                	mov    %esp,%ebp
  803a70:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [2] alloc_block
	//Your code is here
	//Comment the following line
	if (requiredSize == 0)
  803a73:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803a77:	75 0a                	jne    803a83 <alloc_block+0x16>
			return NULL;
  803a79:	b8 00 00 00 00       	mov    $0x0,%eax
  803a7e:	e9 b7 02 00 00       	jmp    803d3a <alloc_block+0x2cd>

		uint32 total_size = requiredSize + META_DATA_SIZE;
  803a83:	8b 45 08             	mov    0x8(%ebp),%eax
  803a86:	83 c0 0a             	add    $0xa,%eax
  803a89:	89 45 ec             	mov    %eax,-0x14(%ebp)
		int target_level = BUDDY_LOWER_LEVEL;
  803a8c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)

		while ((1 << target_level) < total_size)
  803a93:	eb 03                	jmp    803a98 <alloc_block+0x2b>
		{
			target_level++;
  803a95:	ff 45 f4             	incl   -0xc(%ebp)
			return NULL;

		uint32 total_size = requiredSize + META_DATA_SIZE;
		int target_level = BUDDY_LOWER_LEVEL;

		while ((1 << target_level) < total_size)
  803a98:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803a9b:	ba 01 00 00 00       	mov    $0x1,%edx
  803aa0:	88 c1                	mov    %al,%cl
  803aa2:	d3 e2                	shl    %cl,%edx
  803aa4:	89 d0                	mov    %edx,%eax
  803aa6:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803aa9:	72 ea                	jb     803a95 <alloc_block+0x28>
		{
			target_level++;
		}

		if (target_level > BUDDY_UPPER_LEVEL)
  803aab:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  803aaf:	7e 0a                	jle    803abb <alloc_block+0x4e>
			return NULL;
  803ab1:	b8 00 00 00 00       	mov    $0x0,%eax
  803ab6:	e9 7f 02 00 00       	jmp    803d3a <alloc_block+0x2cd>

		int current_level = target_level;
  803abb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803abe:	89 45 f0             	mov    %eax,-0x10(%ebp)

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803ac1:	eb 03                	jmp    803ac6 <alloc_block+0x59>
		{
			current_level++;
  803ac3:	ff 45 f0             	incl   -0x10(%ebp)
		if (target_level > BUDDY_UPPER_LEVEL)
			return NULL;

		int current_level = target_level;

		while (current_level <= BUDDY_UPPER_LEVEL && LIST_FIRST(&freeBlockLists[current_level]) == NULL)
  803ac6:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803aca:	7f 11                	jg     803add <alloc_block+0x70>
  803acc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803acf:	c1 e0 04             	shl    $0x4,%eax
  803ad2:	05 60 62 94 00       	add    $0x946260,%eax
  803ad7:	8b 00                	mov    (%eax),%eax
  803ad9:	85 c0                	test   %eax,%eax
  803adb:	74 e6                	je     803ac3 <alloc_block+0x56>
		{
			current_level++;
		}

		if (current_level > BUDDY_UPPER_LEVEL)
  803add:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803ae1:	0f 8e 94 00 00 00    	jle    803b7b <alloc_block+0x10e>
		{
			void *new_page = create_buddy_space();
  803ae7:	e8 09 f2 ff ff       	call   802cf5 <create_buddy_space>
  803aec:	89 45 e8             	mov    %eax,-0x18(%ebp)
			if (new_page == NULL)
  803aef:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  803af3:	75 0a                	jne    803aff <alloc_block+0x92>
				return NULL;
  803af5:	b8 00 00 00 00       	mov    $0x0,%eax
  803afa:	e9 3b 02 00 00       	jmp    803d3a <alloc_block+0x2cd>

			struct BlockMetaData *page_meta = (struct BlockMetaData *)new_page;
  803aff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803b02:	89 45 e4             	mov    %eax,-0x1c(%ebp)
			page_meta->level = BUDDY_UPPER_LEVEL;
  803b05:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b08:	c6 00 0b             	movb   $0xb,(%eax)
			page_meta->is_free = 1;
  803b0b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b0e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[BUDDY_UPPER_LEVEL]), page_meta);
  803b12:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803b16:	75 14                	jne    803b2c <alloc_block+0xbf>
  803b18:	83 ec 04             	sub    $0x4,%esp
  803b1b:	68 dc 54 80 00       	push   $0x8054dc
  803b20:	6a 5b                	push   $0x5b
  803b22:	68 ff 54 80 00       	push   $0x8054ff
  803b27:	e8 d7 df ff ff       	call   801b03 <_panic>
  803b2c:	8b 15 10 63 94 00    	mov    0x946310,%edx
  803b32:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b35:	89 50 02             	mov    %edx,0x2(%eax)
  803b38:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b3b:	8b 40 02             	mov    0x2(%eax),%eax
  803b3e:	85 c0                	test   %eax,%eax
  803b40:	74 0d                	je     803b4f <alloc_block+0xe2>
  803b42:	a1 10 63 94 00       	mov    0x946310,%eax
  803b47:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803b4a:	89 50 06             	mov    %edx,0x6(%eax)
  803b4d:	eb 08                	jmp    803b57 <alloc_block+0xea>
  803b4f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b52:	a3 14 63 94 00       	mov    %eax,0x946314
  803b57:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b5a:	a3 10 63 94 00       	mov    %eax,0x946310
  803b5f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803b62:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803b69:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803b6e:	40                   	inc    %eax
  803b6f:	a3 1c 63 94 00       	mov    %eax,0x94631c
			current_level = BUDDY_UPPER_LEVEL;
  803b74:	c7 45 f0 0b 00 00 00 	movl   $0xb,-0x10(%ebp)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
  803b7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803b7e:	c1 e0 04             	shl    $0x4,%eax
  803b81:	05 60 62 94 00       	add    $0x946260,%eax
  803b86:	8b 00                	mov    (%eax),%eax
  803b88:	89 45 e0             	mov    %eax,-0x20(%ebp)
		LIST_REMOVE(&(freeBlockLists[current_level]), block);
  803b8b:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  803b8f:	75 14                	jne    803ba5 <alloc_block+0x138>
  803b91:	83 ec 04             	sub    $0x4,%esp
  803b94:	68 17 55 80 00       	push   $0x805517
  803b99:	6a 60                	push   $0x60
  803b9b:	68 ff 54 80 00       	push   $0x8054ff
  803ba0:	e8 5e df ff ff       	call   801b03 <_panic>
  803ba5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803ba8:	8b 40 02             	mov    0x2(%eax),%eax
  803bab:	85 c0                	test   %eax,%eax
  803bad:	74 11                	je     803bc0 <alloc_block+0x153>
  803baf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bb2:	8b 40 02             	mov    0x2(%eax),%eax
  803bb5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803bb8:	8b 52 06             	mov    0x6(%edx),%edx
  803bbb:	89 50 06             	mov    %edx,0x6(%eax)
  803bbe:	eb 14                	jmp    803bd4 <alloc_block+0x167>
  803bc0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bc3:	8b 40 06             	mov    0x6(%eax),%eax
  803bc6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803bc9:	c1 e2 04             	shl    $0x4,%edx
  803bcc:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803bd2:	89 02                	mov    %eax,(%edx)
  803bd4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bd7:	8b 40 06             	mov    0x6(%eax),%eax
  803bda:	85 c0                	test   %eax,%eax
  803bdc:	74 11                	je     803bef <alloc_block+0x182>
  803bde:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803be1:	8b 40 06             	mov    0x6(%eax),%eax
  803be4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  803be7:	8b 52 02             	mov    0x2(%edx),%edx
  803bea:	89 50 02             	mov    %edx,0x2(%eax)
  803bed:	eb 14                	jmp    803c03 <alloc_block+0x196>
  803bef:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803bf2:	8b 40 02             	mov    0x2(%eax),%eax
  803bf5:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803bf8:	c1 e2 04             	shl    $0x4,%edx
  803bfb:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803c01:	89 02                	mov    %eax,(%edx)
  803c03:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c06:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803c0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c10:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803c17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c1a:	c1 e0 04             	shl    $0x4,%eax
  803c1d:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c22:	8b 00                	mov    (%eax),%eax
  803c24:	8d 50 ff             	lea    -0x1(%eax),%edx
  803c27:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c2a:	c1 e0 04             	shl    $0x4,%eax
  803c2d:	05 6c 62 94 00       	add    $0x94626c,%eax
  803c32:	89 10                	mov    %edx,(%eax)

		while (current_level > target_level)
  803c34:	e9 de 00 00 00       	jmp    803d17 <alloc_block+0x2aa>
		{
			current_level--;
  803c39:	ff 4d f0             	decl   -0x10(%ebp)

			uint32 block_va = (uint32)block;
  803c3c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c3f:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = block_va + BLOCK_SIZE(current_level);
  803c42:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c45:	ba 01 00 00 00       	mov    $0x1,%edx
  803c4a:	88 c1                	mov    %al,%cl
  803c4c:	d3 e2                	shl    %cl,%edx
  803c4e:	89 d0                	mov    %edx,%eax
  803c50:	89 c2                	mov    %eax,%edx
  803c52:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803c55:	01 d0                	add    %edx,%eax
  803c57:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803c5a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803c5d:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			block->level = current_level;
  803c60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c63:	88 c2                	mov    %al,%dl
  803c65:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c68:	88 10                	mov    %dl,(%eax)
			block->is_free = 1;
  803c6a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803c6d:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			buddy->level = current_level;
  803c71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c74:	88 c2                	mov    %al,%dl
  803c76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c79:	88 10                	mov    %dl,(%eax)
			buddy->is_free = 1;
  803c7b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803c7e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
  803c82:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803c86:	75 14                	jne    803c9c <alloc_block+0x22f>
  803c88:	83 ec 04             	sub    $0x4,%esp
  803c8b:	68 dc 54 80 00       	push   $0x8054dc
  803c90:	6a 70                	push   $0x70
  803c92:	68 ff 54 80 00       	push   $0x8054ff
  803c97:	e8 67 de ff ff       	call   801b03 <_panic>
  803c9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803c9f:	c1 e0 04             	shl    $0x4,%eax
  803ca2:	05 60 62 94 00       	add    $0x946260,%eax
  803ca7:	8b 10                	mov    (%eax),%edx
  803ca9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cac:	89 50 02             	mov    %edx,0x2(%eax)
  803caf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cb2:	8b 40 02             	mov    0x2(%eax),%eax
  803cb5:	85 c0                	test   %eax,%eax
  803cb7:	74 15                	je     803cce <alloc_block+0x261>
  803cb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cbc:	c1 e0 04             	shl    $0x4,%eax
  803cbf:	05 60 62 94 00       	add    $0x946260,%eax
  803cc4:	8b 00                	mov    (%eax),%eax
  803cc6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803cc9:	89 50 06             	mov    %edx,0x6(%eax)
  803ccc:	eb 11                	jmp    803cdf <alloc_block+0x272>
  803cce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cd1:	c1 e0 04             	shl    $0x4,%eax
  803cd4:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  803cda:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cdd:	89 02                	mov    %eax,(%edx)
  803cdf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803ce2:	c1 e0 04             	shl    $0x4,%eax
  803ce5:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  803ceb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cee:	89 02                	mov    %eax,(%edx)
  803cf0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803cf3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803cfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803cfd:	c1 e0 04             	shl    $0x4,%eax
  803d00:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d05:	8b 00                	mov    (%eax),%eax
  803d07:	8d 50 01             	lea    0x1(%eax),%edx
  803d0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d0d:	c1 e0 04             	shl    $0x4,%eax
  803d10:	05 6c 62 94 00       	add    $0x94626c,%eax
  803d15:	89 10                	mov    %edx,(%eax)
		}

		struct BlockMetaData *block = LIST_FIRST(&freeBlockLists[current_level]);
		LIST_REMOVE(&(freeBlockLists[current_level]), block);

		while (current_level > target_level)
  803d17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d1a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803d1d:	0f 8f 16 ff ff ff    	jg     803c39 <alloc_block+0x1cc>
			buddy->is_free = 1;

			LIST_INSERT_HEAD(&(freeBlockLists[current_level]), buddy);
		}

		block->level = target_level;
  803d23:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d26:	88 c2                	mov    %al,%dl
  803d28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d2b:	88 10                	mov    %dl,(%eax)
		block->is_free = 0;
  803d2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d30:	c6 40 01 00          	movb   $0x0,0x1(%eax)

		return (void *)((char *)block + META_DATA_SIZE);
  803d34:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803d37:	83 c0 0a             	add    $0xa,%eax
	//panic("alloc_block() not implemented");
}
  803d3a:	c9                   	leave  
  803d3b:	c3                   	ret    

00803d3c <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803d3c:	55                   	push   %ebp
  803d3d:	89 e5                	mov    %esp,%ebp
  803d3f:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
  803d42:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803d46:	0f 84 6e 03 00 00    	je     8040ba <free_block+0x37e>
			return;

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);
  803d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  803d4f:	83 e8 0a             	sub    $0xa,%eax
  803d52:	89 45 f4             	mov    %eax,-0xc(%ebp)

		if (block->is_free)
  803d55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d58:	8a 40 01             	mov    0x1(%eax),%al
  803d5b:	84 c0                	test   %al,%al
  803d5d:	0f 85 5a 03 00 00    	jne    8040bd <free_block+0x381>
			return;

		int current_level = block->level;
  803d63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d66:	8a 00                	mov    (%eax),%al
  803d68:	0f b6 c0             	movzbl %al,%eax
  803d6b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		block->is_free = 1;
  803d6e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d71:	c6 40 01 01          	movb   $0x1,0x1(%eax)

		uint32 block_va = (uint32)block;
  803d75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803d78:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);
  803d7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d7e:	89 45 e8             	mov    %eax,-0x18(%ebp)
  803d81:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803d84:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  803d89:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		while (current_level < BUDDY_UPPER_LEVEL)
  803d8c:	e9 34 01 00 00       	jmp    803ec5 <free_block+0x189>
		{
			uint32 offset = block_va - page_start_va;
  803d91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803d94:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803d97:	89 45 e0             	mov    %eax,-0x20(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
  803d9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803d9d:	ba 01 00 00 00       	mov    $0x1,%edx
  803da2:	88 c1                	mov    %al,%cl
  803da4:	d3 e2                	shl    %cl,%edx
  803da6:	89 d0                	mov    %edx,%eax
  803da8:	33 45 e0             	xor    -0x20(%ebp),%eax
  803dab:	89 45 dc             	mov    %eax,-0x24(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803dae:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803db1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  803db4:	01 d0                	add    %edx,%eax
  803db6:	89 45 d8             	mov    %eax,-0x28(%ebp)

			if (buddy_va >= page_start_va + PAGE_SIZE)
  803db9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803dbc:	05 00 10 00 00       	add    $0x1000,%eax
  803dc1:	3b 45 d8             	cmp    -0x28(%ebp),%eax
  803dc4:	0f 86 07 01 00 00    	jbe    803ed1 <free_block+0x195>
			{
				break;
			}

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803dca:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803dcd:	89 45 d4             	mov    %eax,-0x2c(%ebp)

			if (buddy->is_free && buddy->level == current_level)
  803dd0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803dd3:	8a 40 01             	mov    0x1(%eax),%al
  803dd6:	84 c0                	test   %al,%al
  803dd8:	0f 84 f4 00 00 00    	je     803ed2 <free_block+0x196>
  803dde:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803de1:	8a 00                	mov    (%eax),%al
  803de3:	0f b6 c0             	movzbl %al,%eax
  803de6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  803de9:	0f 85 e3 00 00 00    	jne    803ed2 <free_block+0x196>
			{
				LIST_REMOVE(&(freeBlockLists[current_level]), buddy);
  803def:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803df3:	75 17                	jne    803e0c <free_block+0xd0>
  803df5:	83 ec 04             	sub    $0x4,%esp
  803df8:	68 17 55 80 00       	push   $0x805517
  803dfd:	68 9f 00 00 00       	push   $0x9f
  803e02:	68 ff 54 80 00       	push   $0x8054ff
  803e07:	e8 f7 dc ff ff       	call   801b03 <_panic>
  803e0c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e0f:	8b 40 02             	mov    0x2(%eax),%eax
  803e12:	85 c0                	test   %eax,%eax
  803e14:	74 11                	je     803e27 <free_block+0xeb>
  803e16:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e19:	8b 40 02             	mov    0x2(%eax),%eax
  803e1c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e1f:	8b 52 06             	mov    0x6(%edx),%edx
  803e22:	89 50 06             	mov    %edx,0x6(%eax)
  803e25:	eb 14                	jmp    803e3b <free_block+0xff>
  803e27:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e2a:	8b 40 06             	mov    0x6(%eax),%eax
  803e2d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803e30:	c1 e2 04             	shl    $0x4,%edx
  803e33:	81 c2 64 62 94 00    	add    $0x946264,%edx
  803e39:	89 02                	mov    %eax,(%edx)
  803e3b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e3e:	8b 40 06             	mov    0x6(%eax),%eax
  803e41:	85 c0                	test   %eax,%eax
  803e43:	74 11                	je     803e56 <free_block+0x11a>
  803e45:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e48:	8b 40 06             	mov    0x6(%eax),%eax
  803e4b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e4e:	8b 52 02             	mov    0x2(%edx),%edx
  803e51:	89 50 02             	mov    %edx,0x2(%eax)
  803e54:	eb 14                	jmp    803e6a <free_block+0x12e>
  803e56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e59:	8b 40 02             	mov    0x2(%eax),%eax
  803e5c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803e5f:	c1 e2 04             	shl    $0x4,%edx
  803e62:	81 c2 60 62 94 00    	add    $0x946260,%edx
  803e68:	89 02                	mov    %eax,(%edx)
  803e6a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e6d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803e74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803e77:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803e7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e81:	c1 e0 04             	shl    $0x4,%eax
  803e84:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e89:	8b 00                	mov    (%eax),%eax
  803e8b:	8d 50 ff             	lea    -0x1(%eax),%edx
  803e8e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803e91:	c1 e0 04             	shl    $0x4,%eax
  803e94:	05 6c 62 94 00       	add    $0x94626c,%eax
  803e99:	89 10                	mov    %edx,(%eax)

				if ((uint32)buddy < (uint32)block)
  803e9b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803e9e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ea1:	39 c2                	cmp    %eax,%edx
  803ea3:	73 06                	jae    803eab <free_block+0x16f>
				{
					block = buddy;
  803ea5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803ea8:	89 45 f4             	mov    %eax,-0xc(%ebp)
				}

				current_level++;
  803eab:	ff 45 f0             	incl   -0x10(%ebp)
				block->level = current_level;
  803eae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803eb1:	88 c2                	mov    %al,%dl
  803eb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803eb6:	88 10                	mov    %dl,(%eax)
				block->is_free = 1;
  803eb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ebb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
				block_va = (uint32)block;
  803ebf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ec2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		block->is_free = 1;

		uint32 block_va = (uint32)block;
		uint32 page_start_va = ROUNDDOWN(block_va, PAGE_SIZE);

		while (current_level < BUDDY_UPPER_LEVEL)
  803ec5:	83 7d f0 0a          	cmpl   $0xa,-0x10(%ebp)
  803ec9:	0f 8e c2 fe ff ff    	jle    803d91 <free_block+0x55>
  803ecf:	eb 01                	jmp    803ed2 <free_block+0x196>
			uint32 buddy_offset = offset ^ BLOCK_SIZE(current_level);
			uint32 buddy_va = page_start_va + buddy_offset;

			if (buddy_va >= page_start_va + PAGE_SIZE)
			{
				break;
  803ed1:	90                   	nop
			{
				break;
			}
		}

		if (current_level == BUDDY_UPPER_LEVEL)
  803ed2:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803ed6:	0f 85 44 01 00 00    	jne    804020 <free_block+0x2e4>
		{
			uint32 offset = block_va - page_start_va;
  803edc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803edf:	2b 45 e4             	sub    -0x1c(%ebp),%eax
  803ee2:	89 45 d0             	mov    %eax,-0x30(%ebp)
			uint32 buddy_offset = offset ^ BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  803ee5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803ee8:	80 f4 08             	xor    $0x8,%ah
  803eeb:	89 45 cc             	mov    %eax,-0x34(%ebp)
			uint32 buddy_va = page_start_va + buddy_offset;
  803eee:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803ef1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803ef4:	01 d0                	add    %edx,%eax
  803ef6:	89 45 c8             	mov    %eax,-0x38(%ebp)

			struct BlockMetaData *buddy = (struct BlockMetaData *)buddy_va;
  803ef9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803efc:	89 45 c4             	mov    %eax,-0x3c(%ebp)

			if (buddy->is_free && buddy->level == BUDDY_UPPER_LEVEL)
  803eff:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f02:	8a 40 01             	mov    0x1(%eax),%al
  803f05:	84 c0                	test   %al,%al
  803f07:	0f 84 a9 00 00 00    	je     803fb6 <free_block+0x27a>
  803f0d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f10:	8a 00                	mov    (%eax),%al
  803f12:	3c 0b                	cmp    $0xb,%al
  803f14:	0f 85 9c 00 00 00    	jne    803fb6 <free_block+0x27a>
			{
				LIST_REMOVE(&(freeBlockLists[BUDDY_UPPER_LEVEL]), buddy);
  803f1a:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803f1e:	75 17                	jne    803f37 <free_block+0x1fb>
  803f20:	83 ec 04             	sub    $0x4,%esp
  803f23:	68 17 55 80 00       	push   $0x805517
  803f28:	68 bb 00 00 00       	push   $0xbb
  803f2d:	68 ff 54 80 00       	push   $0x8054ff
  803f32:	e8 cc db ff ff       	call   801b03 <_panic>
  803f37:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f3a:	8b 40 02             	mov    0x2(%eax),%eax
  803f3d:	85 c0                	test   %eax,%eax
  803f3f:	74 11                	je     803f52 <free_block+0x216>
  803f41:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f44:	8b 40 02             	mov    0x2(%eax),%eax
  803f47:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803f4a:	8b 52 06             	mov    0x6(%edx),%edx
  803f4d:	89 50 06             	mov    %edx,0x6(%eax)
  803f50:	eb 0b                	jmp    803f5d <free_block+0x221>
  803f52:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f55:	8b 40 06             	mov    0x6(%eax),%eax
  803f58:	a3 14 63 94 00       	mov    %eax,0x946314
  803f5d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f60:	8b 40 06             	mov    0x6(%eax),%eax
  803f63:	85 c0                	test   %eax,%eax
  803f65:	74 11                	je     803f78 <free_block+0x23c>
  803f67:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f6a:	8b 40 06             	mov    0x6(%eax),%eax
  803f6d:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803f70:	8b 52 02             	mov    0x2(%edx),%edx
  803f73:	89 50 02             	mov    %edx,0x2(%eax)
  803f76:	eb 0b                	jmp    803f83 <free_block+0x247>
  803f78:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f7b:	8b 40 02             	mov    0x2(%eax),%eax
  803f7e:	a3 10 63 94 00       	mov    %eax,0x946310
  803f83:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f86:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803f8d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803f90:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803f97:	a1 1c 63 94 00       	mov    0x94631c,%eax
  803f9c:	48                   	dec    %eax
  803f9d:	a3 1c 63 94 00       	mov    %eax,0x94631c
				delete_buddy_space((void *)page_start_va);
  803fa2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803fa5:	83 ec 0c             	sub    $0xc,%esp
  803fa8:	50                   	push   %eax
  803fa9:	e8 11 ee ff ff       	call   802dbf <delete_buddy_space>
  803fae:	83 c4 10             	add    $0x10,%esp
  803fb1:	e9 08 01 00 00       	jmp    8040be <free_block+0x382>
			}
			else
			{
				LIST_INSERT_TAIL(&(freeBlockLists[BUDDY_UPPER_LEVEL]), block);
  803fb6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  803fba:	75 17                	jne    803fd3 <free_block+0x297>
  803fbc:	83 ec 04             	sub    $0x4,%esp
  803fbf:	68 38 55 80 00       	push   $0x805538
  803fc4:	68 c0 00 00 00       	push   $0xc0
  803fc9:	68 ff 54 80 00       	push   $0x8054ff
  803fce:	e8 30 db ff ff       	call   801b03 <_panic>
  803fd3:	8b 15 14 63 94 00    	mov    0x946314,%edx
  803fd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fdc:	89 50 06             	mov    %edx,0x6(%eax)
  803fdf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803fe2:	8b 40 06             	mov    0x6(%eax),%eax
  803fe5:	85 c0                	test   %eax,%eax
  803fe7:	74 0d                	je     803ff6 <free_block+0x2ba>
  803fe9:	a1 14 63 94 00       	mov    0x946314,%eax
  803fee:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803ff1:	89 50 02             	mov    %edx,0x2(%eax)
  803ff4:	eb 08                	jmp    803ffe <free_block+0x2c2>
  803ff6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803ff9:	a3 10 63 94 00       	mov    %eax,0x946310
  803ffe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804001:	a3 14 63 94 00       	mov    %eax,0x946314
  804006:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804009:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  804010:	a1 1c 63 94 00       	mov    0x94631c,%eax
  804015:	40                   	inc    %eax
  804016:	a3 1c 63 94 00       	mov    %eax,0x94631c
  80401b:	e9 9e 00 00 00       	jmp    8040be <free_block+0x382>
			}
		}
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
  804020:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  804024:	75 17                	jne    80403d <free_block+0x301>
  804026:	83 ec 04             	sub    $0x4,%esp
  804029:	68 38 55 80 00       	push   $0x805538
  80402e:	68 c5 00 00 00       	push   $0xc5
  804033:	68 ff 54 80 00       	push   $0x8054ff
  804038:	e8 c6 da ff ff       	call   801b03 <_panic>
  80403d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804040:	c1 e0 04             	shl    $0x4,%eax
  804043:	05 64 62 94 00       	add    $0x946264,%eax
  804048:	8b 10                	mov    (%eax),%edx
  80404a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80404d:	89 50 06             	mov    %edx,0x6(%eax)
  804050:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804053:	8b 40 06             	mov    0x6(%eax),%eax
  804056:	85 c0                	test   %eax,%eax
  804058:	74 15                	je     80406f <free_block+0x333>
  80405a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80405d:	c1 e0 04             	shl    $0x4,%eax
  804060:	05 64 62 94 00       	add    $0x946264,%eax
  804065:	8b 00                	mov    (%eax),%eax
  804067:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80406a:	89 50 02             	mov    %edx,0x2(%eax)
  80406d:	eb 11                	jmp    804080 <free_block+0x344>
  80406f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804072:	c1 e0 04             	shl    $0x4,%eax
  804075:	8d 90 60 62 94 00    	lea    0x946260(%eax),%edx
  80407b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80407e:	89 02                	mov    %eax,(%edx)
  804080:	8b 45 f0             	mov    -0x10(%ebp),%eax
  804083:	c1 e0 04             	shl    $0x4,%eax
  804086:	8d 90 64 62 94 00    	lea    0x946264(%eax),%edx
  80408c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80408f:	89 02                	mov    %eax,(%edx)
  804091:	8b 45 f4             	mov    -0xc(%ebp),%eax
  804094:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80409b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80409e:	c1 e0 04             	shl    $0x4,%eax
  8040a1:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040a6:	8b 00                	mov    (%eax),%eax
  8040a8:	8d 50 01             	lea    0x1(%eax),%edx
  8040ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8040ae:	c1 e0 04             	shl    $0x4,%eax
  8040b1:	05 6c 62 94 00       	add    $0x94626c,%eax
  8040b6:	89 10                	mov    %edx,(%eax)
  8040b8:	eb 04                	jmp    8040be <free_block+0x382>
{
	//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [3] free_block
	//Your code is here
	//Comment the following line
	if (va == NULL)
			return;
  8040ba:	90                   	nop
  8040bb:	eb 01                	jmp    8040be <free_block+0x382>

		struct BlockMetaData *block = (struct BlockMetaData *)((char *)va - META_DATA_SIZE);

		if (block->is_free)
			return;
  8040bd:	90                   	nop
		else
		{
			LIST_INSERT_TAIL(&(freeBlockLists[current_level]), block);
		}
	//panic("free_block() not implemented");
}
  8040be:	c9                   	leave  
  8040bf:	c3                   	ret    

008040c0 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8040c0:	55                   	push   %ebp
  8040c1:	89 e5                	mov    %esp,%ebp
  8040c3:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8040c6:	83 ec 04             	sub    $0x4,%esp
  8040c9:	68 5c 55 80 00       	push   $0x80555c
  8040ce:	68 d6 00 00 00       	push   $0xd6
  8040d3:	68 ff 54 80 00       	push   $0x8054ff
  8040d8:	e8 26 da ff ff       	call   801b03 <_panic>
  8040dd:	66 90                	xchg   %ax,%ax
  8040df:	90                   	nop

008040e0 <__udivdi3>:
  8040e0:	55                   	push   %ebp
  8040e1:	57                   	push   %edi
  8040e2:	56                   	push   %esi
  8040e3:	53                   	push   %ebx
  8040e4:	83 ec 1c             	sub    $0x1c,%esp
  8040e7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8040eb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8040ef:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8040f3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8040f7:	89 ca                	mov    %ecx,%edx
  8040f9:	89 f8                	mov    %edi,%eax
  8040fb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8040ff:	85 f6                	test   %esi,%esi
  804101:	75 2d                	jne    804130 <__udivdi3+0x50>
  804103:	39 cf                	cmp    %ecx,%edi
  804105:	77 65                	ja     80416c <__udivdi3+0x8c>
  804107:	89 fd                	mov    %edi,%ebp
  804109:	85 ff                	test   %edi,%edi
  80410b:	75 0b                	jne    804118 <__udivdi3+0x38>
  80410d:	b8 01 00 00 00       	mov    $0x1,%eax
  804112:	31 d2                	xor    %edx,%edx
  804114:	f7 f7                	div    %edi
  804116:	89 c5                	mov    %eax,%ebp
  804118:	31 d2                	xor    %edx,%edx
  80411a:	89 c8                	mov    %ecx,%eax
  80411c:	f7 f5                	div    %ebp
  80411e:	89 c1                	mov    %eax,%ecx
  804120:	89 d8                	mov    %ebx,%eax
  804122:	f7 f5                	div    %ebp
  804124:	89 cf                	mov    %ecx,%edi
  804126:	89 fa                	mov    %edi,%edx
  804128:	83 c4 1c             	add    $0x1c,%esp
  80412b:	5b                   	pop    %ebx
  80412c:	5e                   	pop    %esi
  80412d:	5f                   	pop    %edi
  80412e:	5d                   	pop    %ebp
  80412f:	c3                   	ret    
  804130:	39 ce                	cmp    %ecx,%esi
  804132:	77 28                	ja     80415c <__udivdi3+0x7c>
  804134:	0f bd fe             	bsr    %esi,%edi
  804137:	83 f7 1f             	xor    $0x1f,%edi
  80413a:	75 40                	jne    80417c <__udivdi3+0x9c>
  80413c:	39 ce                	cmp    %ecx,%esi
  80413e:	72 0a                	jb     80414a <__udivdi3+0x6a>
  804140:	3b 44 24 08          	cmp    0x8(%esp),%eax
  804144:	0f 87 9e 00 00 00    	ja     8041e8 <__udivdi3+0x108>
  80414a:	b8 01 00 00 00       	mov    $0x1,%eax
  80414f:	89 fa                	mov    %edi,%edx
  804151:	83 c4 1c             	add    $0x1c,%esp
  804154:	5b                   	pop    %ebx
  804155:	5e                   	pop    %esi
  804156:	5f                   	pop    %edi
  804157:	5d                   	pop    %ebp
  804158:	c3                   	ret    
  804159:	8d 76 00             	lea    0x0(%esi),%esi
  80415c:	31 ff                	xor    %edi,%edi
  80415e:	31 c0                	xor    %eax,%eax
  804160:	89 fa                	mov    %edi,%edx
  804162:	83 c4 1c             	add    $0x1c,%esp
  804165:	5b                   	pop    %ebx
  804166:	5e                   	pop    %esi
  804167:	5f                   	pop    %edi
  804168:	5d                   	pop    %ebp
  804169:	c3                   	ret    
  80416a:	66 90                	xchg   %ax,%ax
  80416c:	89 d8                	mov    %ebx,%eax
  80416e:	f7 f7                	div    %edi
  804170:	31 ff                	xor    %edi,%edi
  804172:	89 fa                	mov    %edi,%edx
  804174:	83 c4 1c             	add    $0x1c,%esp
  804177:	5b                   	pop    %ebx
  804178:	5e                   	pop    %esi
  804179:	5f                   	pop    %edi
  80417a:	5d                   	pop    %ebp
  80417b:	c3                   	ret    
  80417c:	bd 20 00 00 00       	mov    $0x20,%ebp
  804181:	89 eb                	mov    %ebp,%ebx
  804183:	29 fb                	sub    %edi,%ebx
  804185:	89 f9                	mov    %edi,%ecx
  804187:	d3 e6                	shl    %cl,%esi
  804189:	89 c5                	mov    %eax,%ebp
  80418b:	88 d9                	mov    %bl,%cl
  80418d:	d3 ed                	shr    %cl,%ebp
  80418f:	89 e9                	mov    %ebp,%ecx
  804191:	09 f1                	or     %esi,%ecx
  804193:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  804197:	89 f9                	mov    %edi,%ecx
  804199:	d3 e0                	shl    %cl,%eax
  80419b:	89 c5                	mov    %eax,%ebp
  80419d:	89 d6                	mov    %edx,%esi
  80419f:	88 d9                	mov    %bl,%cl
  8041a1:	d3 ee                	shr    %cl,%esi
  8041a3:	89 f9                	mov    %edi,%ecx
  8041a5:	d3 e2                	shl    %cl,%edx
  8041a7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8041ab:	88 d9                	mov    %bl,%cl
  8041ad:	d3 e8                	shr    %cl,%eax
  8041af:	09 c2                	or     %eax,%edx
  8041b1:	89 d0                	mov    %edx,%eax
  8041b3:	89 f2                	mov    %esi,%edx
  8041b5:	f7 74 24 0c          	divl   0xc(%esp)
  8041b9:	89 d6                	mov    %edx,%esi
  8041bb:	89 c3                	mov    %eax,%ebx
  8041bd:	f7 e5                	mul    %ebp
  8041bf:	39 d6                	cmp    %edx,%esi
  8041c1:	72 19                	jb     8041dc <__udivdi3+0xfc>
  8041c3:	74 0b                	je     8041d0 <__udivdi3+0xf0>
  8041c5:	89 d8                	mov    %ebx,%eax
  8041c7:	31 ff                	xor    %edi,%edi
  8041c9:	e9 58 ff ff ff       	jmp    804126 <__udivdi3+0x46>
  8041ce:	66 90                	xchg   %ax,%ax
  8041d0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8041d4:	89 f9                	mov    %edi,%ecx
  8041d6:	d3 e2                	shl    %cl,%edx
  8041d8:	39 c2                	cmp    %eax,%edx
  8041da:	73 e9                	jae    8041c5 <__udivdi3+0xe5>
  8041dc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8041df:	31 ff                	xor    %edi,%edi
  8041e1:	e9 40 ff ff ff       	jmp    804126 <__udivdi3+0x46>
  8041e6:	66 90                	xchg   %ax,%ax
  8041e8:	31 c0                	xor    %eax,%eax
  8041ea:	e9 37 ff ff ff       	jmp    804126 <__udivdi3+0x46>
  8041ef:	90                   	nop

008041f0 <__umoddi3>:
  8041f0:	55                   	push   %ebp
  8041f1:	57                   	push   %edi
  8041f2:	56                   	push   %esi
  8041f3:	53                   	push   %ebx
  8041f4:	83 ec 1c             	sub    $0x1c,%esp
  8041f7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8041fb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8041ff:	8b 7c 24 38          	mov    0x38(%esp),%edi
  804203:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  804207:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80420b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80420f:	89 f3                	mov    %esi,%ebx
  804211:	89 fa                	mov    %edi,%edx
  804213:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804217:	89 34 24             	mov    %esi,(%esp)
  80421a:	85 c0                	test   %eax,%eax
  80421c:	75 1a                	jne    804238 <__umoddi3+0x48>
  80421e:	39 f7                	cmp    %esi,%edi
  804220:	0f 86 a2 00 00 00    	jbe    8042c8 <__umoddi3+0xd8>
  804226:	89 c8                	mov    %ecx,%eax
  804228:	89 f2                	mov    %esi,%edx
  80422a:	f7 f7                	div    %edi
  80422c:	89 d0                	mov    %edx,%eax
  80422e:	31 d2                	xor    %edx,%edx
  804230:	83 c4 1c             	add    $0x1c,%esp
  804233:	5b                   	pop    %ebx
  804234:	5e                   	pop    %esi
  804235:	5f                   	pop    %edi
  804236:	5d                   	pop    %ebp
  804237:	c3                   	ret    
  804238:	39 f0                	cmp    %esi,%eax
  80423a:	0f 87 ac 00 00 00    	ja     8042ec <__umoddi3+0xfc>
  804240:	0f bd e8             	bsr    %eax,%ebp
  804243:	83 f5 1f             	xor    $0x1f,%ebp
  804246:	0f 84 ac 00 00 00    	je     8042f8 <__umoddi3+0x108>
  80424c:	bf 20 00 00 00       	mov    $0x20,%edi
  804251:	29 ef                	sub    %ebp,%edi
  804253:	89 fe                	mov    %edi,%esi
  804255:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  804259:	89 e9                	mov    %ebp,%ecx
  80425b:	d3 e0                	shl    %cl,%eax
  80425d:	89 d7                	mov    %edx,%edi
  80425f:	89 f1                	mov    %esi,%ecx
  804261:	d3 ef                	shr    %cl,%edi
  804263:	09 c7                	or     %eax,%edi
  804265:	89 e9                	mov    %ebp,%ecx
  804267:	d3 e2                	shl    %cl,%edx
  804269:	89 14 24             	mov    %edx,(%esp)
  80426c:	89 d8                	mov    %ebx,%eax
  80426e:	d3 e0                	shl    %cl,%eax
  804270:	89 c2                	mov    %eax,%edx
  804272:	8b 44 24 08          	mov    0x8(%esp),%eax
  804276:	d3 e0                	shl    %cl,%eax
  804278:	89 44 24 04          	mov    %eax,0x4(%esp)
  80427c:	8b 44 24 08          	mov    0x8(%esp),%eax
  804280:	89 f1                	mov    %esi,%ecx
  804282:	d3 e8                	shr    %cl,%eax
  804284:	09 d0                	or     %edx,%eax
  804286:	d3 eb                	shr    %cl,%ebx
  804288:	89 da                	mov    %ebx,%edx
  80428a:	f7 f7                	div    %edi
  80428c:	89 d3                	mov    %edx,%ebx
  80428e:	f7 24 24             	mull   (%esp)
  804291:	89 c6                	mov    %eax,%esi
  804293:	89 d1                	mov    %edx,%ecx
  804295:	39 d3                	cmp    %edx,%ebx
  804297:	0f 82 87 00 00 00    	jb     804324 <__umoddi3+0x134>
  80429d:	0f 84 91 00 00 00    	je     804334 <__umoddi3+0x144>
  8042a3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8042a7:	29 f2                	sub    %esi,%edx
  8042a9:	19 cb                	sbb    %ecx,%ebx
  8042ab:	89 d8                	mov    %ebx,%eax
  8042ad:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8042b1:	d3 e0                	shl    %cl,%eax
  8042b3:	89 e9                	mov    %ebp,%ecx
  8042b5:	d3 ea                	shr    %cl,%edx
  8042b7:	09 d0                	or     %edx,%eax
  8042b9:	89 e9                	mov    %ebp,%ecx
  8042bb:	d3 eb                	shr    %cl,%ebx
  8042bd:	89 da                	mov    %ebx,%edx
  8042bf:	83 c4 1c             	add    $0x1c,%esp
  8042c2:	5b                   	pop    %ebx
  8042c3:	5e                   	pop    %esi
  8042c4:	5f                   	pop    %edi
  8042c5:	5d                   	pop    %ebp
  8042c6:	c3                   	ret    
  8042c7:	90                   	nop
  8042c8:	89 fd                	mov    %edi,%ebp
  8042ca:	85 ff                	test   %edi,%edi
  8042cc:	75 0b                	jne    8042d9 <__umoddi3+0xe9>
  8042ce:	b8 01 00 00 00       	mov    $0x1,%eax
  8042d3:	31 d2                	xor    %edx,%edx
  8042d5:	f7 f7                	div    %edi
  8042d7:	89 c5                	mov    %eax,%ebp
  8042d9:	89 f0                	mov    %esi,%eax
  8042db:	31 d2                	xor    %edx,%edx
  8042dd:	f7 f5                	div    %ebp
  8042df:	89 c8                	mov    %ecx,%eax
  8042e1:	f7 f5                	div    %ebp
  8042e3:	89 d0                	mov    %edx,%eax
  8042e5:	e9 44 ff ff ff       	jmp    80422e <__umoddi3+0x3e>
  8042ea:	66 90                	xchg   %ax,%ax
  8042ec:	89 c8                	mov    %ecx,%eax
  8042ee:	89 f2                	mov    %esi,%edx
  8042f0:	83 c4 1c             	add    $0x1c,%esp
  8042f3:	5b                   	pop    %ebx
  8042f4:	5e                   	pop    %esi
  8042f5:	5f                   	pop    %edi
  8042f6:	5d                   	pop    %ebp
  8042f7:	c3                   	ret    
  8042f8:	3b 04 24             	cmp    (%esp),%eax
  8042fb:	72 06                	jb     804303 <__umoddi3+0x113>
  8042fd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  804301:	77 0f                	ja     804312 <__umoddi3+0x122>
  804303:	89 f2                	mov    %esi,%edx
  804305:	29 f9                	sub    %edi,%ecx
  804307:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80430b:	89 14 24             	mov    %edx,(%esp)
  80430e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  804312:	8b 44 24 04          	mov    0x4(%esp),%eax
  804316:	8b 14 24             	mov    (%esp),%edx
  804319:	83 c4 1c             	add    $0x1c,%esp
  80431c:	5b                   	pop    %ebx
  80431d:	5e                   	pop    %esi
  80431e:	5f                   	pop    %edi
  80431f:	5d                   	pop    %ebp
  804320:	c3                   	ret    
  804321:	8d 76 00             	lea    0x0(%esi),%esi
  804324:	2b 04 24             	sub    (%esp),%eax
  804327:	19 fa                	sbb    %edi,%edx
  804329:	89 d1                	mov    %edx,%ecx
  80432b:	89 c6                	mov    %eax,%esi
  80432d:	e9 71 ff ff ff       	jmp    8042a3 <__umoddi3+0xb3>
  804332:	66 90                	xchg   %ax,%ax
  804334:	39 44 24 04          	cmp    %eax,0x4(%esp)
  804338:	72 ea                	jb     804324 <__umoddi3+0x134>
  80433a:	89 d9                	mov    %ebx,%ecx
  80433c:	e9 62 ff ff ff       	jmp    8042a3 <__umoddi3+0xb3>
