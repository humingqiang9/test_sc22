section .data
    ; Dados inicializados na memória
    msg db 'Hello, World!', 0xA    ; Mensagem a ser armazenada na memória
    msg_len equ $ - msg             ; Comprimento da mensagem
    buffer db 100 dup(0)            ; Buffer para armazenar dados (100 bytes)

section .bss
    ; Área não inicializada na memória
    temp_data resb 50               ; Reservar 50 bytes para dados temporários

section .text
    global _start

_start:
    ; Exemplo 1: Armazenar dados na memória
    mov byte [buffer], 'A'          ; Armazenar caractere 'A' no início do buffer
    mov byte [buffer + 1], 'B'      ; Armazenar caractere 'B' na posição 1 do buffer
    mov byte [buffer + 2], 'C'      ; Armazenar caractere 'C' na posição 2 do buffer
    
    ; Exemplo 2: Copiar dados de uma área da memória para outra
    mov ecx, msg_len                ; Número de bytes para copiar
    mov esi, 0                      ; Índice inicial
copy_loop:
    cmp ecx, 0                      ; Verificar se ainda há bytes para copiar
    je copy_done                    ; Se não, pular para o final
    mov al, [msg + esi]             ; Carregar byte da mensagem original
    mov [temp_data + esi], al       ; Armazenar no buffer temporário
    inc esi                         ; Incrementar índice
    dec ecx                         ; Decrementar contador
    jmp copy_loop                   ; Repetir o loop
copy_done:
    
    ; Exemplo 3: Modificar dados na memória
    mov byte [temp_data + 7], 'X'   ; Substituir o 8º caractere por 'X'
    
    ; Preparar para saída (sys_exit)
    mov eax, 1                      ; sys_exit
    xor ebx, ebx                    ; código de saída 0
    int 0x80                        ; chamar sistema operacional