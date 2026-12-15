---
original: e77e37995750
---
# Assets and losses: what do you deal with first? (7 min)

**Worked case · Fictional workshop.** Inés runs a bicycle workshop. Today she has two alerts: the electronic sign went off, and someone changed, without permission, an amount in the price list the counter uses. There is a sheet with the approved prices. Let's follow Inés's decision.

## 1. From the object to what it is worth

An **asset** is something you value and want to protect. Separate the device, the data it stores and the access it allows.

To start an inventory, use these five families as an aid, not as mandatory categories. The examples follow the fictional workshop case.

| Family | Example | Question for Inés |
|---|---|---|
| Information | Pending orders | Where is the most recent version? |
| Account | Workshop email | Who can get in? |
| Device | Phone | What was left stored there? |
| Service | Online booking calendar | How do you work if it is interrupted? |
| Reputation | Customers' trust | What would happen if fake notices arrived? |

> **Source:** adapted from [Your Security Plan](https://ssd.eff.org/module/your-security-plan), by Electronic Frontier Foundation, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Changes: the inventory questions were condensed, and families and a fictional workshop were added.

## 2. Separating the consequences

For each asset, distinguish three properties. Their initials form the **CIA** triad: confidentiality, integrity and availability.

| Property | Criterion | Fictional case: delivery list |
|---|---|---|
| Confidentiality | Restrict disclosure to those who have permission. | Someone outside the workshop read the addresses. |
| Integrity | Prevent changes or destruction without authorization. | A person changed the address without permission. |
| Availability | Be able to use the data reliably and on time. | The list only opens after the delivery round has left. |

An address visible from the street is exposed; that does not show that anyone read it. An authorized correction is not the same as an improper alteration either. To assess an interruption, look at the deadline of the task, not only at whether the file opens again.

> **Source:** adapted from [FIPS 199, pp. 1 to 3](https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.199.pdf), by the National Institute of Standards and Technology (NIST), [public domain in the U.S.](https://www.nist.gov/open/license#techpubs). Changes: the properties are restated in our own words, with our own criteria and examples adapted to the fictional workshop. Republished courtesy of the National Institute of Standards and Technology.

## 3. Prioritizing by damage

For the practice we take the FIPS 199 impact levels as a reference: **low** for a limited effect, **moderate** for a serious one and **high** for a severe or catastrophic one. We are not categorizing a federal system. In the confidentiality column for intentionally public information you can use **not applicable**. Do not confuse “not applicable” with “I did not find out”.

**Resolution of the fictional workshop.**

1. Inés identifies the asset: the approved price list, not the sign. Publishing it is intentional; for those prices, confidentiality does not apply.
2. She estimates the effect of the interruption. Showing the sheet is enough to serve customers: low impact on availability.
3. She considers the changed amount. In this case, accepting those jobs at a loss would cause serious damage: moderate impact on integrity.
4. She suspends quotes made with the altered version and checks the amounts against the sheet before repairing the sign. The paper alternative reduces the cost of waiting, but it does not correct the amount by itself.

> **Source:** adapted from [FIPS 199, pp. 1 to 3](https://nvlpubs.nist.gov/nistpubs/FIPS/NIST.FIPS.199.pdf), by the National Institute of Standards and Technology (NIST), [public domain in the U.S.](https://www.nist.gov/open/license#techpubs). Changes: the impact levels are restated, the adverse effects are summarized and the public-information example is adapted to the fictional workshop. Republished courtesy of the National Institute of Standards and Technology.
