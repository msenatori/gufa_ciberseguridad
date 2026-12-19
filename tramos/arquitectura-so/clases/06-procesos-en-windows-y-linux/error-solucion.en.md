---
original: 79f0dd62268a
---
# Solution: the report on `copias`

The wrong ones are **5**, **6** and **7**.

- **5 is wrong.** On Linux, the parent of a process that ends doesn’t stay in its children’s `PPID`: according to `_exit(2)`, the children are inherited by `init`, PID 1, or by the nearest *subreaper*. When `noche.sh` ends, `copias` keeps running with its three threads, but its `PPID` goes from 1302 to 1, or to the *subreaper*’s PID, like the orphaned `sleep` in part 2 of the practice. Keeping the number of a parent that no longer exists is what Windows does. What I’d sign: “When `noche.sh` ends, `copias` keeps running with its three threads and its `PPID` becomes 1 or that of a *subreaper*.”
- **6 is wrong.** On Windows there’s no adoption: `ParentProcessId` keeps the identifier of the process that created `copias.exe`, and the `Win32_Process` documentation warns that that process may have ended and that another process may get the number later. The row for 6248 still says 5904 after `noche.cmd` ends. Adoption, with a new parent, is a Linux thing. What I’d sign: “When `noche.cmd` ends, `copias.exe` keeps running and its `ParentProcessId` stays at 5904, even though that process no longer exists.”
- **7 is wrong.** According to “Terminating a Thread,” when a thread ends the process ends only if it was the only active thread; if two others are still copying, the process goes on. What ends all the threads is a thread calling `ExitProcess`, and some C libraries call it when the main thread returns from `main`: that’s why the comparison with Linux works for returning from `main`, but not for `ExitThread`, which is closer to `pthread_exit`. What I’d sign: “If the main thread of `copias.exe` ends with `ExitThread`, the other two go on and the process ends when the last one ends.”

The correct ones and what backs them up:

- **1:** the three rows have PID 1310 and `NLWP` 3, and the TID of the first thread in a group equals the PID, according to `gettid(2)`.
- **2:** the Windows documentation gives each thread an identifier unique in the system and doesn’t relate it to the process’s: that no thread is numbered 6248 is what you’d expect, and from the list alone there’s no telling which is the main one.
- **3:** a single `Win32_Process` row with `ThreadCount` 3, and three identifiers in the thread list. That threads share the address space is stated in “About Processes and Threads” for Windows, and you saw it in class 5 for Linux.
- **4:** “About Processes and Threads” talks about handles to system objects, and the list in “Inheritance” includes handles to files, processes, threads and events, among others.
- **8:** the `RSS` belongs to the process, and the threads share its address space: adding up the three rows counts the same memory three times, as in class 5.

**What it took not to fall for it.** 5 and 6 swap the rules of the two systems: each one describes correctly what happens, but on the other system. They sound right because both things exist. 7 mixes up two ways of ending a thread: the one that ends the whole process and the one that ends only that thread.

> **Sources.** The thread identifiers, from [Thread Handles and Identifiers](https://learn.microsoft.com/en-us/windows/win32/procthread/thread-handles-and-identifiers); `ParentProcessId`, from the [Win32_Process class](https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-process); when a process ends as a thread ends, from [Terminating a Thread](https://learn.microsoft.com/en-us/windows/win32/procthread/terminating-a-thread) and [Terminating a Process](https://learn.microsoft.com/en-us/windows/win32/procthread/terminating-a-process); the handles, from [About Processes and Threads](https://learn.microsoft.com/en-us/windows/win32/procthread/about-processes-and-threads) and [Inheritance](https://learn.microsoft.com/en-us/windows/win32/procthread/inheritance). All are by Microsoft, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: trimming. We only link to the man pages [gettid(2)](https://man7.org/linux/man-pages/man2/gettid.2.html), [_exit(2)](https://man7.org/linux/man-pages/man2/_exit.2.html) and [pthread_exit(3)](https://man7.org/linux/man-pages/man3/pthread_exit.3.html). The report is our own.
