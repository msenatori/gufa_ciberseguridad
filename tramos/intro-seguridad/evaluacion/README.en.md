---
original: 258db0adb68a
---

# Introduction to Security assessment

Five pieces to check what you learned in classes 1 to 7 of the subject, without a teacher. None requires a paid service. They follow the guide's validation kit: [DESAFIOS.md](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), section 10.

| Piece | What it is | Who marks it |
|---|---|---|
| [`verdadero-falso.json`](verdadero-falso.json) | A bank of 55 true or false statements, with “I don't know” as an option. Each attempt draws 28, 4 from each criterion. It measures whether you recognize an idea, not whether you can use it. | The site, on its own |
| [`casos.md`](casos.md) | Two new cases, each with a variant for another day. Each case mixes different classes and has five questions, one per criterion of the checklist. In the last one you have to choose which control applies, and at the end there is a fact to check your prediction. | You, with the checklist |
| [`lista.md`](lista.md) | The rubric as boxes you can observe. Each box is ticked only if you copy next to it the sentence of yours that shows it. | You or another person |
| [`examinador.md`](examinador.md) | **Optional.** A text to paste into the chat of your own AI assistant (a free one works too). It gives you an oral exam with new cases, asks follow-up questions and gives you feedback quoting you. It does not decide whether you passed. | Your assistant, as a suggestion |

## The criteria

The true or false test has **one criterion per class**, so the result tells you which class to review:

| Criterion | Prefix | Classes |
|---|---|---|
| Assets, properties and the permissions a task needs | `vf-cia` | 1 |
| Motive, opportunity and evidence | `vf-adv` | 2 |
| Risk, responses and recovery | `vf-rie` | 1 and 3 |
| Authorization and scope | `vf-ley` | 4 |
| Passwords, factors and account recovery | `vf-aut` | 1 and 5 |
| What each observer sees and what TLS covers | `vf-red` | 6 |
| Permissions, queries and output on the web | `vf-web` | 5 and 7 |

The checklist and the cases use **five criteria**, all of them **essential**. The first four follow classes 1 to 4. The fifth brings classes 5, 6 and 7 together, because in a new case the hard part is choosing which of their controls applies:

1. What is protected.
2. Who could and what is on record.
3. Risk and what to do.
4. Within the permission.
5. The control that applies.

## In what order

1. **Retrieve.** Take the true or false test until you pass it, with at least a day between one attempt and the next. If a criterion is flagged for review, review those classes before going on.
2. **New case.** Solve a case from [`casos.md`](casos.md) without notes and keep what you wrote. Write down how confident you are in each answer (from 1 to 5) before comparing.
3. **Check against evidence.** Read “To compare” and tick the [checklist](lista.md). A box counts only with your own sentence copied next to it. Then compare what you ticked with the confidence you had written down.
4. **Variant, another day.** At least one day later, solve the variant of the same case and check again with a fresh checklist.
5. **If something stayed at “not yet”.** Review the classes the checklist names and try the other case, the examiner, or a case someone else writes for you.

The examiner is there to practise more and to have someone ask you follow-up questions, but it does not replace the checklist or decide anything.

## When classes 1 to 7 count as passed for you

The assessment covers classes 1 to 7, not the whole subject. Classes 1 to 7 count as passed for you when all three things hold at the same time:

