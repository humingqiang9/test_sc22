section .data
    result db 0          ; 存储结果的字节

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10         ; 将10放入EAX寄存器
    mov ebx, 20         ; 将20放入EBX寄存器
    add eax, ebx        ; EAX = EAX + EBX (结果为30)
    
    ; 将结果存储到内存中
    mov [result], al    ; 将EAX的低8位存储到result位置
    
    ; 程序退出
    mov eax, 1          ; sys_exit系统调用号
    mov ebx, 0          ; 退出状态码
    int 0x80            ; 调用系统中断