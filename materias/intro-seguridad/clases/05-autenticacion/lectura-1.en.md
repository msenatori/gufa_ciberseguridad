---
original: c34b1e5ed7f9
---
# The email and the bakery's till (7 min)

Fictional case. When closing the shop, Julia finds two notes in the till folder:

- **April inventory:** the email and the store use the same password. The shift schedule uses another one.
- **Confirmed notice from May:** the store's password was exposed. Nobody has changed the accesses since April.

Julia wants to know **which changes to ask for first**. You do not need to see any password to answer. For three minutes, follow the reasoning in the notes.

A credential links an account with a means of proving that we can use it. When we authenticate, we present proof of control of that means. A password is proof based on something we know. If someone else also knows it, checking that piece of data is no longer enough to tell us apart.

At the bakery there are three services and only two exposure groups. The May note names the store. The inventory adds the email, because they share the exposed data. Julia asks for the passwords of both to be replaced with others that are different from each other and exclusive to each service. The record does not give that same reason for changing the shift schedule's. Nor does it say that anyone read messages: exposure and use are different facts.

A password manager lets you keep a different one for each account. When choosing one, you also have to plan how you will recover access to the manager itself. In this class we work with the relationships in the inventory, never with the values.

## A policy for the service

If Julia hired the store service, what would make sense to require of the provider? The U.S. guide NIST SP 800-63B-4, section 3.1.1.2, distinguishes two situations for the verifier, the component that validates the proof presented:

| Use of the password | Minimum it must require according to that guide |
|---|---|
| It may be enough on its own | 15 characters |
| It is only accepted as part of authentication with several factors | It may accept fewer than 15, but never fewer than 8 |

These are requirements within that guide, not a local law or a measure of how strong a particular password is. The guide rules out requiring mixtures of character types and periodic changes on a schedule. It does require forcing a change when there is evidence of compromise. At the bakery, what matters is the confirmed notice, not the April date.

**Reconstruction, 4 min.** Draw the three services and connect only the ones that share a password. Mark where each connection comes from. Cover the inventory, leave the notice in view and write down which part of Julia's recommendation you could no longer justify. Look at both notes again and correct your drawing. Do not include access values.

> **Source:** adapted from [Create and maintain strong passwords](https://securityinabox.org/en/passwords/passwords/), Security-in-a-Box, Front Line Defenders, [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). The recommendations were shortened and the fictional bakery was added. Our own technical comparison with [NIST, SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §§1 and 3.1.1.2 (link only).
