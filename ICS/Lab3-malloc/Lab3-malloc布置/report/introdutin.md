# Malloc Lab 实现说明（基于当前 mm.c）

本文档基于当前实现的 [malloclab-handout/mm.c](../mm.c)，解释：

- 一个块（block）在内存中长什么样（header/footer、payload）
- `PACK/GET/PUT/GET_SIZE/GET_ALLOC` 如何编码/解码大小与分配位
- `HDRP/FTRP/NEXT_BLKP/PREV_BLKP` 的地址计算为什么这样写
- `PRED/SUCC` 在空闲块里“返回的是什么”
- `mm_malloc/mm_free/coalesce/place/relink/updatenode/mm_realloc` 的关键路径

> 说明：本文的“图片”用 ASCII 图和 mermaid 图表示（很多 Markdown 渲染器可直接显示）。

---

## 1. 约定：bp 指向 payload 起点

在本实现中，`mm_malloc` 返回的 `bp` 指向**用户可用的 payload 起点**，不是块的最开始。

因此块的结构可以理解为：

```
低地址                                                     高地址
[ header 8B ][ payload ... 用户可用 ... ][ footer 8B ]
              ^
              bp（mm_malloc 返回值）
```

这也是 `HDRP(bp)` 为什么是 `bp - WSIZE` 的根本原因。

---

## 2. header/footer 存什么：size + alloc（分配位）

### 2.1 PACK：把大小和分配位打包进一个 size_t

代码：

```c
#define PACK(size, alloc) ((size) | (alloc))
```

- `size`：块大小（包含 header+footer+payload），且 **16 字节对齐**
- `alloc`：分配位（最低位），`1` 表示已分配，`0` 表示空闲

为什么能“塞”进同一个数？因为 16 字节对齐使得 `size` 的低 4 位恒为 0，可用最低位存 `alloc`。

示例：

- `size = 32 = 0b...0010_0000`
- `alloc = 1 = 0b...0000_0001`
- `PACK = 32 | 1 = 33 = 0b...0010_0001`

### 2.2 GET/PUT：按 8 字节读写 header/footer

代码：

```c
#define GET(p) (*(size_t *)(p))
#define PUT(p, val) (*(size_t *)(p) = (size_t)(val))
```

- `GET(p)`：从地址 `p` 读取一个 `size_t`（8 字节）
- `PUT(p,val)`：向地址 `p` 写入一个 `size_t`（8 字节）

它们主要用在 `HDRP(bp)`、`FTRP(bp)` 上。

### 2.3 解码：GET_SIZE 与 GET_ALLOC

代码：

```c
#define GET_SIZE(p) (GET(p) & ~0xF)
#define GET_ALLOC(p) (GET(p) & 0x1)
```

- `GET_SIZE`：清掉低 4 位，恢复对齐后的大小
- `GET_ALLOC`：取最低位得到分配位

---

## 3. 为什么 HDRP(bp) 要减 WSIZE？

代码：

```c
#define WSIZE 8
#define HDRP(bp) ((char *)(bp) - WSIZE)
```

因为 header 就放在 payload 之前紧挨着，占 8 字节。

用地址举例：假设 `bp=0x1000`，则 `HDRP(bp)=0x1000-8=0x0ff8`。

这里强转为 `char*` 是为了“按字节做指针运算”。

---

## 4. footer 与相邻块：FTRP / NEXT_BLKP / PREV_BLKP

代码：

```c
#define DSIZE 16
#define FTRP(bp) ((char *)(bp) + GET_SIZE(HDRP(bp)) - DSIZE)

#define NEXT_BLKP(bp) ((char *)(bp) + GET_SIZE(((char *)(bp) - WSIZE)))
#define PREV_BLKP(bp) ((char *)(bp) - GET_SIZE(((char *)(bp) - DSIZE)))
```

### 4.1 FTRP(bp) 的直觉

- `GET_SIZE(HDRP(bp))` 得到整个块大小 `size`
- 从 `bp`（payload 起点）向后走 `size` 个字节会越过整个块
- 但 footer 在块末尾 8 字节，且 `bp` 前面还有 header 8 字节
- 所以要减去 `DSIZE=16`（header+footer 的总长度）才能落在 footer 起点

### 4.2 NEXT_BLKP(bp)

依赖当前块的 header 里的 `size`：

- 先用 `bp-WSIZE` 找到 header
- `GET_SIZE` 得到块大小
- `bp + size` 跳到下一个块的 payload 起点

### 4.3 PREV_BLKP(bp)

依赖前一个块的 footer（因为 footer 里也存 size）：

- `bp-DSIZE` 会落在“前一块 footer 附近”的位置
- `GET_SIZE(bp-DSIZE)` 得到前一块大小
- 再用 `bp - prev_size` 回到前一块 payload 起点

---

## 5. 空闲块里的 pred/succ：PRED/SUCC 返回的是“字段地址”

代码：

