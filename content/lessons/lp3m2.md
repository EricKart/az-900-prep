# LP3 · M2: Describe features and tools in Azure for governance and compliance

> **Learning path 3:** Describe Azure management and governance · **Skill area 3:** Describe Azure management and governance (30–35%) · about 19 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-3/describe-features-tools-azure-for-governance-compliance)

Governance is how an organization keeps hundreds of people inside the same rules. This module separates four tools that sound alike: Purview, Azure Policy, resource locks and the Service Trust Portal.

**In this lesson**

1. [Describe the purpose of Microsoft Purview](#describe-the-purpose-of-microsoft-purview)
2. [Describe the purpose of Azure Policy](#describe-the-purpose-of-azure-policy)
3. [Describe the purpose of resource locks](#describe-the-purpose-of-resource-locks)
4. [Describe the purpose of the Service Trust portal](#describe-the-purpose-of-the-service-trust-portal)

## Describe the purpose of Microsoft Purview

📘 Microsoft Learn: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

Purview is a **librarian for all your company's data**. It walks every shelf (Azure, on-premises servers, Microsoft 365, even Amazon S3), writes a catalogue of what's where, marks which books are sensitive, and records where each piece of data came from and where it went.

```mermaid
---
title: What Purview does with your data
---
flowchart LR
    S["On-premises, multicloud<br/>and SaaS data"] --> D["Discover<br/>automatically"]
    D --> C["Classify<br/>sensitive data"]
    C --> L["Trace lineage<br/>where it came from<br/>and where it goes"]
    L --> M["One map of<br/>the data estate"]
```

**Key facts**

- **Microsoft Purview** is a family of **data governance, risk and compliance** solutions that gives you a **single, unified view of your data**.
- It brings together insights about your **on-premises, multicloud and software-as-a-service (SaaS)** data.
- It keeps you up to date on your data landscape through **automated data discovery**, **sensitive data classification** and **end-to-end data lineage** (where data came from and where it flows).
- It has **two main solution areas**: **risk and compliance**, and **unified data governance**.
- **Risk and compliance**: **Microsoft 365** is a core component. It uses services such as **Teams, OneDrive and Exchange** to help you protect sensitive data across clouds, apps and devices, identify data risks, manage regulatory compliance requirements, and get started with regulatory compliance.
- **Unified data governance**: manage data stored in **Azure, SQL and Hive databases, locally, and in other clouds such as Amazon S3**.
- With unified data governance you can create an up-to-date **map of your entire data estate** (with classification and lineage), **find where sensitive data is stored**, give data consumers a secure place to **find valuable data**, generate **insights** about how data is stored and used, and **manage access to data securely and at scale**.

| Solution area | Focus | Examples from Learn |
|---|---|---|
| Risk and compliance | Protect sensitive data and meet regulations | Uses Microsoft 365 services such as Teams, OneDrive and Exchange |
| Unified data governance | Know and manage all your data, wherever it lives | Azure, SQL and Hive databases, on-premises, Amazon S3 |

> [!WARNING]
> **Exam traps**
>
> - Purview governs **data** (what data you have, where it is, how sensitive it is). Azure Policy governs **resource configuration**. Don't mix them up.
> - Purview isn't Azure-only. It covers **on-premises, multicloud (including Amazon S3) and SaaS** data.
> - The three highlights to remember: **automated discovery, sensitive data classification, end-to-end lineage**.

## Describe the purpose of Azure Policy

📘 Microsoft Learn: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

Azure Policy is the **building code** for your cloud. The city inspector checks every building, old and new: new buildings that break the code aren't allowed (**deny**), old ones that break it get flagged (**non-compliant**), and some problems can be fixed for you (**remediation**). An **initiative** is a whole rulebook, such as "fire safety", made of many rules.

```mermaid
---
title: What Azure Policy does with a request
---
flowchart TD
    N["Someone creates or<br/>changes a resource"] --> P{"Does it meet the<br/>assigned policy?"}
    P -->|"Yes"| A["Allowed"]
    P -->|"No, deny"| D["Blocked"]
    P -->|"No, audit"| U["Created, but shown<br/>as non-compliant"]
    P -->|"No, can be fixed"| R["Remediated<br/>for example a missing<br/>tag is added"]
    I["Initiative<br/>a group of policies"] --> P
```

**Key facts**

- **Azure Policy** lets you **create, assign and manage policies** that **control or audit** your resources, so their configurations stay compliant with your standards.
- You define **individual policies** and groups of related policies called **initiatives**.
- Azure Policy **evaluates** resources and **highlights non-compliant ones**. It can also **prevent non-compliant resources from being created**.
- Policies can be set at **each level**: a specific resource, resource group, subscription, and so on (management groups too). Policies are **inherited**: set at a high level, they apply to everything below.
- There are **built-in policy and initiative definitions** for Storage, Networking, Compute, Security Center and Monitoring.
- Example: a policy that allows only certain **VM sizes** is checked when you **create** a VM and when you **resize** one. Azure Policy also evaluates **existing VMs, including those created before the policy**.
- In some cases Azure Policy can **automatically remediate** non-compliant resources, for example **adding a missing AppName tag**. You keep control because resources can be marked as **exceptions**.
- It integrates with **Azure DevOps**, applying policies to CI/CD pipelines in the **pre-deployment and post-deployment** phases.
- **AI guardrails**: if teams use Copilot recommendations or agent-like automation, Azure Policy **still enforces** allowed locations, required tags, approved SKUs and security baselines, **however the change was proposed**.
- An **initiative** groups related policies to track compliance for a larger goal. Example: **Enable Monitoring in Azure Security Center** contains **over 100** policy definitions, such as monitoring unencrypted SQL databases, OS vulnerabilities and missing endpoint protection.

> [!WARNING]
> **Exam traps**
>
> - Policy = **what** resources may look like (properties, locations, SKUs, tags). RBAC = **who** can act. Locks = **stop accidental delete/change**.
> - Azure Policy evaluates **existing** resources too, but **doesn't delete** them. They're reported as non-compliant (some settings can be remediated).
> - Initiative = a **group of policies**. It isn't a separate kind of rule.
> - Learn's knowledge check: prevent creation of non-compliant resources without evaluating each one by hand → **Azure Policy**.

## Describe the purpose of resource locks

📘 Microsoft Learn: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

A resource lock is the **safety cover over a big red button**. Even the boss (the Owner) has to **lift the cover first** before pressing it. That extra step stops accidents.

```mermaid
---
title: Which lock?
---
flowchart TD
    Q{"What must the<br/>lock stop?"}
    Q -->|"Deleting only"| D["Delete lock<br/>read and change still work"]
    Q -->|"Deleting and changing"| R["ReadOnly lock<br/>like giving everyone<br/>the Reader role"]
    D --> O["Applies to Owners too"]
    R --> O
    O --> S["To change it:<br/>remove the lock first,<br/>then act"]
```

**Key facts**

- A **resource lock** prevents resources from being **accidentally deleted or changed**.
- Even with **Azure RBAC** in place, people with the right access could still delete critical resources. Locks add a second safety net.
- Locks can be applied to **individual resources, resource groups or a whole subscription**. Locks are **inherited**: a lock on a resource group applies to every resource in it.
- **Delete** lock: authorized users can still **read and modify** a resource, but **can't delete** it.
- **ReadOnly** lock: authorized users can **read** a resource, but **can't delete or update** it. It's similar to restricting everyone to the permissions of the **Reader** role.
- Manage locks from the **Azure portal, PowerShell, the Azure CLI or an ARM template**. In the portal, use the **Locks** section of a resource's **Settings** pane.
- To change or delete a locked resource there's a **two-step process**: first **remove the lock**, then perform the action (if your permissions allow it).
- Locks apply **regardless of RBAC permissions**. Even an **Owner** must remove the lock first.
- Extra fact from the Azure locks documentation: creating or deleting locks needs `Microsoft.Authorization/locks/*` permission, which the built-in **Owner** and **User Access Administrator** roles have. A Contributor can't remove a lock.

| Lock type | Read | Modify / update | Delete | Feels like… |
|---|---|---|---|---|
| Delete | ✓ | ✓ | ✕ | "Do not throw away" |
| ReadOnly | ✓ | ✕ | ✕ | Everyone gets the Reader role |

> [!WARNING]
> **Exam traps**
>
> - There are only **two** lock types: **Delete** and **ReadOnly**. (Older material calls Delete "CanNotDelete".)
> - ReadOnly blocks **updates and deletes**. Delete blocks **only deletes**.
> - Owner role ≠ bypass. Locks apply **regardless of RBAC**: remove the lock first.
> - Learn's knowledge check: best way to prevent inadvertent deletion → **resource locks**, not Azure Policy or Purview.

## Describe the purpose of the Service Trust portal

📘 Microsoft Learn: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

The Service Trust Portal is Microsoft's **public filing cabinet of security and compliance paperwork**: audit reports, certifications and whitepapers that explain how Microsoft protects its cloud. You go there to **read** Microsoft's evidence; it doesn't change anything in your own Azure subscription.

```mermaid
---
title: Which compliance tool?
---
flowchart TD
    Q{"Whose compliance?"}
    Q -->|"Microsoft's own audit<br/>reports and certificates"| S["Service Trust Portal"]
    Q -->|"Rules for my Azure<br/>resources"| P["Azure Policy"]
    Q -->|"My data: where it is and<br/>how sensitive it is"| U["Microsoft Purview"]
    S --> L["My Library<br/>pin documents and<br/>get update emails"]
```

**Key facts**

- The **Microsoft Service Trust Portal** gives access to **content, tools and other resources about Microsoft security, privacy and compliance practices**.
- It contains details about **Microsoft's implementation of controls and processes** that protect its cloud services and customer data.
- To access some resources, you **sign in** with your Microsoft cloud services account (a **Microsoft Entra work or school account**) and **review and accept the Microsoft non-disclosure agreement** for compliance materials.
- Address: `https://servicetrust.microsoft.com/`.
- Main menu: **Service Trust Portal** (link back to the home page), **My Library** (save or pin documents and get **notifications when they're updated**), and **All Documents** (a single landing place for all documents, where you can pin them to My Library).
- Reports and documents are available to download for **at least 12 months after publishing** or until a **new version** becomes available.

> [!WARNING]
> **Exam traps**
>
> - The Service Trust Portal is about **Microsoft's** compliance (its audits and controls). It doesn't scan or enforce anything in **your** resources. For that, use Azure Policy or Defender for Cloud.
> - Some documents need a **Microsoft Entra work or school account** sign-in plus accepting an **NDA**.
> - My Library = your pinned documents + update notifications. All Documents = everything in one place.

## Check yourself

- **Practice questions:** [lp3m2 on GitHub](../../practice/lp3m2.md), or [on the site](https://aryantripathi.dev/az-900/lp-3/describe-features-tools-azure-for-governance-compliance/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 3](../cheatsheets/lp3.md)
- **Hands-on lab:** [lp3-govern-and-deploy](../../labs/lp3-govern-and-deploy/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
