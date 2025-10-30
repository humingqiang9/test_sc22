section .text
    global add_numbers

; Function: add_numbers
; Takes two integer parameters and returns their sum
; For x86-64, parameters are typically passed in RDI and RSI registers
add_numbers:
    mov rax, rdi    ; Move first parameter to RAX
    add rax, rsi    ; Add second parameter to RAX
    ret             ; Return with result in RAX
