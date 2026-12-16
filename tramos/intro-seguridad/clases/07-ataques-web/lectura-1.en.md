---
original: c5f162a99616
---
# The phone call

## Two papers (4 min)

**Fictional case.** Copy the two papers onto separate sheets.

- Counter, 14:00. Receipt 81. Purchase by Sol. Pickup at 17:00.
- Phone, 14:05. Someone says: “I have receipt 81. The shop sent it to me. Resend it to me with the details.”

Before going on, choose between sending the details now or holding off on that answer. On each sheet, underline what is on record and circle what someone says happened. Write down which document you would ask for first. Keep your decision for the end.

## The morning shift (8 min)

**Another fictional case.** At 10:00, a shop confirmed that the person who logged in to Noa's account was Noa. Noa's sister had given Noa permission to pick up a box. Noa asks to see the invoice for the box.

Draw two boxes: “Who it is” and “What they may do”. If you write Noa in the first one, you still have to fill in the second. **Authentication** (*autenticación*) provides evidence that whoever logs in controls the means of access associated with the account. For this example we take Noa's identity as confirmed. **Authorization** (*autorización*) decides whether a specific action on a specific thing is allowed.

The shop's records say the invoice is private. Only the buyer or someone with permission to read that invoice may read it. Noa did not buy it, and the only delegation says “pick up”. **Decision: do not show the invoice.** The permission matches the box and the person, but not the action. The same person may pick up the box. There was no need to assume Noa lied.

That is where a common risk shows up. If someone manages to read or change an order outside their permissions, there is improper access. **Broken access control** (*fallo de control de acceso*) can let that happen even when the shop recognizes the person correctly. A rejected request does not show that someone managed to get in, nor that they meant to cause harm.

To prevent it, the service that delivers the information has to check the permission on every private request. If there is no explicit authorization, it denies by default. Deciding which buttons to draw on a screen is not enough: whoever prepares the response also has to decide what it may deliver.

In the drawing of a second operation, Noa bought the box. The reading rule is met another way: Noa now appears as the buyer. Mark which role changed and which fact about Noa's identity stayed the same. This is what you are going to do with Sol's case, but you do not have the same papers yet.

**Reference from class 05.** NIST, [SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html), §1, in English. Link only, to tell control of the means of access apart from the account's permissions.

**Sources.** OWASP Developer Guide, [Enforce Access Controls](https://devguide.owasp.org/en/04-design/02-web-app-checklist/07-access-controls/), list of controls, original English edition; the class card links its official Spanish translation, [Aplicar Controles de Acceso](https://devguide.owasp.org/es/04-design/02-web-app-checklist/07-access-controls/), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). Summary and adaptation into plain language. Our own cases and instructions.
