---
original: bd016c86817c
---
# Your revised decision

## Back to the hardware store (10 min)

Copy your answer to the opening question without changing it. Then answer:

- My first answer was… Now I would answer…
- The evidence that changed my answer, or the one that supported it, was… (for example, the `openat` line for your file, the `-1 ENOENT` for `no-existe.txt` or the `EACCES` for `cerrado.txt`).
- I would revise it if…

Write, in your own words and without copying the reading, what happens in the CPU from when `cat` calls `read` until it gets the number of bytes: which mode, which instruction, who chooses where it jumps and who checks the request.

## Present your log (12 min)

Write up clean, for the server log:

- your own file, with its size $n$;
- the trace of `cat` and the two of `leer`, with your prediction next to each line and the mark **same**, **different** or **didn’t expect it**;
- the count of reads for each $b$ and the number `grep -c` gave;
- the outputs of the two errors and, if you did it, the test as root, with your explanation;
- the `-T` trace with the `ps` output, and the `-f` one with each line related to `fork`, `exec` and the parent’s wait.

Close with something your traces don’t prove.

## Verification report (8 min)

- I did on my own… I consulted…
- For each result I expected… I checked it with… I observed… I corrected… Still not proven…
- In part 4, the statement by Rocío that was hardest for me to decide was… and what decided it was…
- If I got help, I asked for… I discarded this suggestion because… I checked what I accepted this way… Don’t include whole conversations or personal data.
