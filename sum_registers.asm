section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 10      ; 将10放入EAX寄存器
    mov ebx, 20      ; 将20放入EBX寄存器
    add eax, ebx     ; EAX = EAX + EBX (结果为30)
    
    ; 程序退出，返回码为EAX的值
    mov ebx, 0       ; 退出码
    mov eax, 1       ; 系统调用号 (sys_exit)
    int 0x80         ; 调用内核