# LP3 · M3: Describe features and tools for managing and deploying Azure resources

> **Learning path 3:** Describe Azure management and governance · **Skill area 3:** Describe Azure management and governance (30–35%) · about 22 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-3/describe-features-tools-manage-deploy-azure-resources)

There are many ways to tell Azure what to do, and they all end at the same front door: Azure Resource Manager. You'll learn the tools, how Azure Arc extends them beyond Azure, and why templates beat clicking.

**In this lesson**

1. [Describe tools for interacting with Azure](#describe-tools-for-interacting-with-azure)
2. [Describe the purpose of Azure Arc](#describe-the-purpose-of-azure-arc)
3. [Describe Azure Resource Manager and Azure ARM templates](#describe-azure-resource-manager-and-azure-arm-templates)

## Describe tools for interacting with Azure

📘 Microsoft Learn: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

### Azure portal and Azure Cloud Shell

The **portal** is the **touchscreen menu** at a restaurant: you see everything and tap to order. **Cloud Shell** is **calling the kitchen directly** from inside the restaurant: faster for experts, and you don't need to bring your own phone (nothing to install), because the restaurant already knows who you are.

```mermaid
---
title: Pick a tool
---
flowchart TD
    Q{"How do you like to work?"}
    Q -->|"Clicking in a browser"| P["Azure portal"]
    Q -->|"Commands, nothing<br/>to install"| S["Azure Cloud Shell<br/>in the browser"]
    Q -->|"PowerShell style<br/>New-AzVM"| W["Azure PowerShell"]
    Q -->|"Bash style<br/>az vm create"| C["Azure CLI"]
    S --> W
    S --> C
```

**Key facts**

- Azure gives you several tools to manage everything (management groups, subscriptions, resource groups, resources): the **Azure portal**, **Azure PowerShell** and the **Azure CLI**. Many teams also use **Copilot in Azure**.
- The **Azure portal** is a **web-based, unified console** with a **graphical user interface (GUI)**. It's an alternative to command-line tools.
- In the portal you can **build, manage and monitor** everything from simple web apps to complex deployments, **create custom dashboards**, and configure **accessibility options**.
- The portal is built for **resiliency and continuous availability**: it has a **presence in every Azure datacenter**, so it survives individual datacenter failures and stays close to users. It **updates continuously** and needs **no downtime for maintenance**.
- **Azure Cloud Shell** is a **browser-based shell** to create, configure and manage Azure resources. Open it from the **Cloud Shell icon** in the portal.
- Cloud Shell needs **no local installation or configuration**.
- Cloud Shell is **authenticated with your Azure credentials**, so it already knows who you are and what permissions you have.
- Cloud Shell supports **both Azure PowerShell and the Azure CLI** (which uses Bash). You pick the one you're most familiar with.

| Tool | How you use it | Install needed? | Best when… |
|---|---|---|---|
| Azure portal | Web GUI: click through blades | No (browser) | You're learning, exploring or want dashboards |
| Azure Cloud Shell | Browser-based shell (PowerShell or Bash/CLI) | No (browser) | You want commands without installing anything |
| Azure PowerShell | Cmdlets such as New-AzVM | Yes, on Windows, Linux or macOS (or use Cloud Shell) | You know PowerShell; scripting and automation |
| Azure CLI | Bash-style commands such as az vm create | Yes, on Windows, Linux or macOS (or use Cloud Shell) | You know Bash; scripting and automation |

> [!WARNING]
> **Exam traps**
>
> - Cloud Shell offers **both** PowerShell **and** Bash (Azure CLI). It isn't Bash-only or PowerShell-only.
> - Cloud Shell is **already signed in** with your credentials. You don't log in again inside it.
> - The portal has **no maintenance downtime** and is present in **every Azure datacenter**.
> - Custom **dashboards** are a portal feature.

### Azure PowerShell, Azure CLI and Copilot in Azure

PowerShell and the CLI are **two languages that say the same thing**. `New-AzResourceGroup` and `az group create` both end up asking Azure for a new resource group, the same way "Namaste" and "Hello" are both greetings. Pick the one you speak. **Copilot in Azure** is a helpful assistant who can draft the sentence for you, but **you still check it before you send it**.

**Key facts**

- **Azure PowerShell** is a shell where developers, DevOps and IT professionals run commands called **cmdlets** (command-lets). Cmdlets **call the Azure REST API** to do management tasks.
- Cmdlets can run **one at a time** for one-off changes, or be **combined to orchestrate** complex actions: routine setup, teardown and maintenance of resources, or deploying an entire infrastructure of dozens or hundreds of resources from **imperative code**.
- Putting commands in a **script** makes the process **repeatable and automatable**.
- Azure PowerShell runs in Cloud Shell, and can be installed on **Windows, Linux and Mac**.
- The **Azure CLI** is **functionally equivalent** to Azure PowerShell. The main difference is **syntax**: PowerShell uses PowerShell commands, the CLI uses **Bash** commands.
- The CLI also handles discrete tasks or orchestrates complex operations, and installs on **Windows, Linux and Mac** or runs in Cloud Shell. Choosing between them mostly comes down to **which language you know**.
- **Copilot in Azure** is an **AI assistant** that gives **contextual guidance in natural language**. It helps explore services, understand configuration options, and draft commands or scripts. Some workflows can be **agent-like**, coordinating multi-step tasks.
- Treat Copilot as an **operational assistant**: still **validate recommendations, confirm permissions and review deployment changes** before applying them in production.

> [!WARNING]
> **Exam traps**
>
> - PowerShell vs CLI: **same capabilities**, **different syntax**. Neither is "more powerful" for AZ-900.
> - Both are **cross-platform** (Windows, Linux, Mac). PowerShell isn't Windows-only.
> - Scripts written with PowerShell or the CLI are **imperative** (step-by-step). ARM templates and Bicep are **declarative**.
> - Copilot doesn't replace your review. You're still responsible for **validating** what it suggests.

## Describe the purpose of Azure Arc

📘 Microsoft Learn: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

Imagine one **TV remote that controls every TV** in the house, even ones from different brands. Azure Arc is that remote: servers in your own datacenter or in another cloud show up **in Azure**, so you can apply the same policies, monitoring and inventory to all of them.

```mermaid
---
title: What Azure Arc brings in
---
flowchart LR
    O["On-premises servers"] --> A["Azure Arc"]
    M["VMs in other clouds"] --> A
    K["Kubernetes clusters<br/>anywhere"] --> A
    A --> R["Azure Resource Manager<br/>sees them as resources"]
    R --> G["Same policy, RBAC,<br/>tags and monitoring"]
```

**Key facts**

- Managing **hybrid** (on-premises + cloud) and **multicloud** environments gets complicated quickly. Azure has tools for Azure resources, but what about everything else?
- **Azure Arc** works with **Azure Resource Manager** to **extend Azure compliance and monitoring** to hybrid and multicloud configurations.
- It gives you a **consistent multicloud and on-premises management platform**.
- With Arc you **project your existing non-Azure resources into Azure Resource Manager** and manage your whole environment together.
- Manage **multicloud and hybrid VMs, Kubernetes clusters and databases as if they were running in Azure**, using familiar Azure services and management capabilities, wherever they live.
- Keep using **traditional ITOps** while introducing **DevOps** practices, and configure **custom locations** as an abstraction layer on top of Arc-enabled Kubernetes clusters.
- Practical scenario: workloads in Azure, an on-premises datacenter and another public cloud get **consistent governance, policy and inventory tracking** from Azure, instead of separate disconnected tools.
- Resource types Arc can manage outside Azure: **servers, Kubernetes clusters, Azure data services, SQL Server, and virtual machines (preview)**.

> [!WARNING]
> **Exam traps**
>
> - Arc **doesn't move or migrate** resources into Azure. They keep running where they are; Arc lets you **manage** them from Azure.
> - Arc is for resources **outside Azure** (on-premises or other clouds). You don't need it for resources already in Azure.
> - Keyword: "**project** non-Azure resources into Azure Resource Manager" → Azure Arc.
> - Remember the list: **servers, Kubernetes clusters, Azure data services, SQL Server, VMs (preview)**.

## Describe Azure Resource Manager and Azure ARM templates

📘 Microsoft Learn: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

### Azure Resource Manager (ARM)

ARM is the **front desk of a hotel**. Whether you phone, email or walk in (portal, PowerShell, CLI, SDK), every request goes to the same front desk. It checks **who you are** (authenticate), checks **whether you're allowed** (authorize), then passes the request to housekeeping or the kitchen (the Azure service). Same desk, so the same result every time.

```mermaid
---
title: Every request goes through ARM
---
flowchart TD
    T["Portal, PowerShell, CLI,<br/>SDK or template"] --> A["Azure Resource Manager<br/>authenticates and authorizes"]
    A --> S["Azure service"]
    S --> R["Resource created,<br/>updated or deleted"]
    B["Bicep file"] -->|"compiled to"| J["ARM template<br/>JSON"]
    J --> A
```

**Key facts**

- **Azure Resource Manager (ARM)** is the **deployment and management service** for Azure. It provides a **management layer** to **create, update and delete** resources.
- **Anytime you do anything with your Azure resources, ARM is involved.**
- A request from any Azure tool, API or SDK goes to ARM. ARM **authenticates** and **authorizes** it, then sends it to the **Azure service**, which performs the action.
- Because every request goes through **the same API**, you get **consistent results and capabilities** in all the different tools.
- With ARM you can manage infrastructure through **declarative templates** rather than scripts. A Resource Manager template is a **JSON** file that defines what you want to deploy.
- **Deploy, manage and monitor** all the resources for your solution **as a group**, rather than one by one.
- **Redeploy** your solution throughout the development lifecycle with confidence that resources end up in a **consistent state**.
- **Define dependencies** between resources so they're deployed in the correct order.
- Apply **access control to all services**, because **RBAC is natively integrated** into the management platform.
- Apply **tags** to organize your subscription and support cost reporting.

> [!WARNING]
> **Exam traps**
>
> - Portal, PowerShell, CLI, SDKs, REST: **all go through ARM**. That's why results are consistent across tools.
> - ARM does authentication and authorization **before** passing the request to the service.
> - ARM isn't a separate tool you install. It's the **management layer** underneath every tool.
> - RBAC and tags are **features ARM provides** across all services.

### Infrastructure as code: ARM templates and Bicep

An **imperative script** is **turn-by-turn directions**: "go left, then right, then straight". A **declarative template** is **giving the driver the address**: "I want to end up here". ARM works out the route (order, parallel steps) for you. **Bicep** is the same address written in a shorter, friendlier way than JSON.

**Key facts**

- **Infrastructure as code (IaC)** means managing infrastructure through **code and templates** instead of manual configuration.
- IaC can start with **Azure CLI or Azure PowerShell scripts** and grow into repeatable environment deployments with **ARM templates and Bicep**.
- **ARM templates** describe the Azure resources you want in **declarative JSON**. You define the **desired end state**; ARM handles the deployment.
- Azure **validates the template before deployment**, then creates resources **in the right order** and **in parallel when possible**.
- Templates can call **PowerShell or Bash deployment scripts** for setup steps before or after resource creation.
- ARM template benefits: **declarative syntax**, **repeatable results** (reuse across environments), **orchestration** (dependency order and parallel deployment), **modularity** (reusable components and nested templates), and **extensibility** (deployment scripts).
- **Bicep** is a **declarative language** for deploying Azure resources **through ARM**. It's generally **simpler and more concise** than JSON templates.
- Bicep benefits: **support for current Azure resources** (tracks resource types and API versions), **simple syntax**, **repeatable deployments** (Bicep files are **idempotent**), **built-in orchestration**, and **modularity** through **Bicep modules**.

|   | Script (PowerShell / CLI) | ARM template | Bicep |
|---|---|---|---|
| Style | Imperative: step-by-step commands | Declarative: desired end state | Declarative: desired end state |
| Format | PowerShell or Bash commands | JSON | Bicep language (simpler than JSON) |
| Ordering | You write the order | ARM works out order and parallelism | ARM works out order and parallelism |
| Reuse | Reusable scripts | Nested templates and components | Bicep modules |

> [!WARNING]
> **Exam traps**
>
> - **Declarative** = describe **what** you want. **Imperative** = describe **how**, step by step.
> - ARM templates are **JSON**. Bicep is **not JSON**, but it still deploys **through ARM**.
> - **Idempotent** means deploying the same file again gives the **same result**, without creating duplicates.
> - Templates are **validated before deployment**, and ARM deploys in the correct order and in parallel where possible.

## Check yourself

- **Practice questions:** [lp3m3 on GitHub](../../practice/lp3m3.md), or [on the site](https://aryantripathi.dev/az-900/lp-3/describe-features-tools-manage-deploy-azure-resources/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 3](../cheatsheets/lp3.md)
- **Hands-on lab:** [lp3-govern-and-deploy](../../labs/lp3-govern-and-deploy/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
