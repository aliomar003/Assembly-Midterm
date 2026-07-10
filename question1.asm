Equation
result = (var1 + 2) / (var3 - var2)
Selected Values

The following values are used:

var1 = 8
var2 = 2
var3 = 7

result = (8 + 2) / (7 - 2)
result = 10 / 5
result = 2

The quotient is 2, and the remainder is 0.

Assembly Code

Save this code in a file named question1.asm.

; Question 1
; var1 = 8, var2 = 2, var3 = 7, result = 2
;
; Equation:
; result = (var1 + 2) / (var3 - var2)
; result = (8 + 2) / (7 - 2)
; result = 10 / 5
; result = 2
;
; After the DIV instruction:
; EAX contains the quotient: 2
; EDX contains the remainder: 0

section .data
    var1        dd 8
    var2        dd 2
    var3        dd 7

    message     db "Result = "
    messageLen  equ $ - message

    newline     db 10

section .bss
    result      resb 1
    quotient    resd 1
    remainder   resd 1

section .text
    global _start

_start:
    ; Calculate the numerator: var1 + 2
    mov eax, [var1]
    add eax, 2

    ; Calculate the denominator: var3 - var2
    mov ebx, [var3]
    sub ebx, [var2]

    ; EDX must be cleared before unsigned division
    mov edx, 0

    ; Divide EDX:EAX by EBX
    ; Quotient goes into EAX
    ; Remainder goes into EDX
    div ebx

after_div:
    ; Save the quotient and remainder
    mov [quotient], eax
    mov [remainder], edx

    ; Convert the quotient from an integer to ASCII
    add al, '0'
    mov [result], al

    ; Display "Result = "
    mov eax, 4
    mov ebx, 1
    mov ecx, message
    mov edx, messageLen
    int 0x80

    ; Display the result
    mov eax, 4
    mov ebx, 1
    mov ecx, result
    mov edx, 1
    int 0x80

    ; Display a new line
    mov eax, 4
    mov ebx, 1
    mov ecx, newline
    mov edx, 1
    int 0x80

    ; Exit the program
    mov eax, 1
    mov ebx, 0
    int 0x80
Expected Console Output
Result = 2