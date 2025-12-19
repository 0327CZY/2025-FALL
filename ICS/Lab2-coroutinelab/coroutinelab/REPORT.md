# LAB2-coroutinelab 实验报告

## 实验环境
- WSL-Ubuntu 20.04
- C++17及对应环境
- Makefile

## 实验内容
- 实现协程库，支持以下功能：
  - 创建协程
  - 切换协程
  - 恢复协程
  - 暂停协程
  - 协程调度
- 实现一个简单的协程调度器，支持以下功能：
  - 挂起和恢复协程
- 通过协程调度，优化程序的运行效率

## 实验过程
### Task 1
- `coroutine_pool::serial_execute_all` 的实现，以及`Context.S`的完善。
    - 在`coroutine_pool::serial_execute_all`中，我们遍历所有的协程，并调用`coroutine::resume`函数来执行协程。同时维护一个变量`all_finished`来检查是否所有协程都执行完毕。如果所有协程都执行完毕，则返回。
    - 在`Context.S`中，我们要完成`coroutine_swiitch`函数的实现。该函数用于切换协程。`coroutine_switch`函数接受两个参数：`save`和`restore`。前者是要存储的上下文，后者是要恢复的上下文。我们首先把当前状态的相关寄存器移动到%rdi(存储第一个参数save)的上下文中，然后从%rsp(存储第二个参数restore)的上下文中恢复状态。
- 实现`yield`与`resume`函数并完善`coroutine_pool::serial_execute_all`.
    -`yield`函数的功能是挂起一个协程，并切换到调度器的上下文。因此，我们需要在`yield`函数中调用`coroutine_switch`函数来进行协程切换。我们需要把当前协程的上下文存储起来，然后切换到调度器的上下文。而`resume`函数正好相反。
    - 在`coroutine_pool::serial_execute_all`中，我们添加了对`yield`函数的响应。我们调用协程的`resume`函数来恢复协程的执行，同时检查是否所有协程都执行完毕。
