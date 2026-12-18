# LP3 · M4: Describe monitoring tools in Azure

> **Learning path 3:** Describe Azure management and governance · **Skill area 3:** Describe Azure management and governance (30–35%) · about 13 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-3/describe-monitoring-tools-azure)

Three monitoring tools, three different questions. Advisor: how can my setup be better? Service Health: is Azure itself having a problem? Monitor: what are my own resources doing?

**In this lesson**

1. [Describe the purpose of Azure Advisor](#describe-the-purpose-of-azure-advisor)
2. [Describe Azure Service Health](#describe-azure-service-health)
3. [Describe Azure Monitor](#describe-azure-monitor)

## Describe the purpose of Azure Advisor

📘 Microsoft Learn: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

Advisor is like a **personal fitness coach for your Azure setup**. It looks at what you actually run and says: "this VM is barely used, downsize it", "this storage has no backup copy", "turn on MFA". You can act on the advice now, postpone it, or dismiss it.

```mermaid
---
title: Five kinds of advice
---
flowchart LR
    Y["Your resources"] --> A["Azure Advisor"]
    A --> R["Reliability"]
    A --> S["Security"]
    A --> P["Performance"]
    A --> O["Operational excellence"]
    A --> C["Cost"]
    C --> X["You decide:<br/>act, postpone or dismiss"]
```

**Key facts**

- **Azure Advisor** evaluates your Azure resources and makes **recommendations** to improve **reliability, security, performance and cost efficiency**. Think of it as a **personalized best-practices guide** built into the portal.
- Each recommendation includes a suggested action you can **take right away, postpone or dismiss**.
- You can set up **notifications** so Advisor alerts you when **new recommendations** appear.
- The Advisor dashboard shows recommendations for **all your subscriptions**. You can **filter by subscription, resource group or service**.
- There are **five recommendation categories**:
- **Reliability**: keeps your applications running by flagging configuration risks.
- **Security**: detects threats and vulnerabilities that could lead to breaches.
- **Performance**: identifies changes that can speed up your applications.
- **Operational Excellence**: suggests workflow and deployment improvements.
- **Cost**: finds ways to reduce your Azure spending.

| Category | Question it answers | Example recommendation |
|---|---|---|
| Reliability | Will my app keep running? | Spread VMs across availability zones |
| Security | Could I be breached? | Fix a vulnerability flagged on a VM |
| Performance | Can it run faster? | Upgrade a resource that's hitting its limits |
| Operational Excellence | Can we work and deploy better? | Improve deployment and workflow practices |
| Cost | Can I spend less? | Resize or shut down an underused VM |

> [!WARNING]
> **Exam traps**
>
> - Five categories: **Reliability, Security, Performance, Operational Excellence, Cost**. Memory trick: **"RSPOC"**.
> - **"Capacity"** and **"Scalability"** are **not** Advisor categories (Learn's knowledge check uses Capacity as the wrong answer). Older material calls Reliability "High Availability".
> - Advisor **recommends**. It doesn't block deployments (Policy) or monitor outages (Service Health).
> - Recommendations can be acted on, **postponed or dismissed**.

## Describe Azure Service Health

📘 Microsoft Learn: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

Think of a **weather report zooming in**. **Azure Status** is the national weather map (all of Azure, everywhere). **Service Health** is the forecast for **your** city (only the services and regions you use). **Resource Health** looks out of **your own window** (one specific VM): is it raining here, and is it Azure's fault or yours?

```mermaid
---
title: Zoom in on an Azure problem
---
flowchart LR
    A["Azure status<br/>all services,<br/>all regions"] --> S["Service Health<br/>services and regions<br/>you use"]
    S --> R["Resource Health<br/>your own resources"]
    R --> H["Health history<br/>and alerts"]
```

**Key facts**

- **Azure Service Health** keeps you informed about the health of **Azure itself** and of the **specific resources you run**. It combines **three views** that narrow from global to individual resources.
- **Azure Status**: a **global** picture of Azure health across **all services and regions**. Check it when you hear about a widespread outage.
- **Service Health**: focuses on the **services and regions you actually use**. Because you're signed in, it shows **outages, planned maintenance and health advisories** relevant to you, and you can set up **alerts**.
- **Resource Health**: zooms in on **individual resources**, such as a specific VM. It tells you whether the resource is running normally, and whether a problem is **on Azure's side or yours**.
- Together, the three views give visibility from broad service events down to a single resource.
- **Historical alerts are retained**, so you can spot **recurring trends**.
- When an event affects your workloads, Service Health provides **links to support** so you can respond quickly.

| View | Scope | Use it when… |
|---|---|---|
| Azure Status | All Azure services and regions (global) | You hear about a widespread outage and want to know if Azure is affected |
| Service Health | The services and regions you use | You want outages, planned maintenance and advisories that matter to you, with alerts |
| Resource Health | One specific resource | You want to know if your VM is healthy, and whether a problem is Azure's or yours |

> [!WARNING]
> **Exam traps**
>
> - Broad → narrow: **Azure Status → Service Health → Resource Health**.
> - "Is **my application** / **my VM** affected?" → **Resource Health** (Learn's knowledge check answer).
> - Service Health shows **planned maintenance** and **health advisories**, not just outages.
> - Service Health is about **Azure's** health. For your app's own logs and metrics, use **Azure Monitor**.

## Describe Azure Monitor

📘 Microsoft Learn: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

### Azure Monitor and Log Analytics

Azure Monitor is the **CCTV control room** for everything you run. Cameras (data sources) everywhere send **metrics** (numbers, like a temperature gauge) and **logs** (written records, like a visitor book) to one central room. **Log Analytics** is the screen where you **search the recordings**: "show me every error in the last hour".

```mermaid
---
title: How Azure Monitor works
---
flowchart LR
    D["Sources<br/>app, OS, resources,<br/>subscription, tenant"] --> M["Azure Monitor<br/>metrics and logs"]
    M --> L["Log Analytics<br/>query the logs"]
    M --> I["Application Insights<br/>watch a web app"]
    M --> A["Alert rule<br/>condition is met"]
    A --> G["Action group<br/>notify or automate"]
```

**Key facts**

- **Azure Monitor** is a platform for **collecting, analyzing and acting on data** from your Azure resources and applications.
- It works with **Azure, on-premises and multicloud** environments.
- It gathers **logs and metrics** from your **applications, operating systems and network layers**, **stores the data centrally**, and makes it available through **dashboards, queries and alerts**.
- **Metrics** are numbers measured over time (for example CPU %). **Logs** are records of events (for example an error message with a timestamp).
- **Log Analytics** is the tool **in the Azure portal** where you **write and run queries** against the data Azure Monitor collects.
- You can do **simple filtering**, such as finding all errors in the last hour, or **advanced analytics** to visualize trends over time.
- Azure Monitor's main features covered in AZ-900: **Log Analytics**, **Azure Monitor alerts** and **Application Insights**.

> [!WARNING]
> **Exam traps**
>
> - Azure Monitor isn't Azure-only. It works with **on-premises and multicloud** environments too.
> - **Log Analytics** = write and run **queries** on collected data. It's part of Azure Monitor.
> - Azure Monitor watches **your** resources and apps. Service Health watches **Azure's** services.
> - Azure Monitor **collects, analyzes and acts**. Advisor **recommends**.

### Azure Monitor alerts and Application Insights

An **alert rule** is the **smoke detector**: "if smoke (CPU above 80%), then…". The **action group** is **what happens next**: ring the alarm, call the fire brigade, text the owner. **Application Insights** is a **fitness tracker for your web app**: response times, failures, page loads and users, even when nobody is using it (thanks to test pings).

**Key facts**

- **Alerts** notify you when Azure Monitor detects that a **condition you defined** has been met.
- You create an **alert rule** that specifies the **condition**, and an **action group** that controls **who gets notified and what happens next**.
- Alerts can be **metric-based** or **log-based**. Metric example: email when a VM's **CPU stays above 80%**. Log example: watch for a **specific error pattern across multiple resources**.
- **Action groups are reusable** across **Azure Monitor, Service Health and Azure Advisor**.
- **Application Insights** is an Azure Monitor feature that monitors the **performance and usage of your web applications**, whether they run in **Azure, on-premises or another cloud**.
- Set it up by **adding an SDK** to your code, or by enabling the **Application Insights agent without code changes**.
- It monitors **request rates, response times and failure rates**; **dependency calls** and their performance; **page load times, user counts and session trends**; and **server performance counters** such as CPU, memory and network.
- **Availability tests** send **synthetic requests** to your app so you know it's responding, **even during low-traffic periods**.

| Piece | What it is | Example |
|---|---|---|
| Alert rule | The condition to watch | CPU above 80% for 10 minutes |
| Action group | Who is told and what happens | Email the on-call team, run an automation |
| Metric alert | Based on a number over time | VM CPU stays above 80% |
| Log alert | Based on a query over log data | A specific error pattern across many resources |
| Availability test | Synthetic requests to your app | Ping the home page every few minutes |

> [!WARNING]
> **Exam traps**
>
> - Alert **rule** = **condition**. Action **group** = **who/what next**. Don't swap them.
> - Action groups can be **reused** by Azure Monitor, **Service Health and Advisor**.
> - Application Insights isn't Azure-only: web apps **on-premises or in another cloud** work too.
> - Application Insights can be enabled with an **agent and no code changes**; an SDK is optional.
> - Know your app is up at 3 a.m. with no users → **availability tests** (synthetic requests).

## Check yourself

- **Practice questions:** [lp3m4 on GitHub](../../practice/lp3m4.md), or [on the site](https://aryantripathi.dev/az-900/lp-3/describe-monitoring-tools-azure/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 3](../cheatsheets/lp3.md)
- **Hands-on lab:** [lp3-govern-and-deploy](../../labs/lp3-govern-and-deploy/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
