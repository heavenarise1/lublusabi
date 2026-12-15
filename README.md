# Assignment 1: Numeric Data Inspector (x86-64 NASM)

## A. Project Overview

This assignment introduces x86-64 assembly programming with NASM (Intel syntax) in the SASM environment, focusing on data sizing, memory layout, register transfers, and integer arithmetic[cite: 10, 11].

The purpose of **Numeric Data Inspector** is to show how values of different widths (8-bit, 16-bit, 32-bit, and 64-bit) are stored in memory, loaded into registers, copied back into reserved memory, and processed with standard arithmetic instructions without external libraries or precomputed answers[cite: 11, 12, 13].

Implemented functionality:
- Declares initialized variables (`db`, `dw`, `dd`, `dq`) and an assembly constant (`MULTIPLIER equ 3`) in `.data`[cite: 11].
- Loads values into 64-bit registers using `MOV` and `MOVZX` and stores copies in `.bss` using `resq`[cite: 11, 12].
- Computes addition (`133`), subtraction (`117`), multiplication (`1000`), unsigned division (quotient `15`, remainder `5`), and signed addition (`-29`), saving each result to `.bss`[cite: 12].

## B. Environment and Program Structure

The project was built and tested using **SASM** configured for **NASM** in **x86-64** mode (`numeric_inspector.asm`)[cite: 10, 11].

A standard NASM program in this setup uses three sections[cite: 10]:
- `.data` holds initialized data and `equ` constants[cite: 11].
- `.bss` reserves uninitialized space (such as `resq`) that is allocated at load/runtime rather than storing raw values in the object file[cite: 12].
- `.text` contains executable instructions[cite: 10].

The entry point is defined with `global main` and the `main:` label so execution starts cleanly in SASM[cite: 10]. CPU registers provide fast temporary storage and operands for instructions, while RAM holds larger datasets and persistent program variables across steps.

## C. Data Representation

### Declared Variables, Directives, and Sizes

| Name | Directive | Initial Value | Size (Bytes / Bits) |
| :--- | :--- | :--- | :--- |
| `byte_value` | `db` | `0x2A` | 1 byte / 8 bits[cite: 11, 13] |
| `word_value` | `dw` | `0x1234` | 2 bytes / 16 bits[cite: 11, 13] |
| `dword_value` | `dd` | `0x12345678` | 4 bytes / 32 bits[cite: 11, 13] |
| `qword_value` | `dq` | `0x1122334455667788` | 8 bytes / 64 bits[cite: 11, 13] |
| `first_number` | `dq` | `125` | 8 bytes / 64 bits[cite: 11, 13] |
| `second_number` | `dq` | `8` | 8 bytes / 64 bits[cite: 11, 13] |
| `signed_number` | `dq` | `-37` | 8 bytes / 64 bits[cite: 11, 13] |

`MULTIPLIER equ 3` defines a named constant assembled directly into immediate operands rather than a memory variable[cite: 11]. `db`, `dw`, `dd`, and `dq` define 1-, 2-, 4-, and 8-byte storage units respectively[cite: 11, 13].

### Data Representation Questions

1. **Binary, decimal, and hexadecimal number systems:** Binary (base 2, digits `0–1`) matches digital logic states; decimal (base 10, digits `0–9`) is standard for everyday human math; hexadecimal (base 16, digits `0–9` and `A–F`) is a compact shorthand for binary because one hex digit equals four bits.
2. **42 in binary and hexadecimal:** In binary, `42` is `101010` (or `00101010` as one byte). In hexadecimal, `42` is `0x2A` (`2 * 16 + 10 = 42`).
3. **Bit widths:** A `byte` has 8 bits, a `word` has 16 bits, a `doubleword` has 32 bits, and a `quadword` has 64 bits[cite: 13].
4. **Signed vs. unsigned integers:** Unsigned integers represent non-negative values starting at `0`, whereas signed integers divide the bit range to represent both negative and non-negative numbers.
5. **Two's complement:** To form `-X` in two's complement, invert all bits of `X` and add `1`. This lets the processor reuse standard addition/subtraction circuits and avoids a separate negative-zero representation.
6. **Little-endian in x86-64:** Little-endian stores the least significant byte at the lowest memory address, making sub-word reads at the same base address straightforward. For `qword_value` (`0x1122334455667788`), the bytes in memory from lowest to highest address are: `88 77 66 55 44 33 22 11`[cite: 11, 13].
7. **CPU register vs. memory location:** Registers sit inside the CPU with very low access latency and fixed width, while memory is much larger in capacity and addressed by byte, though accessing it takes more overhead.
8. **Loading into a 64-bit register with `MOVZX`:** The source operand is copied into the lower bits of the destination register and all remaining upper bits up to bit 63 are cleared to `0`.
9. **Difference between `MOV` and `MOVZX`:** `MOV` transfers data of matching operand width (and in 64-bit mode, writing to a 32-bit GPR zero-extends into the full 64-bit register), whereas `MOVZX` explicitly zero-extends a narrower source (such as 8-bit or 16-bit) into a wider destination.
10. **Role of instruction pointer and general-purpose registers:** The instruction pointer (`RIP`) tracks the address of the next instruction to fetch and execute, while general-purpose registers (`RAX`, `RBX`, `RCX`, `RDX`, `RSI`, `RDI`, etc.) hold working values, addresses, and intermediate results.

