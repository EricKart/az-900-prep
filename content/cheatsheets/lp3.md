# LP3 cheat sheet: Describe Azure management and governance

> Skill area 3 (30–35% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-3)

## Which one?

### Cost

| You need… | Answer | Don't confuse with |
|---|---|---|
| Estimate cost BEFORE you deploy | Pricing calculator | Cost Management shows actual spend after deployment |
| See where money went, by resource group, service or region | Cost analysis (Cost Management) | The pricing calculator only estimates |
| Email someone at 80% of a monthly limit | Budget + budget alert | Credit alerts are fixed at 90% and 100% of EA Prepayment |
| Shut things down when the budget is hit | Budget that triggers automation | A budget alone only alerts |
| EA Prepayment is nearly used up | Credit alert (90% and 100%) | Budget alerts use thresholds you choose |
| Lowest cost, workload can be interrupted | Spot Virtual Machines | Reservations need a 1- or 3-year commitment |
| Steady workload, same resources for 1 or 3 years | Reservation | Savings plan commits to spend, not resources |
| Steady hourly compute spend, VM types change | Azure savings plan for compute | A Reservation is tied to specific resources |
| Report costs per department or cost center | Tags | Tags aren't inherited from resource groups |

### Governance and compliance

| You need… | Answer | Don't confuse with |
|---|---|---|
| Block or audit resource settings (regions, SKUs, tags) | Azure Policy | Locks don't look at settings; RBAC is about who |
| A group of related policies for one goal | Policy initiative | An initiative isn't a separate kind of rule |
| Stop accidental deletion, even by an Owner | Resource lock: Delete | ReadOnly also blocks updates |
| Nobody may change or delete it | Resource lock: ReadOnly | Works like giving everyone Reader |
| Who can do what at which scope | Azure RBAC | Policy controls what, not who |
| Discover, classify and trace YOUR data, including Amazon S3 | Microsoft Purview | Policy governs resources, not data |
| Read MICROSOFT's audit reports and compliance documents | Service Trust Portal | It doesn't check your resources |

### Managing and deploying

| You need… | Answer | Don't confuse with |
|---|---|---|
| Click-through web GUI, custom dashboards | Azure portal | Cloud Shell is commands in the browser |
| Commands in the browser, nothing to install, already signed in | Azure Cloud Shell | It offers both PowerShell and Bash |
| Cmdlets such as New-AzVM | Azure PowerShell | Same capabilities as the CLI, different syntax |
| Bash-style commands such as az vm create | Azure CLI | Same capabilities as PowerShell |
| Natural-language help and drafted commands | Copilot in Azure | You still validate before production |
| Manage on-premises or other-cloud servers and Kubernetes from Azure | Azure Arc | Arc doesn't migrate anything |
| The layer every request goes through (authenticate, authorize) | Azure Resource Manager | It isn't a separate tool you install |
| Declarative JSON describing the desired end state | ARM template | Scripts are imperative |
| Simpler, concise declarative language through ARM | Bicep | Bicep isn't JSON |

### Monitoring

| You need… | Answer | Don't confuse with |
|---|---|---|
| Personalized recommendations: reliability, security, performance, operational excellence, cost | Azure Advisor | "Capacity" isn't a category |
| Is Azure having a global outage? | Azure Status | Not personalized |
| Outages, planned maintenance and advisories for the services and regions I use | Service Health | Azure Status is global |
| Is MY resource (this VM) healthy? Azure's fault or mine? | Resource Health | Narrowest of the three views |
| Collect logs and metrics from apps, OS and network, anywhere | Azure Monitor | Service Health is about Azure itself |
| Write and run queries on collected data | Log Analytics | Part of Azure Monitor |
| Condition to watch (CPU > 80%) | Alert rule | The action group is who/what next |
| Who gets notified and what happens next | Action group | Reusable by Monitor, Service Health and Advisor |
| Web app response times, failures, dependencies, users | Application Insights | Agent option needs no code changes |
| Is the app up at 3 a.m. with no users? | Availability tests (synthetic requests) | Part of Application Insights |

## Must remember

