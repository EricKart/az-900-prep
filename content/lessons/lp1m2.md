# LP1 · M2: Describe the benefits of using cloud services

> **Learning path 1:** Describe cloud concepts · **Skill area 1:** Describe cloud concepts (25–30%) · about 19 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-1/describe-benefits-use-cloud-services)

Why do organizations move to the cloud? This module turns the sales words (availability, scalability, reliability, predictability, security, governance, manageability) into precise meanings, because the exam asks you to tell them apart.

**In this lesson**

1. [Describe the benefits of high availability and scalability in the cloud](#describe-the-benefits-of-high-availability-and-scalability-in-the-cloud)
2. [Describe the benefits of reliability and predictability in the cloud](#describe-the-benefits-of-reliability-and-predictability-in-the-cloud)
3. [Describe the benefits of security and governance in the cloud](#describe-the-benefits-of-security-and-governance-in-the-cloud)
4. [Describe the benefits of manageability in the cloud](#describe-the-benefits-of-manageability-in-the-cloud)
5. [Describe sustainability considerations in the cloud](#describe-sustainability-considerations-in-the-cloud)

## Describe the benefits of high availability and scalability in the cloud

📘 Microsoft Learn: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

**High availability** is a shop that stays open even when one cashier is sick. **Scalability** is opening more counters when the queue gets long (horizontal), or giving one cashier a faster till (vertical).

```mermaid
---
title: Scaling up or scaling out?
---
flowchart TD
    L["Demand rises"] --> Q{"What do you change?"}
    Q -->|"Make one machine bigger"| V["Vertical scaling<br/>scale UP: more CPU or RAM"]
    Q -->|"Add more machines"| H["Horizontal scaling<br/>scale OUT: more VMs or containers"]
    V --> D["Demand falls:<br/>scale DOWN"]
    H --> I["Demand falls:<br/>scale IN"]
```

**Key facts**

- Two of the biggest considerations for a cloud app are **uptime (availability)** and the **ability to handle demand (scale)**.
- **High availability** focuses on ensuring **maximum availability, regardless of disruptions or events**.
- Azure is a highly available cloud environment with **uptime guarantees that depend on the service**. These guarantees are part of the **service-level agreements (SLAs)**.
- **Scalability** is the ability to **adjust resources to meet demand**. When peak traffic overwhelms your systems, you add resources.
- Scalability also means **you aren't overpaying**. Because the cloud is consumption-based, you reduce resources (and costs) when demand drops.
- **Vertical scaling** changes the **capabilities** of a resource: scale **up** by adding CPUs or RAM to a VM, scale **down** by lowering them if you over-specified.
- **Horizontal scaling** changes the **number** of resources: scale **out** by adding VMs or containers, scale **in** by removing them. It can be **automatic or manual**.

|   | Vertical scaling | Horizontal scaling |
|---|---|---|
| What changes | Capabilities of a resource (CPU, RAM) | Number of resources (VMs, containers) |
| Growing | Scale up | Scale out |
| Shrinking | Scale down | Scale in |
| Example | 2 vCPU VM → 8 vCPU VM | 3 VMs → 10 VMs during a sale |

> [!WARNING]
> **Exam traps**
>
> - Up/down = **vertical** (bigger or smaller). Out/in = **horizontal** (more or fewer).
> - Uptime guarantees are in the **SLA** and **depend on the service**. There isn't one SLA number for all of Azure.
> - Scalability isn't only about growing. Scaling down or in to **cut costs** is part of the benefit.

## Describe the benefits of reliability and predictability in the cloud

📘 Microsoft Learn: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

**Reliability** is a bus company with depots in many cities: if one depot floods, buses from others keep running. **Predictability** is knowing roughly how many buses you'll need and what the fuel bill will be next month.

```mermaid
---
title: Reliability or predictability?
---
flowchart TD
    Q{"What is the worry?"}
    Q -->|"What if something fails?"| R["Reliability<br/>recover and keep working"]
    R --> R1["Deploy to several regions"]
    Q -->|"Will it stay fast?"| P["Performance predictability"]
    P --> P1["Autoscaling,<br/>load balancing,<br/>high availability"]
    Q -->|"What will it cost?"| C["Cost predictability"]
    C --> C1["Track usage live,<br/>estimate with the<br/>pricing calculator"]
```

**Key facts**

- **Reliability** is the ability of a system to **recover from failures and continue to function**. It's one of the pillars of the **Microsoft Azure Well-Architected Framework**.
- The cloud's **decentralized design** naturally supports reliable, resilient infrastructure. You can deploy resources in **regions around the world**, so if one region has a catastrophic event, **other regions keep running**.
- You can design apps to use this reliability automatically. In some cases the cloud environment **shifts to a different region for you**, with no action needed.
- **Predictability** can focus on **performance** or **cost**. Both are heavily influenced by the **Azure Well-Architected Framework**.
- **Performance predictability**: predicting the resources needed for a good customer experience. **Autoscaling, load balancing and high availability** support it. Autoscaling adds resources for demand and scales back after. Load balancing redirects overload to less stressed areas.
- **Cost predictability**: predicting or forecasting cloud spend. You can **track resource use in real time**, monitor for efficiency, and **apply data analytics** to find patterns and trends.
- You can use the **Azure Pricing Calculator** to estimate potential cloud spend.

| Benefit | Question it answers | Supported by |
|---|---|---|
| Reliability | Will it recover from failures and keep working? | Decentralized design, many regions, automatic region shift |
| Performance predictability | Will customers get a good experience? | Autoscaling, load balancing, high availability |
| Cost predictability | What will we spend? | Real-time usage tracking, monitoring, analytics, Pricing Calculator |

> [!WARNING]
> **Exam traps**
>
> - Reliability = **recover from failure and keep functioning**. It's a Well-Architected Framework pillar.
> - **Load balancing** and **autoscaling** are listed under **performance** predictability, not cost.
> - The **Pricing Calculator** and **analytics on usage** support **cost** predictability.

## Describe the benefits of security and governance in the cloud

📘 Microsoft Learn: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

Governance is like a **building code**: templates make sure every new house meets the rules, and inspectors (auditing) flag houses that don't. Security is choosing how much of the house **you** want to look after yourself.

```mermaid
---
title: Governance and security in the cloud
---
flowchart LR
    T["Templates<br/>set the standard"] --> D["Every deployment<br/>meets it"]
    D --> A["Cloud-based auditing<br/>flags what drifts"]
    A --> F["Mitigation<br/>bring it back in line"]
    F --> D
    C["How much control<br/>do you want?"] --> I["IaaS<br/>you patch the OS"]
    C --> P["PaaS or SaaS<br/>patching is automatic"]
```

**Key facts**

- Whether you deploy **IaaS or SaaS**, cloud features support **governance and compliance**.
- **Templates** help ensure deployed resources meet your **technical standards and regulatory requirements**. As standards change, you can **update resources at scale**.
- **Cloud-based auditing** flags resources that are **out of compliance with your baseline** and provides **mitigation strategies**.
- Depending on your operating model, **software patches and updates may be applied automatically**, which helps both governance and security.
- For **maximum control of security**, choose **IaaS**: physical resources are provided, but **you manage the OS and installed software, including patches and maintenance**.
- If you want **patches and maintenance taken care of automatically**, **PaaS or SaaS** may be the best strategies.
- Cloud providers are typically well suited to handle **distributed denial of service (DDoS) attacks**, making your network more robust and secure.
- Establishing a **good governance footprint early** keeps your cloud footprint updated, secure and well managed.

| If you want… | Choose |
|---|---|
| Maximum control of security (you manage OS, software, patches) | IaaS |
| Patches and maintenance handled automatically | PaaS or SaaS |
| Resources that meet standards from the start | Templates |
| To find resources that drift from your baseline | Cloud-based auditing |

> [!WARNING]
> **Exam traps**
>
> - Maximum **control** = **IaaS**. Automatic **patching** = **PaaS/SaaS**.
> - Auditing **flags** out-of-compliance resources and **suggests mitigations**. Templates **deploy to a standard**.
> - DDoS: cloud providers are **typically well suited** to handle these attacks.

## Describe the benefits of manageability in the cloud

📘 Microsoft Learn: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

**Management OF the cloud** is what the cloud does for your resources (scales them, replaces broken ones, alerts you). **Management IN the cloud** is the steering wheel you use to drive it: portal, command line, APIs, PowerShell.

```mermaid
---
title: Management OF or IN the cloud?
---
flowchart TD
    Q{"What is being described?"}
    Q -->|"What Azure does to<br/>your resources"| O["Management OF the cloud"]
    O --> O1["Autoscale"]
    O --> O2["Deploy from a template"]
    O --> O3["Replace failing resources"]
    O --> O4["Alerts from metrics"]
    Q -->|"How you reach<br/>and control them"| I["Management IN the cloud"]
    I --> I1["Web portal"]
    I --> I2["Command line"]
    I --> I3["APIs"]
    I --> I4["PowerShell"]
```

**Key facts**

- Learn describes **two types of manageability**: management **of** the cloud and management **in** the cloud.
- **Management of the cloud** means managing your cloud resources. You can **automatically scale** resources based on need, **deploy from a preconfigured template** (no manual configuration), **monitor health and automatically replace failing resources**, and get **automatic alerts based on configured metrics**.
- **Management in the cloud** means **how** you manage your environment and resources: through a **web portal**, a **command line interface**, **APIs** or **PowerShell**.
- Example: an operations team deploys from templates, monitors health in the portal and automates recurring tasks with CLI or PowerShell scripts. This **reduces manual effort** and keeps **configurations consistent**.

| Management OF the cloud (what you can do) | Management IN the cloud (how you do it) |
|---|---|
| Automatically scale based on need | Web portal |
| Deploy from preconfigured templates | Command line interface (CLI) |
| Monitor health, auto-replace failing resources | APIs |
| Automatic alerts on configured metrics | PowerShell |

> [!WARNING]
> **Exam traps**
>
> - **OF** = what happens to resources (scale, template, self-heal, alerts). **IN** = the tools (portal, CLI, APIs, PowerShell).
> - Templates remove the need for **manual configuration**.

## Describe sustainability considerations in the cloud

📘 Microsoft Learn: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

Sustainability in the cloud is like **switching off the lights when you leave a room**. The building may be efficient, but you save energy only if you **right-size, switch off what you don't use, and keep checking**.

```mermaid
---
title: Where less waste comes from
---
flowchart LR
    M["Measure<br/>cost and carbon data"] --> F["Find idle or<br/>oversized resources"]
    F --> R["Right-size, autoscale<br/>or switch off"]
    R --> L["Less energy<br/>and a smaller bill"]
    L --> M
```

**Key facts**

- Cloud computing can support sustainability goals **when teams actively optimize** how resources are deployed and used.
- Cloud providers operate at **large scale**, which can **improve resource utilization** compared to many isolated on-premises environments.
- In Azure, you can **reduce waste by matching deployed resources to actual demand**.
- Practices that support sustainability and cost efficiency: **scale resources down when demand decreases**; **turn off or deallocate resources not in use**; **choose efficient services and configurations to reduce overprovisioning**; **use governance and monitoring to track usage trends** and optimize over time.
- Learn's example: a **development environment** used only in business hours is **automatically shut down overnight and on weekends**. This reduces unnecessary consumption while still meeting team needs.
- At a fundamentals level, sustainability is tied to good habits: **right-size, automate, monitor and continuously optimize**.

| Practice | What it looks like |
|---|---|
| Right-size | Choose efficient services and configurations; avoid overprovisioning |
| Automate | Shut down dev/test environments overnight and at weekends |
| Monitor | Use governance and monitoring to track usage trends |
| Continuously optimize | Scale down when demand falls; deallocate idle resources |

> [!WARNING]
> **Exam traps**
>
> - The cloud isn't automatically sustainable. Learn says it helps **when teams actively optimize**.
> - Sustainability practices also improve **cost efficiency**. The same habits save money.
> - Remember the habits: **right-size, automate, monitor, continuously optimize**.

## Check yourself

- **Practice questions:** [lp1m2 on GitHub](../../practice/lp1m2.md), or [on the site](https://aryantripathi.dev/az-900/lp-1/describe-benefits-use-cloud-services/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 1](../cheatsheets/lp1.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
