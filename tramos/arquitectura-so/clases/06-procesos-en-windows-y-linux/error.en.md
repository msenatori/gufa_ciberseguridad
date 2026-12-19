---
original: 2d057fd253e8
---
# The report on `copias`

Fictional case. For the server log, someone put together the two listings of `copias` from the first reading, from a night when the two scripts that launch it were still running: `noche.sh`, with PID 1302, and `noche.cmd`, with `cmd.exe` 5904. So you don’t have to go back:

```text
$ ps -L -o pid,ppid,lwp,nlwp,stat,rss,cmd -C copias
    PID    PPID     LWP NLWP STAT   RSS CMD
   1310    1302    1310    3 Sl    2216 ./copias
   1310    1302    1312    3 Sl    2216 ./copias
   1310    1302    1313    3 Sl    2216 ./copias
```

```text
ProcessId ParentProcessId ThreadCount HandleCount Name
--------- --------------- ----------- ----------- ----
     6248            5904           3          97 copias.exe

  Id ThreadState
  -- -----------
6252        Wait
7016        Wait
3480     Running
```

They asked for an explanation and got this one, orderly and confident. **It has three wrong statements.**

1. On Linux, the three rows are a single process, 1310, with three threads, and the thread with `LWP` 1310 is the one that started the program.
2. On Windows, the fact that no thread has identifier 6248 isn’t a mistake in the listing: each thread has its own, and the list alone doesn’t say which is the main one.
3. `ThreadCount` 3 and the three rows of the thread list say the same as `NLWP` 3: on both systems, `copias` is a process with three threads that share its address space.
4. The 97 handles don’t mean `copias.exe` has 97 open files: a handle can also be to a thread, a process or an event.
5. When `noche.sh` ends, `copias` keeps running with its three threads and its `PPID` stays at 1302, even though that process no longer exists.
6. When `noche.cmd` ends, the `ParentProcessId` of 6248 becomes that of the process that adopts `copias.exe`, and 5904 no longer appears in its row.
7. If the main thread of `copias.exe` ends with `ExitThread` while the other two keep copying, the process ends with all three threads, just as on Linux when the main thread returns from `main`.
8. On Linux, the three rows say 2216 in `RSS` because `ps -L` repeats the process’s memory in each thread: you shouldn’t add them up.

Before looking anything up, write down your verdict for each statement. Then look in the listings and the documentation for what decides it. For each wrong statement, write which column or which document refutes it and the statement you would sign. For each correct statement, point out what backs it up. Save your verdict before opening the solution.
