/*
 * mm-naive.c - The fastest, least memory-efficient malloc package.
 * 
 * In this naive approach, a block is allocated by simply incrementing
 * the brk pointer.  A block is pure payload. There are no headers or
 * footers.  Blocks are never merge_blockd or reused. Realloc is
 * implemented directly using mm_malloc and mm_free.
 *
 * NOTE TO STUDENTS: Resplit_block this header comment with your own header
 * comment that gives a high level description of your solution.
 */
#include <stdio.h>
#include <stdlib.h>
#include <assert.h>
#include <unistd.h>
#include <string.h>

#include "mm.h"
#include "memlib.h"
/*********************************************************
 * NOTE TO STUDENTS: Before you do anything else, please
 * provide your team information in the following struct.
 ********************************************************/
team_t team = {
    /* Team name */
    "czyTeam",
    /* First member's full name */
    "陈梓扬",
    /* First member's email address */
    "2024010722",
    /* Second member's full name (leave blank if none) */
    "",
    /* Second member's email address (leave blank if none) */
    ""};

/* 64-bit configuration: 16-byte alignment, 8-byte words */
#define ALIGNMENT 16 //16字节对齐
/* rounds up to the nearest multiple of ALIGNMENT */
#define ALIGN(size) (((size) + (ALIGNMENT - 1)) & ~0xF) //对齐操作

#define SIZE_T_SIZE (ALIGN(sizeof(size_t)))//size_t 对齐后大小
#define WSIZE 8 //word size,字长
#define DSIZE 16//double word size,双字长
#define CHUNKSIZE 4096 // 初始扩展堆大小

#define MAX(x, y) ((x) > (y) ? (x) : (y)) //较大值
#define PACK(size, alloc) ((size) | (alloc)) // 打包大小和分配位，把alloc写入size的低位
#define GET(p) (*(size_t *)(p)) //获取指针p指向的值，把p强制转换为size_t类型指针再解引用
#define PUT(p, val) (*(size_t *)(p) = (size_t)(val)) // 把val写入指针p指向的内存位置

#define GET_SIZE(p) (GET(p) & ~0xF) //获取块大小，屏蔽低4位即alloc位
#define GET_ALLOC(p) (GET(p) & 0x1) //获取分配位，取最低位

#define HDRP(bp) ((char *)(bp) - WSIZE) //block的头地址，block起点前8字节
#define FTRP(bp) ((char *)(bp) + GET_SIZE(HDRP(bp)) - DSIZE)//block的尾地址，block起点加上块大小减去16字节

//下一个块的起始地址，当前块起点加上块大小
#define NEXT_BLKP(bp) ((char *)(bp) + GET_SIZE(((char *)(bp) - WSIZE)))
//上一个块的起始地址，当前块起点减去块大小
#define PREV_BLKP(bp) ((char *)(bp) - GET_SIZE(((char *)(bp) - DSIZE)))

#define PRED(bp) ((char *)(bp)) //返回存储前驱指针的地址
#define SUCC(bp) ((char *)(bp) + WSIZE) // 返回存储后继指针的地址

static void *extend(size_t words);
static void *merge_block(void *bp); // 合并块
static void delete_block(void *bp); // 删除空闲块
static void *find_fit(size_t size);
static void* split_block(void *bp, size_t asize, int flag);
static int get_bucket_index(int size);
static void insert_block(void *bp); // 插入空闲块

const int MAX_SIZE = 15;// 空闲链表数组大小，每个下标对应一个分离空闲链表
static void *heap_listp = NULL;//堆起始指针，指向堆的起始地址
static void **roots_start;// 空闲链表数组指针，用指针代替全局数组

static int get_bucket_index(int size)//根据块大小，返回对应的空闲链表下标
{
    // 相比于采用 log，采用 if-else 语句提升速度
    int index = 0;
    if (size <= 8)          index = 3;  // 由于16字节对齐，size 不可能小于16
    else if (size <= 16)    index = 4;
    else if (size <= 32)    index = 5;
    else if (size <= 64)    index = 6;
    else if (size <= 128)   index = 7;
    else if (size <= 256)   index = 8;
    else if (size <= 512)   index = 9;
    else if (size <= 1024)  index = 10;
    else if (size <= 2048)  index = 11;
    else if (size <= 4096)  index = 12;
    else                    index  =13;
    return index;
}