- 添加代码如下：
```bash
# context.s: coroutine_switch
# 保存 callee-saved 寄存器到 %rdi 指向的上下文
    movq %rdx, 24(%rdi)
    movq %R8 , 32(%rdi)
    movq %r9 , 40(%rdi)
    movq %R10, 48(%rdi)
    movq %R11, 56(%rdi)
    movq %rsp, 64(%rdi)
    movq %rbx, 72(%rdi)
    movq %rbp, 80(%rdi)
    movq %r12, 88(%rdi)
    # 以下以此类推直到 %r15，在context.s中
    # 保存的上下文中 rip 指向 ret 指令的地址（.coroutine_ret）
    leaq .coroutine_ret(%rip), %rax
    movq %rax, 120(%rdi)
    # 从 %rsi 指向的上下文恢复 callee-saved 寄存器
    movq 24(%rsi), %rdx
    movq 32(%rsi), %R8 
    movq 40(%rsi), %r9 
    movq 48(%rsi), %R10
    movq 56(%rsi), %R11
    movq 64(%rsi), %rsp
    movq 72(%rsi), %rbx
    # ………………
    # 以下类似，为篇幅考虑，省略
    # 最后 jmpq 到上下文保存的 rip
    jmpq *120(%rsi)
```
```cpp
//context.h
bool all_finished = false;//标记所有协程是否都执行完毕
    while(!all_finished) {//当所有协程都执行完毕后，退出循环
      all_finished = true;
      for(size_t i = 0 ; i < coroutines.size(); i++) {
        const auto& p = coroutines[i];//从coroutines中取出一个协程
        if(p->finished == false){
          all_finished = false; //如果该协程没有执行完毕，
                                //则将all_finished设置为false
          g_pool->context_id = i;//将当前协程的id设置为context_id
          if(!p->ready){
            // 检查 ready_func
            if(p->ready_func && p->ready_func()){
            //如果ready_func存在且返回true，则将ready设置为true
              p->ready = true;
            } else {
              continue;
            }                       
          }
          p->resume();//执行该协程，在p->ready = true的情况下.
        }
      }
    }
```
```cpp
//common.h yield()
void yield() {
  if (!g_pool->is_parallel) {
    //printf("yielding...\n");
    // 从 g_pool 中获取当前协程状态
    auto context = g_pool->coroutines[g_pool->context_id];
    // 调用 coroutine_switch 切换到 coroutine_pool 上下文
    coroutine_switch(context->callee_registers,context->caller_registers);
    //callee存储协程寄存器状态，保存；
    //caller存储协程调度器状态，恢复。
    
  }
}
```
注意，此处的`serial_execute_all`是已经能够实现`sleep`功能的完善版本。
- 额外要求
    - 绘制协程切换时栈的变换过程
        - 以`sample.cpp`为例，如图`Graph0`所示，在内存中， `sample.cpp` 中的 `main()` 函数定义的局部变量 `coroutine_pool pool`分配在栈上，其数据成员 `std::vector<basic_context *> coroutines` 中的指针则指向位于系统堆空间的两个 `coroutine_context`(实际是多个，这里仅画出两个)。
        - 当一个协程初始化完成时，其数据成员 `callee_registers` 的 `rip` 指向 `coroutine_entry` 的地址， `rsp` 指向该协程的“栈”的最高地址，并且对齐到16字节。
        - 此处红色箭头表示系统寄存器，黑色表示协程中定义的寄存器。
     <img src="Graph0.jpg" alt="Image 2" style="width: 60%; margin: 5px;" />
        - 当调度器首次 `resume`协程0时， 系统的寄存器被保存到协程0的`caller_registers` ，而协程0的`callee_registers`则被赋值给系统的寄存器，此时内存状态如图`Graph1`所示。(系统寄存器为红色箭头)
        - 随后，随着协程0开始执行，系统的`rsp``rip`发生变化，如图`Graph2`所示，系统中的`rip`指向协程0中`f`的对应指令，`rsp`则指向协程0中`stack`对应地方。(系统寄存器为蓝色箭头)
    <div style="display: flex; justify-content: space-around; align-items: flex-start;">
    <img src="Graph1.jpg" alt="Image 1" style="width: 45%; margin: 0 10px;" />
    <img src="Graph2.jpg" alt="Image 2" style="width: 45%; margin: 0 10px;" />
    </div>
        - 此后，协程0`yield`被挂起，调用`coroutine_switch`保存上下文并切换回调度器的上下文。`coroutine_switch` 后内存情况如图`Graph2`所示，系统中的 `rsp`和`rip`恢复到协程0被`resume`前的状态。
    - 协程是如何开始执行的？
        - `coroutine_entry`是协程的入口函数，1.恢复参数：将R13(协程上下文指针)移动到 RDI (第一个函数参数)2. 调用 coroutine_main：跳转到coroutine_main 的地址(R12)执行。
        - `coroutine_main`是协程的主函数，它执行了定义的协程的`run`函数，并在协程结束时将`finished`变量置为true。同时，在标记结束后，它把控制权还给写成调度器，并且设计`assert(false)`来捕获异常。
    - 协程的初始状态
        - 栈状态：在`basic_context`的构造函数中，为协程分配了一个大小为stack_size的栈空间，同时，通过`rsp = rsp - (rsp & 0xF);`，将栈指针对齐到16字节边界。(确保二进制后四位为0000).
        - 寄存器状态：在`basic_context`的构造函数中，设置RSP为栈顶地址，RIP为协程入口地址，R12为协程主函数的地址，R13存储了一个this指针，存储协程自身的地址，并在`couroutine_entry`中被移动到RDI中成为参数。
        - 其他状态：`finished = false`,`ready = true`.

### Task 2
- `sleep`函数的实现
    - `sleep`函数接受一个参数ms，代表要休眠的时间。在处理协程情况的时候，首先我们从协程池中获取当前的协程，把ready置为false并记录开始时间。然后我们通过下列C++ Lambda表达式来处理协程的切换：
    ```cpp
    g_current_context->ready_func = [start, ms]() {
      auto now = get_time();
      return std::chrono::duration_cast<std::
      chrono::milliseconds>(now - start)
          .count() >= ms;
    };
    ```
    在经过时间大于设定时间时，`ready_func`返回true，在调度器中，我们设置以下判断：
    ```cpp
    // 检查 ready_func
    if(p->ready_func && p->ready_func()){
        p->ready = true;
    } else {
        continue;
    }
    ```
    来判断是否达到唤醒协程的条件。若是，则置`ready`为true，否则继续执行其他协程。
    最后，我们调用`yield`函数来挂起协程并切换到调度器上下文。
- 添加的代码
```cpp
 // 从 g_pool 中获取当前协程状态
    auto g_current_context = g_pool->coroutines[g_pool->context_id];
    g_current_context->ready = false;
    // 获取当前时间，更新 ready_func
    // ready_func：检查当前时间，如果已经超时，则返回 true
    auto start = get_time();
    g_current_context->ready_func = [start, ms]() {
      auto now = get_time();
      return std::chrono::duration_cast<std::chrono::milliseconds>(now - start)
          .count() >= ms;
    };//lambda表达式，捕获start和ms，返回当前时间与start时间差是否大于ms

    // 调用 coroutine_switch 切换到 coroutine_pool 上下文
    yield();
```

