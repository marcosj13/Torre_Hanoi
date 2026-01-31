section .data
    ; Mensagens
    msg_titulo          db "Algoritmo da Torre de Hanoi com ", 0
    len_titulo          equ $ - msg_titulo
    msg_discos          db " discos", 10, 0
    len_discos          equ $ - msg_discos
    msg_concluido       db "Concluido!", 10, 0
    len_concluido       equ $ - msg_concluido


    msg_mover_prefix    db "Mova disco ", 0
    len_mover_prefix    equ $ - msg_mover_prefix
    msg_origem_meio     db " da Torre ", 0
    len_origem_meio     equ $ - msg_origem_meio
    msg_destino_meio    db " para a Torre ", 0
    len_destino_meio    equ $ - msg_destino_meio
    msg_end_line        db 10, 0
    len_end_line        equ $ - msg_end_line


    msg_pedir           db "Digite o numero de discos (0 a 9): ", 0
    len_pedir           equ $ - msg_pedir


    ; quando o valor digitado for = 0
    msg_erro_zero       db "Erro: O numero de discos deve ser maior que zero!", 10, 0
    len_erro_zero       equ $ - msg_erro_zero
   
    torreA db "A", 0
    torreB db "B", 0
    torreC db "C", 0


section .bss ; ARMAZENAMENTO
    buffer resb 4 ;reserva 4 bytes de memória para ler a entrada
    num resb 1 ; reserva 1 byte na memória para armazenar o valor numérico e não o 'caractere'
    disco_char resb 2 ;reserva 2 bytes para imprimir o 'caractere' no terminal


section .text
    global _start


write_util: ; função para imprimir na tela
    mov rax, 1 ; escrever na tela
    mov rdi, 1 ; escreva o arquivo 1
    syscall
    ret


; Função para encerrar o programa
exit_program:
    mov rax, 60 ; encerra o programa
    xor rdi, rdi ; o código de saida é 0
    syscall


; Programa principal


_start:
    ; Mostra a mensagem de pedido
    mov rsi, msg_pedir
    mov rdx, len_pedir
    call write_util


    ; Lê o número
    mov rax, 0 ;ler o teclado
    mov rdi, 0 ;leia o arquivo 0
    mov rsi, buffer
    mov rdx, 4
    syscall


    ; Converter para número
    mov al, [buffer] ; pega o caractere deigitado pelo usuário
    sub al, '0'
    mov [num], al ; converte o caractere em um número


    ; Verifica se o número de discos é 0
    cmp byte [num], 0
    je .handle_zero_error
   
    jmp .continue_program
   
.handle_zero_error:
    ; se for 0 imprime a mensagem de erro
    mov rsi, msg_erro_zero
    mov rdx, len_erro_zero
    call write_util
    ; Encerra o programa
    call exit_program
   
.continue_program:
    ;o fim de verificar o dígito 0


    ; Mostrar título
    mov rsi, msg_titulo
    mov rdx, len_titulo
    call write_util


    movzx rax, byte [num]
    add al, '0'
    mov [buffer], al
    mov rsi, buffer
    mov rdx, 1
    call write_util


    mov rsi, msg_discos
    mov rdx, len_discos
    call write_util


    ; Chama a recursão
    movzx rbx, byte [num]      ; Número de discos
    lea rsi, [torreA]          ;torre origem
    lea rdi, [torreB]          ;torre auxiliar
    lea rdx, [torreC]          ;torre destino
    mov r14, rbx               ; r14 = qual disco está movendo (maior = N)
    call hanoi


    ; Mostra a conclusão
    mov rsi, msg_concluido
    mov rdx, len_concluido
    call write_util


    ; Encerra o programa
    call exit_program


; Função hanoi(n, origem, auxiliar, destino)
; rbx: n, rsi: origem, rdi: auxiliar, rdx: destino, r14: disco atual


hanoi:
    cmp rbx, 1 ;quando é 1 disco só
    je .mover_um


    ; Salva os registradores na pilha
    ;reforçando a ideia: r14 = qual disco está movendo; rbx = número de discos; rsi = torreA; rdi = torreB; rdx = torreC
    push r14
    push rbx
    push rsi
    push rdi
    push rdx


    ; hanoi(n-1, origem, destino, auxiliar)
    dec rbx
    dec r14
    xchg rdi, rdx ; Troca auxiliar e destino
    call hanoi ; pula para o início da função hanoi


    ; Restaura os registradores
    pop rdx
    pop rdi
    pop rsi
    pop rbx
    pop r14


    ; Mover disco atual
    call move


    ; Salvar contexto novamente
    push r14
    push rbx
    push rsi
    push rdi
    push rdx


    ; hanoi(n-1, auxiliar, origem, destino)
    dec rbx
    dec r14
    xchg rsi, rdi ; Troca origem e auxiliar
    call hanoi


    ; Restaurar contexto
    pop rdx
    pop rdi
    pop rsi
    pop rbx
    pop r14
    ret ; retorno


.mover_um:
    call move ; move o ultimo disco
    ret


; Função move(origem, destino, disco)
; rsi: origem, rdx: destino, r14: disco
move:
    push rsi
    push rdx
    push rdi
   
    ; Guarda os ponteiros originais em registradores seguros (não voláteis)
    mov r8, rsi  ; r8 agora guarda o ponteiro da torre de origem
    mov r9, rdx  ; r9 agora guarda o ponteiro da torre de destino


    ; "Mova disco"
    mov rsi, msg_mover_prefix
    mov rdx, len_mover_prefix
    call write_util


    ; número do disco
    mov al, r14b
    add al, '0'
    mov [disco_char], al
    mov rsi, disco_char
    mov rdx, 1
    call write_util


    ; "da Torre"
    mov rsi, msg_origem_meio
    mov rdx, len_origem_meio
    call write_util


    ; nome da torre de origem (usando o valor salvo em r8)
    mov rsi, r8
    mov rdx, 1
    call write_util


    ; " para a Torre "
    mov rsi, msg_destino_meio
    mov rdx, len_destino_meio
    call write_util


    ; nome da torre de destino (usando o valor salvo em r9)
    mov rsi, r9
    mov rdx, 1
    call write_util


    ; quebra de linha
    mov rsi, msg_end_line
    mov rdx, len_end_line
    call write_util


    ; Restaura os registradores na ordem inversa do push
    pop rdi
    pop rdx
    pop rsi
    ret ; retorno