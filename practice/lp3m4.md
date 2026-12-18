# Practice: LP3 · M4 Describe monitoring tools in Azure

> 36 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp3m4.md) · [interactive version](https://aryantripathi.dev/az-900/lp-3/describe-monitoring-tools-azure)

## 1. `lp3m4-001`

Which is not one of the recommendation categories for Azure Advisor?

- **A.** Operational Excellence
- **B.** Cost
- **C.** Capacity
- **D.** Reliability

<details><summary>💡 Hint</summary>

Advisor's five categories are Reliability, Security, Performance, Cost and one more. Which option is the outsider?

</details>

<details><summary>✅ Answer</summary>

**C.** Capacity

- A: Operational Excellence is one of the five Advisor categories.
- B: Cost is one of the five Advisor categories.
- C: Correct. Capacity isn't an Advisor category.
- D: Reliability is one of the five Advisor categories.

The five categories are Reliability, Security, Performance, Operational Excellence and Cost.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 2. `lp3m4-002`

What does Azure Advisor do?

- **A.** It projects on-premises servers into Azure Resource Manager
- **B.** It prevents resources from being deleted
- **C.** It recommends improvements based on your deployed resources
- **D.** It estimates the cost of resources you haven't deployed yet

<details><summary>💡 Hint</summary>

It looks at what you already run. What does it give you?

</details>

<details><summary>✅ Answer</summary>

**C.** It recommends improvements based on your deployed resources

- A: Projecting non-Azure resources into ARM is Azure Arc.
- B: Preventing deletion is what resource locks do.
- C: Correct. Advisor is a personalized best-practices guide based on your actual resources.
- D: Estimating costs before deployment is the pricing calculator.

Advisor analyzes your deployed resources and recommends improvements, each with a suggested action.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 3. `lp3m4-003`

Advisor recommends resizing a VM, but your team has a planned upgrade next month and doesn't want to act now. What can you do with the recommendation?

- **A.** Postpone it until after the upgrade
- **B.** Move it to the Service Trust Portal
- **C.** Nothing, Advisor applies it after 7 days
- **D.** Convert it into a resource lock

<details><summary>💡 Hint</summary>

You agree with it, just not yet.

</details>

<details><summary>✅ Answer</summary>

**A.** Postpone it until after the upgrade

- A: Correct. Each recommendation can be acted on right away, postponed or dismissed.
- B: The Service Trust Portal is for Microsoft compliance documents.
- C: Advisor doesn't apply changes automatically. You decide.
- D: Recommendations can't be turned into locks.

Advisor recommendations include a suggested action that you can take right away, postpone or dismiss.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 4. `lp3m4-004`

An admin wants to see Advisor recommendations for only one resource group in one of several subscriptions. Is this possible?

- **A.** Yes, the dashboard can be filtered by subscription, resource group or service
- **B.** No, the dashboard shows one subscription at a time, without filters
- **C.** No, Advisor works at the management group level and not below
- **D.** Yes, but you'd have to export the data to the pricing calculator

<details><summary>✅ Answer</summary>

**A.** Yes, the dashboard can be filtered by subscription, resource group or service

- A: Correct. Learn says you can filter by subscription, resource group or service.
- B: The dashboard shows recommendations for all your subscriptions and supports filters.
- C: Advisor isn't limited to management groups.
- D: The pricing calculator isn't connected to Advisor.

The Advisor dashboard covers all your subscriptions and can be filtered by subscription, resource group or service.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 5. `lp3m4-005`

Match each Advisor recommendation to its category.

Choices: **Reliability** · **Security** · **Performance** · **Cost**

- Shut down a VM that has averaged 2% CPU for a month
- A VM has a vulnerability that could lead to a breach
- An app's single instance is a configuration risk to its availability
- A database is hitting its limits and slowing the app down

<details><summary>💡 Hint</summary>

Continuity, threats, speed or spending?

</details>

<details><summary>✅ Answer</summary>

- Shut down a VM that has averaged 2% CPU for a month → **Cost**. Reducing spend on an underused resource is a Cost recommendation.
- A VM has a vulnerability that could lead to a breach → **Security**. Threats and vulnerabilities are the Security category.
- An app's single instance is a configuration risk to its availability → **Reliability**. Configuration risks that could stop an app running are the Reliability category.
- A database is hitting its limits and slowing the app down → **Performance**. Changes that speed up your applications are the Performance category.

Reliability keeps apps running, Security finds vulnerabilities, Performance speeds things up, and Cost lowers spending.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 6. `lp3m4-006`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Advisor can notify you when new recommendations appear. | ☐ |
| Azure Advisor blocks deployments that don't follow its recommendations. | ☐ |
| Operational Excellence recommendations suggest improvements to workflows and deployments. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Advisor can notify you when new recommendations appear. | Yes | You can set up notifications for new recommendations. |
| Azure Advisor blocks deployments that don't follow its recommendations. | No | Advisor only recommends. Blocking non-compliant deployments is Azure Policy's job. |
| Operational Excellence recommendations suggest improvements to workflows and deployments. | Yes | That's how Learn describes the Operational Excellence category. |

Advisor notifies and recommends; it doesn't enforce.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 7. `lp3m4-007`

Your manager asks for one place in the portal that gives personalized suggestions to cut Azure spending and close security gaps on resources you already run. Which service is it?

- **A.** Azure Status
- **B.** Microsoft Purview
- **C.** Azure pricing calculator
- **D.** Azure Advisor

<details><summary>💡 Hint</summary>

Suggestions for resources you already run, covering both savings and security.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Advisor

- A: Azure Status shows global Azure health, not personalized suggestions.
- B: Purview governs data. It doesn't recommend cost savings for resources.
- C: The calculator estimates planned resources. It doesn't analyze what you already run.
- D: Correct. Advisor's Cost and Security categories cover both, based on your actual resources.

Advisor is a personalized best-practices guide built into the portal, covering cost, security, reliability, performance and operational excellence.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 8. `lp3m4-008`

Advisor recommends a change the team has decided it will never make, because it doesn't fit their design. What can they do with the recommendation?

- **A.** Delete Azure Advisor from the portal
- **B.** Put a lock on the recommendation
- **C.** Move the recommendation to another region
- **D.** Dismiss the recommendation

<details><summary>💡 Hint</summary>

They'll never act on it. Is there a way to clear it from the list?

</details>

<details><summary>✅ Answer</summary>

**D.** Dismiss the recommendation

- A: Advisor is built into the portal; you don't delete it.
- B: Locks apply to resources, not recommendations.
- C: Recommendations don't live in regions.
- D: Correct. Each recommendation can be acted on right away, postponed or dismissed.

Act now, postpone, or dismiss.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 9. `lp3m4-009`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Advisor recommendations fall into five categories. | ☐ |
| Azure Advisor is a third-party tool bought from Azure Marketplace. | ☐ |
| Advisor's Performance category finds ways to reduce your Azure spending. | ☐ |
| Advisor's Reliability category flags configuration risks. | ☐ |

<details><summary>💡 Hint</summary>

Spending and speed are separate categories. Advisor is a built-in Azure service.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Advisor recommendations fall into five categories. | Yes | Reliability, Security, Performance, Operational Excellence and Cost. |
| Azure Advisor is a third-party tool bought from Azure Marketplace. | No | Advisor is a personalized best-practices guide built into the Azure portal. |
| Advisor's Performance category finds ways to reduce your Azure spending. | No | That's the Cost category. Performance identifies changes that speed up your applications. |
| Advisor's Reliability category flags configuration risks. | Yes | Reliability helps keep apps running by flagging configuration risks. |

Five categories, built into the portal; know what each category does.

📘 Source: [Describe the purpose of Azure Advisor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/2-describe-purpose-of-azure-advisor)

</details>

## 10. `lp3m4-010`

Which part of Azure Service Health gives a global view of Azure health across all services and regions?

- **A.** Azure Advisor
- **B.** Azure Status
- **C.** Service Health
- **D.** Resource Health

<details><summary>✅ Answer</summary>

**B.** Azure Status

- A: Advisor gives recommendations. It isn't one of the three health views.
- B: Correct. Azure Status shows Azure health across all services and regions.
- C: Service Health focuses on the services and regions you use, not all of them.
- D: Resource Health focuses on individual resources, not the global picture.

Azure Status is the broadest view: everything in Azure, worldwide.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 11. `lp3m4-011`

A virtual machine has stopped responding. Which view tells the team whether that specific VM is running normally, and whether the problem is on Azure's side or theirs?

- **A.** Azure Policy
- **B.** Resource Health
- **C.** Azure Status
- **D.** Cost analysis

<details><summary>💡 Hint</summary>

The question is about one specific resource, so you need the narrowest view.

</details>

<details><summary>✅ Answer</summary>

**B.** Resource Health

- A: Azure Policy checks compliance, not health.
- B: Correct. Resource Health zooms in on individual resources and says whose side a problem is on.
- C: Azure Status is global and doesn't look at your specific VM.
- D: Cost analysis shows spending, not health.

Resource Health is the narrowest view: one specific resource and the cause of its problem.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 12. `lp3m4-012`

You receive an email that VMs in an Azure region where you have VMs deployed are experiencing an outage. Which component of Azure Service Health will tell you whether your application is impacted?

- **A.** Resource Health
- **B.** Service Health
- **C.** Azure Advisor
- **D.** Azure Status

<details><summary>✅ Answer</summary>

**A.** Resource Health

- A: Correct. Resource Health tells you whether your specific resources are running normally or affected.
- B: Service Health shows events for the services and regions you use, but not whether each of your resources is affected.
- C: Advisor gives recommendations, not health status.
- D: Azure Status shows the global picture, not the impact on your specific resources.

This is Learn's knowledge-check question. To see if your own resources (and so your app) are affected, use Resource Health.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 13. `lp3m4-013`

Which TWO kinds of information does the Service Health view show for the services and regions you use? (Select two.)

- **A.** Health advisories
- **B.** Sensitive data classification
- **C.** Planned maintenance
- **D.** Monthly spending by resource group

<details><summary>💡 Hint</summary>

Choose items about the condition of Azure services, not about spending or data.

</details>

<details><summary>✅ Answer</summary>

**A.** Health advisories  
**C.** Planned maintenance

- A: Correct. Service Health shows health advisories relevant to you.
- B: Data classification is a Microsoft Purview capability.
- C: Correct. Service Health shows planned maintenance relevant to you.
- D: Spending is shown in Cost Management.

Service Health shows outages, planned maintenance and health advisories for your environment, and you can set alerts on them.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 14. `lp3m4-014`

Order the three Azure Service Health views from the broadest scope to the narrowest.

- Azure Status
- Resource Health
- Service Health

<details><summary>💡 Hint</summary>

Start with all of Azure worldwide, and finish with one item you own.

</details>

<details><summary>✅ Answer</summary>

1. Azure Status
2. Service Health
3. Resource Health

Azure Status covers all of Azure, Service Health covers the services and regions you use, and Resource Health covers one resource.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 15. `lp3m4-015`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Service Health can send you alerts about issues that affect the services you use. | ☐ |
| Azure Service Health deletes old alerts as soon as an issue is resolved. | ☐ |
| Azure Status shows only the services you have deployed. | ☐ |
| When an event affects your workloads, Service Health provides links to support. | ☐ |

<details><summary>💡 Hint</summary>

One view is global and shows everything. Past events stay available for you to review.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Service Health can send you alerts about issues that affect the services you use. | Yes | You can set up alerts in Service Health so you're notified automatically. |
| Azure Service Health deletes old alerts as soon as an issue is resolved. | No | Historical alerts are retained so you can spot recurring trends. |
| Azure Status shows only the services you have deployed. | No | Azure Status is global: all services and all regions. Service Health is the personalized view. |
| When an event affects your workloads, Service Health provides links to support. | Yes | Learn describes support links as part of Service Health's operational value. |

Service Health has alerts and support links, keeps history, and Azure Status is the global (not personalized) view.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 16. `lp3m4-016`

Match each situation to the right view.

Choices: **Azure Status** · **Service Health** · **Resource Health**

- News sites report a big cloud outage and you want to know whether Azure is involved
- You want to be told in advance about planned maintenance in the regions you use
- One VM isn't responding and you need to know whether Azure is at fault

<details><summary>💡 Hint</summary>

All of Azure, the services you use, or one single resource?

</details>

<details><summary>✅ Answer</summary>

- News sites report a big cloud outage and you want to know whether Azure is involved → **Azure Status**. Azure Status gives the global picture across all services and regions.
- You want to be told in advance about planned maintenance in the regions you use → **Service Health**. Service Health shows planned maintenance for the services and regions you use, with alerts.
- One VM isn't responding and you need to know whether Azure is at fault → **Resource Health**. Resource Health tells you if a specific resource has a problem and whether it's on Azure's side or yours.

Global → Azure Status. Your services and regions → Service Health. One resource → Resource Health.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 17. `lp3m4-017`

Service Health shows a team only the outages and maintenance relevant to the services and regions it uses. How does it know which ones matter?

- **A.** It shows every Azure service in every region
- **B.** You're signed in to your account
- **C.** It reads your Service Trust Portal library
- **D.** You email Microsoft a list of services each month

<details><summary>💡 Hint</summary>

The view is personalized. What tells Azure who you are and what you use?

</details>

<details><summary>✅ Answer</summary>

**B.** You're signed in to your account

- A: That's Azure Status, the global view.
- B: Correct. Learn: because you're signed in, Service Health knows which services matter to you.
- C: The Service Trust Portal is unrelated.
- D: No list is needed.

Service Health is personalized because you're signed in.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 18. `lp3m4-018`

An ops lead suspects the same type of Azure issue hits their region every few months and wants to check past events. What does Learn say helps?

- **A.** The Service Trust Portal keeps them
- **B.** Alerts are deleted once resolved
- **C.** Azure Advisor keeps the health history
- **D.** Historical alerts are kept for trends

<details><summary>💡 Hint</summary>

Looking back over past events needs a record. Does Service Health keep one?

</details>

<details><summary>✅ Answer</summary>

**D.** Historical alerts are kept for trends

- A: The Service Trust Portal holds compliance documents.
- B: Alerts are retained, not deleted.
- C: Advisor gives recommendations; it isn't the place for health history.
- D: Correct. Learn: historical alerts are retained so you can spot recurring trends.

Service Health keeps history for trend spotting and links to support.

📘 Source: [Describe Azure Service Health](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/3-describe-azure-service-health)

</details>

## 19. `lp3m4-019`

What is Azure Monitor?

- **A.** A portal where Microsoft publishes its compliance documents
- **B.** A declarative language for writing Azure deployment templates
- **C.** A tool for estimating what future Azure resources will cost
- **D.** A platform that collects, analyzes and acts on monitoring data

<details><summary>💡 Hint</summary>

It gathers logs and metrics and lets you respond to them.

</details>

<details><summary>✅ Answer</summary>

**D.** A platform that collects, analyzes and acts on monitoring data

- A: That's the Service Trust Portal.
- B: That's Bicep (or ARM template JSON).
- C: That's the pricing calculator.
- D: Correct. Azure Monitor collects logs and metrics, stores them centrally, and makes them available through dashboards, queries and alerts.

Azure Monitor is the platform for monitoring data across your resources and applications.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 20. `lp3m4-020`

An engineer wants to write and run queries against the data that Azure Monitor collects. Which tool in the Azure portal should they open?

- **A.** Azure Advisor
- **B.** Log Analytics
- **C.** Resource Health
- **D.** Azure Arc

<details><summary>💡 Hint</summary>

You need the place where queries against collected logs are written.

</details>

<details><summary>✅ Answer</summary>

**B.** Log Analytics

- A: Advisor shows recommendations. It isn't a query tool.
- B: Correct. Log Analytics is where you write and run queries on Azure Monitor data.
- C: Resource Health shows the health of individual resources, not query results.
- D: Arc extends management to non-Azure resources.

Log Analytics lets you do anything from simple filtering (all errors in the last hour) to advanced trend analysis.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 21. `lp3m4-021`

Your servers run in Azure, in an on-premises datacenter and in another cloud. Can Azure Monitor collect data from all of them?

- **A.** No, Azure Monitor works with Azure resources and nothing else
- **B.** Yes, it works with Azure, on-premises and multicloud environments
- **C.** Yes, but just for servers that are in the same Azure region
- **D.** Yes, but just for servers that run the Windows operating system

<details><summary>💡 Hint</summary>

Azure Monitor isn't limited to where the server runs.

</details>

<details><summary>✅ Answer</summary>

**B.** Yes, it works with Azure, on-premises and multicloud environments

- A: Learn says Azure Monitor works with on-premises and multicloud environments as well as Azure.
- B: Correct. Azure Monitor works across Azure, on-premises and multicloud.
- C: Region doesn't limit Azure Monitor's reach.
- D: Learn doesn't restrict Azure Monitor to Windows.

Azure Monitor collects data from Azure, on-premises and multicloud sources and stores it centrally.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 22. `lp3m4-022`

From which TWO layers does Azure Monitor gather logs and metrics, according to Microsoft Learn? (Select two.)

- **A.** Applications
- **B.** The Service Trust Portal
- **C.** The Azure pricing calculator
- **D.** Operating systems

<details><summary>💡 Hint</summary>

Think of the layers of a running system, from the code down to the platform.

</details>

<details><summary>✅ Answer</summary>

**A.** Applications  
**D.** Operating systems

- A: Correct. Azure Monitor collects data from applications.
- B: The Service Trust Portal is a document library, not a monitored layer.
- C: The pricing calculator is a planning tool, not a monitored layer.
- D: Correct. Azure Monitor collects data from operating systems.

Azure Monitor gathers logs and metrics from your applications, operating systems and network layers.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 23. `lp3m4-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Monitor stores the data it collects centrally. | ☐ |
| Log Analytics can only do simple filtering, not analysis of trends over time. | ☐ |
| Azure Monitor and Azure Service Health are two names for the same service. | ☐ |

<details><summary>💡 Hint</summary>

Advanced analysis such as trends is possible in Log Analytics. Platform health is a different service.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Monitor stores the data it collects centrally. | Yes | It stores data centrally and makes it available through dashboards, queries and alerts. |
| Log Analytics can only do simple filtering, not analysis of trends over time. | No | Log Analytics supports simple filtering and advanced analytics, such as visualizing trends. |
| Azure Monitor and Azure Service Health are two names for the same service. | No | Service Health reports on Azure's services. Azure Monitor collects data from your own resources and apps. |

Azure Monitor centralizes your data, Log Analytics queries it, and Service Health is a separate service about Azure itself.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 24. `lp3m4-024`

Match each question to the tool that answers it.

Choices: **Log Analytics** · **Resource Health** · **Azure Advisor**

- "Show every error our web servers logged in the last hour"
- "Is this VM down because of a problem on Azure's side?"
- "How could we make our deployment more reliable?"

<details><summary>💡 Hint</summary>

Searching logs, checking one resource's condition, or getting suggestions?

</details>

<details><summary>✅ Answer</summary>

- "Show every error our web servers logged in the last hour" → **Log Analytics**. Querying collected log data is done in Log Analytics.
- "Is this VM down because of a problem on Azure's side?" → **Resource Health**. Resource Health tells you whether a resource's problem is on Azure's side or yours.
- "How could we make our deployment more reliable?" → **Azure Advisor**. Advisor recommends improvements, including reliability.

Query your data → Log Analytics. Health of one resource → Resource Health. Improvement suggestions → Advisor.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 25. `lp3m4-025`

A support engineer wants to know how many failed sign-in errors their app logged each day for the past month, shown as a trend. What should they use?

- **A.** A ReadOnly lock that freezes the app's settings
- **B.** A Log Analytics query over the collected logs
- **C.** The Azure pricing calculator's monthly estimate
- **D.** The global Azure Status page for the last month

<details><summary>💡 Hint</summary>

Counting errors per day over a month means querying stored records.

</details>

<details><summary>✅ Answer</summary>

**B.** A Log Analytics query over the collected logs

- A: A lock prevents changes. It doesn't analyze logs.
- B: Correct. Log Analytics can run advanced queries to visualize trends over time.
- C: The calculator estimates costs. It has no log data.
- D: Azure Status shows global Azure health, not your app's logs.

Log Analytics goes beyond simple filtering: it can analyze and visualize trends over time.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 26. `lp3m4-026`

An ops team wants the logs and metrics it collects to be stored centrally and available through dashboards, queries and alerts. Which Azure service does this?

- **A.** Azure Monitor
- **B.** Azure Status
- **C.** Azure Marketplace
- **D.** Microsoft Purview

<details><summary>✅ Answer</summary>

**A.** Azure Monitor

- A: Correct. Azure Monitor gathers logs and metrics, stores them centrally and makes them available through dashboards, queries and alerts.
- B: Azure Status shows global Azure health.
- C: Marketplace sells third-party solutions.
- D: Purview governs data estates, not monitoring telemetry.

Collect, analyze and act on monitoring data → Azure Monitor.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 27. `lp3m4-027`

Match each data example to whether Azure Monitor treats it as a metric or a log.

Choices: **Metric** · **Log**

- CPU percentage sampled every minute
- An error message with a timestamp
- Network bytes in per minute
- A record that a user signed in at 09:02

<details><summary>✅ Answer</summary>

- CPU percentage sampled every minute → **Metric**. Metrics are numbers measured over time.
- An error message with a timestamp → **Log**. Logs are records of events.
- Network bytes in per minute → **Metric**. A number measured over time is a metric.
- A record that a user signed in at 09:02 → **Log**. An event record is a log.

Metrics = numbers over time; logs = event records.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 28. `lp3m4-028`

An ops team wants the on-call engineer emailed and a runbook started whenever an Azure Monitor alert fires. Which part of an alert controls this?

- **A.** The action group
- **B.** The resource lock
- **C.** The alert rule
- **D.** The initiative

<details><summary>💡 Hint</summary>

One part decides when the alert fires. Another decides who is told and what runs.

</details>

<details><summary>✅ Answer</summary>

**A.** The action group

- A: Correct. The action group controls who gets notified and what happens next.
- B: Locks prevent deletion or changes. They aren't part of alerting.
- C: The alert rule specifies the condition, not who is notified.
- D: Initiatives group Azure Policy definitions.

An alert rule defines the condition; an action group defines the notifications and actions.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 29. `lp3m4-029`

A developer wants to monitor the performance and usage of a live web application. Which Azure Monitor feature fits?

- **A.** Microsoft Purview
- **B.** Application Insights
- **C.** Azure Arc
- **D.** Azure Status

<details><summary>✅ Answer</summary>

**B.** Application Insights

- A: Purview governs data, not app performance.
- B: Correct. Application Insights monitors web app performance and usage.
- C: Arc extends Azure management to non-Azure resources.
- D: Azure Status shows the global health of Azure services.

Application Insights tracks request rates, response times, failures, dependencies, page loads, users and server counters.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 30. `lp3m4-030`

You want an email when a VM's CPU stays above 80%. What kind of alert is this?

- **A.** A Service Trust Portal notification
- **B.** A metric alert
- **C.** A credit alert
- **D.** A budget alert

<details><summary>💡 Hint</summary>

CPU percentage is a number measured over time. Which alert type watches numbers?

</details>

<details><summary>✅ Answer</summary>

**B.** A metric alert

- A: The Service Trust Portal notifies you about updated compliance documents, not CPU.
- B: Correct. CPU percentage is a metric, so this is a metric-based alert.
- C: Credit alerts track Azure Prepayment for EA customers.
- D: Budget alerts are about spending, not CPU.

Learn's example of a metric alert is emailing you when a VM's CPU stays above 80%.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 31. `lp3m4-031`

Your web app gets almost no traffic overnight, but you need to know it's still responding at 3 a.m. Which Application Insights feature helps?

- **A.** Availability tests
- **B.** Resource tags with owner names
- **C.** A ReadOnly resource lock
- **D.** Budget alerts in Cost Management

<details><summary>💡 Hint</summary>

There are no real visitors at 3 a.m. What can send test requests instead?

</details>

<details><summary>✅ Answer</summary>

**A.** Availability tests

- A: Correct. Availability tests send synthetic requests to your app, so you know it's responding even during low-traffic periods.
- B: Tags are metadata for organizing resources. They don't check availability.
- C: A lock prevents deletion or changes. It doesn't test whether the app responds.
- D: Budget alerts track spending, not app availability.

Availability tests send synthetic requests to check that your app responds, even when real users aren't there.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 32. `lp3m4-032`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Application Insights can monitor a web app that runs on-premises. | ☐ |
| You must change your application's code to use Application Insights. | ☐ |
| An action group created for Azure Monitor can also be used by Service Health and Azure Advisor. | ☐ |
| Log-based alerts can only watch a single resource. | ☐ |

<details><summary>💡 Hint</summary>

It works on-premises too, and it can be enabled without touching the code. One alert can cover many resources.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Application Insights can monitor a web app that runs on-premises. | Yes | Application Insights monitors web apps whether they run in Azure, on-premises or in another cloud. |
| You must change your application's code to use Application Insights. | No | You can add an SDK, or enable the Application Insights agent without code changes. |
| An action group created for Azure Monitor can also be used by Service Health and Azure Advisor. | Yes | Action groups are reusable across Azure Monitor, Service Health and Azure Advisor. |
| Log-based alerts can only watch a single resource. | No | A log alert can watch for an error pattern across multiple resources. |

App Insights works anywhere and doesn't require code changes; action groups are reusable; log alerts can span many resources.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 33. `lp3m4-033`

Match each monitoring need to the right Azure Monitor feature.

Choices: **Metric alert** · **Log alert** · **Application Insights** · **Log Analytics**

- Email the team when a VM's CPU stays above 80%
- Notify the team when a specific error pattern appears across many resources
- Track page load times and user sessions of a web app
- Run an ad-hoc query to find all errors from yesterday

<details><summary>💡 Hint</summary>

A number crossing a limit, a pattern in logs, an app's behavior, or writing queries?

</details>

<details><summary>✅ Answer</summary>

- Email the team when a VM's CPU stays above 80% → **Metric alert**. A numeric threshold on CPU is a metric alert.
- Notify the team when a specific error pattern appears across many resources → **Log alert**. Watching for an error pattern in logs across resources is a log-based alert.
- Track page load times and user sessions of a web app → **Application Insights**. Application Insights monitors page load times, user counts and session trends.
- Run an ad-hoc query to find all errors from yesterday → **Log Analytics**. Writing and running queries on collected data is done in Log Analytics.

Metric alerts watch numbers, log alerts watch log patterns, Application Insights watches web apps, and Log Analytics runs queries.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 34. `lp3m4-034`

An app suddenly becomes slow. Application Insights shows the app's own code is fast, but calls to an external payment API take 8 seconds. Which Application Insights capability revealed this?

- **A.** The Azure Status page for the region
- **B.** Department spending quota alerts
- **C.** Dependency call monitoring
- **D.** Sensitive data classification

<details><summary>💡 Hint</summary>

The slow part is an external service that the app calls. What is being tracked?

</details>

<details><summary>✅ Answer</summary>

**C.** Dependency call monitoring

- A: Azure Status shows global Azure health, not your app's dependencies.
- B: Spending quota alerts are about EA department budgets.
- C: Correct. Application Insights tracks dependency calls (calls your app makes to other services) and how long they take.
- D: Data classification is Microsoft Purview.

Application Insights monitors dependency calls and their performance, which helps you find slow external services.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 35. `lp3m4-035`

An admin wants to define the condition “CPU above 80% for 5 minutes” for an Azure Monitor alert. Which part of the alert holds that condition?

- **A.** The resource lock
- **B.** Log Analytics workspace name
- **C.** The action group
- **D.** The alert rule

<details><summary>✅ Answer</summary>

**D.** The alert rule

- A: Locks prevent deletion or changes.
- B: A workspace name doesn't define alert conditions.
- C: The action group controls who gets notified and what happens next.
- D: Correct. You create an alert rule that specifies the condition.

Alert rule = condition; action group = who/what next.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

## 36. `lp3m4-036`

A web app runs slowly and the team wants to see the server's CPU, memory and network usage alongside request data. Which Azure Monitor feature can show these counters?

- **A.** Application Insights
- **B.** Microsoft Cost Management
- **C.** Azure Advisor
- **D.** Azure Status

<details><summary>💡 Hint</summary>

They want server counters next to request data, in the tool made for web apps.

</details>

<details><summary>✅ Answer</summary>

**A.** Application Insights

- A: Correct. Application Insights monitors server performance counters such as CPU, memory and network usage, along with requests and dependencies.
- B: Cost Management tracks spending.
- C: Advisor gives recommendations, not live counters.
- D: Azure Status shows global Azure health.

Application Insights: requests, dependencies, page loads/users/sessions, server counters, availability tests.

📘 Source: [Describe Azure Monitor](https://learn.microsoft.com/en-us/training/modules/describe-monitoring-tools-azure/4-describe-azure-monitor)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
