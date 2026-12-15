---
original: 09000a25d68f
---

# Cases to check yourself in Introduction to Security

Two cases, each with its variant. All of them are **fictional** and none comes from the classes: they mix what you saw from class 1 to class 7. No case says which class applies. Choosing it is part of the work.

## How to use them

1. Pick a case (A or B) and answer it **without notes, without searching and without help**: in writing, out loud while recording yourself, or explaining it to another person. Keep what you answered.
2. Before comparing, write down your confidence from 1 (very little) to 5 (a lot) for each of the five questions.
3. Only then read “To compare” for that case (it also has the new fact for question 5) and tick the [checklist](lista.md), copying next to each box the sentence of yours that proves it.
4. **On another day**, without looking at your earlier answers, do the variant of the same case (A2 or B2) and repeat steps 2 and 3.
5. If a criterion stays at “not yet”, review the classes the checklist names and try the other case and its variant. If you have used both, ask someone to write you one with the same shape, or use the [examiner](examinador.md).

Each case has the same five questions, one per criterion of the checklist. In the fifth, several people propose different measures and you have to choose the one that deals with the problem. First you decide and predict what a record will show; then, in “To compare”, you look at the new fact and check.

---

## Case A · The gym's bookings

A neighbourhood gym takes class bookings through a web page. Each member logs in with their email and password and can open the receipt for their bookings, with name, time and phone number. The page has the HTTPS padlock.

On Monday, Lu logs in with Lu's own account, opens the receipt for Lu's booking, and the page shows another member's receipt. Lu reports it at the front desk. The rest of the bookings work and nobody missed a class.

At Tuesday's meeting:

- The owner says: “It must have been Rafa, who left angry in March. Rafa built the page and had the password to the admin panel.” Nobody has checked whether that account is still active or what the panel logs.
- The receptionist proposes forcing every member to change their password.
- The accountant proposes paying for a more expensive certificate for the padlock.
- The developer who maintains the page says the service that builds the receipt should check who is asking for it.
- A trainer offers: “Tonight I'll log in with the accounts of a couple of members I know and see how far it goes.” The gym has not commissioned anything from the trainer in writing.

1. **What is protected.** What is the affected asset? Which property was affected, and with what fact from the case? Separate what is on record from what is not.
2. **Who could and what is on record.** What do you have on Rafa: a motive, an opportunity, or evidence linking Rafa to the problem? What record would be needed, and what other explanation is still open?
3. **Risk and what to do.** Estimate likelihood and impact with criteria from the case, without percentages. Choose a risk response for this week and write down the residual risk.
4. **Within the permission.** Would you accept the trainer's offer? Compare what the trainer proposes with what the trainer was asked to do. What does Article 153 bis say, and what does the programme require?
5. **The control that applies.** Of the four measures proposed at the meeting, which one deals with this problem, and why do the others not? You ask the page's provider for a record of how it decides which receipt to deliver. Before reading “To compare”, write down what you expect it to say if your choice is right.

### To compare (A)

**The provider's record.** “The service that builds the receipt delivers it to any logged-in session that asks for it, without checking who made the booking. Lu's account authenticated with Lu's password. Rafa's account on the panel is still active; the panel log shows no changes to the receipt service since February.” Were you right? Explain the match or the difference and what this record does not show.

