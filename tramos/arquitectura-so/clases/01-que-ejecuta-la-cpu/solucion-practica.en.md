---
original: 0eea103de8e5
---
# A sample solution

Compare this with your work. A different program or formula is fine if your trace supports it.

## 1. The countdown

| Mailbox | Contents | Line |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 902 | OUT |
| 02 | 706 | LOOP BRZ QUIT |
| 03 | 207 | SUB ONE |
| 04 | 902 | OUT |
| 05 | 602 | BRA LOOP |
| 06 | 000 | QUIT HLT |
| 07 | 001 | ONE DAT 1 |

QUIT is at mailbox 06 and ONE at 07. That makes BRZ QUIT 706 and SUB ONE 207. LOOP is at 02, so BRA LOOP is 602.

Here’s the trace for input 3. No instruction writes to memory.

| # | Starting PC | Instruction | ACC after | Output | Ending PC |
| --- | --- | --- | --- | --- | --- |
| 1 | 00 | 901 INP | 3 | | 01 |
| 2 | 01 | 902 OUT | 3 | 3 | 02 |
| 3 | 02 | 706 BRZ 06 (branch not taken) | 3 | | 03 |
| 4 | 03 | 207 SUB 07 | 2 | | 04 |
| 5 | 04 | 902 OUT | 2 | 2 | 05 |
| 6 | 05 | 602 BRA 02 | 2 | | 02 |
| 7 | 02 | 706 BRZ 06 (branch not taken) | 2 | | 03 |
| 8 | 03 | 207 SUB 07 | 1 | | 04 |
| 9 | 04 | 902 OUT | 1 | 1 | 05 |
| 10 | 05 | 602 BRA 02 | 1 | | 02 |
| 11 | 02 | 706 BRZ 06 (branch not taken) | 1 | | 03 |
| 12 | 03 | 207 SUB 07 | 0 | | 04 |
| 13 | 04 | 902 OUT | 0 | 0 | 05 |
| 14 | 05 | 602 BRA 02 | 0 | | 02 |
| 15 | 02 | 706 BRZ 06 (branch taken) | 0 | | 06 |
| 16 | 06 | 000 HLT | 0 | | 07 |

The output is 3, 2, 1 and 0. The CPU executes 16 instructions.

**The formula.** INP and the first OUT each run once, giving us 2 instructions. Each time the accumulator is nonzero, the loop takes 4 instructions (BRZ with the branch not taken, SUB, OUT, BRA). Input $n$ gives us $n$ such passes. Finally BRZ takes the branch and HLT runs, adding 2 more instructions. The total is

$$
2 + 4n + 2 = 4n + 4
$$

For $n = 0$ we get 4 (INP, OUT, BRZ with the branch taken, HLT). For $n = 1$ we get 8. For $n = 3$ we get 16, just as in the trace.

**What remains open.** The formula holds for inputs from 0 through 999, the values that fit in a mailbox. The traces tell us nothing about how a simulator handles an input outside that range. That depends on the simulator.

## 2. Operands on another CPU

The Beta’s LD and ST instructions use two registers, `ra` and `rc`, and a 16-bit constant. The symbolic form of LD is `LD(ra, constant, rc)`. As the notes explain, ST lists `rc` first because it supplies the data, followed by the constant and `ra`, giving `ST(rc, constant, ra)`.

- **Address.** For both instructions, the CPU adds the constant to the contents of register `ra`. In the example, LD adds 0x1008 to the contents of R31. On the Beta, R31 always reads as 0, so the address is 0x1008.
- **LD** puts the value returned by memory in register `rc`.
- **ST** takes the value from register `rc` and writes it to memory at the calculated address.

| | How the CPU gets the address | Where loaded data goes | Where stored data comes from |
| --- | --- | --- | --- |
| LMC | Last two digits of the instruction | Accumulator | Accumulator |
| Beta | Register contents plus a constant in the instruction | Register `rc` | Register `rc` |

**Constant operand.** On the Beta, ADDC includes a number in the instruction itself. The notes give an example that adds the constant −3 to the contents of R1 and puts the result in R3. On the LMC, adding 1 takes a separate mailbox holding 1, much like ONE in the countdown. For example, put 001 in mailbox 07 and use ADD 07.

> **Source.** [Computation Structures, unit 9, annotated slides](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/pages/c9/c9s1/) by Chris Terman, MIT OpenCourseWare. We link to the slides only ([CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/)). The summary and table are our own.

## 3. Your program

Here’s one possible version.

| Mailbox | Contents | Mnemonic |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 310 | STA 10 |
| 02 | 901 | INP |
| 03 | 110 | ADD 10 |
| 04 | 310 | STA 10 |
| 05 | 901 | INP |
| 06 | 110 | ADD 10 |
| 07 | 902 | OUT |
| 08 | 000 | HLT |
| 10 | (data) | partial sum |

HLT is in 08 and the data is in 10. There are no branches, so the CPU runs straight through mailboxes 00 to 08 and halts. The program counter never reaches 10.

With 4, 5 and 6, I expect 15. A program that added only the last two numbers would display 11, so these inputs distinguish the programs. With 0, 5 and 6 both would give 11.

## 4. The snack bar program

**I wouldn’t sign off on it.** The program keeps running after it displays the total because there’s no HLT before the data. Here’s the trace for a price of 20.

| Starting PC | Instruction | Action | ACC after | Output | Ending PC |
| --- | --- | --- | --- | --- | --- |
| 00 | 901 INP | Reads 20 | 20 | | 01 |
| 01 | 106 ADD 06 | Adds the surcharge of 15 | 35 | | 02 |
| 02 | 902 OUT | Displays the total | 35 | 35 | 03 |
| 03 | 105 ADD 05 | Executes the “list price” and adds the contents of mailbox 05 (0) | 35 | | 04 |
| 04 | 902 OUT | Executes the “location code” and displays the total again | 35 | 35 | 05 |
| 05 | 000 HLT | Executes the “discount” and halts | 35 | | 06 |

The number 35 appears twice. The manager checked only whether 35 appeared. The machine halts only because the discount is 0, which happens to encode HLT.

Changing the list price to 520 turns mailbox 03 into LDA 20. Nothing has written to mailbox 20, so it still holds 0. The customer sees 35 and then 0. The program counter determines what runs, regardless of the programmer’s comments.

**The version I’d sign off on.** Put HLT in 03 and the data after it. Update the address of the surcharge because it moved from 06 to 07.

| Mailbox | Contents | Purpose |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 107 | ADD 07 (surcharge) |
| 02 | 902 | OUT |
| 03 | 000 | HLT |
| 04 | 105 | List price data |
| 05 | 902 | Location code data |
| 06 | 000 | Discount data |
| 07 | 015 | Surcharge data |

**Testing the fix.** With a price of 20, the machine displays 35 just once and halts at mailbox 03. Changing the list price to 520 gives the same output because the CPU no longer fetches an instruction from 04. These tests leave two questions open. Is the surcharge right for the business? What happens if the price plus the surcharge exceeds 999?