### M1: Describe cost management in Azure

- Deleting a VM **doesn't automatically delete everything** that was created with it. Leftover disks and network resources still cost money.
- The **same resource** with the **same settings** can still cost **different amounts in different regions**.
- Cost isn't just the VM size. **Licensing, storage, networking and region** are all part of the price.
- "Billing zone" and "availability zone" sound alike. They are **different things**: one is for pricing, the other for resiliency.
- Outbound (egress) data is what usually costs money. Some **inbound** transfers are free.
- Free trial: **12 months** of free products + **30 days** to use the credit + **25+** always-free products. Don't mix up 12 months and 30 days.
- Heads-up: the cost factors unit (LP3) says **more than 25** always-free products, but the Azure accounts unit (LP2) says **more than 65**. Learn quotes both numbers, so focus on the 12-month and 30-day facts.
- Marketplace prices are **set by the vendor**, not by Microsoft.
- Pricing calculator = **before** you deploy (estimate). Cost Management = **after** you deploy (actual spend).
- Adding a resource to the calculator **creates nothing** and **costs nothing**.
- Learn's knowledge check: "Which tool helps estimate the cost of deploying Azure services before implementation?" → **Azure pricing calculator**, not Cost Analysis or Advisor.
- If an older practice question mentions the TCO calculator, it compared on-premises costs with Azure. Current Learn says it's retired.
- A budget on its own **alerts**; it doesn't stop spending. Resources are suspended only if you **configure automation**.
- Credit alerts and department spending quota alerts are for **Enterprise Agreement** customers.
- Credit alerts are generated automatically at **90% and 100%**. Don't confuse this with your own budget thresholds.
- In the portal, budgets are defined by **cost**. Defining them by **usage** needs the **Consumption API**.
- Tags are **not inherited**. A tag on a resource group doesn't appear on the resources inside it unless you add it (for example with Azure Policy).
- Tags organize and report. They **don't block or allow** anything by themselves. Enforcement comes from **Azure Policy**.
- Learn's knowledge check: "stay organized and track usage based on metadata" → **Tags**.
- Tags are free metadata. They **don't add cost**; they help you **report** on cost.
- Reservation and savings plan terms are **one or three years**, not monthly.
- Reservation = commit to **specific resources**. Savings plan = commit to an **hourly spend** and keep flexibility in which compute you use.
- Spot VMs are cheapest but **can be evicted**. Never pick Spot for a workload that can't tolerate interruptions.
- Learn's knowledge check: interruptible workload at the lowest possible compute cost → **Spot Virtual Machines**.

Lesson: [lp3m1](../lessons/lp3m1.md) · Practice: [lp3m1](../../practice/lp3m1.md)

### M2: Describe features and tools in Azure for governance and compliance

- Purview governs **data** (what data you have, where it is, how sensitive it is). Azure Policy governs **resource configuration**. Don't mix them up.
- Purview isn't Azure-only. It covers **on-premises, multicloud (including Amazon S3) and SaaS** data.
- The three highlights to remember: **automated discovery, sensitive data classification, end-to-end lineage**.
- Policy = **what** resources may look like (properties, locations, SKUs, tags). RBAC = **who** can act. Locks = **stop accidental delete/change**.
- Azure Policy evaluates **existing** resources too, but **doesn't delete** them. They're reported as non-compliant (some settings can be remediated).
- Initiative = a **group of policies**. It isn't a separate kind of rule.
- Learn's knowledge check: prevent creation of non-compliant resources without evaluating each one by hand → **Azure Policy**.
- There are only **two** lock types: **Delete** and **ReadOnly**. (Older material calls Delete "CanNotDelete".)
- ReadOnly blocks **updates and deletes**. Delete blocks **only deletes**.
- Owner role ≠ bypass. Locks apply **regardless of RBAC**: remove the lock first.
- Learn's knowledge check: best way to prevent inadvertent deletion → **resource locks**, not Azure Policy or Purview.
- The Service Trust Portal is about **Microsoft's** compliance (its audits and controls). It doesn't scan or enforce anything in **your** resources. For that, use Azure Policy or Defender for Cloud.
- Some documents need a **Microsoft Entra work or school account** sign-in plus accepting an **NDA**.
- My Library = your pinned documents + update notifications. All Documents = everything in one place.

