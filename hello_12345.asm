section .data
    hello db 'Hello', 0xA    ; Define the string 'Hello' followed by a newline
    hello_len equ $ - hello  ; Calculate the length of the string

section .text
    global _start            ; Entry point for the program

_start:
    ; System call to write (sys_write)
    mov eax, 4              ; System call number for sys_write
    mov ebx, 1              ; File descriptor 1 (stdout)
    mov ecx, hello          ; Pointer to the string to write
    mov edx, hello_len      ; Number of bytes to write
    int 0x80                ; Call kernel

    ; System call to exit (sys_exit)
    mov eax, 1              ; System call number for sys_exit
    xor ebx, ebx            ; Exit status 0
    int 0x80                ; Call kernel