# LP3 · M1: Describe cost management in Azure

> **Learning path 3:** Describe Azure management and governance · **Skill area 3:** Describe Azure management and governance (30–35%) · about 27 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-3/describe-cost-management-azure)

Cloud bills surprise people who don't know what drives them. You'll learn what affects cost, how to estimate it before you build, how to track it afterwards, and the ways to pay less.

**In this lesson**

1. [Describe factors that can affect costs in Azure](#describe-factors-that-can-affect-costs-in-azure)
2. [Explore the pricing calculator](#explore-the-pricing-calculator)
3. [Describe the Microsoft Cost Management tool](#describe-the-microsoft-cost-management-tool)
4. [Describe the purpose of tags](#describe-the-purpose-of-tags)
5. [Describe cost optimization options in Azure](#describe-cost-optimization-options-in-azure)

## Describe factors that can affect costs in Azure

📘 Microsoft Learn: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

### What affects cost: resource type, maintenance, geography

Think of Azure like a rented flat with metered electricity. **What** you rent (a big flat or a studio), **where** it is (Mumbai or a small town) and **whether you switch things off** when you leave all change the monthly bill.

```mermaid
---
title: What drives the bill
---
flowchart LR
    T["Resource type<br/>size, tier, settings"] --> B["Your monthly bill"]
    C["Consumption<br/>or a commitment"] --> B
    M["Maintenance<br/>forgotten resources cost"] --> B
    G["Geography<br/>prices differ by region"] --> B
    N["Network traffic<br/>outbound usually costs"] --> B
    S["Subscription type"] --> B
    K["Azure Marketplace<br/>vendor charges"] --> B
```

**Key facts**

- Azure is **consumption-based**: you rent compute, storage and networking when you need them and release them when you're done. Your costs **scale with actual usage**.
- Learn lists the cost factors as: **resource type, consumption, maintenance, geography, subscription type and Azure Marketplace**. Network traffic (bandwidth) is covered in the same unit as part of geography.
- **Resource type**: the type of resource, its **settings** and its **region** all change the price. Azure tracks how much of each resource you use and bills you for that usage.
- Storage account example: the price depends on the **type of data** (for example blob), **how fast you need to access it** (access tier), **how many copies** you keep (redundancy) and the **region**.
- Virtual machine example: the price depends on **OS or software licensing**, the **processor and number of cores**, the **attached storage** and the **network interface**. The same VM can cost differently in different regions.
- **Maintenance**: when you create a VM, Azure also creates **extra resources such as disks and networking**. Deleting the VM doesn't necessarily delete them, so **leftover resources keep costing money**. Resource groups help you keep related resources together and clean up.
- **Geography**: **power, labor, taxes and fees** differ by location, so the same resource can cost more or less depending on the region.

| Factor | What changes the price | Everyday example |
|---|---|---|
| Resource type | Which service, its size and settings | A 16-core VM costs more than a 2-core VM |
| Consumption | How much you use, and whether you commit up front | Running a VM 24×7 vs 8 hours a day |
| Maintenance | Resources you forget to delete | An orphaned disk left after a VM was deleted |
| Geography | Local power, labor, taxes and fees | Same VM, different price in two regions |
| Network traffic | Data leaving Azure, priced by billing zone | Users downloading files from your app |
| Subscription type | Free allowances included in some offers | Free trial: 12 months of free products |
| Azure Marketplace | Third-party vendor charges on top of Azure | A firewall appliance with its own license fee |

> [!WARNING]
> **Exam traps**
>
> - Deleting a VM **doesn't automatically delete everything** that was created with it. Leftover disks and network resources still cost money.
> - The **same resource** with the **same settings** can still cost **different amounts in different regions**.
> - Cost isn't just the VM size. **Licensing, storage, networking and region** are all part of the price.

### Network traffic, subscription type and Azure Marketplace

Data is like parcels. Parcels **coming into** the Azure warehouse are often free to receive. Parcels **leaving** the warehouse are charged, and the price depends on the delivery zone. A Marketplace purchase is like buying from a seller on an online marketplace: you pay the platform **and** the seller.

**Key facts**

- **Bandwidth** means data moving **in and out of Azure datacenters**.
- **Inbound** data (into Azure datacenters): **some inbound transfers are free**.
- **Outbound** data (leaving Azure datacenters): priced by **zone**. A billing zone is a **geographical grouping of Azure regions** used for data transfer pricing.
- **Billing zones are not availability zones.** Availability zones are separate datacenters inside a region for resiliency. Billing zones are groups of regions for pricing.
- Geography affects traffic cost too: it's **cheaper to move data within Europe** than from Europe to Asia or South America.
- **Subscription type**: some subscriptions include usage allowances. The **Azure free trial** gives **free products for 12 months**, **credit to spend in the first 30 days**, and access to **more than 25 always-free products** (based on resource and region availability).
- **Azure Marketplace**: buy Azure-based solutions from **third-party vendors**, such as a preconfigured web server, a VM with specialized software, or a managed backup solution.
- With Marketplace you may pay for **the Azure services you use and the vendor's services or expertise**. **Billing structures are set by the vendor.**
- All Marketplace solutions are **certified and compliant with Azure policies and standards**.

> [!WARNING]
> **Exam traps**
>
> - "Billing zone" and "availability zone" sound alike. They are **different things**: one is for pricing, the other for resiliency.
> - Outbound (egress) data is what usually costs money. Some **inbound** transfers are free.
> - Free trial: **12 months** of free products + **30 days** to use the credit + **25+** always-free products. Don't mix up 12 months and 30 days.
> - Heads-up: the cost factors unit (LP3) says **more than 25** always-free products, but the Azure accounts unit (LP2) says **more than 65**. Learn quotes both numbers, so focus on the 12-month and 30-day facts.
> - Marketplace prices are **set by the vendor**, not by Microsoft.

## Explore the pricing calculator

📘 Microsoft Learn: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

The pricing calculator is like a car configurator on a manufacturer's website. You pick the engine, colour and extras and see the price, but **no car is built and nothing is charged**. It's for planning, before you spend.

```mermaid
---
title: Estimate before you build
---
flowchart LR
    A["Choose the services"] --> B["Set region, tier,<br/>hours and redundancy"]
    B --> C["Read the estimate"]
    C --> D["Export, save or share it"]
    C -.->|"an estimate only"| E["Nothing is created,<br/>nothing is billed"]
```

**Key facts**

- The **pricing calculator** helps you **estimate potential Azure expenses**. You use it online and build out a configuration.
- You can estimate **individual resources**, **build out a whole solution**, or start from an **example scenario**.
- It estimates **compute, storage and associated network costs**, and accounts for storage options such as **storage type, access tier and redundancy**.
- It is for **information purposes only**. Prices are **estimates**. **Nothing is provisioned** when you add resources, and **you aren't charged**.
- Practical use: model an App Service plan, a managed database and storage, then **compare monthly estimates across regions, service tiers and redundancy options** before deploying.
- Teams often use the estimate as a **baseline for budget approval**, then revisit it when the architecture changes.
- The **Total Cost of Ownership (TCO) calculator has been retired**, according to the current Learn unit. Older study material compares the two calculators.

> [!WARNING]
> **Exam traps**
>
> - Pricing calculator = **before** you deploy (estimate). Cost Management = **after** you deploy (actual spend).
> - Adding a resource to the calculator **creates nothing** and **costs nothing**.
> - Learn's knowledge check: "Which tool helps estimate the cost of deploying Azure services before implementation?" → **Azure pricing calculator**, not Cost Analysis or Advisor.
> - If an older practice question mentions the TCO calculator, it compared on-premises costs with Azure. Current Learn says it's retired.

## Describe the Microsoft Cost Management tool

📘 Microsoft Learn: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

Cost Management is your banking app for Azure. **Cost analysis** is the spending breakdown ("where did my money go?"). A **budget** is the monthly limit you set. **Alerts** are the SMS you get when you hit 80% of it. With **automation**, it can even switch things off for you.

```mermaid
---
title: Which cost alert?
---
flowchart TD
    Q{"What should trigger it?"}
    Q -->|"Spending reaches<br/>your budget amount"| B["Budget alert<br/>cost or usage"]
    Q -->|"The prepaid Enterprise<br/>Agreement credit runs down"| C["Credit alert<br/>at 90% and 100%"]
    Q -->|"A department uses up<br/>its quota"| D["Department spending<br/>quota alert"]
    B --> A["Can start automation<br/>through an action group"]
```

**Key facts**

- Because resources can be created quickly (sometimes by accident), you might not notice them until the invoice arrives. **Cost Management** is a set of tools to **analyze, monitor and manage Azure costs**.
- It lets you **check resource costs**, **create alerts based on spend** and **create budgets** that can be used to **automate management of resources**.
- **Cost analysis**: a quick visual of your costs. View them by **billing cycle, region, resource** and more. Aggregate by **subscription, resource group or service**, and see **accumulated costs over time** to compare monthly, quarterly or yearly trends against a budget.
- Common tasks: spot a **sudden spend increase after a deployment**, find **idle resources** in non-production subscriptions, and check that **tags and budgets** are working.
- **Cost alerts** show all alert types in one place. There are **three types**: **budget alerts, credit alerts and department spending quota alerts**.
- **Budget alerts**: fire when spending reaches or exceeds a threshold you define. Create budgets in the **Azure portal** (defined by **cost**) or the **Azure Consumption API** (by cost **or usage**). Alerts appear in cost alerts and are **emailed to the budget's alert recipients**.
- **Credit alerts**: fire when your **Azure Prepayment** (formerly **monetary commitment**) is consumed. Prepayment is for **Enterprise Agreement (EA)** customers. Generated automatically at **90% and 100%** of the credit balance and emailed to **account owners**.
- **Department spending quota alerts**: for **EA** customers. Fire when department spending reaches a fixed threshold of the quota, for example **50% or 75%**. Emailed to **department owners**.
- **Budgets**: set a spending limit based on a **subscription, resource group, service type or other criteria**. You set a budget alert with it. Budgets can also **trigger automation that suspends or modifies resources**, for example shutting down non-production VMs.

| Alert type | Fires when | Who it's for | Who is emailed |
|---|---|---|---|
| Budget alert | Spending reaches a threshold you set (e.g. 80%) | Anyone who creates a budget | The budget's alert recipients |
| Credit alert | Azure Prepayment is used up: at 90% and 100% | Enterprise Agreement customers | Account owners |
| Department spending quota alert | A department reaches a fixed share of its quota (e.g. 50%, 75%) | Enterprise Agreement customers | Department owners |

> [!WARNING]
> **Exam traps**
>
> - A budget on its own **alerts**; it doesn't stop spending. Resources are suspended only if you **configure automation**.
> - Credit alerts and department spending quota alerts are for **Enterprise Agreement** customers.
> - Credit alerts are generated automatically at **90% and 100%**. Don't confuse this with your own budget thresholds.
> - In the portal, budgets are defined by **cost**. Defining them by **usage** needs the **Consumption API**.

## Describe the purpose of tags

📘 Microsoft Learn: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

Tags are **sticky notes** on your resources: "Owner: Priya", "CostCenter: 4410", "Environment: Prod". The sticky note on a folder **doesn't copy itself** onto the papers inside it. That's why Azure resources don't inherit tags from their resource group.

```mermaid
---
title: One tag, many uses
---
flowchart LR
    T["Tag<br/>name + value<br/>Environment = Production"] --> R["Resources, resource groups,<br/>subscriptions"]
    R --> C["Split the costs<br/>by team or project"]
    R --> O["Operations<br/>by criticality"]
    R --> S["Security<br/>by data class"]
    P["Azure Policy"] -->|"can require or add tags"| R
    R -.->|"not inherited<br/>by default"| X["Resources inside"]
```

**Key facts**

- Tags add **metadata** (extra information) to resources. Each tag is a **name and a value**, for example `Environment = Prod`. A resource can have **one or more** tags.
- Other ways to organize resources are **subscriptions** and **resource groups**. Tags add a flexible extra layer on top.
- **Resource management**: find and act on resources for a workload, environment, team or owner.
- **Cost management and optimization**: group resources to report on costs, allocate internal **cost centers**, track budgets and forecast costs.
- **Operations management**: group resources by how **critical** their availability is. This helps you formulate **SLAs** (uptime or performance guarantees).
- **Security**: classify data by security level, such as **public or confidential**.
- **Governance and regulatory compliance**: identify resources that must meet requirements such as **ISO 27001**, and enforce standards, for example requiring an owner or department tag.
- **Workload optimization and automation**: see every resource in a complex deployment, and use tools such as **Azure DevOps** to automate tasks on tagged resources.
- Manage tags with the **Azure portal, PowerShell, Azure CLI, ARM templates or the REST API**.
- Use **Azure Policy** to **enforce tagging rules**: require tags on new resources, or **reapply tags that were removed**.
- **Resources don't inherit tags** from subscriptions or resource groups. You can design different tagging schemes at each level.
- Example tags: **AppName, CostCenter, Owner, Environment, Impact**. A practical starter set is **Environment, Owner, CostCenter and Workload**. You don't have to put every tag on every resource.

> [!WARNING]
> **Exam traps**
>
> - Tags are **not inherited**. A tag on a resource group doesn't appear on the resources inside it unless you add it (for example with Azure Policy).
> - Tags organize and report. They **don't block or allow** anything by themselves. Enforcement comes from **Azure Policy**.
> - Learn's knowledge check: "stay organized and track usage based on metadata" → **Tags**.
> - Tags are free metadata. They **don't add cost**; they help you **report** on cost.

## Describe cost optimization options in Azure

📘 Microsoft Learn: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

Think of a mobile plan. **Pay-as-you-go** is prepaid top-up: flexible, but the most expensive per minute. A **Reservation** is a 1- or 3-year plan for one specific phone. A **savings plan** is a fixed monthly spend you can use on any eligible phone. **Spot** is a cheap standby seat on a flight that the airline can take back if a full-fare passenger shows up.

```mermaid
---
title: Which saving fits?
---
flowchart TD
    Q{"How does the<br/>workload behave?"}
    Q -->|"Unpredictable or short"| P["Pay-as-you-go"]
    Q -->|"Steady, same resources<br/>for 1 or 3 years"| R["Reservation"]
    Q -->|"Steady spend, but the<br/>compute type changes"| S["Savings plan<br/>for compute"]
    Q -->|"Can be interrupted<br/>at any time"| V["Spot Virtual Machines"]
```

**Key facts**

- **Pay-as-you-go**: you pay for the resources you use during a billing cycle. Use more, pay more; use less, pay less. It gives **maximum flexibility**.
- **Reservations**: you **commit to specific resources for one or three years** to reduce cost. They can apply to services such as **virtual machines, databases and storage**. Best for **predictable, steady** workloads.
- **Azure savings plan for compute**: instead of committing to a specific VM type, you commit to an **hourly spend amount** on eligible compute services for **one or three years**. Azure **automatically applies the best available price** as you use compute.
- **Azure Spot Virtual Machines**: use **unused Azure capacity at lower prices**. Azure can **evict** them when it needs the capacity back, so they suit workloads that can handle interruptions, such as **batch data processing**.
- Rule of thumb: **steady and known** → Reservation. **Steady spend, but VM types change** → savings plan. **Can be interrupted** → Spot. **Unpredictable or short-term** → pay-as-you-go.

| Option | You commit to | Best for | Watch out |
|---|---|---|---|
| Pay-as-you-go | Nothing | Unpredictable, short-term or new workloads | Highest rate per unit |
| Reservation | Specific resources for 1 or 3 years | Steady workloads you know you'll keep | Less flexible if needs change |
| Savings plan for compute | An hourly spend amount for 1 or 3 years | Steady compute spend when VM types or services change | Commitment to spend, not to a VM |
| Spot VMs | Nothing (uses spare capacity) | Interruptible jobs, such as batch processing | Can be evicted when Azure needs capacity |

> [!WARNING]
> **Exam traps**
>
> - Reservation and savings plan terms are **one or three years**, not monthly.
> - Reservation = commit to **specific resources**. Savings plan = commit to an **hourly spend** and keep flexibility in which compute you use.
> - Spot VMs are cheapest but **can be evicted**. Never pick Spot for a workload that can't tolerate interruptions.
> - Learn's knowledge check: interruptible workload at the lowest possible compute cost → **Spot Virtual Machines**.

## Check yourself

- **Practice questions:** [lp3m1 on GitHub](../../practice/lp3m1.md), or [on the site](https://aryantripathi.dev/az-900/lp-3/describe-cost-management-azure/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 3](../cheatsheets/lp3.md)
- **Hands-on lab:** [lp3-govern-and-deploy](../../labs/lp3-govern-and-deploy/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
