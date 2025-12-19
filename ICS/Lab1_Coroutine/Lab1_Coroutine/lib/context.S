.global coroutine_entry
coroutine_entry:
    movq %r13, %rdi
    callq *%r12

.global coroutine_switch
coroutine_switch:
    # TODO: Task 1
    # 保存 callee-saved 寄存器到 %rdi 指向的上下文
    # 保存的上下文中 rip 指向 ret 指令的地址（.coroutine_ret）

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

    # 从 %rsi 指向的上下文恢复 callee-saved 寄存器
    # 最后 jmpq 到上下文保存的 rip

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

.coroutine_ret:
    ret
