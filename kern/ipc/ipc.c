/*
 * ipc.c
 *
 *  Created on: Sep 28, 2026
 *      Author: HP
 */
#include <kern/ipc/ipc.h>
#include <inc/error.h>
#include <kern/mem/kheap.h>
#include <kern/cpu/sched.h>
#include <kern/proc/user_environment.h>
#include <kern/cpu/cpu.h>


//==================================================================================//
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
/******************************************************************************/
//TODO: [PROJECT'26.IM#5] IPC#2 - [0] GIVEN FUNCTIONS
//=============================
// [1] Allocate MailboxHandle:
//=============================
//Allocate MailboxHandle object from the local storage of the given env
//Return:
//	a) if found: new MailboxHandle object
//	b) else: NULL
struct MailboxHandle* allocate_mailbox_handle(struct Env* e)
{
	struct MailboxHandle* handle = LIST_FIRST(&(e->__fmbhl__));
	if (handle == NULL) return NULL;
	LIST_REMOVE(&(e->__fmbhl__), handle);
	return handle;
}
//===========================
// [2] Free MailboxHandle:
//===========================
//Free MailboxHandle object by adding it to the local storage of the given env
void free_mailbox_handle(struct Env* e, struct MailboxHandle* mailboxHandle)
{
	if (mailboxHandle == NULL) return ;
	memset(mailboxHandle, 0, sizeof(struct MailboxHandle));
	LIST_INSERT_HEAD(&(e->__fmbhl__), mailboxHandle);
}
/******************************************************************************/

//=====================================================================================//
//============================== REQUIRED FUNCTIONS ===================================//
//=====================================================================================//

/**********************/
/*Kernel IPC Functions*/
/**********************/
int ipc_create_env_mailbox(struct Env *e, uint32 mailboxSize)
{
	//TODO: [PROJECT'26.IM#4] IPC#1 - [2] ipc_create_env_mailbox
	//Your code is here
	//Comment the following line
	//warn("Not Implemented Yet!");
	struct Mailbox *mb = (struct Mailbox *) kmalloc(sizeof(struct Mailbox));
	if (mb == NULL)
		return E_NO_MEM;
	memset(mb, 0, sizeof(struct Mailbox));
	mb->ownerID = e->env_id;
	strncpy(mb->name, e->prog_name, NAMELEN - 1);
	LIST_INIT(&(mb->messages));
	mb->msgsCnt = 0;
	mb->msgsMaxCnt = mailboxSize;
	init_channel(&(mb->blockedSenders), "Mailbox Senders");
	init_channel(&(mb->blockedReceivers), "Mailbox Receivers");
	init_kspinlock(&(mb->lk), "Mailbox Lock");
	e->myMailBox = mb;

	//Note: this function already called in initialize_environment(...)
	return 0;
}
int ipc_delete_env_mailbox(struct Env *e)
{
	//TODO: [PROJECT'26.IM#4] IPC#1 - [3] ipc_delete_env_mailbox
	//Your code is here
	//Comment the following line
	//panic("ipc_delete_env_mailbox() is not implemented yet...!!");
	struct Mailbox *mb = e->myMailBox;
	if (mb == NULL)
		return 0;
	e->myMailBox = NULL;

	acquire_kspinlock(&(mb->lk));

	struct Message *msg;
	while ((msg = LIST_FIRST(&(mb->messages))) != NULL)
	{
		LIST_REMOVE(&(mb->messages), msg);
		kfree(msg);
	}

	int woken = 0;
	while (1)
	{
		struct Env *blocked = NULL;
		int qlockHeld = holding_kspinlock(&ProcessQueues.qlock);
		if (!qlockHeld)
			acquire_kspinlock(&ProcessQueues.qlock);
		blocked = dequeue(&(mb->blockedSenders.queue));
		if (blocked != NULL)
			sched_insert_ready(blocked);
		if (!qlockHeld)
			release_kspinlock(&ProcessQueues.qlock);
		if (blocked == NULL)
			break;
		woken++;

		struct Mailbox *senderMb = blocked->myMailBox;
		struct Message *notice = (struct Message *) kmalloc(sizeof(struct Message));
		if (senderMb == NULL || notice == NULL)
		{
			if (notice != NULL)
				kfree(notice);
			continue;
		}
		memset(notice, 0, sizeof(struct Message));
		notice->senderID = e->env_id;
		notice->receiverID = blocked->env_id;
		notice->type = MSG_SEND_INV_MB;
		notice->length = 0;
		acquire_kspinlock(&(senderMb->lk));
		LIST_INSERT_TAIL(&(senderMb->messages), notice);
		senderMb->msgsCnt++;
		release_kspinlock(&(senderMb->lk));
	}

	mb->ownerID = 0;
	memset(mb->name, 0, NAMELEN);
	LIST_INIT(&(mb->messages));
	memset(mb->senders, 0, sizeof(mb->senders));
	memset(mb->receivers, 0, sizeof(mb->receivers));
	mb->msgsMaxCnt = 0;
	mb->msgsCnt = woken;
	release_kspinlock(&(mb->lk));

	if (woken == 0)
		kfree(mb);
	return 0;
}
int ipc_get_mailbox(uint32 mailboxHandle, struct Mailbox **mb, uint8 connectType)
{
	//TODO: [PROJECT'26.IM#5] IPC#2 - [5] ipc_get_mailbox
	//Your code is here
	//Comment the following line
	panic("ipc_get_mailbox() is not implemented yet...!!");

	/* Get a pointer to the mailbox object using the info from the given handle
	 * "mb" is a return param (passed by reference)
	 */
}

