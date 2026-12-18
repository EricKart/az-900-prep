# LP1 · M3: Describe cloud service types

> **Learning path 1:** Describe cloud concepts · **Skill area 1:** Describe cloud concepts (25–30%) · about 13 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-1/describe-cloud-service-types)

IaaS, PaaS and SaaS differ in one thing: how much you manage. This module shows where the line falls for each one, and which scenario points to which.

**In this lesson**

1. [Describe Infrastructure as a Service](#describe-infrastructure-as-a-service)
2. [Describe Platform as a Service](#describe-platform-as-a-service)
3. [Describe Software as a Service](#describe-software-as-a-service)

## Describe Infrastructure as a Service

📘 Microsoft Learn: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

IaaS is renting an **empty flat**. The landlord keeps the building standing, the power on and the doors secure. You bring the furniture, paint the walls and decide everything inside.

```mermaid
---
title: Is it IaaS?
---
flowchart LR
    P["Provider runs<br/>hardware, physical network,<br/>datacenter security"] --> V["You rent<br/>VMs, disks, networks"]
    V --> Y["You run<br/>OS and patches, middleware,<br/>apps, network setup, data"]
    Y --> U["Use it for<br/>lift-and-shift migration,<br/>testing and development"]
```

**Key facts**

- IaaS is the **most flexible** category of cloud services and gives the **maximum amount of control** over your cloud resources.
- The provider maintains the **hardware, network connectivity to the internet and physical security**.
- You're responsible for **everything else**: **OS installation, configuration and maintenance**; **network configuration**; **database and storage configuration**.
- With IaaS you're essentially **renting the hardware** in a cloud datacenter. What you do with it is up to you.
- You manage most of the workload stack: **operating systems, patching, configuration and many security controls**. IaaS gives **maximum flexibility and the largest operational responsibility**.
- **Lift-and-shift migration**: set up cloud resources similar to your on-premises datacenter and move workloads to IaaS.
- **Testing and development**: rapidly replicate established configurations, start up or shut down environments quickly, while keeping **complete control**.

| Provider manages | You manage |
|---|---|
| Hardware | Operating system install, configuration, maintenance, patching |
| Network connectivity to the internet | Network configuration |
| Physical security | Database and storage configuration |
| — | Applications, data, many security controls |

> [!WARNING]
> **Exam traps**
>
> - IaaS = **most flexible**, **most control**, **most responsibility**.
> - **Lift-and-shift** and **dev/test with complete control** are the two IaaS scenarios to remember.
> - In IaaS **you** patch the OS. The provider doesn't.

## Describe Platform as a Service

📘 Microsoft Learn: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

PaaS is a **fully equipped workshop**. The tools, power and maintenance are provided. You walk in and **build your product**, and don't worry about servicing the machines.

```mermaid
---
title: Is it PaaS?
---
flowchart LR
    P["Provider runs<br/>hardware, OS, patches,<br/>middleware, runtime"] --> S["You get a ready platform<br/>App Service, SQL Database"]
    S --> Y["You bring<br/>your app and your data"]
    Y --> U["Use it for<br/>building apps without<br/>looking after servers"]
```

**Key facts**

- PaaS is a **middle ground** between renting space in a datacenter (IaaS) and paying for a complete, deployed solution (SaaS).
- The provider maintains the **physical infrastructure, physical security and internet connection**, plus the **operating systems, middleware, development tools and analytics services**.
- In PaaS you **don't worry about licensing or patching** for operating systems and databases.
- PaaS is well suited to provide a **complete development environment** without the headache of maintaining all the development infrastructure.
- You focus on your **application code, data and access controls**. Depending on configuration, **some networking and application security settings are shared**.
- **Development framework**: developers build on built-in software components. **Scalability, high availability and multitenant capability** are included, which reduces the coding developers must do.
- **Analytics or business intelligence**: tools provided as a service let teams analyze and mine data, find insights and patterns, and predict outcomes.

| Provider manages | You manage | Shared (depends on configuration) |
|---|---|---|
| Physical infrastructure, security, internet | Application code | Some networking settings |
| Operating systems and middleware | Data | Some application security settings |
| Development tools, analytics services, runtimes | Access controls | — |
| OS and database licensing and patching | — | — |

> [!WARNING]
> **Exam traps**
>
> - In PaaS you **don't** license or patch the OS or database. That's the provider's job.
> - PaaS scenarios: **development framework** and **analytics/BI**. Lift-and-shift is IaaS.
> - Built-in **scalability, high availability and multitenancy** reduce the code developers write.

## Describe Software as a Service

📘 Microsoft Learn: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

SaaS is a **hotel room**. Everything is ready when you arrive. You can't knock down walls, but you don't fix the plumbing either. You still look after **your own luggage and room key**.

```mermaid
---
title: How much is left for you?
---
flowchart LR
    I["IaaS<br/>OS, middleware, apps, data"] -->|"hand over the OS<br/>and runtime"| P["PaaS<br/>apps, data"]
    P -->|"hand over the app too"| S["SaaS<br/>data, devices, accounts"]
    S --> E["Examples<br/>email, messaging,<br/>finance software"]
```

**Key facts**

- SaaS is the **most complete** cloud service model **from a product perspective**. You rent or use a **fully developed application**.
- Common examples: **email, financial software, messaging applications and connectivity software**.
- SaaS may be the **least flexible**, but it's the **easiest to get up and running** and needs the **least technical knowledge**.
- The provider manages **almost all of the application stack**: infrastructure, platform and application maintenance.
- You primarily manage your **data**, **identity and access settings**, and **device access posture**. SaaS has the **lowest operational overhead** for customers.
- Example: a team on a SaaS collaboration platform focuses on **user onboarding, access controls and data governance**, while the provider handles **infrastructure patching, application updates and availability**.
- Scenarios: **email and messaging**, **productivity applications**, **finance and expense tracking**.

|   | IaaS | PaaS | SaaS |
|---|---|---|---|
| Flexibility | Most | Middle | Least |
| Ease of getting started | Hardest | Middle | Easiest |
| Customer operational responsibility | Largest | Middle | Lowest |
| Typical scenarios | Lift-and-shift, dev/test | Dev framework, analytics/BI | Email, productivity, finance |

> [!WARNING]
> **Exam traps**
>
> - SaaS = **least flexible** but **easiest**, and needs the **least technical expertise**.
> - Even in SaaS you manage **data, identity and access, and device access**.
> - Application **updates and patching** in SaaS are the **provider's** job.

## Check yourself

- **Practice questions:** [lp1m3 on GitHub](../../practice/lp1m3.md), or [on the site](https://aryantripathi.dev/az-900/lp-1/describe-cloud-service-types/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 1](../cheatsheets/lp1.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