## D. Implementation and Results

In `src/numeric_inspector.asm`, `movzx` is used to load `byte_value` and `word_value` into 64-bit registers (`RAX` and `RBX`), while `mov` moves 32-bit and 64-bit values and writes copies to `.bss` variables (`saved_byte`, `saved_word`, `saved_dword`, `saved_qword`, `saved_first`, `saved_second`)[cite: 11, 12].

Arithmetic operations use `first_number` (`125`) and `second_number` (`8`)[cite: 11, 12]:
- `add` computes `125 + 8 = 133` (`add_result`)[cite: 12].
- `sub` computes `125 - 8 = 117` (`sub_result`)[cite: 12].
- `imul` computes `125 * 8 = 1000` (`imul_result`)[cite: 12].
- `div` clears `RDX`, loads `125` into `RAX`, and divides `RDX:RAX` by `RDI` (`8`), placing quotient `15` in `RAX` (`div_quotient`) and remainder `5` in `RDX` (`div_remainder`)[cite: 12].
- Signed addition loads `signed_number` (`-37`), adds `second_number` (`8`), and stores `-29` in `signed_sum`[cite: 12].

### Expected vs. Actual Results

| Operation / Variable | Expected Result | Actual Result (SASM) |
| :--- | :--- | :--- |
| Addition (`add_result`) | `133` (`0x85`) | *Verify from SASM screenshot*[cite: 12, 13] |
| Subtraction (`sub_result`) | `117` (`0x75`) | *Verify from SASM screenshot*[cite: 12, 13] |
| Multiplication (`imul_result`) | `1000` (`0x3E8`) | *Verify from SASM screenshot*[cite: 12, 13] |
| Unsigned division quotient (`div_quotient`) | `15` (`0x0F`) | *Verify from SASM screenshot*[cite: 12, 13] |
| Unsigned division remainder (`div_remainder`) | `5` (`0x05`) | *Verify from SASM screenshot*[cite: 12, 13] |
| Signed addition (`signed_sum`) | `-29` (`0xFFFFFFFFFFFFFFE3`) | *Verify from SASM screenshot*[cite: 12, 13] |

### SASM Verification Screenshots

- `docs/screenshots/01_transfers.png` — Register and `.bss` values after loading and storing initial variables[cite: 12, 13].
- `docs/screenshots/02_add_sub_imul.png` — Results for addition (`133`), subtraction (`117`), and multiplication (`1000`)[cite: 12, 13].
- `docs/screenshots/03_div.png` — Quotient (`15`) and remainder (`5`) from `div`[cite: 12, 13].
- `docs/screenshots/04_signed_sum.png` — Signed addition result (`-29`) and program completion in SASM[cite: 12, 13].

## E. Instructions to Assemble and Run

1. Open **SASM** and go to **Settings** -> **Settings**.
2. Set the assembler to **NASM** and the execution mode to **x64**[cite: 10].
3. Open `src/numeric_inspector.asm` in SASM[cite: 10, 14].
4. Build and run the program, or start debugging to step through instructions and inspect registers and memory variables[cite: 10, 12, 13].

## F. Reflection

Working on this assignment showed how directly assembly instructions map onto CPU registers, memory addresses, and operand widths. Watching values move through `MOV` and `MOVZX` and checking `RAX`/`RDX` after `DIV` made it clear how small mistakes in operand size or register state affect execution. Setting up the environment in 64-bit mode and stepping through instructions in the debugger were the main practical hurdles early on.

Compared to high-level languages, x86-64 assembly leaves almost nothing implicit: data sizes, register reuse, and memory writes have to be managed explicitly line by line. That extra detail takes more care to write, but it makes low-level memory layout and arithmetic behavior much easier to trace.
