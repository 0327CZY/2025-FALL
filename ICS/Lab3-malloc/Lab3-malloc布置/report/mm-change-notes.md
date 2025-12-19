# Malloc Lab 变更说明：当前版 vs 上一版（HEAD: `comments donw`）

本文档说明当前工作区中的 allocator 实现（主要是 [`malloclab-handout/mm.c`](../malloclab-handout/mm.c)）相对于上一版提交（`9d27426 comments donw`）的关键变化点、设计动机与验证结果。

> 注：上一版以 boundary tag（header+footer）为主；当前版实现了“**已分配块不写 footer**”的优化，并配套改造了 coalesce 与 realloc 的关键路径。

---

## 1. 总览（改了什么）

### 1.1 footer 优化（allocated block 无 footer）

- **旧版**：已分配块也写 header+footer，合并时通过读取前块 footer 得知前块大小与分配位。
- **当前版**：已分配块只写 header，不写 footer；仅空闲块保留 footer。
- 为了仍能 $O(1)$ 判断前一物理块是否已分配，当前版在 **header 的 bit1** 额外维护了 `prev_alloc`。

对应代码位置（当前版）：
- `prev_alloc` 编码与 helper：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L54-L84)
- `mm_init` 的 prologue/epilogue 初始化：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L120-L145)
- `extend` 在旧 epilogue 上读取 `prev_alloc` 并正确写新 epilogue：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L147-L163)

### 1.2 realloc 就地扩容与尾部切分

- **旧版**：就地扩容的条件更苛刻（主要针对“后继为空闲且后继的后继是 epilogue”一类场景），不足时更多走“重新申请+拷贝+释放”。
- **当前版**：
  - 若后继块为空闲：先合并（并从空闲链表移除），能满足则直接扩容；若不足且后面是 epilogue，再扩堆保持连续。
  - 合并扩容后，如果尾部有足够剩余，会 **切出一个新的空闲块** 并插回空闲链表，降低内部碎片。
  - 若后继块直接就是 epilogue：直接扩堆并就地扩容。

对应代码位置（当前版）：
- `mm_realloc` 逻辑：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L381-L474)

---

## 2. 关键设计：header 的 `prev_alloc` 位

### 2.1 header 位布局

当前版把块头编码为：

- bit0：`alloc`（是否已分配）
- bit1：`prev_alloc`（前一物理块是否已分配）
- 其余高位：`size`（16 字节对齐，所以低 4 位原本可用）

宏定义：

- `GET_PREV_ALLOC(p)`：读取 bit1
- `PACK_HDR(size, alloc, prev_alloc)`：打包 `size/alloc/prev_alloc`

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L54-L59)

### 2.2 为什么需要维护后继块的 `prev_alloc`

当一个块从“空闲→分配”或“分配→空闲”时，**它的后继块** 的 `prev_alloc` 必须同步更新，否则后继块在 `merge_block`（coalesce）里判断前块分配状态会出错。

因此当前版引入：

- `set_next_prev_alloc(bp)`：把后继块的 header bit1 置 1
- `clear_next_prev_alloc(bp)`：把后继块的 header bit1 清 0

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L73-L84)

---

## 3. 各函数的具体改动点

### 3.1 `mm_init`

当前版在 prologue/epilogue 的 header 写入时，把 `prev_alloc` 设为 1（表示 prologue 前视为“已分配”，避免向前合并）。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L120-L137)

### 3.2 `extend`

当前版扩堆时，`mem_sbrk` 返回的位置原本是旧 epilogue header；它的 bit1 记录了“旧堆末尾最后一个块是否已分配”。

因此 `extend` 做了两件关键事：

1. 从旧 epilogue header 读取 `prev_alloc`，用它来写新 free block 的 header/footer。
2. 新写入的 epilogue header 的 `prev_alloc` 设为 0（因为前一块是新建的空闲块）。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L147-L163)

### 3.3 `mm_malloc` 的 `asize` 计算

- **旧版**：按 header+footer 的开销计算并对齐。
- **当前版**：已分配块只写 header，所以 `asize = ALIGN(size + WSIZE)`。
- 但为了保证块未来 `free` 时能存放 `pred/succ` 并写 footer，仍强制最小块为 32B（`2*DSIZE`）。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L171-L189)

### 3.4 `split_block`（place/split）

当前版在 split 时区分两种结果块：

- **分配块**：只写 header；并 `set_next_prev_alloc`。
- **空闲块**：写 header+footer，并初始化 `pred/succ`；并 `clear_next_prev_alloc`。

另外仍保留一个经验阈值（当前版抽成宏 `PLACEMENT_THRESHOLD`）控制“小块放前/大块放后”的策略。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L207-L260)

### 3.5 `mm_free`

- 当前版 free 时写回空闲块 header+footer。
- 清理后继块的 `prev_alloc`（因为当前块变为空闲）。
- 然后 coalesce。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L267-L277)

### 3.6 `merge_block`（coalesce）

**这是 footer 优化最核心的改动点。**

- **旧版**：通过 `GET_ALLOC(FTRP(PREV_BLKP(bp)))` 读取前块 footer 来判断前块是否分配。
- **当前版**：直接读当前块 header 的 `prev_alloc` 位：`GET_PREV_ALLOC(HDRP(bp))`。

合并完成后，当前版会统一调用 `clear_next_prev_alloc(bp)`，确保“合并后的空闲块”的后继块正确看到 `prev_alloc=0`。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L304-L340)

### 3.7 `mm_realloc`

当前版 realloc 的主要思路：**尽量就地扩展**，失败再 fallback 走 malloc+memcpy+free。

- 若后继块空闲：
  - 先从空闲链表删除后继块。
  - 合并后若仍不足：只有在“后继的后继是 epilogue”时才扩堆保持连续，否则回退。
  - 合并后如果剩余空间足够形成最小空闲块，会进行尾部切分并插回空闲链表。
- 若后继块是 epilogue：
  - 直接扩堆，把新增的空闲块合并进当前块。
- fallback 拷贝时，当前版按“allocated block 无 footer”的布局计算 payload：`payload = copySize - WSIZE`。

位置：[`malloclab-handout/mm.c`](../malloclab-handout/mm.c#L381-L474)

---

## 4. 验证与结果

### 4.1 正确性

使用命令：

```bash
cd malloclab-handout
./mdriver -V
```

当前版在平衡 trace 上通过正确性检查（`valid yes`）。

### 4.2 性能（当前版测得）

`mdriver -V` 结果摘要（平衡 trace）：

- Total util：`94%`
- Score：`58/100`
- 其中 `realloc-bal` util 为 `100%`，`realloc2-bal` util 为 `92%`

> 这些数字来自当前工作区运行 `./mdriver -V` 的输出，便于后续继续迭代对比。

---

## 5. 注意事项 / 潜在坑

- `FTRP(bp)` 在当前版**只适用于空闲块**；对已分配块取 footer 没有意义（可能指向用户 payload）。
- 任意会改变块分配状态的路径（malloc/split/free/coalesce/realloc-inplace）都必须同步维护后继块 `prev_alloc`。
- `mm_realloc` 的“先 delete 后合并”的流程必须确保失败回退时能把块正确插回，避免 free list 泄漏。
