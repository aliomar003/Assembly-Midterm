## Question 1 Explanation

The equation used in this program is:

**result = (var1 + 2) / (var3 - var2)**

I selected these values:

* var1 = 8
* var2 = 2
* var3 = 7

First, I calculated the numerator:

**var1 + 2 = 8 + 2 = 10**

Next, I calculated the denominator:

**var3 - var2 = 7 - 2 = 5**

Then, I divided the numerator by the denominator:

**10 / 5 = 2**

Therefore, the quotient is **2**, and the remainder is **0**.

### Assembly Program Explanation

The three variables are declared in the `.data` section:

```asm
var1 dd 8
var2 dd 2
var3 dd 7
```

The `dd` instruction reserves four bytes for each integer.

The program begins by moving `var1` into the `EAX` register:

```asm
mov eax, [var1]
add eax, 2
```

After these instructions, `EAX` contains the numerator:

**8 + 2 = 10**

Next, the program moves `var3` into the `EBX` register and subtracts `var2`:

```asm
mov ebx, [var3]
sub ebx, [var2]
```

After these instructions, `EBX` contains the denominator:

**7 - 2 = 5**

Before using unsigned division, the `EDX` register must be cleared:

```asm
mov edx, 0
```

This is necessary because the `div` instruction divides the combined value in `EDX:EAX` by the specified register.

The division is performed with:

```asm
div ebx
```

This divides the value in `EDX:EAX`, which is 10, by the value in `EBX`, which is 5.

After the division:

* `EAX` contains the quotient, which is 2.
* `EDX` contains the remainder, which is 0.

The program saves both values:

```asm
mov [quotient], eax
mov [remainder], edx
```

The quotient is an integer, so it must be converted into an ASCII character before it can be displayed. This is done by adding the ASCII value of `'0'`:

```asm
add al, '0'
mov [result], al
```

Because the quotient is 2, adding `'0'` converts it into the character `"2"`.

The Linux `write` system call is then used to display:

```text
Result = 2
```

Finally, the program exits using the Linux exit system call:

```asm
mov eax, 1
mov ebx, 0
int 0x80
```

The final result is **2**, with a remainder of **0**.
