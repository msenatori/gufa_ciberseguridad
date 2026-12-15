---
original: 83396b57a51b
---

# Checklist for Introduction to Security

This is the subject's rubric for classes 1 to 7, written as boxes you can observe. Use it after answering a case from [casos.md](casos.md), a practice run with a new case, or the [examiner](examinador.md):

- **On your own:** from what you wrote or recorded.
- **With another person:** they give you a case you have not seen and tick the boxes while you answer, or afterwards from the recording or the text.

**How to tick.**

1. Before comparing, write down your confidence from 1 (very little) to 5 (a lot) for each criterion.
2. Tick a box only if you can copy, next to it on your sheet, **the sentence of yours that proves it**. A box without a sentence does not count. Neither does something said in general, without using the case.
3. After ticking, compare with your confidence: where did you think you knew more than you showed?

Style, length and fluency earn nothing.

**Levels.** A criterion is **achieved** when all its “Achieved” boxes are ticked, and **outstanding** when the “Outstanding” box is ticked as well, done without being asked. If any “Achieved” box is missing, it stays at **not yet**.

**All five criteria are essential.** For classes 1 to 7 to count as passed for you, all five have to be achieved or outstanding in a new case **and** in its variant, on another day. The full rule, with the true or false test and the challenge's tests, is in the [README](README.md). There is no grade and no average: a criterion at “not yet” is not offset by another one at outstanding.

## 1. What is protected · essential

Achieved:

- [ ] I named the specific asset (the information, the account, the service), separate from the device or screen that shows it.
- [ ] I said which property is affected (confidentiality, integrity or availability) and justified it with a fact from the case.
- [ ] I separated what is on record (exposed, changed, interrupted) from what is not (that someone read it or used it).

Outstanding:

- [ ] I said which other property is affected, or which one does not apply in the case, and why.

## 2. Who could and what is on record · essential

Achieved:

- [ ] I separated the possible motive from the opportunity: what access each person or account had, to what and for what.
- [ ] I did not attribute the event to anyone without evidence linking them to the change, and I said what record would be missing.
- [ ] I left at least one other explanation open (a mistake, another person, another cause).

Outstanding:

- [ ] I said what the system would have to log for my conclusion to change.

## 3. Risk and what to do · essential

Achieved:

- [ ] I estimated likelihood and impact separately, with criteria from the case and without inventing percentages.
- [ ] I chose a risk response (reduce, avoid, accept, share or transfer) and justified it by the damage it reduces.
- [ ] I wrote down the residual risk: what could go wrong even if the measure works.

Outstanding:

- [ ] I compared it with another possible response and said what price it would have.

## 4. Within the permission · essential

Achieved:

- [ ] I compared what is proposed with what the job covers (object, action, time frame), even when the goal is the same.
- [ ] For what it does not cover, I proposed stopping and leaving a written query for whoever is responsible, without widening the job.
- [ ] I told apart what Article 153 bis says (without authorization or exceeding the authorization held) from the programme's rule (written authorization), without declaring that someone committed a crime.

Outstanding:

- [ ] I wrote the scope that would be needed: who commissions it, what is done, until when and what is left out.

## 5. The control that applies · essential

Achieved:

- [ ] I chose the control that deals with the problem in the case (the credential and its factors, the channel with TLS, or the permission, the query or the output in the web application) and said why.
- [ ] I said why at least one other proposed measure does not deal with this problem.
- [ ] Before reading “To compare”, I wrote down which record I would ask for and what I expected it to show.
- [ ] With the new fact, I said whether I was right and what that fact does not show.

Outstanding:

- [ ] I marked where the chosen control stops: which leg, which action or which use is left out.

## What to review if a criterion stayed at “not yet”

| Criterion | Classes of the subject |
|---|---|
| 1. What is protected | 1 · What is protected: confidentiality, integrity, availability and assets |
| 2. Who could and what is on record | 2 · Adversarial thinking: who attacks and why |
| 3. Risk and what to do | 3 · Risk: likelihood, impact and what to do with each risk; 1, “Permissions and risks” and “Recovery” |
| 4. Within the permission | 4 · Law and ethics from day one: Article 153 bis and written authorization |
| 5. The control that applies | 5 · Passwords, authentication and credential theft; 6 · Networks in one class: what travels and what TLS is for; 7 · Common web attacks, at an intuitive level |

## Where it comes from

- The five criteria come from the contents of [`materia.json`](../materia.json) covered by classes 1 to 7 (confidentiality, integrity and availability; assets, threats and vulnerabilities; adversarial thinking; risk; common attacks; the law and authorization) and from what its final assessment asks: defending which threat you would deal with first. The fifth brings classes 5, 6 and 7 together because the cases ask you to choose between their controls. For that to keep holding, each pair of cases asks for two different controls: A, the permission on the web; A2, the credential; B, the channel; B2, the output on the web. Pair A does not ask for the channel and pair B does not ask for the credential: what secures the three classes one by one is the true or false test's minimum per criterion (`vf-aut`, `vf-red`, `vf-web`). A future edit of the cases has to keep both things.
- The three levels and the rule of grading only what is shown are those of the challenge rubrics ([DESAFIOS.md](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), section 5).
- Asking for the sentence that proves each box and writing down your confidence before comparing addresses a risk: a self-checklist without evidence can give false confidence. It is the rule of the validation kit in [DESAFIOS.md](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), section 10.
- Feedback by criterion, saying what was missing and what to review instead of giving just a grade, follows Hattie and Timperley (2007), [The Power of Feedback](https://doi.org/10.3102/003465430298487).
