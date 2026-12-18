# LP2 · M1: Describe the core architectural components of Azure

> **Learning path 2:** Describe Azure architecture and services · **Skill area 2:** Describe Azure architecture and services (35–40%) · about 28 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-2/describe-core-architectural-components-of-azure)

Before any service makes sense, you need the map: datacenters, zones and regions on the physical side, and resources, resource groups, subscriptions and management groups on the logical side.

**In this lesson**

1. [What is Microsoft Azure](#what-is-microsoft-azure)
2. [Get started with Azure accounts](#get-started-with-azure-accounts)
3. [Describe Azure physical infrastructure](#describe-azure-physical-infrastructure)
4. [Describe Azure management infrastructure](#describe-azure-management-infrastructure)

## What is Microsoft Azure

📘 Microsoft Learn: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

Azure is a **huge toolbox you rent**. Some people start by moving their old machines into it (VMs). Over time they swap tools for smarter ones: managed databases, autoscaling web apps, AI services.

```mermaid
---
title: From moving to building new
---
flowchart LR
    A["Existing apps"] -->|"move first"| V["Run them on VMs"]
    V -->|"then go further"| M["Modernize<br/>managed services"]
    M --> N["New kinds of apps<br/>AI, machine learning,<br/>data at scale"]
```

**Key facts**

- Azure is a **continually expanding set of cloud services** that help you meet current and future IT challenges. You can build, manage and deploy apps on a **massive global network** using your favorite tools and frameworks.
- Azure provides **hundreds of services**, from running existing apps on **virtual machines** to new paradigms such as **intelligent bots and generative AI**.
- Service categories include Compute, Networking, Storage, Databases, AI + ML, Identity + Security, DevOps + Management, IoT, Analytics and Integration.
- Many teams **start by moving existing apps to VMs** in Azure. That's a good start, but the cloud is much more than a different place to run VMs.
- As skills grow, you can **modernize one workload at a time**: from manually managed servers to **managed databases**, **autoscaling web apps** or **event-driven services**.
- Example: an internal app with seasonal spikes can run on VMs or managed app services, store data in managed databases, be monitored from a **centralized dashboard**, and **scale up or out** then back.
- **Azure AI services** and **Azure OpenAI Service** add language, vision, speech and generative AI capabilities. Azure also provides **Azure Machine Learning**, **IoT services** and storage that **grows dynamically** for massive data.

> [!WARNING]
> **Exam traps**
>
> - Moving apps to VMs is a **good start**, not the end goal. Learn encourages **modernizing one workload at a time**.
> - Language, vision, speech and generative AI capabilities come from **Azure AI services** and **Azure OpenAI Service**.

## Get started with Azure accounts

📘 Microsoft Learn: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

An Azure **account** is your membership card. A **subscription** is a tab you open with it to pay for things. One card can open several tabs: one for dev, one for test, one for production.

```mermaid
---
title: From sign-up to your first resource
---
flowchart LR
    A["Azure account<br/>your identity"] --> S["Subscription<br/>created with the account"]
    S --> S2["Extra subscriptions<br/>dev, test, production"]
    S --> G["Resource group"]
    G --> R["Resources<br/>VM, database, storage"]
```

**Key facts**

- To create and use Azure services, you need an **Azure subscription**. When you create an **Azure account**, a subscription is created for you. You can then create **additional subscriptions**, for example separate ones for **development, testing and production**.
- You can buy Azure access **directly from Microsoft** (Azure website or a Microsoft representative) or through a **Microsoft partner**. **Cloud Solution Provider (CSP)** partners offer complete managed-cloud solutions.
- **Azure free account**: free access to popular products for **12 months**, a **credit for the first 30 days**, and access to **more than 65 services that are always free**.
- To sign up for the free account you need a **phone number, a credit card, and a Microsoft or GitHub account**. The card is used for **identity verification only**. You aren't charged until you **upgrade to a paid subscription**.
- **Azure free student account**: free access to certain services for **12 months**, a **credit to use in the first 12 months** (**$100**), and free access to certain **developer tools**. You can sign up **without a credit card**.
- When practicing, **monitor usage and remove resources you no longer need** to avoid unexpected costs.

|   | Azure free account | Azure free student account |
|---|---|---|
| Free products | Popular products for 12 months | Certain services for 12 months |
| Credit | For the first 30 days | $100, usable in the first 12 months |
| Extras | 65+ always-free services | Free developer tools |
| Credit card | Needed (identity verification only) | Not needed |

> [!WARNING]
> **Exam traps**
>
> - Free account credit lasts **30 days**. Student credit ($100) lasts **12 months**.
> - The credit card on the free account is for **identity verification**. No charge until you upgrade.
> - The student account **doesn't need a credit card**.
> - One account can have **many subscriptions**.
> - Heads-up: the Azure accounts unit (LP2) says the free account has **more than 65** always-free services, while the cost-management unit (LP3) says **more than 25** always-free products. Learn quotes both. The exam is far more likely to test **12 months / 30 days / credit card for verification** than the exact number.

## Describe Azure physical infrastructure

📘 Microsoft Learn: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

### Datacenters, regions and availability zones

A **region** is a city. **Availability zones** are separate buildings in that city, each with its own power and cooling, linked by fast private roads. If one building loses power, the others keep working.

```mermaid
---
title: How many zones and regions survive?
---
flowchart TD
    D["Datacenter<br/>own power, cooling, network"] --> Z["Availability zone<br/>one or more datacenters"]
    Z --> R["Region<br/>3 or more zones<br/>where zones are supported"]
    R --> P["Region pair<br/>same geography,<br/>usually 300+ miles apart"]
    Z -.->|"protects from"| F1["A datacenter failure"]
    P -.->|"protects from"| F2["A region-wide event"]
```

**Key facts**

- Azure's core architecture has two groupings: **physical infrastructure** and **management infrastructure**.
- Physical infrastructure starts with **datacenters**: servers in racks with dedicated **power, cooling and networking**. You **don't interact with individual datacenters**. They're grouped into **regions** and **availability zones**.
- A **region** is a geographical area with **at least one, but potentially multiple datacenters** nearby, networked with a **low-latency network**. You often choose the region when deploying a resource.
- Some services or VM features are **available only in certain regions**, such as specific VM sizes or storage types. Some **global services** don't need a region: **Microsoft Entra ID, Azure Traffic Manager and Azure DNS**.
- **Availability zones** are **physically separate datacenters within a region**. Each zone has one or more datacenters with **independent power, cooling and networking**. A zone is an **isolation boundary**: if one goes down, the others keep working. Zones connect through **high-speed, private fiber-optic networks**.
- A **minimum of three** zones exist in every zone-enabled region. **Not all regions support availability zones.**
- Spread workloads across zones: place resources in one zone and replicate to others. There **could be a cost** to duplicating services and transferring data between zones.
- **Zonal services**: you pin the resource to a zone (VMs, managed disks, IP addresses). **Zone-redundant services**: the platform replicates automatically across zones (zone-redundant storage, SQL Database). **Non-regional services**: always available from Azure geographies, resilient to zone-wide and region-wide outages.

| Category | Who places it | Examples |
|---|---|---|
| Zonal | You pin the resource to a specific zone | VMs, managed disks, IP addresses |
| Zone-redundant | The platform replicates across zones automatically | Zone-redundant storage, SQL Database |
| Non-regional | Always available from Azure geographies | Resilient to zone-wide and region-wide outages |

> [!WARNING]
> **Exam traps**
>
> - Zone-enabled regions have **at least three** zones, but **not every region** has zones.
> - A zone is **one or more datacenters**, not a single server rack.
> - **Zonal** = you pick the zone. **Zone-redundant** = Azure replicates for you.
> - Entra ID, Traffic Manager and Azure DNS are **global**. You don't pick a region for them.

### Region pairs and sovereign regions

A **region pair** is two cities in the same country, far apart, that agree to back each other up. A **sovereign region** is a separate, walled-off copy of Azure for governments or for China.

**Key facts**

- An event can be so large that it affects **multiple zones in one region**. For more resilience, Azure has **region pairs**.
- Most regions are paired with another region in the **same geography** (such as US, Europe or Asia) **at least 300 miles away**. If one region in a pair is hit by a disaster, services **automatically fail over** to the other.
- **Not all Azure services** automatically replicate data or fail back. In those cases, **recovery and replication must be configured by the customer**.
- Examples: **West US ↔ East US**, **Southeast Asia ↔ East Asia**.
- Advantages: in an extensive outage, **one region of every pair is prioritized** for restoration; **planned updates roll out to one region of a pair at a time**; **data stays in the same geography** as its pair (except **Brazil South**) for residency and compliance.
- Most pairs are **bidirectional**. Some, such as **Brazil South**, are **one-directional**: Brazil South's secondary is **South Central US**, but South Central US's secondary isn't Brazil South. Brazil South is paired with a region **outside its geography**.
- Some regions (such as **Italy North, Poland Central and Israel Central**) have **no traditional pair**. They rely on **availability zones and geo-redundant storage**.
- **Sovereign regions** are instances of Azure **isolated from the main instance**, used for compliance or legal purposes.
- **US DoD Central, US Gov Virginia, US Gov Arizona**: physically and logically network-isolated for U.S. government agencies and partners, operated by **screened U.S. personnel**, with extra compliance certifications.
- **China East, China North**: available through a partnership between Microsoft and **21Vianet**. Microsoft **doesn't directly maintain** these datacenters.

> [!WARNING]
> **Exam traps**
>
> - Pairs are in the **same geography**, at least **300 miles** apart. **Brazil South** is the exception (paired outside its geography, one direction).
> - Automatic failover isn't universal. Some services need the **customer** to configure replication and recovery.
> - Planned updates go to **one region of a pair at a time**.
> - China regions are run with **21Vianet**. US Gov regions use **screened U.S. personnel**.

## Describe Azure management infrastructure

📘 Microsoft Learn: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

### Resources, resource groups and subscriptions

A **resource** is one item, like a VM. A **resource group** is the box you keep related items in. A **subscription** is the account that the box is billed to and that sets who may open it.

```mermaid
---
title: The management hierarchy
---
flowchart TD
    M["Management group<br/>up to 6 levels deep"] --> S1["Subscription: Production<br/>billing and access boundary"]
    M --> S2["Subscription: Development"]
    S1 --> G1["Resource group: web"]
    S1 --> G2["Resource group: data"]
    G1 --> R1["Web app"]
    G1 --> R2["Public IP address"]
    G2 --> R3["SQL database"]
    M -.->|"policy and access<br/>flow down"| R1
```

**Key facts**

- A **resource** is the basic building block of Azure. Anything you create, provision or deploy is a resource: VMs, virtual networks, databases, Azure AI services.
- **Every resource must belong to exactly one resource group.** Some resources can be **moved** between groups, but a resource is associated with **one group at a time**.
- Resource groups **can't be nested** and **can't be renamed after creation**, so choose a clear naming convention.
- Actions on a resource group **affect all resources inside it**. **Deleting a group deletes everything in it.** Granting or denying access applies to all its resources.
- Examples: group a **temporary dev environment** so you can delete it all at once; use a **separate group per project** so each team sees only its own resources. There are **no hard rules** for structuring resource groups.
- **Subscriptions** are a unit of **management, billing and scale**. A subscription links to an **Azure account**, which is an identity in **Microsoft Entra ID** (or a directory Entra ID trusts).
- An account can have **multiple subscriptions**, but only one is required. Two subscription boundaries: **billing boundary** (separate billing reports and invoices per subscription) and **access control boundary** (access-management policies applied at subscription level).
- Create extra subscriptions to separate **environments** (sandbox, dev, test, prod), **team and workload boundaries**, or **billing**.

| Rule | Resource group |
|---|---|
| How many groups per resource? | Exactly one at a time (some resources can move) |
| Can groups be nested? | No |
| Can a group be renamed? | No, not after creation |
| Delete the group? | Deletes every resource in it |
| Grant access on the group? | Applies to all its resources |

> [!WARNING]
> **Exam traps**
>
> - Resource groups: **no nesting**, **no renaming**, **one group per resource**.
> - Subscription boundaries: **billing** (separate invoices) and **access control**.
> - Deleting a resource group **deletes everything inside**.

### Management groups and the hierarchy

Management groups are **folders for subscriptions**. Put a rule on a folder and every subscription, resource group and resource inside follows it, and the people below can't switch it off.

**Key facts**

- Order: **resources → resource groups → subscriptions → management groups**. Management groups sit **above subscriptions**.
- Apply governance conditions (access policies, compliance rules) to a management group, and **all subscriptions in it automatically inherit** them.
- Management groups can be **nested up to six levels deep** (not counting the root level or the subscription level).
- Every Microsoft Entra tenant has a single top-level **Tenant Root Group**. All management groups and subscriptions fold up to it, so you can apply policies globally.
- Example: a policy limiting VM locations to **US West** on a **Production** group is inherited by all subscriptions below. **The resource or subscription owner can't override it.**
- Example: **one Azure RBAC assignment** on a management group is inherited by all sub-management groups, subscriptions, resource groups and resources. No need to script RBAC across subscriptions.
- A single directory supports up to **10,000 management groups**. Each management group and subscription can have **only one parent**.

| Fact | Value |
|---|---|
| Position | Above subscriptions |
| Nesting depth | Up to 6 levels (excluding root and subscription level) |
| Top of the tree | One Tenant Root Group per Entra tenant |
| Max per directory | 10,000 management groups |
| Parents | Each management group and subscription has one parent |

> [!WARNING]
> **Exam traps**
>
> - **Management groups** can be nested (6 levels). **Resource groups** can't.
> - Inherited policies **can't be overridden** by subscription or resource owners.
> - **10,000** management groups per directory, **one parent** each.

## Check yourself

- **Practice questions:** [lp2m1 on GitHub](../../practice/lp2m1.md), or [on the site](https://aryantripathi.dev/az-900/lp-2/describe-core-architectural-components-of-azure/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Hands-on lab:** [lp2-storage](../../labs/lp2-storage/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
