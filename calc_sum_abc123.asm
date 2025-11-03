; x86汇编程序：使用寄存器计算和并保存结果
; 使用NASM语法

section .data
    ; 定义一些初始值
    num1 dd 10          ; 第一个数字
    num2 dd 20          ; 第二个数字
    num3 dd 30          ; 第三个数字

section .bss
    result resd 1       ; 用于存储结果的空间

section .text
    global _start

_start:
    ; 将数值加载到寄存器中
    mov eax, [num1]     ; 将num1的值加载到EAX寄存器
    mov ebx, [num2]     ; 将num2的值加载到EBX寄存器
    mov ecx, [num3]     ; 将num3的值加载到ECX寄存器
    
    ; 计算和
    add eax, ebx        ; EAX = EAX + EBX
    add eax, ecx        ; EAX = EAX + ECX (现在EAX包含三个数的和)
    
    ; 将结果保存到内存
    mov [result], eax   ; 将EAX中的结果保存到result位置
    
    ; 如果需要，也可以使用其他寄存器组合进行计算
    ; 例如，使用EDI和ESI寄存器
    mov edi, 5          ; 将5加载到EDI
    mov esi, 15         ; 将15加载到ESI
    add edi, esi        ; EDI = EDI + ESI
    
    ; 将EDI的值加到之前的和上
    add eax, edi        ; EAX = EAX + EDI
    
    ; 最终结果现在在EAX寄存器中
    ; 将最终结果保存到result变量
    mov [result], eax
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态
    int 0x80            ; 调用内核