# 计算机系统概论 - 协程实验报告



## Task 1: 协程库的编写

### Task 1 添加的代码及注释

说明：在本次作业的三个 Task 中，所有在 `.h` 和 `.cpp` 文件中添加的代码（以及该部分代码的注释）均在头尾用 `/* 2022-11 */` 包裹，其它所有添加的注释均以 `/* 2022-11:` 开头，所有在 `.S` 文件中添加的代码（以及该部分代码的注释）均在头尾用 `# 2022-11` 包裹。

在 `context.S` 中添加的代码以及注释如下：
```
    # 2022-11
    # 将 callee-saved 寄存器以及栈顶指针寄存器 rsp 保存到 %rdi 指向的上下文，
    # 即 basic_context 的数据成员 caller_registers 或 callee_registers
    movq %rsp, 64(%rdi)
    movq %rbx, 72(%rdi)
    movq %rbp, 80(%rdi)
    movq %r12, 88(%rdi)
    movq %r13, 96(%rdi)
    movq %r14, 104(%rdi)
    movq %r15, 112(%rdi)
    # 将返回指令的地址保存到上下文的 rip 中。
    # 这样一来，当本次 coroutine_switch() 被保存的上下文在以后被切回时，将首先执行 rip 指向的指令，即 ret 指令，
    # 其效果是，使本次 coroutine_switch() 返回，即回到原上下文在切出之前的状态。
    leaq .coroutine_ret(%rip), %rax
    movq %rax, 120(%rdi)
    # 2022-11
```
```
    # 2022-11
    # 从 %rsi 指向的上下文以及栈顶指针寄存器 rsp 恢复 callee-saved 寄存器
    movq 64(%rsi), %rsp
    movq 72(%rsi), %rbx
    movq 80(%rsi), %rbp
    movq 88(%rsi), %r12
    movq 96(%rsi), %r13
    movq 104(%rsi), %r14
    movq 112(%rsi), %r15
    # 跳转到目标上下文（即 %rsi 指向的上下文）的 rip 所指向的指令
    jmpq *120(%rsi)
    # 2022-11
```

在 `context.h` 中添加的代码和注释如下（这里省略了代码中所添加的 `/* 2022-11 */` 标记）：
```C++
    virtual void resume() {
        // 调用 coroutine_switch
        // 在汇编中保存 callee-saved 寄存器，设置协程函数栈帧，然后将 rip 恢复到协程 yield 之后所需要执行的指令地址。
        coroutine_switch(caller_registers, callee_registers);
    }
```

在 `coroutine_pool.h` 中添加的代码和注释如下（这里给出的代码是实现了 Task 2 的 `sleep` 函数之后的版本）：
```C++
    void serial_execute_all() {
        is_parallel = false;
        g_pool = this;

        /* 2022-11 */
        while (true) {
            // while (存在协程未结束)，轮询
            bool all_finished = true;
            
            for (int i = 0; i < coroutines.size(); ++i) {
                if (!coroutines[i]->finished) {
                    all_finished = false;
                    
                    // 如果当前协程状态为可用
                    if (coroutines[i]->ready){
                        context_id = i;
                        coroutines[i]->resume();
                    }
                    // 如果当前协程状态为不可用，调用 ready_func() ，如果返回值为 true，就将此协程标记为可用，并执行它。
                    else if (coroutines[i]->ready_func()){
                        coroutines[i]->ready = true;
                        context_id = i;
                        coroutines[i]->resume();
                    }
                }
            }
            if (all_finished)
                break;
        }
        /* 2022-11 */

        for (auto context : coroutines) {
            delete context;
        }
        coroutines.clear();
    }
```

在 `common.h` 中添加的代码和注释如下（这里省略了代码中所添加的 `/* 2022-11 */` 标记）：
```C++
void yield() {
    if (!g_pool->is_parallel) {
        // 从 g_pool 中获取当前协程状态
        auto context = g_pool->coroutines[g_pool->context_id];

        // 调用 coroutine_switch 切换到 coroutine_pool 上下文
        coroutine_switch(context->callee_registers, context->caller_registers);
    }
}
```

### 额外任务 1：在协程切换时，栈的变化过程