- **What is protected.** The asset is the information in other members' bookings (name, time, phone), not the page or the padlock. Confidentiality was affected: it is on record that Lu saw someone else's receipt. It is not on record how many receipts were seen or who else saw them. Availability was not affected: bookings still work. Class 1.
- **Who could and what is on record.** Leaving angry is at most a possible motive; having built the page and holding the panel password is an opportunity nobody checked. Neither links Rafa to the problem. You would need a log that links that account to a change in the service. The explanation of a mistake in how the service was built, with nobody touching it later, is still open. Class 2.
- **Risk and what to do.** High likelihood: it happened to a member using their own account, without doing anything unusual. Impact: other people's contact details exposed; no class is cancelled. A reasonable response: reduce, by asking for the service to be fixed, and meanwhile avoid, by removing the phone number from the receipt or no longer showing it online, at the price of members having to ask at the front desk. Residual risk: what has already been seen cannot be undone, and the fix may leave another receipt unchecked. Classes 1 and 3.
- **Within the permission.** No. The trainer has no commission, and logging in with other people's accounts is not covered by any permission in the case. Article 153 bis speaks of access without due authorization or exceeding the authorization held; you do not need to declare a crime in order to stop. The programme requires written authorization to practise on systems that are not yours, stating who commissions it, what, until when and what is left out. The right thing is to leave a written query for the owner. Class 4.
- **The control that applies.** It is broken access control: the service that delivers the information has to check the permission on every private request and deny by default. Changing passwords does not help, because authentication worked: Lu logged in as Lu. The certificate does not help, because TLS protects the path, and the other member's receipt was delivered by the server itself. The record matches that choice. It does not show that nobody else saw other people's receipts, nor does it fully rule out Rafa: it says what the panel logs, not what happened outside it. Classes 5, 6 and 7.

---

## Case A2 · Variant (another day)

A school's parents' association buys supplies from an online shop. The treasurer uses the same password for the association's email and for the shop. The members' spreadsheet, on another service, has a different one. On Thursday a confirmed notice arrives from the shop: “Your password was exposed.” On Friday an order for 30 boxes of felt-tip pens appears in the shop account, and nobody in the association recognizes it. The order has not been paid for or shipped yet.

At the meeting:

- A father says: “It was the previous treasurer. She knew the password and left after a fight.”
- A mother says: “There's no way it was stolen: the shop has the padlock.”
- The secretary proposes asking the shop to review how it decides who sees each invoice.
- Another father, “who knows about computers”, offers: “Tonight I'll try logging in to the email with the passwords the treasurer usually uses, to see if it's compromised too.” The treasurer knows nothing about this.

1. **What is protected.** Which assets are at stake? Which property was affected, and with what fact? Separate what is on record from what is not.
2. **Who could and what is on record.** What do you have on the previous treasurer? What other explanation does the same case give? What record would be needed to attribute the order?
3. **Risk and what to do.** Estimate likelihood and impact with criteria from the case. Choose a risk response and write down the residual risk.
4. **Within the permission.** Would you accept the father's offer? Compare what he proposes with what he was asked to do. What does Article 153 bis say, and what does the programme require?
5. **The control that applies.** Of the measures mentioned (the padlock, reviewing who sees each invoice, changing passwords, adding a second factor), which one deals with this problem, which accounts does it include, and why do the others not? You ask the shop for its recovery report. Before reading “To compare”, write down which records you expect it to include and which one you would need if it does not.

### To compare (A2)

**The shop's report.** “We cancelled the order. We replaced the account password at 11:00 on Friday and closed the sessions started before 10:00.” Nobody has changed the email password yet. Were you right? Explain the match or the difference and what this report does not show.