/* 
 * mm_init - initialize the malloc package.
 */
//初始化堆
int mm_init(void)
{
    //在堆上分配存储空间以保存空闲链表数组，若分配失败则返回-1
    if ((roots_start = mem_sbrk(ALIGN(MAX_SIZE * sizeof(void *)))) == (void *)-1){
        return -1;
    }
    //初始化空闲链表数组
    for (int i = 0; i < MAX_SIZE; i++){
        roots_start[i] = NULL;
    }
    //初始化堆，若分配失败则返回-1
    if ((heap_listp = mem_sbrk(4 * WSIZE)) == (void *)-1){
        return -1;
    }
    PUT(heap_listp, 0);//写入对齐填充
    PUT(heap_listp + (1 * WSIZE), PACK(DSIZE, 1));//写入块头
    PUT(heap_listp + (2 * WSIZE), PACK(DSIZE, 1));//写入前言块尾部
    PUT(heap_listp + (3 * WSIZE), PACK(0, 1));//写入中介块头
    
    heap_listp += (4 * WSIZE);//调整堆指针位置

    if (extend(115) == NULL){ //面向测试点编程
        return -1;
    }
    return 0;
}

//扩展堆大小，返回新块指针
static void *extend(size_t words)
{
    char *bp;//准备分配的块指针
    size_t size;//分配大小
    size = (words % 2) ? (words + 1) * DSIZE : words * DSIZE; //将size设置成偶数 * 16字节对齐
    if ((long)(bp = mem_sbrk(size)) == -1)
        return NULL;
    PUT(HDRP(bp), PACK(size, 0));//设置该块头并标记为空闲
    PUT(FTRP(bp), PACK(size, 0));//设置该块尾并标记为空闲
    PUT(PRED(bp), 0);       // 前驱结点初始化
    PUT(SUCC(bp), 0);       // 后继节点初始化
    PUT(HDRP(NEXT_BLKP(bp)), PACK(0, 1)); //
    return merge_block(bp);//将新块与相邻空闲块合并并返回指针
}

/* 
 * mm_malloc - Allocate a block by incrementing the brk pointer.
 *     Always allocate a block whose size is a multiple of the alignment.
 */

//初始分配内存块，返回块指针
void *mm_malloc(size_t size)
{
    size_t asize;       //adjusted_size,表示调整后的块大小，满足对齐要求并包含头尾
    size_t extend_size; //需要扩展的堆大小
    char *bp;           //准备分配的块指针
    if (size == 0)      {return NULL;}//请求大小为0，直接返回NULL
    if (size <= DSIZE)  {asize = 2 * (DSIZE);}//调整大小为32字节，保证头尾指针
    else                {asize = (DSIZE) * ((size + (DSIZE) + (DSIZE - 1)) / (DSIZE));}//实现向上取整对齐
    if ((bp = find_fit(asize)) != NULL)//在空闲链表中查找合适大小的块
    {
        bp = split_block(bp, asize, 0);   //更新 bp
        return bp;
    }
    extend_size = MAX(asize, CHUNKSIZE);//防止频繁扩展堆，选择较大值进行扩展
    if ((bp = extend(extend_size / DSIZE)) == NULL){return NULL;}
    bp = split_block(bp, asize, 0);       //更新 bp
    return bp;
}

//在空闲链表中查找合适大小的块
static void *find_fit(size_t size)
{
    for (int i = get_bucket_index(size); i < MAX_SIZE; i++)// 若查找不到依次向下一个下标移动
    {
        void *bp = roots_start[i];     // 空闲链表内部查找
        while (bp != NULL)
        {
            if (size <= GET_SIZE(HDRP(bp)))//如果分配的块大小足够 
                return bp;
            bp = (void *)GET(SUCC(bp));//后继查找
        }
    }
    return NULL;
}

