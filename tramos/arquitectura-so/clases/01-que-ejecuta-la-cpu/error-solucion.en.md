---
original: afa51f4e9b0e
---
# Solution to the comparator exercise

Here’s the trace for the values in the exercise.

| Starting PC | Instruction | ACC after | Memory changes | Output | Ending PC |
| --- | --- | --- | --- | --- | --- |
| 00 | 510 LDA 10 | 42 | | | 01 |
| 01 | 211 SUB 11 | 0 | | | 02 |
| 02 | 705 BRZ 05 (branch taken) | 0 | | | 05 |
| 05 | 512 LDA 12 | 777 | | | 06 |
| 06 | 902 OUT | 777 | | 777 | 07 |
| 07 | 000 HLT | 777 | | | 08 |

The incorrect claims are **B**, **D** and **F**.

- **B is wrong.** SUB updates the accumulator and leaves memory alone. In $\mathrm{ACC} \leftarrow \mathrm{ACC} - M[11]$, look at which side of the arrow changes. In row 01 no mailbox changes. I’d write “After 01, the accumulator holds 0 and mailbox 11 still holds 42.” Compare this with E, which correctly describes what happens to the mailbox LDA reads. It stays the same too.
- **D is wrong.** BRZ took the branch. The program counter went from 02 to 05, so 03 never appears in the trace. Coming next in the table guarantees nothing about execution order. The program counter decides that. I’d write “With these values, the instruction at 03 never runs.” Claim C describes the same branch correctly.
- **F is wrong.** LDA 12 copies 777 into the accumulator as data. The CPU executes only what it fetches from the mailbox the program counter points to, and the counter never reaches 12. Besides, 777 would be a valid instruction, BRZ 77. I’d write “At 05, the CPU loads 777 as data, continues with OUT at 06 and halts at 07.” This claim sounds convincing because it takes a real idea from the class, that a number can be an instruction, and applies it at the wrong moment. Loading a number doesn’t execute it.

Here’s the evidence for the correct claims.

- **A.** In row 00 the accumulator changes to 42.
- **C.** In row 02 the accumulator holds 0 and the program counter changes to 05.
- **E.** In row 05 the accumulator changes to 777 and no mailbox changes.
- **G.** The trace has six rows.
- **H.** With 40 in mailbox 11, SUB leaves $42 - 40 = 2$. BRZ skips the branch, OUT displays 2 and HLT runs at 04. That’s five instructions, from 00 through 04. A correct claim can sound just as far-fetched as an incorrect one. Check it just as carefully.