/*************************/
/*Kernel IPC System Calls*/
/*************************/
int sys_ipc_send(uint32 destMailboxHandle, struct Message *msg)
{
	//TODO: [PROJECT'26.IM#4] IPC#1 - [5] sys_ipc_send
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_send() is not implemented yet...!!");
	struct Message *kmsg = (struct Message *) kmalloc(sizeof(struct Message));
	if (kmsg == NULL)
		return E_NO_MEM;
	memset(kmsg, 0, sizeof(struct Message));
	kmsg->senderID = msg->senderID;
	kmsg->receiverID = msg->receiverID;
	kmsg->type = msg->type;
	if (msg->type == MSG_DATA)
	{
		uint16 len = msg->length;
		if (len > MSG_MAX_SIZE)
		{
			kfree(kmsg);
			return E_MB_INV_REQUEST;
		}
		memcpy(kmsg->data, msg->data, len);
		kmsg->length = len;
	}
	else
	{
		kmsg->length = 0;
	}

	struct Mailbox *mb = NULL;
	if (destMailboxHandle == 0)
	{
		struct Env *destEnv = NULL;
		if (envid2env(msg->receiverID, &destEnv, 0) != 0 || destEnv == NULL || destEnv->myMailBox == NULL)
		{
			kfree(kmsg);
			return E_MB_NOT_EXIST;
		}
		mb = destEnv->myMailBox;
	}
	else
	{
		int ret = ipc_get_mailbox(destMailboxHandle, &mb, MB_SENDER);
		if (ret != 0)
		{
			kfree(kmsg);
			return ret;
		}
	}

	acquire_kspinlock(&(mb->lk));
	while (mb->ownerID != 0 && mb->msgsCnt >= mb->msgsMaxCnt)
		sleep(&(mb->blockedSenders), &(mb->lk));

	if (mb->ownerID == 0)
	{
		int last = 0;
		if (destMailboxHandle == 0)
		{
			mb->msgsCnt--;
			last = (mb->msgsCnt == 0);
		}
		release_kspinlock(&(mb->lk));
		if (last)
			kfree(mb);
		kfree(kmsg);
		return 0;
	}

	LIST_INSERT_TAIL(&(mb->messages), kmsg);
	mb->msgsCnt++;
	wakeup_one(&(mb->blockedReceivers));
	release_kspinlock(&(mb->lk));
	return 0;
}
int sys_ipc_receive(uint32 srcMailboxHandle, struct Message *msg)
{
	//TODO: [PROJECT'26.IM#4] IPC#1 - [7] sys_ipc_receive
	//Your code is here
	//Comment the following line
	//panic("sys_ipc_receive() is not implemented yet...!!");
	struct Mailbox *mb = NULL;
	if (srcMailboxHandle == 0)
	{
		mb = get_cpu_proc()->myMailBox;
		if (mb == NULL)
			return E_MB_NOT_EXIST;
	}
	else
	{
		int ret = ipc_get_mailbox(srcMailboxHandle, &mb, MB_RECEIVER);
		if (ret != 0)
			return ret;
	}

	acquire_kspinlock(&(mb->lk));
	while (mb->ownerID != 0 && mb->msgsCnt == 0)
		sleep(&(mb->blockedReceivers), &(mb->lk));

	if (mb->ownerID == 0)
	{
		release_kspinlock(&(mb->lk));
		msg->type = MSG_NULL;
		return 0;
	}

	struct Message *kmsg = LIST_FIRST(&(mb->messages));
	LIST_REMOVE(&(mb->messages), kmsg);
	mb->msgsCnt--;
	if (mb->msgsCnt == 0)
		wakeup_all(&(mb->blockedSenders));
	else
		wakeup_one(&(mb->blockedSenders));
	release_kspinlock(&(mb->lk));

	msg->senderID = kmsg->senderID;
	msg->receiverID = kmsg->receiverID;
	msg->type = kmsg->type;
	if (kmsg->type == MSG_DATA)
	{
		memcpy(msg->data, kmsg->data, kmsg->length);
		if (kmsg->length < MSG_MAX_SIZE)
			msg->data[kmsg->length] = 0;
		msg->length = kmsg->length;
	}
	else
	{
		msg->length = 0;
	}
	kfree(kmsg);
	return 0;
}
int sys_ipc_create_mailbox(char *mailboxName)
{
	//TODO: [PROJECT'26.IM#5] IPC#2 - [1] sys_ipc_create_mailbox
	//Your code is here
	//Comment the following line
	panic("sys_ipc_create_mailbox() is not implemented yet...!!");
}

int sys_ipc_delete_mailbox(uint32 mailboxHandle)
{
	//TODO: [PROJECT'26.IM#5] IPC#2 - [2] sys_ipc_delete_mailbox
	//Your code is here
	//Comment the following line
	panic("sys_ipc_delete_mailbox() is not implemented yet...!!");
}

int sys_ipc_connect(uint32 ownerID, char *mailboxName, uint8 connectType)
{
	//TODO: [PROJECT'26.IM#5] IPC#2 - [3] sys_ipc_connect
	//Your code is here
	//Comment the following line
	panic("sys_ipc_connect() is not implemented yet...!!");
}

int sys_ipc_disconnect(uint32 mailboxHandle)
{
	//TODO: [PROJECT'26.IM#5] IPC#2 - [4] sys_ipc_disconnect
	//Your code is here
	//Comment the following line
	panic("sys_ipc_disconnect() is not implemented yet...!!");
}

int sys_ipc_broadcast(uint32 destMailboxHandle, struct Message *msg)
{
	//TODO: [PROJECT'26.IM#5] IPC#2 - [7] sys_ipc_broadcast
	//Your code is here
	//Comment the following line
	panic("sys_ipc_broadcast() is not implemented yet...!!");
}
