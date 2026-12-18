# Exam-day guide

> Read this the day before. Check the official pages for anything that may have changed:
> [AZ-900 study guide](https://learn.microsoft.com/en-us/credentials/certifications/resources/study-guides/az-900) ·
> [Exam duration and question types](https://learn.microsoft.com/en-us/credentials/support/exam-duration-exam-experience) ·
> [Exam sandbox](https://aka.ms/examdemo).

## The day before

- [ ] Re-read the [Which service?](../content/cheatsheets/which-service.md) sheet and your weakest learning path's cheat sheet.
- [ ] Redo the questions you've marked wrong more than once. Don't start new material.
- [ ] Try the official **exam sandbox** so the question types and navigation aren't a surprise.
- [ ] Online exam: run the system test on the same computer, network and room you'll use. Clear the desk.
- [ ] Test centre: check the address, travel time and the ID rules in your confirmation email.
- [ ] Sleep. A rested brain beats one more hour of cramming.

## During the exam

- **Budget your time.** Fundamentals exams give you 45 minutes, which is a little under a minute a question on our 50-question mocks. If a question takes longer than 90 seconds, choose your best answer, mark it and move on.
- **Read the last sentence first.** It tells you what is being asked.
- **Look for the deciding words:** "most control", "least administrative effort", "lowest cost", "on-premises", "survive a region failure". They point to one answer.
- **Eliminate.** Two options are usually clearly wrong. Let the requirement decide between the other two.
- **Yes/No statements:** judge each one on its own. Don't look for a pattern.
- **Answer everything.** There's no penalty for a wrong answer, so never leave a question blank.

## Common traps across AZ-900

| If the question says… | Think about… |
|---|---|
| "before you deploy", "estimate" | Pricing calculator, not Cost Management |
| "who can do it" | RBAC |
| "what is allowed to be created" | Azure Policy |
| "accidentally deleted" | Resource lock, which applies to Owners too |
| "one datacenter fails" | Availability zones, ZRS |
| "a whole region fails" | Region pairs, GRS or GZRS |
| "private connection, not over the internet" | ExpressRoute |
| "recommendations for my resources" | Azure Advisor |
| "is Azure having a problem in my region?" | Service Health |
| "manage servers outside Azure" | Azure Arc |
| "Microsoft's audit reports" | Service Trust Portal |
| "minimize administrative effort" | The most managed option that still meets the need: SaaS, then PaaS, then IaaS |

## After the exam

- You need 700 out of 1000 to pass. You see the result at the end, and the score report shows how you did in each skill area.
- Passed? Share it, and consider [contributing](../CONTRIBUTING.md) a fix or a question to help the next person.
- Didn't pass? Note the weakest skill area, redo that learning path's lessons and questions, then one fresh mock before you rebook.

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900)
