//ipc.c

#include <kern/ipc/ipc.h>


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
	void* kmalloc(unsigned int size);
		const int ERR_NO_MEM = -4;

		struct Mailbox *mb = kmalloc(sizeof(struct Mailbox));
		if (mb == NULL)
			return ERR_NO_MEM;
		memset(mb, 0, sizeof(struct Mailbox));
		mb->ownerID = e->env_id;
		mb->msgsCnt = 0;
		mb->msgsMaxCnt = mailboxSize;
		LIST_INIT(&(mb->messages));
		init_channel(&(mb->blockedSenders), "mailbox blocked senders");
		init_channel(&(mb->blockedReceivers), "mailbox blocked receivers");
		init_kspinlock(&(mb->lk), "mailbox lock");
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
	void* kmalloc(unsigned int size);
		void kfree(void* virtual_address);
		extern struct {
			struct kspinlock qlock;
			struct Env_Queue env_new_queue;
			struct Env_Queue env_exit_queue;
			struct Env_Queue *env_ready_queues;
		} ProcessQueues;

		if (e == NULL || e->myMailBox == NULL)
			return 0;

		struct Mailbox *mb = e->myMailBox;
		acquire_kspinlock(&(mb->lk));
		{
			struct Message *m;
			while ((m = LIST_FIRST(&(mb->messages))) != NULL)
			{
				LIST_REMOVE(&(mb->messages), m);
				kfree(m);
			}
			mb->msgsCnt = 0;

			while (1)
			{
				struct Env *blocked = NULL;
				bool qHeld = holding_kspinlock(&ProcessQueues.qlock);
				if (!qHeld) acquire_kspinlock(&ProcessQueues.qlock);
				{
					blocked = dequeue(&(mb->blockedSenders.queue));
					if (blocked != NULL)
						sched_insert_ready(blocked);
				}
				if (!qHeld) release_kspinlock(&ProcessQueues.qlock);

				if (blocked == NULL)
					break;

				struct Mailbox *lmb = blocked->myMailBox;
				if (lmb != NULL && lmb != mb)
				{
					struct Message *inv = kmalloc(sizeof(struct Message));
					if (inv != NULL)
					{
						memset(inv, 0, sizeof(struct Message));
						inv->senderID = mb->ownerID;
						inv->receiverID = blocked->env_id;
						inv->type = MSG_SEND_INV_MB;

						acquire_kspinlock(&(lmb->lk));
						{
							if (lmb->msgsCnt < lmb->msgsMaxCnt)
							{
								LIST_INSERT_TAIL(&(lmb->messages), inv);
								lmb->msgsCnt++;
								wakeup_one(&(lmb->blockedReceivers));
								inv = NULL;
							}
						}
						release_kspinlock(&(lmb->lk));
						if (inv != NULL)
							kfree(inv);
					}
				}
			}

			mb->ownerID = 0;
			mb->name[0] = 0;
			mb->msgsMaxCnt = 0;
			memset(mb->senders, 0, sizeof(mb->senders));
			memset(mb->receivers, 0, sizeof(mb->receivers));
		}
		release_kspinlock(&(mb->lk));

		e->myMailBox = NULL;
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
	void* kmalloc(unsigned int size);
		void kfree(void* virtual_address);
		int envid2env(int32 envid, struct Env **env_store, bool checkperm);
		const int ERR_NO_MEM = -4;

		//[1] Snapshot the header of the user message & validate its length (no kernel allocation yet)
		uint32 senderID = msg->senderID;
		uint32 receiverID = msg->receiverID;
		uint8 type = msg->type;
		uint16 len = 0;
		if (type == MSG_DATA)
		{
			len = msg->length;
			if (len > MSG_MAX_SIZE)
				return E_MB_INV_MSG;
		}
		//Copy the user data to a kernel-stack buffer BEFORE taking any lock
		//(touching user memory may page-fault, which must not happen inside a spinlock)
		uint8 data[MSG_MAX_SIZE];
		if (type == MSG_DATA)
			memcpy(data, msg->data, len);

		//[2] Get the mailbox
		struct Mailbox *mb = NULL;
		if (destMailboxHandle == 0)
		{
			struct Env *dest = NULL;
			if (envid2env(receiverID, &dest, 0) < 0 || dest == NULL || dest->myMailBox == NULL)
				return E_MB_NOT_EXIST;
			mb = dest->myMailBox;
		}
		else
		{
			int ret = ipc_get_mailbox(destMailboxHandle, &mb, MB_SENDER);
			if (ret < 0 || mb == NULL)
				return ret < 0 ? ret : E_MB_NOT_EXIST;
		}

		acquire_kspinlock(&(mb->lk));
		while (1)
		{
			if (mb->msgsMaxCnt == 0)
			{
				release_kspinlock(&(mb->lk));
				return E_MB_NOT_EXIST;
			}
			if (mb->msgsCnt < mb->msgsMaxCnt)
				break;
			sleep(&(mb->blockedSenders), &(mb->lk));
		}

		//[3] Mailbox has room: only now create the kernel copy of the message
		//    (blocked senders no longer hold a kernel allocation while they wait)
		struct Message *kmsg = kmalloc(sizeof(struct Message));
		if (kmsg == NULL)
		{
			release_kspinlock(&(mb->lk));
			return ERR_NO_MEM;
		}
		memset(kmsg, 0, sizeof(struct Message));
		kmsg->senderID = senderID;
		kmsg->receiverID = receiverID;
		kmsg->type = type;
		if (type == MSG_DATA)
		{
			kmsg->length = len;
			memcpy(kmsg->data, data, len);
		}

		//[4] Enqueue & wake-up a blocked receiver (if any)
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
	void kfree(void* virtual_address);
		int envid2env(int32 envid, struct Env **env_store, bool checkperm);
		struct Env* get_cpu_proc(void);

		struct Env *cur = get_cpu_proc();
		struct Mailbox *mb = NULL;

		if (srcMailboxHandle == 0)
		{
			uint32 recvID = msg->receiverID;
			struct Env *src = NULL;
			if (recvID == UINT_MAX)
				src = cur;
			else
			{
				if (envid2env(recvID, &src, 0) < 0 || src == NULL)
					return E_MB_NOT_EXIST;
				if (src != cur)
					return E_MB_INV_REQUEST;
			}
			mb = src->myMailBox;
			if (mb == NULL)
				return E_MB_NOT_EXIST;
		}
		else
		{
			int ret = ipc_get_mailbox(srcMailboxHandle, &mb, MB_RECEIVER);
			if (ret < 0 || mb == NULL)
				return ret < 0 ? ret : E_MB_NOT_EXIST;
		}

		struct Message *kmsg = NULL;
		acquire_kspinlock(&(mb->lk));
		while (1)
		{
			if (mb->msgsMaxCnt == 0)
			{
				release_kspinlock(&(mb->lk));
				return E_MB_NOT_EXIST;
			}
			if (mb->msgsCnt > 0)
				break;
			sleep(&(mb->blockedReceivers), &(mb->lk));
		}
		kmsg = LIST_FIRST(&(mb->messages));
		LIST_REMOVE(&(mb->messages), kmsg);
		mb->msgsCnt--;
		wakeup_one(&(mb->blockedSenders));
		if (mb->msgsCnt == 0)
			wakeup_all(&(mb->blockedSenders));
		release_kspinlock(&(mb->lk));

		msg->senderID = kmsg->senderID;
		msg->receiverID = kmsg->receiverID;
		msg->type = kmsg->type;
		msg->length = kmsg->length;
		memcpy(msg->data, kmsg->data, MSG_MAX_SIZE);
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
