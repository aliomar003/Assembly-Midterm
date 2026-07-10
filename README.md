# Midterm Exam

## Question 1

### Equation

```text
result = (var1 + 2) / (var3 - var2)
```

### Selected Values

The following values are used:

```text
var1 = 8
var2 = 2
var3 = 7

result = (8 + 2) / (7 - 2)
result = 10 / 5
result = 2
```

The quotient is `2`, and the remainder is `0`.

---

### Assembly Code

Save this code in a file named `question1.asm`.

```nasm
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
```

### Expected Console Output

```text
Result = 2
```

### Quotient and Remainder Register Table

The `DIV` instruction divides the value in `EDX:EAX` by the specified operand. After the division, the quotient is stored in `EAX`, and the remainder is stored in `EDX`.

| Register Name |         Value |
| ------------- | ------------: |
| EAX           |  2 — quotient |
| EDX           | 0 — remainder |

---

### Compile and Run Question 1

```bash
nasm -f elf32 -g -F dwarf question1.asm -o question1.o
ld -m elf_i386 question1.o -o question1
./question1
```

### Verify the Registers with GDB

Start GDB:

```bash
gdb ./question1
```

Enter the following commands inside GDB:

```gdb
break after_div
run
info registers eax edx
```

The output should show values similar to:

```text
eax    0x2    2
edx    0x0    0
```

You can also display the values in decimal by entering:

```gdb
print/d $eax
print/d $edx
```

The expected results are:

```text
$1 = 2
$2 = 0
```

Take a screenshot after running `info registers eax edx`. The screenshot should clearly show that `EAX` contains `2` and `EDX` contains `0`.

Add the screenshot to the repository and display it here using Markdown:

```markdown
![GDB register verification](gdb-question1.png)
```

---

# Question 2

## Original Boolean Equation

```text
Y = a.b + a'.b + a.b'
```

## K-Map

The equation contains two variables, `a` and `b`.

| a \ b |  0 |  1 |
| ----- | -: | -: |
| 0     |  0 |  1 |
| 1     |  1 |  1 |

The three terms identify the following cells:

* `a.b` places a `1` where `a = 1` and `b = 1`.
* `a'.b` places a `1` where `a = 0` and `b = 1`.
* `a.b'` places a `1` where `a = 1` and `b = 0`.

### K-Map Grouping

The two cells in the row where `a = 1` form one group. This group produces:

```text
a
```

The two cells in the column where `b = 1` form another group. This group produces:

```text
b
```

Therefore, the simplified equation is:

```text
Y = a + b
```

## Algebraic Verification

```text
Y = a.b + a'.b + a.b'

Y = b(a + a') + a.b'

Y = b(1) + a.b'

Y = b + a.b'

Y = a + b
```

### Final Answer

```text
Y = a + b
```

---

# Question 3

## Objective

Write an Assembly program that determines whether a number is odd or even without using the `AND` or `OR` logical instructions.

## Design and Approach

A number is even when it can be divided by `2` with a remainder of `0`. A number is odd when division by `2` produces a remainder of `1`.

The program uses the `DIV` instruction instead of the `AND` or `OR` instructions.

The process is:

1. Load the number into the `EAX` register.
2. Clear the `EDX` register before division.
3. Load `2` into the `EBX` register.
4. Divide the number by `2`.
5. Check the remainder stored in `EDX`.
6. When `EDX` is `0`, display `even number`.
7. Otherwise, display `odd number`.
8. Exit the program.

## Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Load the number into EAX]
    B --> C[Set EDX to 0]
    C --> D[Set EBX to 2]
    D --> E[Divide EDX:EAX by EBX]
    E --> F{Is EDX equal to 0?}
    F -- Yes --> G[Display even number]
    F -- No --> H[Display odd number]
    G --> I([End])
    H --> I
```

---

## Assembly Code

Save this code in a file named `question3.asm`.

The current test value is `7`, so the program displays `odd number`. The value can be changed to test other numbers.

```nasm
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
```

## Compile and Run Question 3

```bash
nasm -f elf32 -g -F dwarf question3.asm -o question3.o
ld -m elf_i386 question3.o -o question3
./question3
```

### Expected Output for `number dd 7`

```text
odd number
```

### Expected Output After Changing the Number to `8`

Change this line:

```nasm
number dd 7
```

to:

```nasm
number dd 8
```

Recompile and run the program:

```bash
nasm -f elf32 -g -F dwarf question3.asm -o question3.o
ld -m elf_i386 question3.o -o question3
./question3
```

The output will be:

```text
even number
```

## Explanation

The program determines whether the number is odd or even by dividing it by `2`. The `DIV` instruction stores the quotient in `EAX` and the remainder in `EDX`. A remainder of `0` means that the number is evenly divisible by `2`, so it is even. Any nonzero remainder means that the number is odd. This solution meets the requirement because it does not use the `AND` or `OR` logical instructions.
