---
original: 6867fcf94dc1
---
# A hundred mailboxes and a counter

Imagine a neighborhood club with a simple computer that does just one calculation. Enter the number of registered members, then the number who’ve paid their dues. Out comes the number who still owe money. What does the machine do, step by step, to get that answer?

## The machine we’ll use

As the video explains, a real CPU executes billions of instructions a second. You’d never keep up with a pencil. Instead, we’ll use a teaching model Stuart Madnick created in 1965, the *Little Man Computer* (LMC). Picture someone in a closed mailroom with the following equipment.

- **Memory** consists of 100 mailboxes numbered 00 through 99. Each holds a three-digit number from 000 to 999. The mailbox number is its **address**. The number inside is its **contents**.
- The **[accumulator](https://en.wikipedia.org/wiki/Accumulator_(computing))** (ACC) is a calculator that can only add and subtract. It holds a single number.
- The **[program counter](https://en.wikipedia.org/wiki/Program_counter)** (PC) holds the address of the mailbox containing the next instruction.
- An **input** tray takes numbers someone drops off. An **output** tray collects the results.

The accumulator and the program counter are **registers**, small workspaces inside the CPU, separate from the mailboxes in memory.

## How to read an instruction

An instruction is a three-digit number stored in a mailbox. The first digit is the operation code, or [opcode](https://en.wikipedia.org/wiki/Opcode). It tells the CPU what to do. For instructions that use an address, the last two digits, written $xx$ below, give that address. Read $M[xx]$ as “the contents of mailbox $xx$” and $\leftarrow$ as “takes the value of.”

| Code | Mnemonic | Action | In symbols |
| --- | --- | --- | --- |
| 1xx | ADD | Adds the contents of mailbox xx to the accumulator | $\mathrm{ACC} \leftarrow \mathrm{ACC} + M[xx]$ |
| 2xx | SUB | Subtracts the contents of mailbox xx from the accumulator | $\mathrm{ACC} \leftarrow \mathrm{ACC} - M[xx]$ |
| 3xx | STA | Stores the accumulator’s value in mailbox xx, replacing whatever was there | $M[xx] \leftarrow \mathrm{ACC}$ |
| 5xx | LDA | Copies the contents of mailbox xx into the accumulator | $\mathrm{ACC} \leftarrow M[xx]$ |
| 6xx | BRA | Branches to mailbox xx for the next instruction | $\mathrm{PC} \leftarrow xx$ |
| 7xx | BRZ | Branches to mailbox xx only if the accumulator holds 0 | if $\mathrm{ACC} = 0$, $\mathrm{PC} \leftarrow xx$ |
| 901 | INP | Takes a number from the input tray and puts it in the accumulator | $\mathrm{ACC} \leftarrow$ input |
| 902 | OUT | Copies the accumulator’s value to the output tray | output $\leftarrow \mathrm{ACC}$ |
| 000 | HLT | Halts the machine | |

There’s one more instruction, 8xx, but the nine in the table cover every program in this class. ADD and SUB leave the mailbox they read unchanged. All our calculations stay between 0 and 999.

## The fetch–decode–execute cycle

The CPU reads the program one instruction at a time. It repeats the same cycle over and over.

1. Read the program counter.
2. **Fetch** the instruction from the mailbox it points to.
3. Add 1 to the program counter so it points to the next mailbox.
4. **Decode** the instruction by identifying the opcode and any address.
5. **Execute** the instruction. A branch, if taken, changes the program counter.
6. Go back to step 1 unless the instruction was HLT.

We can write steps 2 and 3 in symbols.

$$
\text{instruction} \leftarrow M[\mathrm{PC}] \qquad \mathrm{PC} \leftarrow \mathrm{PC} + 1
$$

```mermaid
flowchart LR
  accTitle: The fetch, decode and execute cycle
  accDescr: The CPU reads the program counter, fetches the instruction from that mailbox, adds 1 to the counter, then decodes and executes the instruction. It stops on HLT and otherwise repeats the cycle.
  A[Read the PC] --> B[Fetch the instruction from that mailbox]
  B --> C[Add 1 to the PC]
  C --> D[Decode]
  D --> E[Execute]
  E -->|any other instruction| A
  E -->|HLT| F[Halt]
```

The machine starts with the program counter at 00.

## A worked example

The club program occupies mailboxes 00 through 07. Mailboxes 08 and 09 start out empty and will hold the two numbers.

| Mailbox | Contents | Mnemonic |
| --- | --- | --- |
| 00 | 901 | INP |
| 01 | 308 | STA 08 |
| 02 | 901 | INP |
| 03 | 309 | STA 09 |
| 04 | 508 | LDA 08 |
| 05 | 209 | SUB 09 |
| 06 | 902 | OUT |
| 07 | 000 | HLT |

The inputs are 30 registered members and 18 who’ve paid. Before tracing the program, I predict an output of 12. Now I’ll follow what the machine actually does, setting aside what I meant it to do. Each row records one cycle.

| Starting PC | Instruction | Action | ACC after | Memory changes | Output | Ending PC |
| --- | --- | --- | --- | --- | --- | --- |
| 00 | 901 INP | Reads 30 from the input tray | 30 | | | 01 |
| 01 | 308 STA 08 | Stores the accumulator’s value in mailbox 08 | 30 | $M[08] = 30$ | | 02 |
| 02 | 901 INP | Reads 18, replacing 30 in the accumulator | 18 | | | 03 |
| 03 | 309 STA 09 | Stores the accumulator’s value in mailbox 09 | 18 | $M[09] = 18$ | | 04 |
| 04 | 508 LDA 08 | Loads 30 again | 30 | | | 05 |
| 05 | 209 SUB 09 | Subtracts the contents of mailbox 09 | 12 | | | 06 |
| 06 | 902 OUT | Copies the accumulator’s value to the output tray | 12 | | 12 | 07 |
| 07 | 000 HLT | Halts | 12 | | | 08 |

Notice three things in the trace.

- STA leaves the accumulator unchanged. After row 01 it still holds 30. Mailbox 08 has changed.
- The second INP overwrites the first number in the accumulator. That’s why we had to save it in mailbox 08 and load it again in row 04.
- The program counter advances as soon as the CPU fetches the instruction. While the CPU executes the instruction from mailbox 05, the PC already reads 06. A branch can change it again during execution.

Each cycle, the CPU follows the program counter to a single mailbox. It has no idea what comes later or what the program is for.

> **Sources.** Adapted from [Little man computer](https://es.wikipedia.org/w/index.php?title=Little_man_computer&oldid=173327704) in Spanish and the instruction table in [Little Man Computer](https://en.wikipedia.org/w/index.php?title=Little_Man_Computer&oldid=1390085751) in English, both by Wikipedia contributors, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). We shortened and translated the material and added our own symbolic notation, club example, diagram and trace.