- **All five criteria at “achieved” or “outstanding”**, with evidence copied into the checklist, **in a new case and in its variant**, solved on different days.
- **The true or false test passed** (23 points or more out of 28, and at least 2 in each criterion), separately. The minimum per criterion is not redundant: the checklist's fifth criterion brings classes 5, 6 and 7 together, and each pair of cases asks for only two of their controls (pair A does not ask for the channel and pair B does not ask for the credential). What secures classes 5, 6 and 7 one by one is the minimum in `vf-aut`, `vf-red` and `vf-web`.
- **The tests of challenge 1**, [Audit a workshop's server](../desafios/01-auditar-taller/consigna.md), run on your machine and marked as passed on the challenge's page.

There is no averaging: a criterion at “not yet” is not offset by another at “outstanding” or by a good score on the test. The examiner's feedback does not count for this rule, either for or against.

The threshold of 23 points out of 28 (82 % of the points, close to the pilot's 16 out of 20) and the minimum of 2 per criterion are GUFA design decisions, not thresholds set by research. They will be adjusted when there is data from the people taking the subject. This rule says whether classes 1 to 7 are solid enough for you to move on to the next ones; it does not replace passing the degree as the guide describes it, which requires the project and the oral exam for the whole subject.

## The true or false test

**What it measures.** Whether you recognize an affected property, a permission that falls short, a risk response or what a control covers when you see it in a short case. It does not measure whether you can defend a decision in a new case: that is what the cases and the checklist are for. That is why it is not enough on its own to pass.

**What an attempt looks like.**

- 28 statements are drawn from the bank: 4 from each criterion, in shuffled order. The criterion comes from the id (`vf-cia-…`, `vf-adv-…`, `vf-rie-…`, `vf-ley-…`, `vf-aut-…`, `vf-red-…`, `vf-web-…`).
- Each statement has three answers: **True**, **False** and **I don't know**.
- Score: **+1** for a correct answer, **−1** for a wrong one, **0** for “I don't know”.
- You pass with **23 points or more out of 28** and **at least 2 points in each criterion**. A criterion with fewer than 2 points is flagged for review and the attempt does not pass, even if the total is enough.
- The 23 are points, not correct answers: each wrong answer takes one away. Some examples that pass: 23 correct and 5 “I don't know”; 24 correct, 1 wrong and 3 “I don't know”. If you answer all 28, you need 26 correct: with 25 correct and 3 wrong you score 22 and do not pass. In each criterion, the 2 points are met with 3 correct and 1 wrong, or with 2 correct and 2 “I don't know”.
- When the attempt closes, the score per criterion is shown, along with each statement, its answer and its explanation. The explanations name the class to review.
- If you do not pass, review and try again with a new draw. **Wait at least a day before another attempt.** Each criterion has 8 statements (7 in `vf-ley`) and 4 are drawn, so on the second attempt you have already seen, on average, half of the ones you get with their answers, and on the third, about three out of four. If you try again straight away, you pass by remembering what you saw, not by knowing it. Waiting a day also spaces out your practice.

**Why you cannot pass by guessing.** With +1 and −1, guessing on a true or false statement adds 0 on average, and “I don't know” always adds 0. Answering at random does not help, and saying “I don't know” is not punished. Probability of reaching the total score (23 or more) depending on how many of the 28 statements you really know, if you guess the rest or say “I don't know”:

| You know | Guessing the rest | “I don't know” for the rest |
|---|---|---|
| 0 | 1.5 in a million | 0 |
| 18 | 5.5 % | 0 |
| 20 | 14.5 % | 0 |
| 22 | 34.4 % | 0 |
| 23 | 50 % | 100 % |
| 24 | 68.8 % | 100 % |
| 26 | 100 % | 100 % |

The numbers come from the binomial distribution with probability 1/2 per guessed statement, and they look only at the total: the minimum per criterion makes it harder still. If you know 23 or more, it pays to say “I don't know” for what you do not know. If you know fewer, guessing gets you there only now and then, and less often the less you know: someone who knows 22 passes by guessing one time in three (34.4 %); someone who knows 18, one time in twenty (5.5 %).

**How the bank is written.**

- 28 true statements and 27 false ones; 8 per criterion (7 in `vf-ley`), with true and false ones in each.
- Each one rests on a short case or on a sentence from the classes. None depends on a word like “always” or “never” to be false. So that they cannot be answered by their form, some true ones say “enough” or “shows” and some false ones deny or qualify, and some of the ones that repeat a definition from the class change a term and are false.
- The bank does not use the situations in [`casos.md`](casos.md), so that the cases cannot be answered from memory.
- The explanations say why and which class to review, without giving away the answer to another statement.
- Everything comes from classes 1 to 7 and their sources. The cases are fictional, like those in the classes.

## Sources

- Scoring with a penalty for wrong answers and the option not to answer in true or false tests: Burton (2004), [Multiple choice and true/false tests: reliability measures and some implications of negative marking](https://doi.org/10.1080/02602930410001689153); Burton (2005), [Multiple-choice and true/false tests: myths and misapprehensions](https://doi.org/10.1080/0260293042003243904); Lesage, Valcke and Sabbe (2013), [Scoring methods for multiple choice assessment in higher education](https://doi.org/10.1016/j.stueduc.2013.07.001); Frary (1988), [Formula Scoring of Multiple-Choice Tests (Correction for Guessing)](https://doi.org/10.1111/j.1745-3992.1988.tb00434.x).
- Analytic rubric, levels and feedback by criterion: see “Where it comes from” in the [checklist](lista.md). Rubrics help assess more consistently when they have clear examples and criteria: Jonsson and Svingby (2007), [The use of scoring rubrics](https://doi.org/10.1016/j.edurev.2007.05.002).
- Retrieving from memory and spacing attempts (that is why the variant is on another day): Carpenter, Pan and Butler (2022), [The science of effective learning with spacing and retrieval practice](https://www.nature.com/articles/s44159-022-00089-1). It is a good basis for practice, not proof of transfer to distant cases.
- Checking with another person and with a checklist: Double, McGrane and Hopfenbeck (2020), [The impact of peer assessment on academic performance](https://doi.org/10.1007/s10648-019-09510-3), with positive effects on average and a lot of variation between studies. A self-checklist can give false confidence; that is why evidence is required and compared with the confidence you wrote down.
- Advancing by mastery and retrying: Kulik, Kulik and Bangert-Drowns (1990), [Effectiveness of mastery learning programs](https://doi.org/10.3102/00346543060002265). It summarizes programmes with support; it does not prove the specific threshold or self-study alone.
- A general-purpose assistant can improve practice and worsen what is done afterwards without help; one with limits softened that in the study: Bastani and colleagues (2025), [Generative AI without guardrails can harm learning](https://doi.org/10.1073/pnas.2422633122). That is why the examiner is optional and does not decide.
- Checking without help what was practised with help: [DESAFIOS.md](https://github.com/msenatori/gufa_ciberseguridad/blob/main/DESAFIOS.md), section 6.
