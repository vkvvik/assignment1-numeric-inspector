section .data
    byte_value db 0x2A
    word_value dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788
    first_number dq 125
    second_number dq 8
    signed_number dq -37
    
    MULTIPLIER equ 3

section .bss
    saved_byte    resq 1
    saved_word    resq 1
    saved_dword   resq 1
    saved_qword   resq 1
    saved_first   resq 1
    saved_second  resq 1
    
    sum_result    resq 1
    diff_result   resq 1
    mul_result    resq 1
    quotient      resq 1
    remainder     resq 1
    signed_result resq 1
    
section .text

global main 
main:
    mov rbp, rsp
    movzx rax, byte [byte_value]
    movzx rcx, word [word_value]
    mov edx, [dword_value]
    mov rsi, [qword_value]
    mov rdi, [first_number]
    mov r8, [second_number] 
       
    mov [saved_byte], rax
    mov [saved_word], rcx
    mov [saved_dword], edx
    mov [saved_qword], rsi
    mov [saved_first], rdi
    mov [saved_second], r8   
    
    mov rax, [first_number]     ; Addition
    add rax, [second_number]
    mov [sum_result], rax
    
    mov rax, [first_number]     ; Subtraction
    sub rax, [second_number]
    mov [diff_result], rax
    
    mov rax, [first_number]     ; Multiplication
    imul rax, [second_number]
    mov [mul_result], rax
    
    mov rax, [first_number]     ; Unsigned division
    xor rdx, rdx
    mov rcx, [second_number]
    DIV rcx
    mov [quotient], rax
    mov [remainder], rdx
    
    mov rax, [signed_number]    ; Signed arithmetic operation
    add rax,[second_number]
    mov [signed_result], rax
    
    xor rax, rax
    ret