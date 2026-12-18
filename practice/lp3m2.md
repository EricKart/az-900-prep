# Practice: LP3 · M2 Describe features and tools in Azure for governance and compliance

> 36 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp3m2.md) · [interactive version](https://aryantripathi.dev/az-900/lp-3/describe-features-tools-azure-for-governance-compliance)

## 1. `lp3m2-001`

What is Microsoft Purview?

- **A.** A tool that estimates the cost of Azure resources before deployment
- **B.** A family of data governance, risk and compliance solutions
- **C.** A browser-based shell for managing Azure resources
- **D.** A service that prevents resources from being deleted

<details><summary>✅ Answer</summary>

**B.** A family of data governance, risk and compliance solutions

- A: That's the pricing calculator.
- B: Correct. Purview is a family of data governance, risk and compliance solutions that gives a unified view of your data.
- C: That describes Azure Cloud Shell.
- D: That describes resource locks.

Microsoft Purview helps you get a single, unified view of your data across on-premises, multicloud and SaaS sources.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 2. `lp3m2-002`

Microsoft Learn says Purview keeps you up to date on your data landscape through which THREE capabilities? (Select three.)

- **A.** Spending budget alerts by email
- **B.** Automated data discovery
- **C.** Sensitive data classification
- **D.** End-to-end data lineage
- **E.** Automatic VM right-sizing

<details><summary>💡 Hint</summary>

Purview is about knowing your data: finding it, labelling it and tracing it.

</details>

<details><summary>✅ Answer</summary>

**B.** Automated data discovery  
**C.** Sensitive data classification  
**D.** End-to-end data lineage

- A: Budget alerts are part of Cost Management.
- B: Correct. Purview discovers data automatically.
- C: Correct. Purview classifies sensitive data.
- D: Correct. Purview tracks data lineage from end to end.
- E: Right-sizing recommendations come from Azure Advisor.

Automated data discovery, sensitive data classification and end-to-end data lineage are the three highlights Learn lists for Purview.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 3. `lp3m2-003`

Your company stores customer files in Azure Storage, an on-premises SQL Server and Amazon S3. Compliance wants one place that shows where sensitive data lives across all of them. Which service fits best?

- **A.** Azure Policy
- **B.** Azure Advisor
- **C.** Azure Service Health
- **D.** Microsoft Purview

<details><summary>✅ Answer</summary>

**D.** Microsoft Purview

- A: Azure Policy enforces rules on Azure resource configuration. It doesn't map and classify data across S3 and on-premises databases.
- B: Advisor gives best-practice recommendations for Azure resources, not a data map.
- C: Service Health reports Azure outages and maintenance.
- D: Correct. Purview's unified data governance covers Azure, on-premises databases and other clouds such as Amazon S3, and identifies where sensitive data is stored.

Purview creates a map of your whole data estate, including other clouds, and identifies where sensitive data is stored.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 4. `lp3m2-004`

Which Microsoft product is described as a core component of the Microsoft Purview risk and compliance solutions?

- **A.** Azure Virtual Desktop
- **B.** Azure Kubernetes Service
- **C.** Microsoft 365
- **D.** Azure Arc

<details><summary>💡 Hint</summary>

Think of the product that holds a company's email, documents and Teams chats.

</details>

<details><summary>✅ Answer</summary>

**C.** Microsoft 365

- A: Azure Virtual Desktop delivers desktops from the cloud. It isn't part of Purview.
- B: AKS runs containers. It isn't part of Purview.
- C: Correct. Learn says Microsoft 365 is a core component, with services such as Teams, OneDrive and Exchange.
- D: Azure Arc extends Azure management to non-Azure resources. It isn't named as the core of Purview's risk and compliance area.

Microsoft 365 services such as Teams, OneDrive and Exchange are used by Purview's risk and compliance solutions to manage and monitor data.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 5. `lp3m2-005`

Match each goal to the Microsoft Purview solution area it belongs to.

Choices: **Risk and compliance** · **Unified data governance**

- Protect sensitive information shared in Teams and OneDrive
- Build a map of the data estate, with classification and lineage
- Help data consumers find valuable data in a secure environment
- Identify data risks and manage regulatory compliance requirements

<details><summary>💡 Hint</summary>

Protecting information and meeting rules, or finding and understanding information across systems?

</details>

<details><summary>✅ Answer</summary>

- Protect sensitive information shared in Teams and OneDrive → **Risk and compliance**. Risk and compliance uses Microsoft 365 services such as Teams, OneDrive and Exchange to protect sensitive data.
- Build a map of the data estate, with classification and lineage → **Unified data governance**. Creating an up-to-date map of the data estate is part of unified data governance.
- Help data consumers find valuable data in a secure environment → **Unified data governance**. Unified data governance creates a secure environment for data consumers to find valuable data.
- Identify data risks and manage regulatory compliance requirements → **Risk and compliance**. Identifying data risks and managing regulatory requirements is part of risk and compliance.

Risk and compliance protects data and handles regulation (with Microsoft 365 at its core). Unified data governance maps, classifies and helps people find data.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 6. `lp3m2-006`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Microsoft Purview can only govern data stored in Azure. | ☐ |
| Data lineage shows where data came from and how it moves. | ☐ |
| Microsoft Purview enforces which VM sizes can be deployed in a subscription. | ☐ |

<details><summary>💡 Hint</summary>

Purview reaches beyond Azure, and it governs data rather than infrastructure.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Microsoft Purview can only govern data stored in Azure. | No | Purview covers on-premises, multicloud (such as Amazon S3) and SaaS data as well as Azure. |
| Data lineage shows where data came from and how it moves. | Yes | End-to-end data lineage tracks data from its source through the systems it flows into. |
| Microsoft Purview enforces which VM sizes can be deployed in a subscription. | No | Restricting VM sizes is an Azure Policy job. Purview governs data, not resource configuration. |

Purview spans many data sources, provides lineage, and governs data rather than resource settings.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 7. `lp3m2-007`

A data team's question is: "This report shows a wrong customer total. Which source tables fed it, and which jobs transformed the data on the way?" Which Purview capability answers it?

- **A.** Azure Monitor alerts
- **B.** Automated data discovery
- **C.** Sensitive data classification
- **D.** End-to-end data lineage

<details><summary>💡 Hint</summary>

They need to follow the data backwards from the report to its origin.

</details>

<details><summary>✅ Answer</summary>

**D.** End-to-end data lineage

- A: Alerts notify you about conditions in monitoring data. They don't trace data flow.
- B: Discovery finds and catalogs data sources, but it doesn't show how data flowed into a particular report.
- C: Classification labels data as sensitive. It doesn't show where the data came from.
- D: Correct. Lineage shows where data came from and how it was transformed on the way to the report.

End-to-end lineage traces data from its source through every step it passes through, which is what you need to debug a wrong report.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 8. `lp3m2-008`

Some of a company's data sits in Hive databases on its own servers. Can Microsoft Purview's unified data governance include it?

- **A.** No, Purview works with Azure Storage
- **B.** Yes, after the data is moved to Amazon S3
- **C.** Yes, Hive databases are covered
- **D.** No, Purview governs Microsoft 365 data

<details><summary>💡 Hint</summary>

Purview's governance covers on-premises and multicloud sources too.

</details>

<details><summary>✅ Answer</summary>

**C.** Yes, Hive databases are covered

- A: Purview covers on-premises, multicloud and SaaS data.
- B: No move is needed.
- C: Correct. Learn lists data stored in Azure, SQL and Hive databases, locally, and in other clouds such as Amazon S3.
- D: Microsoft 365 is part of risk and compliance, but data governance covers much more.

Unified data governance covers Azure, SQL, Hive, on-premises and other clouds.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 9. `lp3m2-009`

A data team wants to manage who can access data across its whole estate, securely and at scale, and to generate insights about how data is stored and used. Which Purview solution area fits?

- **A.** Azure Policy initiatives
- **B.** Risk and compliance
- **C.** Unified data governance
- **D.** Resource locks

<details><summary>✅ Answer</summary>

**C.** Unified data governance

- A: Policy initiatives group policies for Azure resource configuration.
- B: Risk and compliance focuses on protecting sensitive data and regulatory requirements using Microsoft 365 services.
- C: Correct. Unified data governance helps manage access to data at scale and generate insights about storage and use.
- D: Locks stop resources being deleted or changed.

Map, find, share, get insights and manage access to data → unified data governance.

📘 Source: [Describe the purpose of Microsoft Purview](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/2-describe-purpose-microsoft-purview)

</details>

## 10. `lp3m2-010`

Your company wants to stop anyone creating resources that break its rules, without someone manually checking each resource. What should it use?

- **A.** Microsoft Purview
- **B.** Azure resource locks
- **C.** Azure Advisor
- **D.** Azure Policy

<details><summary>✅ Answer</summary>

**D.** Azure Policy

- A: Purview governs data (discovery, classification, lineage). It doesn't block resource deployments.
- B: Locks stop existing resources from being deleted or changed. They don't check new resources against rules.
- C: Advisor recommends improvements but doesn't block deployments.
- D: Correct. Azure Policy evaluates resources against your rules and can prevent non-compliant resources from being created.

Azure Policy can deny non-compliant deployments automatically, so nobody has to review each resource by hand.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 11. `lp3m2-011`

What is an Azure Policy initiative?

- **A.** A group of related policy definitions
- **B.** A script that creates resource groups
- **C.** A report of last month's Azure spending
- **D.** A lock that prevents a resource from being deleted

<details><summary>✅ Answer</summary>

**A.** A group of related policy definitions

- A: Correct. An initiative groups related policies to track compliance for a larger goal.
- B: Scripts are written with Azure PowerShell or the Azure CLI. They aren't initiatives.
- C: That's cost analysis in Cost Management.
- D: That's a resource lock (Delete type).

An initiative definition contains a set of policy definitions, such as the 100+ in Enable Monitoring in Azure Security Center.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 12. `lp3m2-012`

You assign a policy that allows only certain VM sizes. Ten VMs that use a disallowed size already existed before the assignment. What does Azure Policy do with them?

- **A.** It deletes them
- **B.** It ignores them because they were created earlier
- **C.** It evaluates them and reports them as non-compliant
- **D.** It moves them to a different subscription

<details><summary>✅ Answer</summary>

**C.** It evaluates them and reports them as non-compliant

- A: Azure Policy doesn't delete existing resources.
- B: Azure Policy evaluates all current VMs, including ones created before the policy.
- C: Correct. Existing VMs are evaluated and highlighted as non-compliant. The policy is also checked when VMs are created or resized.
- D: Azure Policy doesn't move resources between subscriptions.

Learn says Azure Policy evaluates and monitors all current VMs, including those created before the policy existed.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 13. `lp3m2-013`

You assign an Azure Policy to a resource group. Which resources does it apply to?

- **A.** All resources within that resource group
- **B.** Resources created by the person who assigned it
- **C.** Every resource in the subscription
- **D.** The resource group object itself, not the resources in it

<details><summary>💡 Hint</summary>

A policy applied at one level is inherited by what's below it. What sits below a resource group?

</details>

<details><summary>✅ Answer</summary>

**A.** All resources within that resource group

- A: Correct. Policies are inherited, so everything inside the resource group gets the policy.
- B: Policies apply by scope, not by who created a resource.
- C: A policy on a resource group doesn't reach other resource groups in the subscription.
- D: Policies flow down from the scope where they're assigned, so the resources inside are included.

Azure Policies are inherited: a policy set at a high level applies to everything that falls within it.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 14. `lp3m2-014`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Policy can automatically add a missing tag, such as AppName, to a resource. | ☐ |
| Changes suggested by Copilot in Azure skip Azure Policy checks. | ☐ |
| Azure Policy comes with built-in definitions for areas such as Storage, Networking and Compute. | ☐ |
| Resources can't be excluded from an Azure Policy once it's assigned. | ☐ |

<details><summary>💡 Hint</summary>

Policies can fix some problems, can have exceptions, and apply to every request however it's made.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Policy can automatically add a missing tag, such as AppName, to a resource. | Yes | Learn gives this as an example of automatic remediation. |
| Changes suggested by Copilot in Azure skip Azure Policy checks. | No | Azure Policy enforces your standards however a change was proposed, including by Copilot or agent-like automation. |
| Azure Policy comes with built-in definitions for areas such as Storage, Networking and Compute. | Yes | Built-in policy and initiative definitions exist for Storage, Networking, Compute, Security Center and Monitoring. |
| Resources can't be excluded from an Azure Policy once it's assigned. | No | You keep full control because resources can be marked as exceptions. |

Policy can remediate, applies to AI-assisted changes too, has built-in definitions, and allows exceptions.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 15. `lp3m2-015`

Match each requirement to the right tool.

Choices: **Azure Policy** · **Resource lock** · **Azure RBAC**

- Block deployments to any region other than Central India
- Make sure nobody deletes the production database by mistake, even an Owner
- Let the support team view resources but not change them
- Require every new resource to have a CostCenter tag

<details><summary>💡 Hint</summary>

Rules about resource settings, protection from accidents, or control over people?

</details>

<details><summary>✅ Answer</summary>

- Block deployments to any region other than Central India → **Azure Policy**. Allowed-locations rules control resource properties, which is Azure Policy.
- Make sure nobody deletes the production database by mistake, even an Owner → **Resource lock**. A Delete lock prevents deletion regardless of RBAC permissions, including for Owners.
- Let the support team view resources but not change them → **Azure RBAC**. Who can do what is controlled by role assignments (for example the Reader role) in Azure RBAC.
- Require every new resource to have a CostCenter tag → **Azure Policy**. Requiring tags on new resources is an Azure Policy rule.

Policy controls what a resource may look like, locks guard against accidental delete or change, and RBAC controls who can do what.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 16. `lp3m2-016`

An AI agent proposes deploying a premium VM SKU in a region your company doesn't allow. Your subscription has a Deny policy for allowed locations. What happens if someone approves the change?

- **A.** It succeeds because AI-proposed changes are trusted
- **B.** It succeeds, and Advisor raises a recommendation
- **C.** It's held until the Service Trust Portal approves it
- **D.** It's blocked by the Deny policy for allowed locations

<details><summary>💡 Hint</summary>

It doesn't matter who or what suggested the change. Does every request go through the same checks?

</details>

<details><summary>✅ Answer</summary>

**D.** It's blocked by the Deny policy for allowed locations

- A: Azure Policy applies regardless of how a change was proposed. AI suggestions aren't exempt.
- B: Advisor makes recommendations, but here the deny policy stops the deployment before it happens.
- C: The Service Trust Portal publishes Microsoft compliance documents. It doesn't approve deployments.
- D: Correct. Azure Policy enforces allowed locations no matter whether a person, a script or an AI agent proposed the change.

Learn's AI guardrails section says Azure Policy still enforces allowed locations, tags, SKUs and baselines regardless of how a change was proposed.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 17. `lp3m2-017`

A company requires an AppName tag on every resource and wants it added automatically when it's missing. Is this possible with Azure Policy?

- **A.** No, Policy reports but doesn't fix
- **B.** Yes, after a ReadOnly lock is added
- **C.** Yes, Policy can add the missing tag
- **D.** No, tags are added by hand

<details><summary>💡 Hint</summary>

Policy can do more than report. Some effects correct the resource.

</details>

<details><summary>✅ Answer</summary>

**C.** Yes, Policy can add the missing tag

- A: Policy can also prevent and, in some cases, remediate.
- B: Locks don't add tags; a ReadOnly lock would block changes.
- C: Correct. Learn's example: require an AppName tag and have Azure Policy add it when missing.
- D: Tags can be added by Policy, templates, CLI, PowerShell, the REST API or the portal.

Azure Policy can auto-remediate some issues, and resources can be marked as exceptions.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 18. `lp3m2-018`

A DevOps team wants Azure Policy checks in its CI/CD pipeline before and after deployment. What does Learn say?

- **A.** Azure Policy can't be used with pipelines at all
- **B.** Pipelines use resource locks instead of policies
- **C.** Policy integrates with Azure DevOps pipelines
- **D.** Policy checks run after resources are deleted

<details><summary>💡 Hint</summary>

Policy can work as part of a pipeline. Which answer allows checks at both stages?

</details>

<details><summary>✅ Answer</summary>

**C.** Policy integrates with Azure DevOps pipelines

- A: Learn says Policy does integrate with pipelines.
- B: Locks prevent deletion; they don't check compliance.
- C: Correct. Learn: Azure Policy integrates with Azure DevOps, applying policies in pre-deployment and post-deployment phases.
- D: Policy evaluates resources that exist and those being created.

Azure Policy + Azure DevOps = compliance checks in CI/CD.

📘 Source: [Describe the purpose of Azure Policy](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/3-describe-purpose-azure-policy)

</details>

## 19. `lp3m2-019`

An admin is worried that someone will accidentally delete a production database. What's the best way to prevent this?

- **A.** Microsoft Purview
- **B.** Azure resource locks
- **C.** Azure Policy
- **D.** Tags

<details><summary>✅ Answer</summary>

**B.** Azure resource locks

- A: Purview governs data, not the deletion of Azure resources.
- B: Correct. A Delete or ReadOnly lock prevents a resource from being deleted.
- C: Azure Policy controls resource properties and compliance. A lock is the tool designed to stop deletion.
- D: Tags are metadata. They can't prevent anything.

Resource locks exist to prevent resources from being accidentally deleted or changed.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 20. `lp3m2-020`

Which lock type lets authorized users read and modify a resource but not delete it?

- **A.** Reader
- **B.** Delete
- **C.** ReadOnly
- **D.** Audit

<details><summary>✅ Answer</summary>

**B.** Delete

- A: Reader is an RBAC role, not a lock type.
- B: Correct. A Delete lock allows reading and modifying, but blocks deletion.
- C: ReadOnly blocks updates as well as deletes.
- D: Audit is a type of Azure Policy effect, not a lock type.

There are two lock types: Delete (no delete) and ReadOnly (no update or delete).

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 21. `lp3m2-021`

You put a ReadOnly lock on a resource group. Which statement describes the effect on a VM inside that group?

- **A.** The VM can be read but can't be updated or deleted
- **B.** The VM can be resized but not deleted
- **C.** The VM isn't affected, because the lock sits on the resource group object
- **D.** The VM is deleted at the end of the day

<details><summary>💡 Hint</summary>

The lock's name tells you what's still possible. Remember that locks are inherited.

</details>

<details><summary>✅ Answer</summary>

**A.** The VM can be read but can't be updated or deleted

- A: Correct. The lock is inherited, and ReadOnly allows reading but blocks updates and deletes.
- B: Resizing is an update, and ReadOnly blocks updates. This describes a Delete lock instead.
- C: Locks are inherited, so resources inside the group get the lock too.
- D: Locks never delete resources. They protect them.

Locks are inherited from the resource group, and ReadOnly works like restricting everyone to Reader permissions.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 22. `lp3m2-022`

You are the Owner of a subscription and need to delete a storage account that has a Delete lock. What must you do?

- **A.** Remove the lock first, then delete the storage account
- **B.** Ask Microsoft support to delete it for you
- **C.** Nothing extra; Owners can delete locked resources directly
- **D.** Move the storage account to another region first

<details><summary>✅ Answer</summary>

**A.** Remove the lock first, then delete the storage account

- A: Correct. It's a two-step process: remove the lock, then perform the action.
- B: Support isn't needed. You can remove the lock yourself if you have permission.
- C: Locks apply regardless of RBAC permissions, so even an Owner is blocked.
- D: Moving regions doesn't remove a lock, and isn't how you unlock a resource.

Even an Owner must remove the lock before performing the blocked action.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 23. `lp3m2-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A lock placed on a subscription applies to the resource groups and resources in that subscription. | ☐ |
| Resource locks can be managed only through the Azure portal. | ☐ |
| A user with the Owner role can update a resource that has a ReadOnly lock without removing the lock. | ☐ |
| A ReadOnly lock is similar to giving all authorized users the permissions of the Reader role. | ☐ |

<details><summary>💡 Hint</summary>

Locks apply even to Owners, and more than one tool can manage them.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A lock placed on a subscription applies to the resource groups and resources in that subscription. | Yes | Locks are inherited by everything below the scope where they're applied. |
| Resource locks can be managed only through the Azure portal. | No | Locks can be managed in the portal, with PowerShell, the Azure CLI or an ARM template. |
| A user with the Owner role can update a resource that has a ReadOnly lock without removing the lock. | No | Locks apply regardless of RBAC. The Owner must remove the lock first. |
| A ReadOnly lock is similar to giving all authorized users the permissions of the Reader role. | Yes | Learn makes exactly this comparison. |

Locks are inherited, can be managed many ways, override RBAC, and ReadOnly behaves like Reader.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 24. `lp3m2-024`

An Owner needs to change the settings of a VM that has a ReadOnly lock, and wants it protected again afterwards. Put the steps in order.

- Apply the ReadOnly lock again
- Change the VM's settings
- Remove the ReadOnly lock from the VM

<details><summary>💡 Hint</summary>

The lock blocks the change, so it has to be dealt with first. Don't forget the last step.

</details>

<details><summary>✅ Answer</summary>

1. Remove the ReadOnly lock from the VM
2. Change the VM's settings
3. Apply the ReadOnly lock again

Locks apply regardless of RBAC, so even an Owner first removes the lock, then makes the change, then reapplies the lock to keep the protection.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 25. `lp3m2-025`

A resource group has a Delete lock. Match each action to its result.

Choices: **Allowed** · **Blocked by the lock**

- A Contributor changes a web app's settings in the group
- An Owner deletes a storage account in the group without removing the lock
- A Reader views the list of resources in the group
- A Contributor deletes the whole resource group

<details><summary>💡 Hint</summary>

This lock type stops one kind of action. Reading and changing are still possible.

</details>

<details><summary>✅ Answer</summary>

- A Contributor changes a web app's settings in the group → **Allowed**. A Delete lock still allows authorized users to read and modify resources.
- An Owner deletes a storage account in the group without removing the lock → **Blocked by the lock**. The lock is inherited and applies regardless of RBAC, so the delete is blocked.
- A Reader views the list of resources in the group → **Allowed**. Reading is allowed under both lock types, and Reader has read access.
- A Contributor deletes the whole resource group → **Blocked by the lock**. Deleting the locked resource group itself is blocked.

A Delete lock allows reads and changes but blocks every delete, for every role, until the lock is removed.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 26. `lp3m2-026`

An admin wants to see and add locks on a storage account in the Azure portal. Where should they go?

- **A.** The Azure Advisor dashboard
- **B.** Cost analysis in Cost Management
- **C.** The resource's Settings > Locks
- **D.** The Service Trust Portal library

<details><summary>💡 Hint</summary>

Look on the resource itself, in the section where its configuration lives.

</details>

<details><summary>✅ Answer</summary>

**C.** The resource's Settings > Locks

- A: Advisor gives recommendations; it doesn't manage locks.
- B: Cost analysis shows spending.
- C: Correct. Learn: in the portal, go to the Locks section of any resource's Settings pane.
- D: The Service Trust Portal shares Microsoft compliance documents.

Portal: resource → Settings → Locks. Also PowerShell, CLI or ARM templates.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 27. `lp3m2-027`

A company already uses Azure RBAC carefully. A manager asks why it should also add resource locks. What's Learn's answer?

- **A.** Locks make the protected resources cheaper
- **B.** Authorized people could still delete things
- **C.** Locks replace RBAC and its role assignments
- **D.** RBAC doesn't work on storage accounts

<details><summary>💡 Hint</summary>

RBAC decides who may act. What about a mistake made by someone who is allowed to act?

</details>

<details><summary>✅ Answer</summary>

**B.** Authorized people could still delete things

- A: Locks have no effect on cost.
- B: Correct. Learn: even with RBAC, people with the right level of access could delete critical resources. Locks add protection.
- C: Locks add to RBAC; they don't replace it.
- D: RBAC works on all Azure resources through Resource Manager.

RBAC decides who; locks protect against mistakes by people who are allowed.

📘 Source: [Describe the purpose of resource locks](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/4-describe-purpose-resource-locks)

</details>

## 28. `lp3m2-028`

What is the purpose of the Microsoft Service Trust Portal?

- **A.** To estimate Azure costs before deployment
- **B.** To share Microsoft's security and compliance practices
- **C.** To show the health of the Azure services you use
- **D.** To enforce rules on Azure resource configurations

<details><summary>✅ Answer</summary>

**B.** To share Microsoft's security and compliance practices

- A: That's the pricing calculator.
- B: Correct. The Service Trust Portal gives access to information about Microsoft's security, privacy and compliance practices.
- C: That's Azure Service Health.
- D: That's Azure Policy.

The Service Trust Portal shares how Microsoft implements controls and processes to protect its cloud services and customer data.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 29. `lp3m2-029`

In the Service Trust Portal, which section collects the documents you've pinned and can notify you when they're updated?

- **A.** Azure Status
- **B.** Cost alerts
- **C.** All Documents
- **D.** My Library

<details><summary>💡 Hint</summary>

You want your own saved collection with notifications, not the full list.

</details>

<details><summary>✅ Answer</summary>

**D.** My Library

- A: Azure Status is part of Azure Service Health, not the Service Trust Portal.
- B: Cost alerts are part of Cost Management.
- C: All Documents is where you browse every document and can pin them, but the pinned collection and update notifications are in My Library.
- D: Correct. My Library holds your saved documents and can notify you when they're updated.

My Library stores pinned documents and can send notifications when they change. All Documents is the single landing place for every document.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 30. `lp3m2-030`

An auditor wants to read a Microsoft compliance report that requires signing in. What does Microsoft Learn say is needed?

- **A.** An Azure free account and a credit card
- **B.** An Entra work or school account and accepting an NDA
- **C.** An Enterprise Agreement with Azure Prepayment
- **D.** A subscription that has a ReadOnly lock applied to it

<details><summary>✅ Answer</summary>

**B.** An Entra work or school account and accepting an NDA

- A: A credit card isn't part of accessing the Service Trust Portal.
- B: Correct. Sign in with a Microsoft cloud services account (Entra work or school) and accept the non-disclosure agreement for compliance materials.
- C: Learn doesn't tie access to an Enterprise Agreement.
- D: Locks protect resources. They have nothing to do with accessing compliance documents.

Some Service Trust Portal resources require an authenticated Microsoft Entra work or school account and acceptance of Microsoft's NDA.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 31. `lp3m2-031`

For how long are Service Trust Portal reports and documents available to download?

- **A.** For 30 days after publishing, then archived
- **B.** At least 12 months, or until a new version appears
- **C.** Until the end of the current billing cycle
- **D.** For the day they are published, then removed

<details><summary>💡 Hint</summary>

Auditors need documents for a long time. Choose the longest period offered.

</details>

<details><summary>✅ Answer</summary>

**B.** At least 12 months, or until a new version appears

- A: 30 days is the free trial credit window, not the document availability period.
- B: Correct. Learn says documents are available for at least 12 months after publishing or until a new version becomes available.
- C: Billing cycles are unrelated to Service Trust Portal documents.
- D: Documents stay available much longer than a single day.

Reports stay downloadable for at least 12 months after publishing or until a newer version replaces them.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 32. `lp3m2-032`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| The Service Trust Portal can block non-compliant resources from being deployed in your subscription. | ☐ |
| The Service Trust Portal contains details about how Microsoft implements controls to protect its cloud services. | ☐ |
| All Documents is a single landing place for documents in the Service Trust Portal. | ☐ |

<details><summary>💡 Hint</summary>

The portal shares information. Does it control what you deploy?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| The Service Trust Portal can block non-compliant resources from being deployed in your subscription. | No | Blocking non-compliant deployments is Azure Policy's job. The Service Trust Portal provides documents about Microsoft's practices. |
| The Service Trust Portal contains details about how Microsoft implements controls to protect its cloud services. | Yes | It contains details about Microsoft's implementation of controls and processes that protect its cloud services and customer data. |
| All Documents is a single landing place for documents in the Service Trust Portal. | Yes | Learn describes All Documents as the single landing place for documents. |

The portal is for reading Microsoft's compliance information, not for enforcing rules in your environment.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 33. `lp3m2-033`

Match each need to the right Microsoft service.

Choices: **Service Trust Portal** · **Microsoft Purview** · **Azure Policy**

- Download Microsoft's audit reports to show your regulator how the cloud provider protects data
- Find out which of your company's databases contain sensitive customer data
- Make sure your own storage accounts can't be created without encryption settings you require

<details><summary>✅ Answer</summary>

- Download Microsoft's audit reports to show your regulator how the cloud provider protects data → **Service Trust Portal**. Microsoft's own compliance reports and controls are published in the Service Trust Portal.
- Find out which of your company's databases contain sensitive customer data → **Microsoft Purview**. Purview discovers and classifies your own data across your estate.
- Make sure your own storage accounts can't be created without encryption settings you require → **Azure Policy**. Enforcing configuration rules on your resources is Azure Policy.

Microsoft's compliance evidence → Service Trust Portal. Your data → Purview. Your resource configuration → Azure Policy.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 34. `lp3m2-034`

A student says: "The Service Trust Portal checks my Azure resources and tells me which ones break ISO 27001." What's the best correction?

- **A.** Not quite: it's an outage history page, and Azure Status checks compliance
- **B.** Not quite: it's a billing portal that EA customers use to track Prepayment
- **C.** Not quite: it shares Microsoft's compliance docs; Azure Policy checks your resources
- **D.** Correct: it scans each customer subscription daily and lists ISO 27001 gaps

<details><summary>💡 Hint</summary>

The portal publishes documents about Microsoft's own compliance. Which service evaluates your resources?

</details>

<details><summary>✅ Answer</summary>

**C.** Not quite: it shares Microsoft's compliance docs; Azure Policy checks your resources

- A: Outage information is in Azure Service Health, and Azure Status doesn't check compliance either.
- B: Billing and Prepayment for EA customers are handled in Cost Management and billing, not the Service Trust Portal.
- C: Correct. It's a source of Microsoft's compliance documentation. Evaluating your own resources against standards is done with Azure Policy (for example compliance initiatives).
- D: The Service Trust Portal doesn't scan customer subscriptions.

The Service Trust Portal describes Microsoft's practices. Your own compliance posture is evaluated with tools like Azure Policy.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 35. `lp3m2-035`

An auditor wants one single landing place to browse every document on the Service Trust Portal and pin the useful ones. Which section fits?

- **A.** My Library
- **B.** All Documents
- **C.** Cost alerts
- **D.** Azure Advisor

<details><summary>💡 Hint</summary>

They want to browse everything, not only what they've already saved.

</details>

<details><summary>✅ Answer</summary>

**B.** All Documents

- A: My Library holds the documents you've already pinned.
- B: Correct. All Documents is a single landing place for documents, and you can pin documents from there to My Library.
- C: Cost alerts are part of Cost Management.
- D: Advisor isn't part of the Service Trust Portal.

All Documents = browse everything; My Library = your pinned documents with update notifications.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

## 36. `lp3m2-036`

Match each Service Trust Portal main-menu item to what it does.

Choices: **Service Trust Portal** · **My Library** · **All Documents**

- Quick link back to the home page
- Saved (pinned) documents, with notifications when they're updated
- A single landing place for every document, where you can pin them

<details><summary>💡 Hint</summary>

One is the home page, one is your saved items and one is the complete list.

</details>

<details><summary>✅ Answer</summary>

- Quick link back to the home page → **Service Trust Portal**. The Service Trust Portal menu item returns you to the home page.
- Saved (pinned) documents, with notifications when they're updated → **My Library**. My Library stores pinned documents and can notify you of updates.
- A single landing place for every document, where you can pin them → **All Documents**. All Documents is the single landing place.

Main menu: Service Trust Portal (home), My Library, All Documents.

📘 Source: [Describe the purpose of the Service Trust portal](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-azure-for-governance-compliance/6-describe-purpose-service-trust-portal)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