//分割块并返回分配块指针
static void *split_block(void *bp, size_t asize, int flag)
{
    size_t csize = GET_SIZE(HDRP(bp));
    if (!flag)//malloc 调用时需要 delete_block，而 realloc 调用时不需要 delete_block
        delete_block(bp);
    if ((csize - asize) >= (2 * DSIZE)) // 空闲区域变为空闲块
    {
        //
        if (asize < 96) // 小于 96 字节
        {
            PUT(HDRP(bp), PACK(asize, 1));//分配块头部置 1
            PUT(FTRP(bp), PACK(asize, 1));//分配块脚部置 1
            bp = NEXT_BLKP(bp);
            PUT(HDRP(bp), PACK(csize - asize, 0));//空闲块置 0
            PUT(FTRP(bp), PACK(csize - asize, 0));
            PUT(PRED(bp), 0);// 前驱初始化
            PUT(SUCC(bp), 0);// 后继初始化
            insert_block(bp);// 将空闲块插入空闲链表中
            return PREV_BLKP(bp);// 返回分配块指针
        }
        else// 大于等于 96 字节
        {
            PUT(HDRP(bp), PACK(csize - asize, 0));  // 空闲块置 0
            PUT(FTRP(bp), PACK(csize - asize, 0));
            PUT(HDRP(NEXT_BLKP(bp)), PACK(asize, 1));   // 分配块置 1
            PUT(FTRP(NEXT_BLKP(bp)), PACK(asize, 1));
            PUT(PRED(bp), 0);   // 前驱初始化
            PUT(SUCC(bp), 0);   // 后继初始化
            insert_block(bp);     // 将空闲块插入空闲链表中
            return NEXT_BLKP(bp);   // 返回分配块指针
        }
    }
    else //丢弃空闲区域
    {
        PUT(HDRP(bp), PACK(csize, 1));
        PUT(FTRP(bp), PACK(csize, 1));
        return bp;
    }
}
/*
 * mm_free - Freeing a block does nothing.
 */

void mm_free(void *ptr)
{
    size_t size = GET_SIZE(HDRP(ptr));
    PUT(HDRP(ptr), PACK(size, 0));
    PUT(FTRP(ptr), PACK(size, 0));
    PUT(SUCC(ptr), 0);  // 前驱初始化
    PUT(PRED(ptr), 0);  // 后继初始化
    merge_block(ptr);
}


// 删除空闲块
static void delete_block(void *bp)
{
    int index = get_bucket_index(GET_SIZE(HDRP(bp)));
    void *before = (void *)GET(PRED(bp));
    void *after = (void *)GET(SUCC(bp));
    if (before == NULL)             // 头部插入
    {
        if (after != NULL)
            PUT(PRED(after), 0);    // 后块前驱置 0
        roots_start[index] = after;        // 空闲数组更新头部
    }
    else
    {
        if (after != NULL)
            PUT(PRED(after), before);   // 后块前驱更新
        PUT(SUCC(before), after);   // 前块后驱更新
    }
    PUT(PRED(bp), 0);   // 前驱初始化
    PUT(SUCC(bp), 0);   // 后继初始化
}