下面以 `sample.cpp` 中一个协程从首次 `resume` 到 `yield` 的过程（期间两次 `coroutine_switch` ）作为具体例子，解释在协程切换时，栈的变化过程。

如图 1-1 所示，在内存中， `sample.cpp` 中的 `main()` 函数定义的局部变量 `coroutine_pool pool;` 分配在栈上，其数据成员 `std::vector<basic_context *> coroutines` 中的指针则指向位于系统堆空间的两个 `coroutine_context` （即图中的“协程 A ”和“协程 B ”）。

当一个协程初始化完成时，其数据成员 `callee_registers` 的 `rip` 指向 `coroutine_entry` 的地址， `rsp` 指向该协程的“栈”的最高地址（对齐到 16 字节）。图 1-1 展示了全部（ 2 个）协程都被初始化后，调度器开始运行前的内存状态（红色笔迹代表 CPU 中的 `rsp` 和 `rip` ，即真实的 `rsp` 和 `rip` ，下同）。

![](images/1-1.jpg)

当调度器首次 `resume` 协程 A 时， CPU 的寄存器被保存到协程 A 的 `caller_registers` ，而协程 A 的 `callee_registers` 则被赋值给 CPU 的寄存器，此时内存状态如图 1-2 所示。

![](images/1-2.jpg)

随后，随着协程 A 开始执行， CPU 中的 `rsp` 和 `rip` 也相应变化，而其数据成员 `caller_registers` 和 `callee_registers` 都暂时保持不变。如图 1-3 所示， CPU 中的 `rip` 指向数据成员 `f` 的某条指令， `rsp` 则指向数据成员 `stack` 某处。

![](images/1-3.jpg)

此后，协程 A `yield` （或者 `run` 运行结束并返回），调用 `coroutine_switch` 保存上下文并切换回调度器的上下文。`coroutine_switch` 后内存情况如图 1-4 所示， CPU 中的 `rsp` 和 `rip` 恢复到协程 A 被 `resume` 前的状态。

![](images/1-4.jpg)



### 额外任务 2：协程是如何开始执行的

在 `context.h` 中有如下代码：
```C++
    basic_context(uint64_t stack_size)
        : finished(false), ready(true), stack_size(stack_size) {    
        stack = new uint64_t[stack_size];

        // TODO: Task 1
        // 在实验报告中分析以下代码
        // 对齐到 16 字节边界
        uint64_t rsp = (uint64_t)&stack[stack_size - 1];
        rsp = rsp - (rsp & 0xF);
 
        void coroutine_main(struct basic_context * context);

        callee_registers[(int)Registers::RSP] = rsp;
        // 协程入口是 coroutine_entry
        /* 2022-11: rip 始终指向本协程的下一条指令。初始化为 coroutine_entry ，之后随着执行而改变 */
        callee_registers[(int)Registers::RIP] = (uint64_t)coroutine_entry;
        // 设置 r12 寄存器为 coroutine_main 的地址
        callee_registers[(int)Registers::R12] =(uint64_t)coroutine_main;
        // 设置 r13 寄存器，用于 coroutine_main 的参数
        callee_registers[(int)Registers::R13] = (uint64_t)this;
    }
```

在每个协程初始化时，即每个 `coroutine_context` 类对象被构造时，它被标记为未完成（ `finished` 被初始化为 `false` ）、可用（ `ready` 被标记成 `true` ），并在系统堆空间分配到了一块内存，即这个协程的“栈”。该协程自己的上下文（即它的数据成员 `callee_registers` ）的栈顶指针 `rsp` 则指向了这个“栈”的最高地址（向下对齐到 16 字节边界），初始时栈顶指针指向最高地址是因为在运行过程中栈是向低地址“增长”的。

`callee_registers` 的 `rip` 始终指向本协程的下一条指令，将随着这个协程被执行而改变。它在此处被初始化为 `coroutine_entry` ，所以本协程的“入口”为 `coroutine_entry` ，即它首次被 `resume` 时，将执行 `coroutine_entry` 中的指令。

再结合 `context.S` 中的如下代码：
```
coroutine_entry:
    movq %r13, %rdi
    callq *%r12
```

