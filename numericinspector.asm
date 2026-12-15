section .data
    ; Part A: initial variables
    byte_value    db  0x2A                  ; 1 byte (42)
    word_value    dw  0x1234                ; 2 bytes
    dword_value   dd  0x12345678            ; 4 bytes
    qword_value   dq  0x1122334455667788    ; 8 bytes
    first_number  dq  125
    second_number dq  8
    signed_number dq  -37

    MULTIPLIER    equ 3

section .bss
    ; Part B: copies of loaded values
    saved_byte    resq 1
    saved_word    resq 1
    saved_dword   resq 1
    saved_qword   resq 1
    saved_first   resq 1
    saved_second  resq 1

    ; Part C: arithmetic outputs
    add_result    resq 1                    ; 133
    sub_result    resq 1                    ; 117
    imul_result   resq 1                    ; 1000
    div_quotient  resq 1                    ; 15
    div_remainder resq 1                    ; 5
    signed_sum    resq 1                    ; -29

section .text
    global main

main:
    push rbp
    mov rbp, rsp

    ; Load values into 64-bit registers and save to .bss
    movzx rax, byte [byte_value]            ; zero-extend 8-bit -> 64-bit
    mov [saved_byte], rax

    movzx rbx, word [word_value]            ; zero-extend 16-bit -> 64-bit
    mov [saved_word], rbx

    mov ecx, dword [dword_value]            ; writing to ECX clears upper 32 bits of RCX
    mov [saved_dword], rcx

    mov rdx, qword [qword_value]
    mov [saved_qword], rdx

    mov rsi, qword [first_number]           ; 125
    mov rdi, qword [second_number]          ; 8
    mov [saved_first], rsi
    mov [saved_second], rdi

    ; Addition: 125 + 8
    mov rax, rsi
    add rax, rdi
    mov [add_result], rax

    ; Subtraction: 125 - 8
    mov rax, rsi
    sub rax, rdi
    mov [sub_result], rax

    ; Multiplication: 125 * 8
    mov rax, rsi
    imul rax, rdi
    mov [imul_result], rax

    ; Unsigned division: 125 / 8
    xor rdx, rdx                            ; clear RDX for RDX:RAX dividend
    mov rax, rsi
    div rdi                                 ; RAX = quotient, RDX = remainder
    mov [div_quotient], rax
    mov [div_remainder], rdx

    ; Signed addition: -37 + 8
    mov rax, qword [signed_number]
    add rax, rdi
    mov [signed_sum], rax

    xor eax, eax
    pop rbp
    ret