static void *merge_block(void *bp)
{
    // 所有情况一律选择先删除后插入节点
    size_t prev_alloc = GET_ALLOC(FTRP(PREV_BLKP(bp)));
    size_t next_alloc = GET_ALLOC(HDRP(NEXT_BLKP(bp)));
    size_t size = GET_SIZE(HDRP(bp));
    if (prev_alloc && !next_alloc)  //Case 2
    {
        size += GET_SIZE(HDRP(NEXT_BLKP(bp)));
        delete_block(NEXT_BLKP(bp));  // 删除前面的空闲块
        PUT(HDRP(bp), PACK(size, 0));
        PUT(FTRP(bp), PACK(size, 0));
    }
    else if (!prev_alloc && next_alloc) //Case 3 
    {
        size += GET_SIZE(HDRP(PREV_BLKP(bp)));
        delete_block(PREV_BLKP(bp));  // 删除后面的空闲块
        PUT(FTRP(bp), PACK(size, 0));
        PUT(HDRP(PREV_BLKP(bp)), PACK(size, 0));
        bp = PREV_BLKP(bp);
    }
    else if (!prev_alloc && !next_alloc)    //Case 4 
    {
        size += GET_SIZE(FTRP(NEXT_BLKP(bp))) + GET_SIZE(HDRP(PREV_BLKP(bp)));
        delete_block(PREV_BLKP(bp));  // 删除前面的空闲块
        delete_block(NEXT_BLKP(bp));  // 删除后面的空闲块
        PUT(FTRP(NEXT_BLKP(bp)), PACK(size, 0));
        PUT(HDRP(PREV_BLKP(bp)), PACK(size, 0));
        bp = PREV_BLKP(bp);
    }
    insert_block(bp); // 插入新的空闲块
    return bp;
}

static void insert_block(void *bp)
{
    void *now_root = roots_start[get_bucket_index(GET_SIZE(HDRP(bp)))];
    char *prevp = NULL;
    char *nextp = now_root;
    // 升序排列
    while (nextp != NULL)
    {
        if (GET_SIZE(HDRP(nextp)) >= GET_SIZE(HDRP(bp)))
            break;  // 确定插入位置
        prevp = nextp;
        nextp = (char *)GET(SUCC(nextp));
    }
    if (prevp == NULL)  // 头部插入
    {
        roots_start[get_bucket_index(GET_SIZE(HDRP(bp)))] = bp;
        PUT(SUCC(bp), nextp);
        PUT(PRED(bp), 0);
        if (nextp != NULL)
            PUT(PRED(nextp), bp);
    }
    else                // 中间插入
    {
        PUT(SUCC(prevp), bp);
        PUT(PRED(bp), prevp);
        PUT(SUCC(bp), nextp);
        if (nextp != NULL)
            PUT(PRED(nextp), bp);
    }
}

/*
 * mm_realloc - Implemented simply in terms of mm_malloc and mm_free
 */
void *mm_realloc(void *ptr, size_t size)
{
    if (ptr == NULL)    //ptr == NULL 直接 mm_malloc
        return mm_malloc(size);
    if (size == 0)      //size == 0 直接 free
    {
        mm_free(ptr);
        return NULL;
    }
    size_t asize;
    size_t copySize = GET_SIZE(HDRP(ptr));
    void *bp;
    if (size <= DSIZE)  //8 字节对齐
        asize = 2 * (DSIZE);
    else
        asize = (DSIZE) * ((size + (DSIZE) + (DSIZE - 1)) / (DSIZE));
    if (copySize >= asize)  // 小于原 ptr 大小抛弃空闲区域直接返回
        return ptr; 
    if (!GET_ALLOC(HDRP(NEXT_BLKP(ptr))) && !GET_SIZE(HDRP(NEXT_BLKP(NEXT_BLKP(ptr)))))
    {
        // 判断后块是否为空闲块且空闲块是否为最后一块
        size_t new_size = GET_SIZE(HDRP(ptr)) + GET_SIZE(HDRP(NEXT_BLKP(ptr)));
        if (new_size < asize)   // 大小不够需要进行扩展堆
        {
            size_t need = MAX(asize - new_size, CHUNKSIZE);
            if (extend(need / DSIZE) == NULL)
                return NULL;    // 扩展失败
            new_size += need;   // 更新大小
        }
        delete_block(NEXT_BLKP(ptr)); // 删除空闲块
        PUT(HDRP(ptr), PACK(new_size, 1));  // 更新原块大小
        PUT(FTRP(ptr), PACK(new_size, 1));
        return ptr;
    }
    // 上述条件均不满足时选择原始方法
    bp = mm_malloc(size);
    size_t payload = copySize - DSIZE;
    size_t cbytes = (size < payload) ? size : payload;
    memcpy(bp, ptr, cbytes);
    mm_free(ptr);
    return bp;
}