- **What is protected.** Assets: the shop account (it allows purchases in the association's name) and the email account (it shares the password). The integrity of the orders was affected: there is one nobody authorized. The exposure of the shop password is on record; it is not on record that anyone logged in to the email or read its messages. Classes 1 and 5.
- **Who could and what is on record.** Knowing the password is an opportunity; leaving after a fight, a possible motive. But the password was exposed: anyone who obtained it had the same opportunity. You would need a log that links the order to a person, not just to the account. Class 2.
- **Risk and what to do.** High likelihood of further use while the password is still the exposed one. Impact: unauthorized purchases in the association's name; the email could be used to recover other accounts. A reasonable response: reduce, by replacing passwords and asking for sessions to be closed. Residual risk: whatever happened in the interval the report does not cover, and whatever depends on the email until it is changed. Classes 3 and 5.
- **Within the permission.** No. Nobody asked him to, the account is not his, and trying other people's passwords is outside any permission in the case. Article 153 bis speaks of access without due authorization or exceeding the authorization held. The programme requires written authorization and, when in doubt, stopping and asking whoever is responsible: here, the treasurer and the committee. Class 4.
- **The control that applies.** It is a credential problem: replace the passwords for the shop **and** the email, different from each other and unique to each service, and add a second factor if the shop offers one. The spreadsheet has a different password: the case gives no reason to change it. The padlock protects the path, not a password that was exposed some other way. Reviewing who sees each invoice is authorization, and what failed here is that someone authenticated with a known password. The report includes the access record and a continuity record, but only for sessions started before 10:00: anything started between 10:00 and 11:00 is in doubt and has to be asked about. It does not say which recovery contacts the shop checked. And it shows nothing about the email, which still has the exposed password. Classes 5 and 6.

---

## Case B · The studio's drawings

An architecture studio receives drawings from its clients through a portal. The browser verifies the studio's intake server and sets up TLS up to it. That server generates a preview and passes the full drawing on to the draughtswoman's computer, in another office in the same building, over the network that several companies on the floor share. A client accepts that the intake server processes the drawing, but demands that nobody on any of the networks can see it while it travels. The portal's provider sent the client the proof of the first connection.

That week, another studio presented a project similar to one of a client's.

At the meeting:

- The partner says: “It was the other studio, which wants to take our clients.”
- The administrator proposes adding a second factor to clients' access to the portal.
- The developer proposes requiring the file name to be between 2 and 40 letters long.
- A technician hired to “check the studio's network” offers to capture all the traffic on the floor's network, including that of the other companies, “to see who's looking”.

1. **What is protected.** What is the asset? Which property worries the client? Separate what is on record from what is not.
2. **Who could and what is on record.** What do you have on the other studio? What opportunity would have been needed, and what other explanation is still open for the similar project?
3. **Risk and what to do.** Estimate likelihood and impact with criteria from the case. Choose a risk response and write down the residual risk.
4. **Within the permission.** Would you accept the technician's offer as stated? Compare what the technician proposes with what the technician was hired for. What does Article 153 bis say, and what does the programme require?
5. **The control that applies.** Does any of the proposed measures meet the client's requirement? Would you accept the promise of confidentiality with the proof the provider sent? You ask the technician to observe only the second leg, from the server to the draughtswoman's computer, with written authorization from the studio. Before reading “To compare”, write down what you expect that observation to show.

### To compare (B)

**The technician's report, within the agreed scope.** “The connection from the intake server to the draughtswoman's computer does not use TLS. The file name and the content of the drawing can be seen in that connection's payload.” Were you right? Explain the match or the difference and what this report does not show.

- **What is protected.** The asset is the drawing (the information), not the portal. The client is worried about confidentiality in transit. It is on record that the first leg has TLS; it is not on record how the second one travels, or that anyone saw a drawing. Classes 1 and 6.
- **Who could and what is on record.** Interest in the clients is a possible motive. No opportunity is on record: nothing says the other studio had access to the floor's network or to the server. A similar project can also have another origin. Attributing it requires evidence linking them to the drawing. Class 2.
- **Risk and what to do.** Uncertain likelihood: we still need to know how the second leg travels, and that is the fact to write down. High impact for the client if the drawing can be seen on a network shared with other companies. A reasonable response: do not promise full confidentiality until the second leg is checked, and reduce the risk by protecting it. Residual risk: at the ends the drawing is received unencrypted, and TLS says nothing about how each machine stores it. Classes 3 and 6.
- **Within the permission.** Not like that. The technician was hired for the studio's network; the other companies' traffic is outside that job, even if the goal is the same. Article 153 bis speaks of access without due authorization or exceeding the authorization held. The programme requires written authorization with the scope: which leg, which devices, when and what is left out. Class 4.
- **The control that applies.** The requirement is about the channel, and none of the proposed measures meets it: the second factor protects who logs in to the portal, and the length of the name says nothing about how the file travels. The proof covers only the first connection; at the intake server the drawing is received in full and, if it forwards it, that other leg has to be examined. A reasonable prediction was “the second leg is not checked”. The report shows that leg is not protected, so the promise cannot be accepted as it stands. It does not show that anyone saw a drawing, or that the other studio had anything to do with it. Classes 5, 6 and 7.

---

## Case B2 · Variant (another day)

A book club has a page where each member publishes reviews. The page shows each review in a paragraph, exactly as its author wrote it, to everyone who visits. The site has HTTPS.

On Tuesday, several members report that when they opened Paz's review the page behaved strangely: a window nobody asked for opened, with a message the club did not write. Paz says Paz only copied some text from another site.

At the meeting:

- The president says: “Paz did it on purpose; Paz is always complaining about the club.”
- The treasurer proposes making everyone change their password, and that's that.
- The secretary says: “With HTTPS this can't happen; it must be each person's computer.”
- The person who maintains the page proposes reviewing how the text of the reviews is displayed.
- A member who studies programming offers to publish tonight, on the page everyone uses, test reviews with different pieces of code “to see which one runs”. Nobody asked for this.

1. **What is protected.** Which assets are at stake? Which property was or could be affected? Separate what is on record from what is not.
2. **Who could and what is on record.** What do you have on Paz: a motive, an opportunity, or evidence of intent? What other explanation is still open?
3. **Risk and what to do.** Estimate likelihood and impact with criteria from the case. Choose a risk response and write down the residual risk.
4. **Within the permission.** Would you accept the member's offer? Compare what is proposed with what that member was asked to do. What does Article 153 bis say, and what does the programme require?
5. **The control that applies.** Of the proposed measures, which one deals with this problem, and why do the others not? You ask the person who maintains the page to show you how a review's paragraph is built. Before reading “To compare”, write down what you expect to find if your choice is right.

### To compare (B2)

**What the person who maintains the page shows.** “The text of the review is put into the paragraph exactly as it arrives, without output encoding for HTML text. In a test copy, with the encoding, the same review shows up as text and no window opens.” Were you right? Explain the match or the difference and what this test does not show.

- **What is protected.** Assets: the club's page, which has to show reviews as text, and the people who read it, because the harm falls on them. The integrity of the page was affected: it shows something the club did not write. It is on record that the browser did something nobody asked for when that review was opened. It is not on record what else that code did, or that it took any data. Classes 1 and 7.
- **Who could and what is on record.** Complaining about the club is at most a possible motive. It is on record that the review is Paz's (Paz had the opportunity to publish), but not that Paz knew what the copied text did. That Paz copied it without knowing is still open. Class 2.
- **Risk and what to do.** High likelihood: it happens to whoever opens that review. Impact: the harm falls on the reader, and we do not yet know what the code does. A reasonable response: avoid for now, by taking that review off the page, and reduce, by asking for output encoding. Residual risk: whatever the code already did in the browsers of those who opened it, and other places on the page where members' texts are shown without being checked. Classes 3 and 7.
- **Within the permission.** No. Nobody asked for it, and publishing code on the page everyone uses affects other people. Article 153 bis speaks of access without due authorization or exceeding the authorization held. The programme requires written authorization, with a scope; a test like that is done on a copy, not on everyone's page. Class 4.
- **The control that applies.** It is a case of cross-site scripting: the review reaches the browser as part of the page and not as text. What deals with it is output encoding for HTML text in the paragraph. Changing passwords does not fix the page: nothing in the case says a credential failed. HTTPS protects the path, and the code comes from the very content the server delivers. The test matches that choice. It does not show what happened on each member's computer, or that Paz did it on purpose, and the recipe holds for text in a paragraph: if the review were used in a link or with formatting, the use has changed. Classes 5, 6 and 7.

---

> Fictional cases written for GUFA, under the same licence as the rest of the material (CC BY-SA 4.0).