以及 `context.h` 中的如下代码：
```C++
void coroutine_main(struct basic_context *context) {
    context->run();
    context->finished = true;
    coroutine_switch(context->callee_registers, context->caller_registers);

    // unreachable
    assert(false);
}
```

可以知道，当协程被首次 `resume` 时，它首先执行 `coroutine_entry` 中的 `mov` 和 `call` 指令，即调用 `coroutine_main` 函数（传入的参数是为指向本协程的指针）， 而`coroutine_main` 函数将先调用 `run` 函数， `run` 函数调用协程结构体的 `f` 成员。协程由此开始运行。

而当 `run` 函数返回之后（即本协程的函数执行完毕后），协程的 `finished` 被标记为 `true` ，并切换回调度器。由于调度器 `serial_execute_all` 在轮询时根据 `finished` 属性来过滤协程（参见“Task 1 添加的代码及注释”小节的代码），所以该协程此后直至被析构，都将不会再被切回，因而 `coroutine_main` 函数中的 `assert(false);` 语句将不会被执行。

图 2 是 `sample.cpp` 例子中，按时间线（从调度器 `serial_execute_all` 开始运行到其结束）绘制出的调度器和两个协程的运行情况。

![](images/2.jpg)


### 额外任务 3：考虑浮点和向量寄存器时的设计

可以扩大 `uint64_t caller_registers` 和 `uint64_t callee_registers` ，每个 80 位浮点寄存器用 2 个数组的单元格来存储，每个 256 位（Intel AVX）的向量寄存器用 4 个单元格来存储。在上下文切换时，类似与通用寄存器进行保存和恢复。


## Task 2: 实现 sleep 函数

### Task 2 添加的代码及注释

在 `common.h` 中，添加了如下代码和注释（这里省略了部分已有代码）：
```C++
void sleep(uint64_t ms) {
    if (g_pool->is_parallel) {
        ...
    } else {
        // 从 g_pool 中获取当前协程状态
        auto context = g_pool->coroutines[g_pool->context_id];
        
        /* 2022-11: 标记当前协程为不可用 */
        context->ready = false;

        // 获取当前时间，更新 ready_func
        // ready_func：检查当前时间，如果已经超时，则返回 true
        auto start_sleep_time = get_time();
        context->ready_func = [start_sleep_time, ms](){
        return std::chrono::duration_cast<std::chrono::milliseconds>(get_time() - start_sleep_time)
                .count() >= ms;
        };

        // 调用 coroutine_switch 切换到 coroutine_pool 上下文
        coroutine_switch(context->callee_registers, context->caller_registers);
    }
}
```
### 额外任务 1：按时间线绘制出 `sleep_sort` 中不同协程的运行情况

下面以输入为 `5\n1 3 4 5 2` 为例，绘制 `sleep_sort` 中不同协程的运行情况，如图 3 所示。其中，“协程n”表示需要睡眠 n 毫秒的协程。其中 `resume`、 `coroutine_switch`、 `run`、 `yield` 等函数调用和返回的详细情况，以及上下文保存与恢复的具体情况类似于图 2 （ Task 1 额外任务 2 ），故这里省略。

![](images/3.jpg)

### 额外任务 2：除了轮询之外，更高效的协程库实现方式设计

可以在 `struct coroutine_pool` 中使用队列维护一个可用协程（即 `ready == true` 且 `finished == false` 的协程）的集合，并使用有序链表或红黑树维护一个等候协程（即 `ready == false` 且 `finished == false` 的协程）的集合。同时，在 `struct basic_context` 中增加一个数据成员，表示其睡眠结束时间。相应地，在 `sleep` 函数中需要维护这个睡眠结束时间，并且维护协程池的等候集合。

在一个协程初始化时，将其加入等候队列的末端。在一个协程 `yield` 时，将其加入等候集合的末端。调度器相应地作出如下修改：在每次要选择一个协程执行时，首先根据当前时间查找已超过睡眠结束时间的协程，并将它们按照睡眠结束时间从早到晚的顺序，加入可用协程队列；然后 `resume` 可用队列的首项。

