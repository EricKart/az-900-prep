# LP1 · M1: Describe cloud computing

> **Learning path 1:** Describe cloud concepts · **Skill area 1:** Describe cloud concepts (25–30%) · about 24 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-1/describe-cloud-compute)

Everything in AZ-900 builds on a few ideas: what cloud computing is, who looks after what, where the cloud can live, and how you pay for it. Get these right and many exam questions answer themselves.

**In this lesson**

1. [What is cloud computing](#what-is-cloud-computing)
2. [Describe the shared responsibility model](#describe-the-shared-responsibility-model)
3. [Define cloud models](#define-cloud-models)
4. [Describe the consumption-based model](#describe-the-consumption-based-model)

## What is cloud computing

📘 Microsoft Learn: [What is cloud computing](https://learn.microsoft.com/en-us/training/modules/describe-cloud-compute/3-what-cloud-compute)

Cloud computing is like using electricity from the grid instead of building your own power plant. You plug in over the **internet**, use as much as you need, and stop when you are done.

```mermaid
---
title: What the cloud provider gives you
---
flowchart LR
    P["Cloud provider<br/>runs the datacenters"] --> C["Compute<br/>VMs, containers, functions"]
    P --> S["Storage"]
    P --> N["Networking"]
    P --> M["More services<br/>AI, IoT, analytics"]
    C --> I["Delivered over<br/>the internet"]
    S --> I
    N --> I
    M --> I
    I --> Y["You use what you need<br/>and pay for that"]
```

**Key facts**

- Cloud computing is the **delivery of computing services over the internet**.
- Those services include common IT infrastructure such as **virtual machines, storage, databases and networking**. The cloud also adds newer offerings such as **Internet of Things (IoT), machine learning (ML) and artificial intelligence (AI)**.
- Because services come over the internet, the cloud **isn't constrained by physical infrastructure** the way a traditional datacenter is. To grow fast, you don't wait to build a new datacenter. You expand your IT footprint in the cloud.
- Learn's example: a retail team expecting a **seasonal launch** deploys extra compute for the launch period and **scales down afterward**, instead of buying servers months in advance. Spending follows **actual demand**.
- At a fundamentals level, the cloud changes infrastructure planning **from long procurement cycles to on-demand provisioning**. Teams can test faster, recover faster and adapt capacity as requirements change.
- Cloud platforms offer **global reach**. You can place services closer to users and design for regional resilience **without building multiple physical datacenters**.

|   | Traditional datacenter | Cloud computing |
|---|---|---|
| How you get capacity | Buy, ship, install hardware (procurement cycles) | Provision on demand over the internet |
| Growing fast | Wait to build or extend a datacenter | Expand the IT footprint right away |
| After a traffic peak | Extra servers sit idle | Scale down and stop paying for it |
| Reaching users far away | Build more physical sites | Deploy closer to users in the provider's regions |
| Service catalog | Mostly servers, storage, network | Also IoT, machine learning and AI |

> [!WARNING]
> **Exam traps**
>
> - The definition keyword is **“over the internet”**. Cloud computing isn't “hardware you buy and run yourself”.
> - The cloud isn't only VMs and storage. Learn says it **expands** the traditional offerings to include **IoT, ML and AI**.
> - Global reach means services **close to users** and **regional resilience** without you building the physical datacenters.

## Describe the shared responsibility model

📘 Microsoft Learn: [Describe the shared responsibility model](https://learn.microsoft.com/en-us/training/modules/describe-cloud-compute/4-describe-shared-responsibility-model)

Think of renting. In your **own house** you fix everything. In a **furnished flat** the landlord handles the building and furniture. In a **hotel** almost everything is done for you. But in all three, **your belongings and who you give your key to** are still your job.

<!-- widget: SharedResponsibility -->

```mermaid
---
title: Who is responsible?
---
flowchart TD
    Q{"Which part<br/>are we talking about?"}
    Q -->|"Data, devices, accounts"| Y["Always YOU<br/>in every service type"]
    Q -->|"Physical hosts, network, datacenter"| M["Always the PROVIDER<br/>in every cloud service type"]
    Q -->|"Operating system, network controls,<br/>applications, identity"| D{"Depends on the<br/>service type"}
    D --> I["IaaS: mostly you"]
    D --> P["PaaS: shared"]
    D --> S["SaaS: mostly the provider"]
```

**Key facts**

- In an **on-premises datacenter**, you're responsible for everything: physical space, security, servers, patches and versions.
- In the cloud, responsibilities are **shared** between the cloud provider and the consumer.
- The provider handles **physical security, power, cooling and network connectivity**. The consumer isn't in the datacenter, so these can't be theirs.
- The consumer is responsible for the **data and information** stored in the cloud and for **access security** (giving access only to those who need it).
- **You always own**: information and data, devices allowed to connect (phones, computers), and accounts and identities.
- **The provider always owns**: the physical datacenter, physical network and physical hosts.
- **Depends on the service type**: operating systems, network controls, applications, and identity and access.
- **IaaS** puts the most responsibility on the consumer. **SaaS** puts the most on the provider. **PaaS** is the middle ground.
- Learn's database example: with a **cloud SQL database**, the provider maintains the database and you're responsible for the data. With **SQL installed on your own VM**, you also patch and update the database.
- Identity and access is **shared in PaaS and SaaS**: you manage your users, roles and policies, and the provider runs the authentication platform (such as Microsoft Entra ID).

| Layer | IaaS | PaaS | SaaS |
|---|---|---|---|
| Information and data | You | You | You |
| Devices (phones, PCs) | You | You | You |
| Accounts and identities | You | You | You |
| Identity and access | You | Shared | Shared |
| Applications | You | Shared | Provider |
| Network controls | You | Shared | Provider |
| Operating system | You | Provider | Provider |
| Physical hosts, network, datacenter | Provider | Provider | Provider |

> [!WARNING]
> **Exam traps**
>
> - No matter the model, **data, devices, and accounts/identities stay with you**. Even in SaaS.
> - Physical security, power, cooling, hosts and the physical network are **always the provider's**.
> - SQL on **your own VM** means **you** patch SQL. A **cloud SQL database** means the provider maintains the database, but the data is still yours.
> - Most customer responsibility: **IaaS**. Least: **SaaS**. Don't flip them.

## Define cloud models

📘 Microsoft Learn: [Define cloud models](https://learn.microsoft.com/en-us/training/modules/describe-cloud-compute/5-define-cloud-models)

A **private cloud** is your own car: full control, but you pay for it and maintain it. The **public cloud** is a taxi service anyone can use: pay per ride, no maintenance. **Hybrid** is owning a car **and** taking taxis when you need extra seats. **Multicloud** is using two different taxi companies.

```mermaid
---
title: Which cloud model fits?
---
flowchart TD
    Q{"What does the<br/>company need?"}
    Q -->|"Hardware used by one<br/>organization only"| P["Private cloud<br/>full control, you pay for it"]
    Q -->|"No hardware to buy,<br/>pay for what you use"| U["Public cloud<br/>run by a provider"]
    Q -->|"Keep some systems private,<br/>use public cloud for the rest"| H["Hybrid cloud<br/>private and public connected"]
    Q -->|"Two or more<br/>public cloud providers"| M["Multicloud<br/>you manage each one"]
```

**Key facts**

- Cloud models define the **deployment type** of cloud resources. The three main models are **private, public and hybrid**.
- **Private cloud**: used by a **single entity**. Much greater control, but **greater cost** and fewer of the public cloud's benefits. It can be hosted in your **own on-site datacenter** or in a **dedicated offsite datacenter**, even by a **third party**.
- **Public cloud**: built, controlled and maintained by a **third-party cloud provider**. **Anyone** who wants to buy cloud services can use it. General public availability is the key difference from private cloud.
- **Hybrid cloud**: uses **both public and private clouds in an interconnected environment**. A private cloud can **surge** into the public cloud for temporary demand. It can add a layer of security because you choose which services stay private.
- **Multicloud**: you use **multiple public cloud providers**, for example using different features from different providers, or while migrating from one provider to another. You manage resources and security in both.
- **Azure Arc** is a set of technologies that helps manage your cloud environment, whether it's public on Azure, private in your datacenter, hybrid, or multicloud.
- **Azure VMware Solution** lets you run your **VMware workloads in Azure**, with seamless integration and scalability. It's useful if you're already using VMware in a private cloud and want to move to a public or hybrid cloud.

| Public cloud | Private cloud | Hybrid cloud |
|---|---|---|
| No capital expenditures to scale up | Complete control over resources and security | Provides the most flexibility |
| Apps can be quickly provisioned and deprovisioned | Data isn't collocated with other tenants' data | You determine where to run your applications |
| You pay only for what you use | Hardware must be purchased for startup and maintenance | You control security, compliance or legal requirements |
| You don't have complete control over resources and security | You're responsible for hardware maintenance and updates | — |

> [!WARNING]
> **Exam traps**
>
> - A private cloud can be hosted **by a third party** in an offsite datacenter. It's private because it's used by **one organization**, not because of where it is.
> - **Hybrid** = public + private connected. **Multicloud** = two or more **public** providers. Don't mix them up.
> - “Most flexibility” is the **hybrid** cloud's line in Learn's table. “Complete control” is **private**. “No CapEx to scale up” is **public**.
> - Azure Arc manages environments of every model. **Azure VMware Solution** runs VMware workloads in Azure.

## Describe the consumption-based model

📘 Microsoft Learn: [Describe the consumption-based model](https://learn.microsoft.com/en-us/training/modules/describe-cloud-compute/6-describe-consumption-based-model)

Buying a car is **CapEx**: a big payment up front, whether you drive it or not. Taking a cab is **OpEx**: you pay per ride, only when you travel. The cloud works like the cab.

```mermaid
---
title: CapEx or OpEx?
---
flowchart LR
    Q{"How do you pay?"}
    Q -->|"Up front, for things you own"| C["CapEx<br/>servers, building, network gear"]
    C --> CR["You guess capacity:<br/>too much is idle,<br/>too little is slow"]
    Q -->|"As you go, for what you use"| O["OpEx<br/>consumption-based cloud"]
    O --> OR["You follow demand:<br/>add at peaks,<br/>release afterwards"]
```

**Key facts**

- Cloud computing operates on a **consumption-based model**: you pay for the IT resources you use, and nothing more. You **rent** compute and storage and **release** them when you're done.
- **CapEx (capital expenditure)** is up-front spending on physical infrastructure such as servers, network hardware and datacenter space.
- **OpEx (operational expenditure)** is ongoing spending on services over time. Because you pay for cloud services as you consume them, **cloud computing is an operational expense**.
- Benefits of the consumption-based model: **no upfront costs** for hardware or datacenter infrastructure; **no need to buy and manage capacity that may go underused**; **add resources when demand increases**; **release resources when demand decreases**.
- **Traditional capacity planning**: you estimate needs in advance. Overestimate, and you pay for idle infrastructure. Underestimate, and applications suffer degraded performance. Fixing it means ordering and installing hardware, power and cooling.
- **Cloud capacity**: you adjust resources to match **actual demand**. Scale out during peaks and scale back in when traffic drops. You don't pay for idle capacity.
- Cloud providers use **pay-as-you-go pricing**. It helps you plan and manage operating costs, run infrastructure more efficiently and scale as workload needs change.
- The provider maintains the **underlying infrastructure (power, cooling, hardware, networking)**, so you can focus on business problems and new capabilities.

|   | CapEx | OpEx |
|---|---|---|
| What it is | Up-front spending on physical infrastructure | Ongoing spending on services over time |
| Examples | Servers, network hardware, datacenter space | Monthly cloud bill for what you used |
| When you pay | Before you use it | As you consume it |
| Cloud computing is… | — | ✔ an operational expense |

> [!WARNING]
> **Exam traps**
>
> - Cloud = **OpEx**. Buying servers = **CapEx**.
> - Over-estimating capacity on-premises means **idle, wasted spend**. Under-estimating means **degraded performance**.
> - Pay-as-you-go doesn't mean “no planning”. Learn says it helps you **plan and manage operating costs**.

## Check yourself

- **Practice questions:** [lp1m1 on GitHub](../../practice/lp1m1.md), or [on the site](https://aryantripathi.dev/az-900/lp-1/describe-cloud-compute/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 1](../cheatsheets/lp1.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
