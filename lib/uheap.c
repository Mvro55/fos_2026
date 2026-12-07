#include <inc/lib.h>

/************************************************************************************/
//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
	if(__firstTimeFlag)
	{
		buddy_init();
		uheapPlaceStrategy = sys_get_uheap_strategy();
		uheapPageAllocStart = USER_HEAP_START;
		uheapPageAllocBreak = USER_HEAP_START;
		__firstTimeFlag = 0;
	}
}
/************************************************************************************/

//==================================================================================//
//============================ REQUIRED FUNCTIONS ==================================//
//==================================================================================//

/**************************************************/
/* BLOCK ALLOCATOR */
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
	//TODO: [PROJECT'26.IM#2] USER HEAP - [1] create_buddy_space
	//Your code is here
	//Comment the following line
	//panic("create_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		void *p = malloc(PAGE_SIZE);
		if (p == NULL)
			return NULL;
		uint32 idx = ((uint32)p - uheapPageAllocStart) / PAGE_SIZE;
		__uhm[2 * idx] = 1 | (2u << 28);
		struct BlockMetaData *rb = (struct BlockMetaData *)((uint32)p + BLOCK_SIZE(BUDDY_UPPER_LEVEL));
		rb->level = BUDDY_UPPER_LEVEL;
		rb->is_free = 1;
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL], rb);
		return p;
}
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
	//TODO: [PROJECT'26.IM#2] USER HEAP - [2] delete_buddy_space
	//Your code is here
	//Comment the following line
	//panic("delete_buddy_space() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 addr = (uint32)va;
		if (addr < uheapPageAllocStart || addr >= uheapPageAllocBreak || (addr % PAGE_SIZE) != 0)
			panic("delete_buddy_space(): invalid address %x", addr);
		uint32 idx = (addr - uheapPageAllocStart) / PAGE_SIZE;
		if ((__uhm[2 * idx] >> 28) != 2)
			panic("delete_buddy_space(): %x is not a buddy system page", addr);
		__uhm[2 * idx] = 1 | (1u << 28);
		free(va);
}

/**************************************************/
/* PAGE ALLOCATOR */
/**************************************************/
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	if (size == 0) return NULL ;
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	extern uint32 __uhm[];
		asm(".comm __uhm,%c0,32" :: "i"(8 * ((USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE) + 8));

		if (size <= DYN_ALLOC_MAX_BLOCK_SIZE - META_DATA_SIZE)
			return alloc_block(size);
		if (size > USER_HEAP_MAX - USER_HEAP_START)
			return NULL;

		uint32 need = ROUNDUP(size, PAGE_SIZE) / PAGE_SIZE;
		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 cur = __uhm[head], prv = 0;
		uint32 exLink = 0, exPrv = 0, wLink = 0, wPrv = 0, wLen = 0;

		while (cur != 0)
		{
			uint32 len = __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
			if (len == need)
			{
				exLink = cur;
				exPrv = prv;
				break;
			}
			if (len > wLen)
			{
				wLen = len;
				wLink = cur;
				wPrv = prv;
			}
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		uint32 idx;
		if (exLink != 0)
		{
			idx = exLink - 1;
			if (exPrv == 0)
				__uhm[head] = __uhm[2 * idx + 1];
			else
				__uhm[2 * (exPrv - 1) + 1] = __uhm[2 * idx + 1];
		}
		else if (wLen > need)
		{
			idx = wLink - 1;
			uint32 r = idx + need;
			__uhm[2 * r] = (wLen - need) | (3u << 28);
			__uhm[2 * r + 1] = __uhm[2 * idx + 1];
			if (wPrv == 0)
				__uhm[head] = r + 1;
			else
				__uhm[2 * (wPrv - 1) + 1] = r + 1;
		}
		else
		{
			idx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
			if (idx + need > total)
				return NULL;
			uheapPageAllocBreak += need * PAGE_SIZE;
		}

		__uhm[2 * idx] = need | (1u << 28);
		__uhm[2 * idx + 1] = 0;
		uint32 va = uheapPageAllocStart + idx * PAGE_SIZE;
		sys_allocate_user_mem(va, need * PAGE_SIZE);
		return (void *)va;
}

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	extern uint32 __uhm[];
		uint32 va = (uint32)virtual_address;
		if (va < uheapPageAllocStart || va >= uheapPageAllocBreak)
			panic("free(): invalid virtual address %x", va);

		uint32 pageVA = ROUNDDOWN(va, PAGE_SIZE);
		uint32 idx = (pageVA - uheapPageAllocStart) / PAGE_SIZE;
		uint32 type = __uhm[2 * idx] >> 28;

		if (type == 2 && va != pageVA)
		{
			free_block(virtual_address);
			return;
		}
		if (type != 1 || va != pageVA)
			panic("free(): invalid virtual address %x", va);

		uint32 npages = __uhm[2 * idx] & 0x0FFFFFFF;
		sys_free_user_mem(va, npages * PAGE_SIZE);

		uint32 total = (USER_HEAP_MAX - USER_HEAP_START) / PAGE_SIZE;
		uint32 head = 2 * total;
		uint32 breakIdx = (uheapPageAllocBreak - uheapPageAllocStart) / PAGE_SIZE;
		uint32 pp = 0, prv = 0, cur = __uhm[head];

		while (cur != 0 && (cur - 1) < idx)
		{
			pp = prv;
			prv = cur;
			cur = __uhm[2 * (cur - 1) + 1];
		}

		__uhm[2 * idx] = 0;
		__uhm[2 * idx + 1] = 0;

		uint32 start = idx, len = npages, nxt = cur, pred = prv, link;

		if (cur != 0 && (cur - 1) == idx + npages)
		{
			len += __uhm[2 * (cur - 1)] & 0x0FFFFFFF;
			nxt = __uhm[2 * (cur - 1) + 1];
			__uhm[2 * (cur - 1)] = 0;
			__uhm[2 * (cur - 1) + 1] = 0;
		}
		if (prv != 0 && (prv - 1) + (__uhm[2 * (prv - 1)] & 0x0FFFFFFF) == idx)
		{
			start = prv - 1;
			len += __uhm[2 * start] & 0x0FFFFFFF;
			pred = pp;
		}

		if (start + len == breakIdx)
		{
			__uhm[2 * start] = 0;
			__uhm[2 * start + 1] = 0;
			link = 0;
			uheapPageAllocBreak = uheapPageAllocStart + start * PAGE_SIZE;
		}
		else
		{
			__uhm[2 * start] = len | (3u << 28);
			__uhm[2 * start + 1] = nxt;
			link = start + 1;
		}

		if (pred == 0)
			__uhm[head] = link;
		else
			__uhm[2 * (pred - 1) + 1] = link;
}

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	if (size == 0) return NULL ;
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
}

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
}


//==================================================================================//
//============================== BONUS FUNCTIONS ===================================//
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
}