```c
#define PRED(bp) ((char *)(bp))
#define SUCC(bp) ((char *)(bp) + WSIZE)
```

它们返回的不是“物理相邻块”，而是：**空闲块 payload 中存放前驱/后继指针的那 8 字节槽位地址**。

空闲块布局：

```
低地址                                                                  高地址
[ header 8B ][ pred 8B ][ succ 8B ][ .... 其余空闲空间 .... ][ footer 8B ]
              ^          ^
              |          |
           PRED(bp)   SUCC(bp)
                （bp 指向 payload 起点）
```

因此：

- 读 pred：`GET(PRED(bp))`
- 读 succ：`GET(SUCC(bp))`
- 写 pred：`PUT(PRED(bp), prev)`
- 写 succ：`PUT(SUCC(bp), next)`

你能在 `extend_heap` 里看到新空闲块初始化：

```c
PUT(PRED(bp), 0);
PUT(SUCC(bp), 0);
```

---

## 6. 分离空闲链表：root[15] + judge(size)

实现使用 15 个大小类桶：

- `root[i]` 是第 i 类空闲链表的头指针
- `judge(size)` 把块大小映射到桶下标（用 if-else，减少循环/对数计算开销）

mermaid 示意：

```mermaid
flowchart LR
  subgraph roots[segregated roots[]]
    r3[root[3]] --> a1((free)) --> a2((free))
    r8[root[8]] --> b1((free))
    r12[root[12]] --> c1((free)) --> c2((free)) --> c3((free))
  end
```

桶内链表的连接关系由空闲块内部的 `pred/succ` 字段维护。

---

## 7. mm_malloc：对齐 → 找块 → place 分割

核心流程：

1. 计算 `asize`（包含开销并对齐）
2. `find_fit(asize)` 从对应桶开始 first-fit
3. 找到则 `place(bp, asize, 0)`：从链表摘除 + 可能分割
4. 找不到则 `extend_heap(MAX(asize, CHUNKSIZE)/DSIZE)` 扩堆后再 place

对应代码片段：

```c
if ((bp = find_fit(asize)) != NULL) {
  bp = place(bp, asize, 0);
  return bp;
}
extendsize = MAX(asize, CHUNKSIZE);
if ((bp = extend_heap(extendsize / DSIZE)) == NULL) return NULL;
return place(bp, asize, 0);
```

---

## 8. place：分割策略与 96 字节阈值

`place(bp, asize, flag)` 做：

- `relink(bp)`：把空闲块从所属桶中摘掉
- 若 `csize-asize >= 2*DSIZE`，则分割成“已分配块 + 新空闲块”

其中有个启发：

- `asize < 96`：已分配块放前面，剩余空闲块放后面
- `asize >= 96`：空闲块放前面，已分配块放后面

ASCII 图（asize < 96）：

```
原： [ H free csize ][ pred ][ succ ][ .... ][ F free ]
后： [ H alloc asize ][ payload ][ F alloc ]
     [ H free csize-asize ][ pred ][ succ ][ ... ][ F free ]
```

---

## 9. mm_free + coalesce：写 free 标记并合并

`mm_free(ptr)`：

```c
PUT(HDRP(ptr), PACK(size, 0));
PUT(FTRP(ptr), PACK(size, 0));
PUT(SUCC(ptr), 0);
PUT(PRED(ptr), 0);
coalesce(ptr);
```

`coalesce` 用相邻块的 alloc 位判断合并情况：

```c
size_t prev_alloc = GET_ALLOC(FTRP(PREV_BLKP(bp)));
size_t next_alloc = GET_ALLOC(HDRP(NEXT_BLKP(bp)));
```

合并前会 `relink` 把相邻空闲块从链表摘掉，合并后用 `updatenode(bp)` 插回合适桶。

---

## 10. relink 与 updatenode：从链表摘除/插入

- `relink(bp)`：根据 `pred/succ` 把 bp 从 root[index] 对应链表中移除
- `updatenode(bp)`：把 bp 插入到 root[judge(size)] 的链表中，并按大小升序插入

这种“按大小插入”会让桶内更接近 best-fit 的效果，但实现仍然简单。

---

## 11. mm_realloc：优先利用堆尾空闲块

本实现的 `mm_realloc` 主要优化“堆尾扩展”：

- 若后块空闲且后块后面是 epilogue（size=0），尝试与后块合并，不够则 `extend_heap`
- 否则退化为 `malloc + memcpy + free`

关键判断：

```c
if (!GET_ALLOC(HDRP(NEXT_BLKP(ptr))) && !GET_SIZE(HDRP(NEXT_BLKP(NEXT_BLKP(ptr)))))
```

拷贝长度使用 payload 上限，避免越界：

```c
size_t payload = copySize - DSIZE;
size_t cbytes = (size < payload) ? size : payload;
memcpy(bp, ptr, cbytes);
```

---

如果你希望文档里再补 2~3 张更细的“合并 Case2/Case3/Case4 分别的块图”，我也可以继续扩展这一份 introdu tin.md。
