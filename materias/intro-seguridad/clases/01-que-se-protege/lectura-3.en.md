---
original: fb5fa85b1a97
---
# Recovery: can you get back to work? (7 min)

## Recovery paths

**Fictional case.** The booking calendar lets you request a link by email. To get into the email from a new computer, Inés needs her password and a code from the app on her phone. The calendar has another option: a backup code kept separately.

Draw an arrow from what you want to recover to what you need. Distinguish **and** from **or**:

- Calendar → email **or** the calendar's backup code.
- Email → password **and** phone app.

In this exercise we call a resource that several accesses depend on a **master key**. An arrow does not mean full control. Review the paths each service offers and mark the ones you do not know. If two accounts can only be recovered through each other and both are locked, you have drawn a cycle with no independent way out.

A second factor asks for another proof in addition to the password. If the service offers backup codes, think about where you could access them without depending on the lost device. Do not write the codes in your inventory.

> **Source:** adapted from [Use two-factor authentication](https://securityinabox.org/en/passwords/2fa/), by Security-in-a-Box, Front Line Defenders, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Changes: the second-factor backup was summarized and a fictional dependency map was added.

## The missing test

Separate the original from the duplicates. For each copy write down the date, the location, who can read it and how you would test restoring it. More copies mean more locations to review, not a proven leak. A readable copy may be out of date; a recent copy may not open. In the lab you will distinguish what each observation proves.

> **Source:** adapted from [Back up and recover from information loss](https://securityinabox.org/en/files/backup/), by Security-in-a-Box, Front Line Defenders, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Changes: the location and recovery exercise was trimmed and the comparison of dates was added.

**Fictional workshop.** The computer with this morning's orders stopped working. There is a disk with a copy dated yesterday. Inés has to decide whether to promise the full delivery round. Make the decision in the check.

## Takeaways

1. Identify what has value, and for whom, before choosing a measure.
2. Separate disclosure, alteration and interruption. One incident can affect several properties.
3. Draw real dependencies and permissions; look for an alternative path.
4. Justify the control by the damage it reduces and write down what is still to be checked.