- 额外要求
    - 绘制sleep_sort中不同协程的运行情况。
    我们以sleep_sort的样例输入为例子绘制协程运行情况。
    <img src = "Graph3.jpg" alt="Image 4" style="width: 40%; margin: 20px;" />
    其中 ，红色斜线的部分表示协程`sleep`被挂起，蓝色则表示`printf`操作，右侧表示输出流。
    **另外，实际运行时每个协程被被挂起的时间并不相同，而有微妙 ($\mu$s)级的误差，不过在此可以忽略**。
    - 优化协程库的实现：
        - 设计一个优先级队列：`timer_queue`,里面存储二元组{唤醒时间点`WakeTime`,协程指针 `*context`.}总是将`WakeTime`最小的二元组放在队首。
        - sleep函数不再维护ready_func,而是通过`ms - now`来获得`WakeTime`，将其注册到队列`timer_queue`中，然后调用`yield`函数挂起协程。
        - 在调度器中，我们只需要检查队首的`WakeTime`是否小于当前时间，若是，则将队首的协程唤醒，并且从队列中弹出。

### Task 3

- `lookup_coroutine`函数的实现:在实现之前，我们需要知道提到的`__builtin_prefetch`是什么：
    - `__builtin_prefetch`是GCC提供的一个内建函数，用于预取内存数据。它可以提高程序的性能，因为它可以在程序需要使用数据之前，将数据加载到缓存中，从而减少内存访问的延迟。
    使用方式举例：
    ```cpp
    void __builtin_prefetch(const void *addr, int rw, int locality);
    //addr:数据的内存地址
    //rw:预取数据的读写模式，0表示只读，1表示只写，
    //locality:预取数据的局部性，有0-3四个等级，
    //等级越高，预取的数据越有可能在短期内被重复使用。
    ```
    因此我们在`lookup_coroutine`函数中，添加以下代码：
    ```cpp
    //lookup_coroutine
    __builtin_prefetch(&table[probe],0,3);//预取数据
    yield();//挂起协程
    ```
    这样就能实现在协程切换时，预取数据，从而提高程序的性能。

- 性能提高汇报：
    - 在WSL中，执行make命令后，我们在命令行做以下输入：
    ```bash
    ./bin/binary_search -l 32 -m 10000000 -b 64
    ```
    l:log2_bytes,查找表大小2的对数。
    m:查找循环次数
    b:batch,协程批次大小。
    不优化的结果：
    ```bash
    Size: 4294967296
    Loops: 10000000
    Batch size: 64
    Initialization done
    naive: 1176.74 ns per search, 36.77 ns per access
    coroutine batched: 2548.12 ns per search, 79.63 ns per access
    ```
    优化的结果：
    ```bash
    Size: 4294967296
    Loops: 10000000
    Batch size: 64
    Initialization done
    naive: 1024.27 ns per search, 32.01 ns per access
    coroutine batched: 2840.42 ns per search, 88.76 ns per access
    ```
    可以看到还是有较明显的性能提升。

## 参考网站或文献：
- https://gemini.google.com/app/e5d16399a50ce317?is_sa=1&is_sa=1&android-min-version=301356232&ios-min-version=322.0&campaign_id=bkws&utm_source=sem&utm_source=google&utm_medium=paid-media&utm_medium=cpc&utm_campaign=bkws&utm_campaign=2024enUS_gemfeb&pt=9008&mt=8&ct=p-growth-sem-bkws&gclsrc=aw.ds&gad_source=1&gad_campaignid=20108148196&gbraid=0AAAAApk5BhmWu4WSBIy0hd17gnafqR2IX&gclid=Cj0KCQiAxJXJBhD_ARIsAH_JGjgHzf6zUmI7zkTbTl2m7OuoAMQqTaUWlzCmr_z8xgCtNSyPwzb9bUEaAuy7EALw_wcB
实际上就是google gemini，它解决了我很多概念上的问题。
- https://zhuanlan.zhihu.com/p/143884880
介绍lambda表达式和函数对象，了解`ready_func`函数的用法。
- https://blog.csdn.net/qq_42604176/article/details/130031919
介绍`__builtin_prefetch`函数的用法。
