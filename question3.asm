The current test value is 7, so the program displays odd number. The value can be changed to test other numbers.

; Question 3
; Determine whether a number is odd or even.
;
; The program does not use the AND or OR instructions.
; It divides the number by 2 and checks the remainder.
;
; If EDX = 0, the number is even.
; If EDX is not 0, the number is odd.

section .data
    number          dd 7

    oddMessage      db "odd number", 10
    oddMessageLen   equ $ - oddMessage

    evenMessage     db "even number", 10
    evenMessageLen  equ $ - evenMessage

section .text
    global _start

_start:
    ; Place the number into EAX
    mov eax, [number]

    ; Clear EDX before division
    mov edx, 0

    ; Use 2 as the divisor
    mov ebx, 2

    ; Divide the number by 2
    ; EAX receives the quotient
    ; EDX receives the remainder
    div ebx

    ; Compare the remainder with 0
    cmp edx, 0

    ; Jump when the remainder is 0
    je even_number

odd_number:
    ; Display "odd number"
    mov eax, 4
    mov ebx, 1
    mov ecx, oddMessage
    mov edx, oddMessageLen
    int 0x80

    jmp exit_program

even_number:
    ; Display "even number"
    mov eax, 4
    mov ebx, 1
    mov ecx, evenMessage
    mov edx, evenMessageLen
    int 0x80

exit_program:
    ; Exit the program
    mov eax, 1
    mov ebx, 0
    int 0x80