section .data
    msg db 'Hello', 0

section .text
    global _start

_start:
    ; write system call to print "Hello"
    mov eax, 4      ; sys_write
    mov ebx, 1      ; stdout
    mov ecx, msg    ; message to write
    mov edx, 5      ; length of message
    int 0x80        ; call kernel

    ; exit system call
    mov eax, 1      ; sys_exit
    xor ebx, ebx    ; exit code 0
    int 0x80        ; call kernel
