---
original: e8bea4ee1c51
---
# How the comparator works

In this fictional example, a program compares two numbers stored in memory. If they’re equal, it displays an alert code. Otherwise it displays the difference.

| Mailbox | Contents | Mnemonic |
| --- | --- | --- |
| 00 | 510 | LDA 10 |
| 01 | 211 | SUB 11 |
| 02 | 705 | BRZ 05 |
| 03 | 902 | OUT |
| 04 | 000 | HLT |
| 05 | 512 | LDA 12 |
| 06 | 902 | OUT |
| 07 | 000 | HLT |
| 10 | 042 | Data |
| 11 | 042 | Data |
| 12 | 777 | Data (alert code) |

Someone asked how the program works and got this clear, confident explanation. **Three of its claims are wrong.**

- **A.** After the instruction in mailbox 00, the accumulator holds 42 because LDA 10 copies the contents of mailbox 10.
- **B.** After the instruction in mailbox 01, mailbox 11 holds 0 because the result goes where the number being subtracted was stored.
- **C.** At mailbox 02, the CPU branches to 05 because the accumulator holds 0.
- **D.** The instruction in mailbox 03 runs once because it comes right after the comparison.
- **E.** At mailbox 05, LDA 12 loads 777 into the accumulator and mailbox 12 still holds 777.
- **F.** Since 777 is an invalid instruction, the CPU halts as soon as it loads that number at mailbox 05.
- **G.** The CPU executes six instructions in all.
- **H.** If mailbox 11 held 040, the output would be 2 and the CPU would execute five instructions.

Before tracing the program, write down your verdict on each claim. Then complete the trace. For every incorrect claim, cite the row that disproves it and write a statement you’d stand behind. For every correct claim, point to the row that supports it. Save your assessment before opening the solution.
