section .data
    ; Mensagem a ser armazenada na memória
    msg db 'Dados armazenados na memoria!', 10
    msg_len equ $ - msg
    
    ; Template para o nome do arquivo
    filename_template db '/tmp/data_XXXXXX', 0
    file_mode db 'w', 0
    
    ; Buffer para armazenar o nome do arquivo gerado
    filename_buffer db '/tmp/data_XXXXXXXXXX', 0
    
    ; Mensagem de sucesso
    success_msg db 'Dados salvos no arquivo: ', 0
    success_len equ $ - success_msg
    
    newline db 10, 0

section .bss
    fd resb 1          ; File descriptor
    random_name resb 12 ; Buffer para nome aleatório

section .text
    global _start

_start:
    ; Gerar nome aleatório para o arquivo
    ; Vamos usar a chamada de sistema getrandom para gerar parte do nome
    mov rax, 318      ; sys_getrandom (em sistemas que suportam)
    mov rdi, random_name
    mov rsi, 8        ; Tamanho do número aleatório
    mov rdx, 0        ; Flags
    syscall
    
    ; Converter bytes aleatórios em caracteres hexadecimais para o nome do arquivo
    mov rsi, random_name
    mov rdi, filename_buffer + 11  ; Posição após '/tmp/data_'
    mov rcx, 8       ; 8 bytes para converter
    
convert_loop:
    mov al, [rsi]
    mov bl, al
    shr al, 4        ; Pegar 4 bits superiores
    and bl, 0x0F     ; Pegar 4 bits inferiores
    
    ; Converter nibble superior para caractere hexadecimal
    cmp al, 9
    jg upper_letter
    add al, '0'
    jmp store_first
upper_letter:
    sub al, 10
    add al, 'A'
    
store_first:
    mov [rdi], al
    inc rdi
    
    ; Converter nibble inferior para caractere hexadecimal
    cmp bl, 9
    jg lower_letter
    add bl, '0'
    jmp store_second
lower_letter:
    sub bl, 10
    add bl, 'A'
    
store_second:
    mov [rdi], bl
    inc rdi
    inc rsi
    dec rcx
    jnz convert_loop
    
    mov byte [rdi], 0  ; Terminador nulo
    
    ; Abrir arquivo para escrita
    mov rax, 2        ; sys_open
    mov rdi, filename_buffer
    mov rsi, 577      ; O_CREAT|O_WRONLY|O_TRUNC (64|512|1)
    mov rdx, 0644o    ; Permissões do arquivo
    syscall
    
    mov rbx, rax      ; Salvar file descriptor
    
    ; Escrever dados no arquivo
    mov rax, 1        ; sys_write
    mov rdi, rbx      ; File descriptor
    mov rsi, msg      ; Ponteiro para mensagem
    mov rdx, msg_len  ; Tamanho da mensagem
    syscall
    
    ; Fechar arquivo
    mov rax, 3        ; sys_close
    mov rdi, rbx      ; File descriptor
    syscall
    
    ; Imprimir mensagem de sucesso com o nome do arquivo
    mov rax, 1        ; sys_write
    mov rdi, 1        ; stdout
    mov rsi, success_msg
    mov rdx, success_len
    syscall
    
    mov rax, 1        ; sys_write
    mov rdi, 1        ; stdout
    mov rsi, filename_buffer
    mov rdx, 21       ; Tamanho do nome do arquivo
    syscall
    
    mov rax, 1        ; sys_write
    mov rdi, 1        ; stdout
    mov rsi, newline
    mov rdx, 1        ; Nova linha
    syscall
    
    ; Sair do programa
    mov rax, 60       ; sys_exit
    mov rdi, 0        ; Código de saída
    syscall