---
original: bfc531608121
---
# What can each account do? (7 min)

A motive can explain why someone would want to change a list. Permissions show what **opportunity** each account had; with `chmod` you can remove, in your copies, only the unnecessary permission without stopping the shift from working.

**Fictional warehouse.** You have two loading lists. The `mesa` account owns both. The `salida` group includes `ruta`; `visita` does not belong to that group. For this exercise all accounts can reach the folder and there are no additional privileges or rules.

```text
-rw-rw----  mesa  salida  norte.csv
-rw----r--  mesa  salida  sur.csv
```

The columns show mode, owner, group and name. In these regular files, set aside the initial dash. Read three positions at a time: owner, group, others. Within each triplet, `r` allows reading, `w` writing and `x` executing. A dash in that position means that permission is missing.

For each account choose **a single triplet**:

- If it is the owner, use the first one, even if it also belongs to the group.
- Otherwise, if it belongs to the file's group, use the second one.
- If it meets neither of those conditions, use the third one.

Do not move on to the next triplet if the chosen one has dashes. Write down on paper which triplet applies to each account in each list. Having permission today does not tell you what permissions there were yesterday, or whether anyone used them, either.

> **Reference only:** [path_resolution(7)](https://man7.org/linux/man-pages/man7/path_resolution.7.html), Linux man-pages, «Permissions», and [chmod(1)](https://man7.org/linux/man-pages/man1/chmod.1.html), David MacKenzie and Jim Meyering, GNU Coreutils, «Description». Our own exercise and table.

## The warehouse's task

**Same fictional case.** To dispatch to the north, mesa must read and correct the list; ruta only needs to read it and visita has no task. In your copy, `chmod` changes the permissions. The letter `g` refers to the group, `o` to others. The `-` sign removes the indicated permission: for example, `chmod o-w ejemplo.csv` removes write permission from others without touching the other positions.

Decide on your own what minimal change the north list needs. Draw what the mode would look like and what task ruta could still do. Keep the south list to test your criterion in the check.

> **Reference only:** [chmod(1)](https://man7.org/linux/man-pages/man1/chmod.1.html), David MacKenzie and Jim Meyering, GNU Coreutils. Compare the operators of the symbolic mode with the fictional example.
