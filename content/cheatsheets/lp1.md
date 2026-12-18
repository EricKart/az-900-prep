# LP1 cheat sheet: Describe cloud concepts

> Skill area 1 (25–30% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-1)

## Which one?

| You need… | Answer | Don't confuse with |
|---|---|---|
| Most control, you patch the OS, lift-and-shift | IaaS | PaaS removes OS patching |
| Build apps without managing OS or middleware | PaaS | SaaS is a finished app |
| Ready-made email or finance app, least effort | SaaS | Least flexible model |
| Public + private clouds connected | Hybrid cloud | Multicloud = several public providers |
| Two or more public cloud providers | Multicloud | Hybrid needs a private cloud |
| Pay as you consume, no up-front hardware | OpEx (consumption-based model) | Buying servers is CapEx |
| Add more VMs for a spike | Horizontal scaling (scale out) | Bigger VM = vertical (scale up) |
| Recover from failures and keep working | Reliability | Predictability is about cost/performance forecasts |

## Must remember

### M1: Describe cloud computing

- The definition keyword is **“over the internet”**. Cloud computing isn't “hardware you buy and run yourself”.
- The cloud isn't only VMs and storage. Learn says it **expands** the traditional offerings to include **IoT, ML and AI**.
- Global reach means services **close to users** and **regional resilience** without you building the physical datacenters.
- No matter the model, **data, devices, and accounts/identities stay with you**. Even in SaaS.
- Physical security, power, cooling, hosts and the physical network are **always the provider's**.
- SQL on **your own VM** means **you** patch SQL. A **cloud SQL database** means the provider maintains the database, but the data is still yours.
- Most customer responsibility: **IaaS**. Least: **SaaS**. Don't flip them.
- A private cloud can be hosted **by a third party** in an offsite datacenter. It's private because it's used by **one organization**, not because of where it is.
- **Hybrid** = public + private connected. **Multicloud** = two or more **public** providers. Don't mix them up.
- “Most flexibility” is the **hybrid** cloud's line in Learn's table. “Complete control” is **private**. “No CapEx to scale up” is **public**.
- Azure Arc manages environments of every model. **Azure VMware Solution** runs VMware workloads in Azure.
- Cloud = **OpEx**. Buying servers = **CapEx**.
- Over-estimating capacity on-premises means **idle, wasted spend**. Under-estimating means **degraded performance**.
- Pay-as-you-go doesn't mean “no planning”. Learn says it helps you **plan and manage operating costs**.

Lesson: [lp1m1](../lessons/lp1m1.md) · Practice: [lp1m1](../../practice/lp1m1.md)

### M2: Describe the benefits of using cloud services

- Up/down = **vertical** (bigger or smaller). Out/in = **horizontal** (more or fewer).
- Uptime guarantees are in the **SLA** and **depend on the service**. There isn't one SLA number for all of Azure.
- Scalability isn't only about growing. Scaling down or in to **cut costs** is part of the benefit.
- Reliability = **recover from failure and keep functioning**. It's a Well-Architected Framework pillar.
- **Load balancing** and **autoscaling** are listed under **performance** predictability, not cost.
- The **Pricing Calculator** and **analytics on usage** support **cost** predictability.
- Maximum **control** = **IaaS**. Automatic **patching** = **PaaS/SaaS**.
- Auditing **flags** out-of-compliance resources and **suggests mitigations**. Templates **deploy to a standard**.
- DDoS: cloud providers are **typically well suited** to handle these attacks.
- **OF** = what happens to resources (scale, template, self-heal, alerts). **IN** = the tools (portal, CLI, APIs, PowerShell).
- Templates remove the need for **manual configuration**.
- The cloud isn't automatically sustainable. Learn says it helps **when teams actively optimize**.
- Sustainability practices also improve **cost efficiency**. The same habits save money.
- Remember the habits: **right-size, automate, monitor, continuously optimize**.

Lesson: [lp1m2](../lessons/lp1m2.md) · Practice: [lp1m2](../../practice/lp1m2.md)

### M3: Describe cloud service types

- IaaS = **most flexible**, **most control**, **most responsibility**.
- **Lift-and-shift** and **dev/test with complete control** are the two IaaS scenarios to remember.
- In IaaS **you** patch the OS. The provider doesn't.
- In PaaS you **don't** license or patch the OS or database. That's the provider's job.
- PaaS scenarios: **development framework** and **analytics/BI**. Lift-and-shift is IaaS.
- Built-in **scalability, high availability and multitenancy** reduce the code developers write.
- SaaS = **least flexible** but **easiest**, and needs the **least technical expertise**.
- Even in SaaS you manage **data, identity and access, and device access**.
- Application **updates and patching** in SaaS are the **provider's** job.

Lesson: [lp1m3](../lessons/lp1m3.md) · Practice: [lp1m3](../../practice/lp1m3.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