同时，在每次要选择一个协程执行时，如果当前可用队列为空，就读取等候集合首项的睡眠结束时间 $t$ ，并调用操作系统的 `sleep` 函数，参数为 $t$ 与当前时间之差。由此，可以减少调度器在等候睡眠协程时，因不断轮询对 CPU 资源的占用。

## Task 3: 利用协程优化二分查找

### Task 3 添加的代码及注释

在 `binary_search.cpp` 中，添加了如下代码和注释（这里省略了代码中所添加的 `/* 2022-11 */` 标记和部分已有代码）：
```C++
void lookup_coroutine(const uint32_t *table, size_t size, uint32_t value,uint32_t *result) {
    size_t low = 0;
    while ((size / 2) > 0) {
        ...
        // TODO: Task 3
        // 使用 __builtin_prefetch 预取容易产生缓存缺失的内存
        // 预取 table[probe]
        __builtin_prefetch(&table[probe], 0, 3);
        
        // 并调用 yield
        yield();
        ...
    }
    *result = low;
}
```
### 额外任务 1：性能的提升效果

说明：以下数据为课程所提供的服务器上运行的结果。

让参数 batch 的值以等比模式遍历 $2^0$ 到 $2^{19}$ （数组大小为 $2^{32}$ 字节，即默认参数，重复询问次数为 $2^{20}$ ，与默认参数较为接近），每一个 batch 值进行 20 次平行重复实验，并对结果取平均值，基于此平均值计算出优化率。结果如以下三图所示。

可以看出，在 batch 较小时，优化率不大；而当 batch 较大时，会出现负优化（观察两项具体指标，也可以得出相似结论）。batch 较小时优化效果不佳可能是因为协程数较少，故数据预取未能较好发挥节省时间的效果。而 batch 较大时优化效果不佳甚至负优化可能是因为协程数过多，大量的数据预取导致当后来的协程预取的数据将先前协程已经完成预取、但尚未使用的数据挤占出了缓存，从而当先前的协程再次被 `resume` 时，其预取的数据已不在缓存中，这种情况下，数据预取不能起到节省时间的效益，还反而可能浪费了预取数据的时间。

在 batch 值为 $8$ 至 $16$ 之间，优化效果最佳，优化率大约为 30% 。

![](images/4-batch-optimization_rate.jpg)
![](images/4-batch-search.jpg)
![](images/4-batch-access.jpg)


让参数 query （即命令行的 `-m` 开关）的值以等比模式遍历 $2^5$ 到 $2^{25}$ （数组大小为 $2^{32}$ 字节，即默认参数，batch 大小为 $8$），类似地，对每一个 query 值进行 20 次平行重复实验，结果如以下三图所示。

在 query 值为 $2^6$ 至 $2^{14}$ 之间，优化效果最佳，优化率大约为 40% 。

![](images/4-query-optimization_rate.jpg)
![](images/4-query-search.jpg)
![](images/4-query-access.jpg)

让参数 log2_bytes 的值以等比模式遍历 $2^3$ 到 $2^{32}$ （重复询问次数为为 $2^{20}$ ， batch 大小为 $8$），类似地，对每一个 log2_bytes 值进行 20 次平行重复实验，结果如以下三图所示。

类似于对 batch 实验的结果，在 log2_bytes 与 batch 的比例达到一定程度时，方有优化效果。

![](images/4-bytes-optimization_rate.jpg)
![](images/4-bytes-search.jpg)
![](images/4-bytes-access.jpg)

## 交流与资料查阅记录

- 关于浮点寄存器和向量寄存器，查阅了 
  - https://blog.csdn.net/weixin_61631200/article/details/127375900
  - 网络学堂中 `x86_64-abi-0.99.pdf` （x86-64 ABI 接口）文件
- 关于  `__builtin_prefetch()` ，查阅了 
  - https://www.cnblogs.com/dongzhiquan/p/3694858.html 
  - https://gcc.gnu.org/onlinedocs/gcc/Other-Builtins.html。


## 总结和感想

通过这一次协程实验，我对函数调用的过程有了进一步了解。此外，在刚开始时，因为对协程的知之甚少以及对代码中出现的许多 C++ 新特性的不了解而有些不适应，因而花费了较多时间才弄清本实验中协程是如何运作的，但这一经历本身也锤炼了我解决问题的能力和勇气。