Lesson: [lp3m2](../lessons/lp3m2.md) · Practice: [lp3m2](../../practice/lp3m2.md)

### M3: Describe features and tools for managing and deploying Azure resources

- Cloud Shell offers **both** PowerShell **and** Bash (Azure CLI). It isn't Bash-only or PowerShell-only.
- Cloud Shell is **already signed in** with your credentials. You don't log in again inside it.
- The portal has **no maintenance downtime** and is present in **every Azure datacenter**.
- Custom **dashboards** are a portal feature.
- PowerShell vs CLI: **same capabilities**, **different syntax**. Neither is "more powerful" for AZ-900.
- Both are **cross-platform** (Windows, Linux, Mac). PowerShell isn't Windows-only.
- Scripts written with PowerShell or the CLI are **imperative** (step-by-step). ARM templates and Bicep are **declarative**.
- Copilot doesn't replace your review. You're still responsible for **validating** what it suggests.
- Arc **doesn't move or migrate** resources into Azure. They keep running where they are; Arc lets you **manage** them from Azure.
- Arc is for resources **outside Azure** (on-premises or other clouds). You don't need it for resources already in Azure.
- Keyword: "**project** non-Azure resources into Azure Resource Manager" → Azure Arc.
- Remember the list: **servers, Kubernetes clusters, Azure data services, SQL Server, VMs (preview)**.
- Portal, PowerShell, CLI, SDKs, REST: **all go through ARM**. That's why results are consistent across tools.
- ARM does authentication and authorization **before** passing the request to the service.
- ARM isn't a separate tool you install. It's the **management layer** underneath every tool.
- RBAC and tags are **features ARM provides** across all services.
- **Declarative** = describe **what** you want. **Imperative** = describe **how**, step by step.
- ARM templates are **JSON**. Bicep is **not JSON**, but it still deploys **through ARM**.
- **Idempotent** means deploying the same file again gives the **same result**, without creating duplicates.
- Templates are **validated before deployment**, and ARM deploys in the correct order and in parallel where possible.

Lesson: [lp3m3](../lessons/lp3m3.md) · Practice: [lp3m3](../../practice/lp3m3.md)

### M4: Describe monitoring tools in Azure

- Five categories: **Reliability, Security, Performance, Operational Excellence, Cost**. Memory trick: **"RSPOC"**.
- **"Capacity"** and **"Scalability"** are **not** Advisor categories (Learn's knowledge check uses Capacity as the wrong answer). Older material calls Reliability "High Availability".
- Advisor **recommends**. It doesn't block deployments (Policy) or monitor outages (Service Health).
- Recommendations can be acted on, **postponed or dismissed**.
- Broad → narrow: **Azure Status → Service Health → Resource Health**.
- "Is **my application** / **my VM** affected?" → **Resource Health** (Learn's knowledge check answer).
- Service Health shows **planned maintenance** and **health advisories**, not just outages.
- Service Health is about **Azure's** health. For your app's own logs and metrics, use **Azure Monitor**.
- Azure Monitor isn't Azure-only. It works with **on-premises and multicloud** environments too.
- **Log Analytics** = write and run **queries** on collected data. It's part of Azure Monitor.
- Azure Monitor watches **your** resources and apps. Service Health watches **Azure's** services.
- Azure Monitor **collects, analyzes and acts**. Advisor **recommends**.
- Alert **rule** = **condition**. Action **group** = **who/what next**. Don't swap them.
- Action groups can be **reused** by Azure Monitor, **Service Health and Advisor**.
- Application Insights isn't Azure-only: web apps **on-premises or in another cloud** work too.
- Application Insights can be enabled with an **agent and no code changes**; an SDK is optional.
- Know your app is up at 3 a.m. with no users → **availability tests** (synthetic requests).

Lesson: [lp3m4](../lessons/lp3m4.md) · Practice: [lp3m4](../../practice/lp3m4.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
