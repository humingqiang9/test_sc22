; x86汇编程序 - 使用寄存器计算多个数的和
section .data
    num1    dd  10          ; 第一个数
    num2    dd  20          ; 第二个数
    num3    dd  30          ; 第三个数
    result  dd  0           ; 存储结果

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, [num1]         ; 将num1的值加载到eax寄存器
    mov ebx, [num2]         ; 将num2的值加载到ebx寄存器
    mov ecx, [num3]         ; 将num3的值加载到ecx寄存器
    
    ; 计算和
    add eax, ebx            ; eax = eax + ebx (10 + 20 = 30)
    add eax, ecx            ; eax = eax + ecx (30 + 30 = 60)
    
    ; 将结果保存到内存
    mov [result], eax       ; 将eax的值存储到result位置
    
    ; 程序退出
    mov eax, 1              ; 系统调用号 (sys_exit)
    xor ebx, ebx            ; 退出状态
    int 0x80                ; 调用内核