```mermaid
gantt
    title Sleep Sort 协程运行时间轴 (输入示例: 30, 10, 20)
    dateFormat x
    axisFormat %L ms
    
    %% 颜色定义
    %% 红色: 正在CPU上运行 (启动或打印)
    %% 灰色: 挂起 (Sleep/Yielded)，等待时间到达
    
    section 协程 1 (数值 30)
    启动 & 调用 sleep(30) : active, start1, 0, 2
    挂起休眠 (Yielded)    : done,   sleep1, after start1, 28
    恢复 & 打印(30) & 退出 : crit,   end1,   after sleep1, 2

    section 协程 2 (数值 10)
    启动 & 调用 sleep(10) : active, start2, 2, 4
    挂起休眠 (Yielded)    : done,   sleep2, after start2, 6
    恢复 & 打印(10) & 退出 : crit,   end2,   after sleep2, 2

    section 协程 3 (数值 20)
    启动 & 调用 sleep(20) : active, start3, 4, 6
    挂起休眠 (Yielded)    : done,   sleep3, after start3, 14
    恢复 & 打印(20) & 退出 : crit,   end3,   after sleep3, 2

    section 输出结果流
    (10) : milestone, m1, after end2, 0
    (20) : milestone, m2, after end3, 0
    (30) : milestone, m3, after end1, 0
```