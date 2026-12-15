---
original: 8defd06af87e
---
# What does each step prove? (7 min)

Fictional case. A music school wants to choose a way to log in to its calendar. At the meeting, someone argues for the longer plan because “it asks for two things”. Before counting screens, it is worth looking at what the service checks on each one.

**Reading, 3 min.** An authentication factor describes the kind of proof. For example, knowing a piece of data, having a device or presenting a characteristic of your own. To speak of multi-factor authentication (MFA), you need factors of different kinds that are independent. With two, we speak of two-factor authentication (2FA).

| School plan | What the service verifies |
|---|---|
| Atril | Password and a memorized number typed into the same site |
| Sala | Password and a one-time code from an app on an independent device |

In Atril, the service receives two pieces of data that the person remembers. Both are knowledge. That is different from using a local number to unlock a device that then proves it is in your possession. In that case the site does not even need to receive the number.

In Sala, what does the app add? The one-time password (OTP) can show control of the configured device. What matters is whether someone who loses one proof also loses the other. Seeing two boxes on screen does not settle that question.

The school adds a requirement: the method must resist the deception of a site that impersonates another (*phishing*). According to NIST, §3.2.5, entering a code by hand does not bind it to the specific session being authenticated on the legitimate site. WebAuthn offers phishing resistance by binding the proof to the service's domain. These are two different questions: how many factors there are and whether the method offers that protection.

## If the device is lost

A backup kept only on the phone that was lost is out of the person's reach exactly when they need it. It is wise to plan a means accepted by the provider, protected and accessible separately. The existence of a copy does not let you assume that it is still valid or that it is enough to recover the account.

**Complete a reason, 4 min.** On a sheet, write down what proof each of Sala's requests provides. Complete “To require two factors I would choose ___ instead of Atril because ___”. Then, below your sentence, identify which word or fact in the table you would have to review if the requirement became phishing resistance. Put the sheet aside before the check.

> **Sources:** adapted from [Multifactor Authentication Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Multifactor_Authentication_Cheat_Sheet.html), OWASP Cheat Sheets Series Team, introduction, and [Use two-factor authentication](https://securityinabox.org/en/passwords/2fa/), Security-in-a-Box, Front Line Defenders, section on backups. Both [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Partial adaptation of the OWASP text; our own summary and fictional plans. Comparison with [NIST, SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §§3.2.5 and 3.2.10 (link only).
