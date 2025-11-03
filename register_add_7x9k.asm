; x86汇编程序：使用寄存器计算多个数的和
; 随机命名的.asm文件

section .data
    ; 定义要相加的数字
    val1 dd 100
    val2 dd 25
    val3 dd 75
    val4 dd 50

section .bss
    output resd 1       ; 存储结果

section .text
    global _start

_start:
    ; 使用不同的寄存器来演示寄存器操作
    mov eax, [val1]     ; 将第一个值加载到EAX
    mov ebx, [val2]     ; 将第二个值加载到EBX
    mov ecx, [val3]     ; 将第三个值加载到ECX
    mov edx, [val4]     ; 将第四个值加载到EDX
    
    ; 执行加法运算
    add eax, ebx        ; EAX = EAX + EBX
    add eax, ecx        ; EAX = EAX + ECX
    add eax, edx        ; EAX = EAX + EDX (现在EAX包含所有数的和)
    
    ; 也可以演示其他寄存器操作
    mov esi, 10         ; 将10加载到ESI
    mov edi, 20         ; 将20加载到EDI
    add esi, edi        ; ESI = ESI + EDI
    
    ; 将ESI的值也加到总和中
    add eax, esi        ; EAX = EAX + ESI
    
    ; 将最终结果保存到内存位置
    mov [output], eax   ; 保存最终结果
    
    ; 程序正常退出
    mov eax, 1          ; 系统调用号 (sys_exit)
    xor ebx, ebx        ; 退出状态码为0 (使用XOR清零更高效)
    int 0x80            ; 调用内核