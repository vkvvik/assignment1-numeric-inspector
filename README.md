# Assignment 1: Numeric Data Inspector

## A. Project Overview

This project is a small x86-64 assembly program written in NASM.
The program shows how different data types are stored in memory
and how the processor does arithmetic using registers.

The program:
- declares variables of different sizes (byte, word, dword, qword)
- loads them into registers using MOV and MOVZX
- stores them into new memory variables
- does addition, subtraction, multiplication and division
- does one signed operation with a negative number

The program does not print anything. All results are checked
in the SASM debugger.



## B. Environment and Program Structure

**Environment:** SASM IDE, NASM assembler, x86-64, Intel syntax.

**Sections:**
- `.data` - variables with initial values
- `.bss` - reserved memory without initial values
- `.text` - the program code

**Entry point:** `global main` makes `main` visible, and `main:` is where the program starts.

**Registers and memory:** values are stored in memory, loaded into registers for calculations, and results are stored back to memory.


## C. Data Representation

**1. What is the difference between binary, decimal, and hexadecimal number systems?**

All three are ways to write the same number. The difference is
how many digits they use:
- Decimal uses 10 digits (0–9). People use it every day.
- Binary uses 2 digits (0 and 1). The computer stores everything in binary.
- Hexadecimal uses 16 digits (0–9 and A–F). It is a short way to write
  binary, because one hex digit equals exactly 4 bits.


**2. Convert 42 to binary and hexadecimal**

Binary: divide by 2 and write the remainders from bottom to top.
```
42/2 = 21 r 0
21/2 = 10 r 1
10/2 = 5  r 0
5/2 = 2  r 1
2/2 = 1  r 0
1/2 = 0  r 1
```
42 = 101010(binary)

Hexadecimal: 
```
42 / 16 = 2 remainder 10, and 10 = A.
2/16 = 0 remainder 2
```
42 = 2A(hex)



**3. How many bits are contained in a byte, word, doubleword, and quadword?**

```
Byte = 8 bit
Word = 16 bit
Doubleword = 32 bit
Quadword = 64 bit
```


**4. What is the difference between signed and unsigned integers?**

Unsigned: only 0 and positive numbers (byte: 0 to 255).
Signed: negative and positive numbers (byte: -128 to 127).


**5. How is a negative integer represented using two's complement?**

Take the positive number, flip all bits, add 1.


**6. Why does x86-64 use little-endian byte ordering?**

The CPU adds and carries from the lowest byte, so it is faster to have
that byte first. Intel kept it for compatibility with older CPUs.

qword_value = 0x1122334455667788 in memory:

```
88 77 66 55 44 33 22 11
```

**7. Explain the difference between a CPU register and a memory location.**

A register is a small, very fast storage inside the CPU (only 16 general-purpose).
Memory is large but slower. The CPU can calculate only with registers,
so values are loaded from memory into registers and stored back.


**8. What happens when a value is loaded into a 64-bit register using MOVZX?**

The small value goes into the low part of the register, and all
upper bits are filled with zeros.

Example: movzx rax, byte [byte_value]

```
rax = 0x000000000000002A
```


**9. What is the difference between MOV and MOVZX?**

MOV copies a value, and both operands must be the same size.
MOVZX copies a smaller value (byte or word) into a bigger register
and fills the upper bits with zeros.



**10. What is the role of the instruction pointer and general-purpose registers in program execution?**

The instruction pointer (RIP) holds the address of the next instruction,
so the CPU knows what to run next.
General-purpose registers (RAX, RCX, RDX...) hold the data the CPU
works with: loaded values and results.



## D. Implementation and Results

**Data transfer:**
- `MOVZX` - loads byte and word values into 64-bit registers with zeros on top.
- `MOV` - loads dword and qword values, and stores registers back to memory.

**Arithmetic:**
- `ADD` - addition
- `SUB` - subtraction
- `IMUL` - multiplication
- `DIV`- unsigned division (RDX set to 0 first; quotient in RAX, remainder in RDX)
- `ADD` with a negative number - signed addition

**Results:**

| Operation | Expected | Actual |
|---|---|---|
| 125 + 8 | 133 | 133 |
| 125 - 8 | 117 | 117 |
| 125 * 8 | 1000 | 1000 |
| 125 / 8 quotient | 15 | 15 |
| 125 / 8 remainder | 5 | 5 |
| -37 + 8 | -29 | -29 |


**Screenshots:**

![Registers](docs/screenshots/registers.png)
![Memory](docs/screenshots/memory.png)
![Saved values](docs/screenshots/saved_values.png)


## E. Instructions to Assemble and Run

**File:** `src/numeric_inspector.asm`

**Setup:** SASM, Settings → Build → Assembler: NASM, Mode: x64.

**Run:**
1. Open `numeric_inspector.asm` in SASM.
2. Click Build and Run. The program finishes with no output.

**Debug:**
1. Put a breakpoint on the line `xor rax, rax`.
2. Press F5 twice.
3. Open Debug → Show registers and Debug → Show memory.
4. Add the result variables to the memory window to see the values.



## F. Reflection

I learned that programming in Assembly Language is harder than Python. I found out about how CPU works, Registers, Memory and etc. Data stored in memory but CPU works with it in registers and then stored it back to memory. I faced a few problems but tried to find the solutions. I understood why sizes are important: byte, word, dword and qword need different instructions, for example MOVZX for small values and MOV for 32 and 64 bits.  The hardest parts for me were MOVZX, square brackets for memory and
the DIV instruction. I also learned that some registers like RSP and RBP should not be used. 
Compared to Python, assembly is much more complicated: one line in Python like a = b + c needs several instructions here.
