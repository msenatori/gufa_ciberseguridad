---
original: 795eaf3169db
---
**Help allowed: no help.** Use the class, these documents and, if you choose the lab, its local instructions. Everything is fictional. Do not write or make up passwords, codes or people's data. Do not open services, change accesses or send queries.

# Three reports for the handover (190 min)

The management of Archivo, Escuela and Mercado (an archive, a school and a market) authorized in writing the reading of the reports below and the drafting of recommendations. It did not authorize logging in to the accounts. The next shift needs to know what to review first at each place. You can do everything on paper.

Each institution has two services: calendar and email. At all three, the exposure of the calendar password was confirmed. Its use by someone else was not confirmed. The shift audited separately the login proofs for email, the loss of a phone and the closing of calendar sessions. These are independent checks: do not assume that the lost phone was the login device.

The documents keep the Spanish names of the lab, and the answers use its Spanish labels. The legend explains each one.

## 1. Set up the table (15 min)

Choose a single route for all the work.

- **Paper:** use the three reports below. On a sheet, make three columns, one per institution. Write down what you can look up and what request you would have to turn down. In each report, count the five records the legend requires.
- **Local:** in the program folder, go into `materias/intro-seguridad/labs/05-autenticacion`, read `README.md` (in Spanish) and run `sh preparar.sh`. Use only the three reports in `trabajo/actas.txt` instead of the printed ones. Do the same check of scope and records.

### Common legend

| Record | How to read the document |
|---|---|
| Inventario (inventory) | The email has a password that is **igual** (the same as) or **distinta** (different from) the one exposed in the calendar. |
| Prueba (proof) | Besides the password, the email requires another remembered piece of data (**memoria**, memory) or shows possession of an independent **dispositivo** (device). |
| Respaldo (backup) | The only copy accepted for recovering the email was on the lost phone (`telefono`) or is still valid in a secure, accessible cabinet (**armario**). |
| Retorno (return) | Time when the account holder got back into the calendar. |
| Cierre (closing) | After the return, the provider confirmed that it invalidated all calendar sessions started **before** this time. It gives no information about sessions started at or after the limit. |

All times are on the same day, on the hour and in local time. Assess whether the record is enough to cover every session started before the return. Do not judge whether the provider closed more sessions than needed.

### Reports for paper

| Archivo | Escuela | Mercado |
|---|---|---|
| A1 Cierre 12 | E1 Prueba memoria | M1 Respaldo telefono |
| A2 Prueba dispositivo | E2 Respaldo armario | M2 Retorno 14 |
| A3 Inventario igual | E3 Retorno 11 | M3 Cierre 15 |
| A4 Retorno 13 | E4 Inventario distinta | M4 Inventario igual |
| A5 Respaldo telefono | E5 Cierre 11 | M5 Prueba memoria |

## 2. Trace the accesses (30 min)

Spend ten minutes on each institution. Draw calendar and email. Connect the two if they share a password, label the email's second proof and trace the path to the backup. Cross out what was lost with the phone. Next to each line, write down the reference that justifies it. If you left two services unconnected, also write down why.

## 3. Issue four findings per institution (45 min)

For each report, spend about fifteen minutes completing four rows. In each one, write down **decision, reference, reason and something it does not prove**. Keep the first version.

1. For which services would you ask for a replacement because of the confirmed exposure? Use `agenda` (calendar) or `ambas` (both).
2. How many different factors does the email require? Use `uno` (one) or `dos` (two).
3. What state was the email's backup left in? Use `disponible` (available) or `perdido` (lost).
4. Does the record cover every session started before the return? Use `cubre` (covered) or `pendiente` (pending). Draw both limits on a line and cite Retorno first and then Cierre.

On the local route, transfer the labels and references to `trabajo/respuestas.txt` as the instructions say. The reasons stay on your sheet.

## 4. Prepare the handover (30 min)

Write three notes of ten minutes each. For each institution, choose what to ask for first, explain what harm you are trying to prevent and compare your choice with another possible measure. Phrase a query that would clear up a doubt. Before checking anything, write down for each institution what result you expect from the check and what document could contradict your reading. Do not open the solution yet.

## 5. Check one report again (15 min)

Choose the institution you have the most doubts about. Cover your findings and rebuild its four conclusions on another sheet from the five references (8 min). If you use the local route, also run `sh check.sh` from the lab folder. The program checks the three institutions, but it does not read your reasons.

Compare the result with your prediction for that report (7 min). Cite the decisive record and explain what you would keep or correct. If the two versions matched, point out what interpretation error could have passed the check. If you changed labels, keep the initial version and check again.

## 6. One new development per place (35 min)

The three fictional notes are the same for both routes. Work on another sheet, without editing the files. Spend 10 minutes on each note: decide what you would recommend, cite the decisive fact and draft a query to the provider. State what channel you would use and how you would know it is official. Do not send anything.

- **Archivo.** For next quarter, it is proposed to log in to the email with a password and a one-time code copied by hand from an independent app. Management requires resistance to impostor sites. Would you approve the proposal?
- **Escuela.** A new note reports that the email's recovery contact changed yesterday. It does not show who requested it. The notice suggests confirming the account holder's identity by writing to the new contact. Would you accept that check?
- **Mercado.** The provider withdraws the Cierre record because of an error and replaces it with another one that says “Earlier sessions invalidated”, with no cut-off time. Keep the Retorno time from your report. Would you treat every session started before the return as covered?

In the last 5 minutes, review your queries. For each one, write down what answer would let you settle the doubt without receiving access data.

## 7. Leave a recommendation (12 min)

Choose one of the three notes and rewrite the recommendation for the next shift. Justify whether the priority changes. State what you still could not claim even after that new development.

In the practice, save the route you chose, the twelve rows with their reasons and limits, the three predictions and the comparison of the report you chose. Include the decisions and queries about the new developments, with the channel and the evidence you would expect to receive. Keep the drawings and notes as backup. The reference table you will see afterwards corresponds to the paper reports.

## 8. Compare with the reference (8 min)

After saving, choose one point where your judgment matches the reference and another where it would have changed with a different report. If you used the local series, compare the reasons, not the labels of another series. Write down the difference on your sheet.
