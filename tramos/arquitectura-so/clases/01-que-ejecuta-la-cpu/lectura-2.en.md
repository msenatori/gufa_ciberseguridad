---
original: 040f31df1728
---
# Address or value?

Imagine the club’s snack bar uses a program to add up morning and afternoon sales. The program occupies mailboxes 00 through 03. The sales figures are in 05 and 06.

| Mailbox | Contents | Mnemonic |
| --- | --- | --- |
| 00 | 505 | LDA 05 |
| 01 | 106 | ADD 06 |
| 02 | 902 | OUT |
| 03 | 000 | HLT |
| 04 | 000 | (unused) |
| 05 | 012 | (morning sales data) |
| 06 | 030 | (afternoon sales data) |

What number comes out?

## The two digits give an address

On the Little Man Computer, the last two digits of LDA and ADD identify a mailbox. LDA 05 loads **what’s in mailbox 05**. The 5 tells it where to look. Likewise, ADD 06 adds **what’s in mailbox 06**. The 6 tells it where to find the amount.

Here’s the trace with the first row filled in.

| Starting PC | Instruction | Action | ACC after |
| --- | --- | --- | --- |
| 00 | 505 LDA 05 | Copies the contents of mailbox 05 into the accumulator | 12 |
| 01 | 106 ADD 06 | ? | ? |

Before reading on, complete the second row on paper. What does the instruction do and what does the accumulator hold afterward? You’ll need that row for the next check.

At each instruction, ask yourself, “Does this number identify a mailbox or tell me what’s inside?” In the previous reading’s table, $M[05]$ stands for the contents of mailbox 05. On its own, 05 is just the address.

## Which way does the copy go?

LDA and STA copy a number between memory and the accumulator in opposite directions.

- LDA copies **from memory to the accumulator**, $\mathrm{ACC} \leftarrow M[xx]$. The mailbox stays the same.
- STA copies **from the accumulator to memory**, $M[xx] \leftarrow \mathrm{ACC}$. The accumulator stays the same and the mailbox loses its previous contents.

Copying leaves the source intact and always overwrites the destination. If STA writes to a mailbox that held something important, it’s gone.

## What if you want to add 1?

Since ADD takes an address, the LMC has no instruction that directly says “add 1.” You have to store 1 in a mailbox and add the contents of that mailbox. Some CPUs can include the number itself in the instruction as a **constant operand**. You’ll compare the two approaches in the practice exercise.

## How many mailboxes can you address?

An address takes two decimal digits, from 00 to 99. That gives the machine exactly

$$
10^2 = 100
$$

mailboxes. You can’t write address 100 with two digits. Real computers use binary, with just two symbols, 0 and 1. An address with $n$ bits can identify

$$
2^n
$$

distinct memory locations. For example, 4 bits give you $2^4 = 16$ addresses, from 0000 through 1111. Each additional bit doubles the count.

> **Source.** The machine and the idea of storing 1 in a mailbox so you can add it come from [Little man computer](https://es.wikipedia.org/w/index.php?title=Little_man_computer&oldid=173327704) by Wikipedia contributors, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). We shortened and translated the material and added the snack bar example, partial trace and address calculations.
