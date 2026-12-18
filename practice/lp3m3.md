# Practice: LP3 · M3 Describe features and tools for managing and deploying Azure resources

> 45 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp3m3.md) · [interactive version](https://aryantripathi.dev/az-900/lp-3/describe-features-tools-manage-deploy-azure-resources)

## 1. `lp3m3-001`

A new admin prefers clicking through a graphical interface in a web browser instead of typing commands. Which tool fits?

- **A.** Azure CLI
- **B.** Bicep
- **C.** Azure PowerShell
- **D.** Azure portal

<details><summary>💡 Hint</summary>

Graphical and in the browser, so no command line and no template language.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure portal

- A: The Azure CLI is a command-line tool, not a graphical interface.
- B: Bicep is a declarative language for deployment templates, not a console.
- C: Azure PowerShell is a command-line shell that runs cmdlets.
- D: Correct. The Azure portal is a web-based, unified console with a GUI.

The Azure portal is the GUI alternative to command-line tools.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 2. `lp3m3-002`

Which TWO command-line experiences can you choose in Azure Cloud Shell? (Select two.)

- **A.** Visual Basic scripts
- **B.** Windows Command Prompt (cmd.exe)
- **C.** Azure CLI (Bash)
- **D.** Azure PowerShell

<details><summary>💡 Hint</summary>

One choice uses cmdlets, the other uses Bash.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure CLI (Bash)  
**D.** Azure PowerShell

- A: Visual Basic isn't one of the Cloud Shell experiences.
- B: Cloud Shell offers PowerShell and Bash, not the Windows Command Prompt.
- C: Correct. Cloud Shell supports the Azure CLI, which uses Bash.
- D: Correct. Cloud Shell supports Azure PowerShell.

Azure Cloud Shell supports both Azure PowerShell and the Azure CLI (Bash), so you can use whichever you know.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 3. `lp3m3-003`

A trainer has a class of students on locked-down lab PCs where they can't install any software. The students need to run Azure CLI commands today. What should they use?

- **A.** The pricing calculator
- **B.** Azure Cloud Shell from the Azure portal
- **C.** Install the Azure CLI on each PC
- **D.** Azure Arc

<details><summary>💡 Hint</summary>

Nothing can be installed. Which option runs in the browser with the tools ready?

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Cloud Shell from the Azure portal

- A: The pricing calculator estimates costs. It can't run commands.
- B: Correct. Cloud Shell runs in the browser with no local installation, and supports the Azure CLI.
- C: The PCs are locked down, so installing software isn't possible.
- D: Azure Arc manages non-Azure resources. It isn't a command shell.

Cloud Shell is browser-based, needs no installation, and is already authenticated with your Azure credentials.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 4. `lp3m3-004`

Why does Microsoft Learn describe the Azure portal as resilient?

- **A.** It's present in every Azure datacenter, with no maintenance downtime
- **B.** It runs in one central datacenter with extra physical security
- **C.** It can be installed locally for times when the internet is down
- **D.** It automatically backs up your resources to another region each night

<details><summary>✅ Answer</summary>

**A.** It's present in every Azure datacenter, with no maintenance downtime

- A: Correct. Its presence in every Azure datacenter protects it from individual datacenter failures, and it updates continuously without maintenance downtime.
- B: Being in a single datacenter would make it less resilient. It's actually present in every Azure datacenter.
- C: The portal is web-based. There's no locally installed version.
- D: Resilience here means the portal itself stays available. It doesn't mean the portal backs up your resources.

The portal maintains a presence in every Azure datacenter, which makes it resilient and close to users, and it updates without downtime.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 5. `lp3m3-005`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You must sign in again inside Azure Cloud Shell before you can manage your resources. | ☐ |
| You can create custom dashboards in the Azure portal. | ☐ |
| The Azure portal requires scheduled maintenance downtime each month. | ☐ |
| Azure Cloud Shell needs no local installation or configuration. | ☐ |

<details><summary>💡 Hint</summary>

The shell uses your existing sign-in, and the portal is designed to stay available during updates.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You must sign in again inside Azure Cloud Shell before you can manage your resources. | No | Cloud Shell is already authenticated with your Azure credentials, so it knows who you are and what you can do. |
| You can create custom dashboards in the Azure portal. | Yes | Custom dashboards for an organized view of resources are a portal feature. |
| The Azure portal requires scheduled maintenance downtime each month. | No | The portal updates continuously and requires no downtime for maintenance. |
| Azure Cloud Shell needs no local installation or configuration. | Yes | It's a browser-based shell experience. |

Cloud Shell is pre-authenticated and needs no install; the portal has dashboards and no maintenance downtime.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 6. `lp3m3-006`

Match each requirement to the best tool.

Choices: **Azure portal** · **Azure Cloud Shell**

- A new manager wants to click around and see all resources visually
- An admin on a borrowed laptop needs to run a PowerShell command with no installs
- The operations team wants a shared custom dashboard of key resources

<details><summary>✅ Answer</summary>

- A new manager wants to click around and see all resources visually → **Azure portal**. The portal is the graphical interface, ideal for exploring visually.
- An admin on a borrowed laptop needs to run a PowerShell command with no installs → **Azure Cloud Shell**. Cloud Shell runs in the browser, with PowerShell available and no installation.
- The operations team wants a shared custom dashboard of key resources → **Azure portal**. Custom dashboards are created in the portal.

Visual exploring and dashboards → portal. Commands in a browser with nothing installed → Cloud Shell.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 7. `lp3m3-007`

Cloud Shell opens and immediately lists only the subscriptions you have access to. Why?

- **A.** Cloud Shell is authenticated with your own Azure credentials
- **B.** Cloud Shell shows a random sample of subscriptions
- **C.** Cloud Shell uses a shared admin account for everyone
- **D.** Cloud Shell reads the subscriptions from the pricing calculator

<details><summary>💡 Hint</summary>

The list matches your access. Whose identity is the shell using?

</details>

<details><summary>✅ Answer</summary>

**A.** Cloud Shell is authenticated with your own Azure credentials

- A: Correct. Cloud Shell inherently knows who you are and what permissions you have.
- B: The list isn't random. It reflects your access.
- C: Cloud Shell isn't a shared admin account. It uses your own credentials.
- D: The pricing calculator isn't connected to Cloud Shell or your subscriptions.

Because Cloud Shell is authenticated with your Azure credentials, everything you do there is limited to your own permissions.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 8. `lp3m3-008`

An admin with low vision wants to adjust how the Azure portal looks and behaves for them. What does Learn say the portal supports?

- **A.** Nothing; the portal can't be customized
- **B.** Changing the subscription name
- **C.** Configuring accessibility options
- **D.** Switching to a sovereign region

<details><summary>💡 Hint</summary>

The question is about accessibility. Can the portal be adjusted by each user?

</details>

<details><summary>✅ Answer</summary>

**C.** Configuring accessibility options

- A: The portal supports custom dashboards and accessibility options.
- B: Renaming a subscription isn't an accessibility setting.
- C: Correct. Learn lists configuring accessibility options for an optimal experience.
- D: Sovereign regions are for compliance, not portal accessibility.

Portal: build/manage/monitor, custom dashboards, accessibility options.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 9. `lp3m3-009`

An admin opens Azure Cloud Shell for the first time. Where in the Azure portal do they start it, and what do they choose?

- **A.** Open Azure Advisor, then choose a category
- **B.** Select the Cloud Shell icon, then choose PowerShell or Bash (Azure CLI)
- **C.** Open the Service Trust Portal, then pin it
- **D.** Install it from a USB drive, then choose Windows or Linux

<details><summary>✅ Answer</summary>

**B.** Select the Cloud Shell icon, then choose PowerShell or Bash (Azure CLI)

- A: Advisor gives recommendations.
- B: Correct. Learn: open Cloud Shell from the Cloud Shell icon in the portal and choose Azure PowerShell or the Azure CLI (Bash).
- C: The Service Trust Portal holds compliance documents.
- D: Cloud Shell needs no local installation.

Cloud Shell: browser-based, no install, signed in with your credentials, PowerShell or Bash.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 10. `lp3m3-010`

What is the main difference between Azure PowerShell and the Azure CLI?

- **A.** PowerShell runs on Windows but not Linux
- **B.** The Azure CLI can manage more services
- **C.** The CLI can't be installed on a computer
- **D.** The syntax of the commands they use

<details><summary>💡 Hint</summary>

Both tools can do nearly the same things and run on the same systems. What do you type differently?

</details>

<details><summary>✅ Answer</summary>

**D.** The syntax of the commands they use

- A: Azure PowerShell can be installed on Windows, Linux and Mac.
- B: They're functionally equivalent, so neither manages more services.
- C: The CLI can be installed on Windows, Linux and Mac, as well as used in Cloud Shell.
- D: Correct. They're functionally equivalent; PowerShell uses PowerShell commands and the CLI uses Bash commands.

The Azure CLI and Azure PowerShell can do the same things. Pick the one whose syntax you know.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 11. `lp3m3-011`

What are the commands in Azure PowerShell called?

- **A.** Blades
- **B.** Initiatives
- **C.** Templates
- **D.** Cmdlets

<details><summary>✅ Answer</summary>

**D.** Cmdlets

- A: Blades are panes in the Azure portal.
- B: Initiatives are groups of Azure Policy definitions.
- C: Templates are declarative files used by ARM, not PowerShell commands.
- D: Correct. PowerShell commands are called cmdlets (command-lets).

Azure PowerShell runs cmdlets, which call the Azure REST API to perform management tasks.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 12. `lp3m3-012`

An admin uses Bash every day on Linux and wants to script Azure tasks. Which tool fits their skills best?

- **A.** Azure PowerShell
- **B.** Azure CLI
- **C.** Azure portal
- **D.** Azure Advisor

<details><summary>✅ Answer</summary>

**B.** Azure CLI

- A: Azure PowerShell would work too, but it uses PowerShell syntax rather than the Bash the admin already knows.
- B: Correct. The Azure CLI uses Bash commands and installs on Linux, so it matches the admin's skills.
- C: The portal is a graphical tool, not a Bash scripting tool.
- D: Advisor gives recommendations. It doesn't run scripts.

Because both tools have the same capabilities, the choice mainly comes down to which language you're familiar with.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 13. `lp3m3-013`

Copilot in Azure drafts a script to resize several production VMs. According to Microsoft Learn, what should the admin do next?

- **A.** Validate the recommendation, confirm permissions and review the changes before applying them
- **B.** Send the script to the Service Trust Portal for approval
- **C.** Run it in production straight away, because Copilot validates its own output
- **D.** Convert it into a budget alert

<details><summary>✅ Answer</summary>

**A.** Validate the recommendation, confirm permissions and review the changes before applying them

- A: Correct. Treat Copilot as an operational assistant: validate, confirm permissions and review changes first.
- B: The Service Trust Portal doesn't approve scripts.
- C: Learn says you should still validate recommendations before applying them in production.
- D: A budget alert is a cost notification, not a way to run or review scripts.

Copilot speeds up work, but you remain responsible for validating its recommendations, especially in production.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 14. `lp3m3-014`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure PowerShell cmdlets call the Azure REST API to perform management tasks. | ☐ |
| The Azure CLI can manage some Azure services that Azure PowerShell can't. | ☐ |
| Capturing Azure CLI commands in a script makes a process repeatable and automatable. | ☐ |
| Azure PowerShell can be installed on macOS. | ☐ |

<details><summary>💡 Hint</summary>

Both tools call the same API, so their abilities are equivalent.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure PowerShell cmdlets call the Azure REST API to perform management tasks. | Yes | Learn says cmdlets call the Azure REST API to perform management tasks in Azure. |
| The Azure CLI can manage some Azure services that Azure PowerShell can't. | No | The Azure CLI is functionally equivalent to Azure PowerShell. The difference is syntax. |
| Capturing Azure CLI commands in a script makes a process repeatable and automatable. | Yes | Scripts turn one-off commands into a repeatable, automatable process. |
| Azure PowerShell can be installed on macOS. | Yes | Azure PowerShell can be installed on Windows, Linux and Mac. |

Both tools call the same API, have the same capabilities, are scriptable, and run on all major platforms.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 15. `lp3m3-015`

Match each task to the tool that suits it best.

Choices: **Azure PowerShell** · **Azure CLI** · **Copilot in Azure**

- A Windows admin who knows PowerShell wants to automate nightly VM shutdowns
- A Linux engineer wants to script resource creation using Bash
- A new team member asks in plain English what a storage account setting does, and wants a draft command

<details><summary>💡 Hint</summary>

Cmdlets, Bash-style commands or plain-language questions?

</details>

<details><summary>✅ Answer</summary>

- A Windows admin who knows PowerShell wants to automate nightly VM shutdowns → **Azure PowerShell**. They already know PowerShell, and cmdlets can be scripted for routine maintenance.
- A Linux engineer wants to script resource creation using Bash → **Azure CLI**. The Azure CLI uses Bash commands.
- A new team member asks in plain English what a storage account setting does, and wants a draft command → **Copilot in Azure**. Copilot gives contextual guidance in natural language and can draft commands.

PowerShell for PowerShell users, the CLI for Bash users, and Copilot for natural-language help and drafts.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 16. `lp3m3-016`

A team says: "We'll use Copilot in Azure's agent-like workflow, so we can skip permission checks and change reviews." What's the problem?

- **A.** Copilot in Azure works in the portal home page alone
- **B.** Nothing; Microsoft reviews agent-like workflows for you
- **C.** Copilot in Azure can't help with multi-step tasks
- **D.** You still validate, confirm permissions and review changes

<details><summary>💡 Hint</summary>

An assistant can propose changes. Who is accountable for them?

</details>

<details><summary>✅ Answer</summary>

**D.** You still validate, confirm permissions and review changes

- A: Learn doesn't describe any such limit on Copilot in Azure.
- B: Microsoft doesn't review your changes for you. You remain responsible.
- C: Learn says some Copilot workflows can be agent-like and coordinate multi-step tasks.
- D: Correct. Even with agent-like help, you still validate, confirm permissions and review changes before applying them.

Copilot in Azure is an assistant. Reviews and permission checks are still your job.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 17. `lp3m3-017`

An admin needs to make one quick change to one resource, once. Can they run a single Azure PowerShell cmdlet for this?

- **A.** Yes, from the Service Trust Portal
- **B.** No, PowerShell creates resources but can't change them
- **C.** No, cmdlets run inside large scripts
- **D.** Yes, cmdlets can run independently

<details><summary>💡 Hint</summary>

Cmdlets are small building blocks. Do they need a script around them?

</details>

<details><summary>✅ Answer</summary>

**D.** Yes, cmdlets can run independently

- A: The Service Trust Portal doesn't run commands.
- B: Cmdlets handle setup, maintenance and teardown too.
- C: Scripts are optional; single cmdlets work.
- D: Correct. Learn: cmdlets can be run independently to handle one-off changes, or combined for complex actions.

PowerShell: one-off cmdlets or combined scripts for repeatable automation.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 18. `lp3m3-018`

A team new to Azure asks how Copilot in Azure can help them. Which TWO uses does Learn describe? (Select two.)

- **A.** Bypass Azure RBAC for faster changes
- **B.** Replace Azure Resource Manager entirely
- **C.** Explore services in natural language
- **D.** Draft commands or scripts for tasks

<details><summary>💡 Hint</summary>

Copilot helps you find out and prepare. It doesn't remove controls.

</details>

<details><summary>✅ Answer</summary>

**C.** Explore services in natural language  
**D.** Draft commands or scripts for tasks

- A: Copilot doesn't bypass permissions; you still confirm them.
- B: All requests still go through Resource Manager.
- C: Correct. Copilot gives contextual guidance in natural language to explore services and configuration options.
- D: Correct. Copilot can draft commands or scripts.

Copilot: explore, understand and draft. You still validate and review.

📘 Source: [Describe tools for interacting with Azure](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/2-describe-interacting-azure)

</details>

## 19. `lp3m3-019`

A company wants Azure management, compliance and monitoring for servers in its own datacenter and in another cloud. Which service fits?

- **A.** Azure Monitor
- **B.** Azure Advisor
- **C.** Azure Policy
- **D.** Azure Arc

<details><summary>💡 Hint</summary>

The servers are outside Azure but should be managed as if they were inside.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Arc

- A: Azure Monitor collects monitoring data, but Arc is the service that extends Azure management and compliance to outside resources.
- B: Advisor makes recommendations for Azure resources. It doesn't bring outside resources under Azure management.
- C: Azure Policy enforces rules, but it reaches outside resources through Arc, not on its own.
- D: Correct. Azure Arc extends Azure compliance and monitoring to hybrid and multicloud configurations.

Azure Arc works with Azure Resource Manager to give one management platform across Azure, on-premises and other clouds.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 20. `lp3m3-020`

Which TWO resource types hosted outside Azure can Azure Arc manage? (Select two.)

- **A.** Servers
- **B.** Kubernetes clusters
- **C.** Printers in an office
- **D.** Microsoft Teams channels

<details><summary>💡 Hint</summary>

Think of the infrastructure an IT team runs in its own datacenter or in another cloud.

</details>

<details><summary>✅ Answer</summary>

**A.** Servers  
**B.** Kubernetes clusters

- A: Correct. Servers are on the list.
- B: Correct. Kubernetes clusters are on the list.
- C: Office printers aren't something Arc manages.
- D: Teams channels are Microsoft 365 content, not Arc resources.

Arc can manage servers, Kubernetes clusters, Azure data services, SQL Server and virtual machines (preview) outside Azure.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 21. `lp3m3-021`

What does Azure Arc do with a Linux server running in your own datacenter when you connect it?

- **A.** It moves the server's licenses into a Reservation
- **B.** It shuts the server down and creates a matching Azure VM
- **C.** It projects the server into ARM to manage it from Azure
- **D.** It migrates the server's disks into Azure Storage

<details><summary>💡 Hint</summary>

The server stays where it is. What changes is where you control it from.

</details>

<details><summary>✅ Answer</summary>

**C.** It projects the server into ARM to manage it from Azure

- A: Arc has nothing to do with Reservations.
- B: Arc doesn't shut down or replace servers.
- C: Correct. Arc projects non-Azure resources into Azure Resource Manager, so you can manage them with Azure tools.
- D: Arc doesn't migrate data. The server keeps running where it is.

Arc projects existing non-Azure resources into ARM, so they can be managed together with your Azure resources.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 22. `lp3m3-022`

A company runs workloads in Azure, its own datacenter and another public cloud. It wants one consistent way to apply policy and track inventory across all three. What should it use?

- **A.** A ReadOnly resource lock
- **B.** Azure Status
- **C.** Azure Arc
- **D.** The Azure pricing calculator

<details><summary>💡 Hint</summary>

Three locations, one way to manage them. Which service extends Azure management beyond Azure?

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Arc

- A: Locks prevent deletion or changes of Azure resources. They don't extend management to other environments.
- B: Azure Status shows global Azure health. It can't manage resources.
- C: Correct. This is Learn's practical scenario: Arc applies consistent governance, policy and inventory tracking across environments from Azure.
- D: The pricing calculator estimates Azure costs only.

Azure Arc replaces disconnected tools with one Azure-based way to govern hybrid and multicloud environments.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 23. `lp3m3-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Arc works with Azure Resource Manager. | ☐ |
| Azure Arc can manage SQL Server instances running outside Azure. | ☐ |
| You need Azure Arc to manage virtual machines that already run in Azure. | ☐ |
| Connecting a server to Azure Arc moves its workload into an Azure region. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Arc works with Azure Resource Manager. | Yes | Learn says Azure Arc works with ARM to extend compliance and monitoring. |
| Azure Arc can manage SQL Server instances running outside Azure. | Yes | SQL Server is on the list of resource types Arc can manage outside Azure. |
| You need Azure Arc to manage virtual machines that already run in Azure. | No | Azure VMs are already managed by ARM. Arc is for resources outside Azure. |
| Connecting a server to Azure Arc moves its workload into an Azure region. | No | Arc doesn't migrate anything. The server keeps running where it is. |

Arc works with ARM to manage non-Azure resources, including SQL Server, without moving them.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 24. `lp3m3-024`

Match each scenario to the right service.

Choices: **Azure Arc** · **Azure Migrate** · **Azure Policy**

- Manage on-premises Kubernetes clusters from the Azure portal, where they keep running
- Move on-premises servers so they run in Azure from now on
- Enforce a tagging rule on resources in Azure and on Arc-enabled servers

<details><summary>✅ Answer</summary>

- Manage on-premises Kubernetes clusters from the Azure portal, where they keep running → **Azure Arc**. Arc projects existing non-Azure resources into Azure for management, without moving them.
- Move on-premises servers so they run in Azure from now on → **Azure Migrate**. Moving workloads into Azure is a migration, which is Azure Migrate's job (path 2).
- Enforce a tagging rule on resources in Azure and on Arc-enabled servers → **Azure Policy**. Azure Policy enforces rules. Arc makes it possible to apply Azure Policy to non-Azure resources too.

Arc manages where things already are, Migrate moves things into Azure, and Policy enforces rules (on Azure and Arc-enabled resources).

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 25. `lp3m3-025`

An engineer says: "We'll use Azure Arc so we can stop paying for our AWS VMs. Arc will move them to Azure." What's wrong with this?

- **A.** Arc supports Windows servers but not Linux
- **B.** Arc manages resources where they run; it doesn't migrate them
- **C.** Arc can manage AWS storage but not VMs
- **D.** Arc needs every resource to sit in the same Azure region

<details><summary>✅ Answer</summary>

**B.** Arc manages resources where they run; it doesn't migrate them

- A: Arc isn't limited to Windows. It manages servers and Kubernetes clusters regardless of platform.
- B: Correct. Arc lets you manage multicloud resources as if they were in Azure, but they stay where they are. A migration tool would move them.
- C: Learn lists servers and virtual machines (preview) among the types Arc manages.
- D: Arc manages resources outside Azure, so 'the same Azure region' doesn't apply.

Arc projects resources into ARM for management. It doesn't change where they run, so it won't reduce what you pay the other provider.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 26. `lp3m3-026`

Besides servers and Kubernetes clusters, which resource type does Learn list that Azure Arc can manage outside Azure?

- **A.** Azure DNS zones
- **B.** Azure data services
- **C.** Azure Advisor recommendations
- **D.** Service Trust Portal documents

<details><summary>💡 Hint</summary>

Learn's list also includes databases that run on your own infrastructure. Which option fits that description?

</details>

<details><summary>✅ Answer</summary>

**B.** Azure data services

- A: DNS zones are Azure resources, not something Arc brings in from outside.
- B: Correct. Learn lists servers, Kubernetes clusters, Azure data services, SQL Server and virtual machines (preview).
- C: Advisor recommendations aren't Arc-managed resources.
- D: Compliance documents aren't resources.

Arc outside Azure: servers, Kubernetes, Azure data services, SQL Server, VMs (preview).

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 27. `lp3m3-027`

An ops team runs traditional ITOps processes on-premises but wants to start introducing DevOps practices without abandoning what works. How does Learn say Azure Arc helps?

- **A.** Move every workload to Azure before using Arc
- **B.** Keep ITOps while adding DevOps practices
- **C.** Replace all ITOps tools with Azure DNS
- **D.** Use Arc after the team has fully adopted DevOps

<details><summary>💡 Hint</summary>

The team doesn't want to drop what works. Does Arc force a choice between the two?

</details>

<details><summary>✅ Answer</summary>

**B.** Keep ITOps while adding DevOps practices

- A: Arc manages resources where they are; no move is needed.
- B: Correct. Learn lists continuing traditional ITOps while introducing DevOps practices as an Arc capability.
- C: DNS is unrelated to ITOps or DevOps tooling.
- D: Learn presents Arc as a bridge for teams introducing DevOps.

Arc: one management platform across Azure, on-premises and other clouds, for ITOps and DevOps.

📘 Source: [Describe the purpose of Azure Arc](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/3-describe-purpose-of-azure-arc)

</details>

## 28. `lp3m3-028`

What is Azure Resource Manager?

- **A.** A browser-based shell
- **B.** The deployment and management service for Azure
- **C.** A service that monitors web application performance
- **D.** A tool for estimating Azure costs

<details><summary>💡 Hint</summary>

It's the layer that receives every create, update and delete request.

</details>

<details><summary>✅ Answer</summary>

**B.** The deployment and management service for Azure

- A: The browser-based shell is Azure Cloud Shell.
- B: Correct. ARM is the deployment and management service and provides the management layer for creating, updating and deleting resources.
- C: Monitoring web app performance is Application Insights.
- D: Cost estimation is the pricing calculator.

Anytime you do anything with your Azure resources, Azure Resource Manager is involved.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 29. `lp3m3-029`

Why do you get consistent results whether you use the Azure portal, Azure PowerShell or the Azure CLI?

- **A.** The tools synchronize with each other every hour
- **B.** Every tool's request goes through the same ARM API
- **C.** Microsoft support approves each request by hand
- **D.** Each tool has its own copy of every resource

<details><summary>💡 Hint</summary>

Different front doors, the same place behind them. What do all the tools send their requests to?

</details>

<details><summary>✅ Answer</summary>

**B.** Every tool's request goes through the same ARM API

- A: There's no hourly synchronization. Every request goes to ARM directly.
- B: Correct. All requests go through the same ARM API, so capabilities and results are consistent.
- C: Requests are processed automatically by ARM, not approved by support.
- D: Tools don't keep their own copies of resources.

ARM receives every request from tools, APIs and SDKs, which is why the different tools behave consistently.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 30. `lp3m3-030`

Put these steps in order for what happens when you create a VM with the Azure CLI.

- Azure Resource Manager authenticates and authorizes the request
- Azure Resource Manager receives the request
- Azure Resource Manager sends the request to the Azure service
- The Azure CLI sends the request
- The Azure service creates the VM

<details><summary>💡 Hint</summary>

The request is sent, checked, and only then carried out by the service.

</details>

<details><summary>✅ Answer</summary>

1. The Azure CLI sends the request
2. Azure Resource Manager receives the request
3. Azure Resource Manager authenticates and authorizes the request
4. Azure Resource Manager sends the request to the Azure service
5. The Azure service creates the VM

Every tool sends its request to ARM. ARM authenticates and authorizes it, then hands it to the Azure service that performs the action.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 31. `lp3m3-031`

Which TWO are benefits of Azure Resource Manager listed in Microsoft Learn? (Select two.)

- **A.** Guarantee every resource costs the same in every region
- **B.** Manage a solution's resources as a group
- **C.** Define dependencies so resources deploy in order
- **D.** Automatically migrate on-premises servers into Azure

<details><summary>✅ Answer</summary>

**B.** Manage a solution's resources as a group  
**C.** Define dependencies so resources deploy in order

- A: Prices vary by region (geography). ARM doesn't change that.
- B: Correct. ARM lets you handle all the resources for a solution as a group.
- C: Correct. ARM lets you define dependencies so resources deploy in the right order.
- D: Migration is done by Azure Migrate, not by ARM itself.

ARM benefits include declarative templates, group management, consistent redeployment, dependencies, built-in RBAC and tags.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 32. `lp3m3-032`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Resource Manager authenticates and authorizes a request before the Azure service carries it out. | ☐ |
| Requests made in the Azure portal bypass Azure Resource Manager. | ☐ |
| RBAC is natively integrated into the Azure Resource Manager platform. | ☐ |

<details><summary>💡 Hint</summary>

Is there any tool that can go around the management layer?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Resource Manager authenticates and authorizes a request before the Azure service carries it out. | Yes | ARM authenticates and authorizes every request, then sends it to the service. |
| Requests made in the Azure portal bypass Azure Resource Manager. | No | Every tool, including the portal, goes through ARM. |
| RBAC is natively integrated into the Azure Resource Manager platform. | Yes | Learn lists access control through natively integrated RBAC as an ARM benefit. |

ARM sits behind every tool, checks identity and permissions, and provides RBAC across all services.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 33. `lp3m3-033`

A user without permission tries to delete a VM, first in the portal and then with Azure PowerShell. Both attempts fail with the same authorization error. What explains this?

- **A.** PowerShell copies the portal's error message
- **B.** The portal and PowerShell share a local cache of permissions
- **C.** The VM has a Delete lock that was set in the portal
- **D.** Both requests are authorized by Azure Resource Manager in the same way

<details><summary>💡 Hint</summary>

Two tools, the same error. Where is the permission actually checked?

</details>

<details><summary>✅ Answer</summary>

**D.** Both requests are authorized by Azure Resource Manager in the same way

- A: PowerShell doesn't copy portal errors. It gets its own response from ARM.
- B: There's no shared local cache. Permissions are checked centrally.
- C: Locks apply through ARM to every tool, not just the portal. Here the error is about authorization anyway.
- D: Correct. ARM authorizes every request, whatever tool sends it, so the result is the same.

Because ARM handles authentication and authorization for every request, permissions behave the same in every tool.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 34. `lp3m3-034`

Match each Azure Resource Manager benefit to an example.

Choices: **Manage resources as a group** · **Define dependencies** · **Built-in access control** · **Tags for cost reporting**

- Delete the whole test environment, all resources together, after a project ends
- Make sure the virtual network exists before the VM that uses it is created
- Give the support team Reader access across all services in one consistent way
- Report costs per project across the subscription

<details><summary>💡 Hint</summary>

Match each example to grouping, ordering, permissions or billing labels.

</details>

<details><summary>✅ Answer</summary>

- Delete the whole test environment, all resources together, after a project ends → **Manage resources as a group**. ARM lets you deploy, manage and monitor all the resources for a solution as a group.
- Make sure the virtual network exists before the VM that uses it is created → **Define dependencies**. Dependencies make ARM deploy resources in the correct order.
- Give the support team Reader access across all services in one consistent way → **Built-in access control**. RBAC is natively integrated into ARM, so access control works the same for all services.
- Report costs per project across the subscription → **Tags for cost reporting**. ARM supports tags to organize resources and support cost reporting.

ARM manages groups of resources, orders deployments by dependency, enforces RBAC everywhere, and supports tags.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 35. `lp3m3-035`

A team redeploys its solution many times during development and wants confidence that resources end up the same each time. Which Azure Resource Manager benefit is this?

- **A.** Region pairs for each deployment
- **B.** Cost alerts for each deployment
- **C.** Consistent redeployment across the lifecycle
- **D.** Built-in DDoS protection for templates

<details><summary>✅ Answer</summary>

**C.** Consistent redeployment across the lifecycle

- A: Region pairs are physical infrastructure for resilience.
- B: Cost alerts are part of Cost Management.
- C: Correct. Learn: re-deploy your solution throughout the development lifecycle with confidence resources are in a consistent state.
- D: DDoS protection isn't an ARM benefit.

ARM: consistent redeployment, group management, dependencies, RBAC, tags.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 36. `lp3m3-036`

A team manages Azure infrastructure with long step-by-step scripts and wants to describe WHAT to deploy instead. What does Learn say ARM lets them use?

- **A.** The Azure pricing calculator
- **B.** Azure Advisor recommendations
- **C.** Declarative JSON templates
- **D.** Resource locks on each resource

<details><summary>✅ Answer</summary>

**C.** Declarative JSON templates

- A: The calculator estimates costs.
- B: Advisor recommends improvements.
- C: Correct. ARM lets you manage infrastructure through declarative templates rather than scripts; a template is a JSON file.
- D: Locks protect resources; they don't deploy them.

Declarative templates rather than scripts.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 37. `lp3m3-037`

A trainee opens an Azure Resource Manager template for the first time. What format should they expect the file to be in?

- **A.** CSV
- **B.** JSON
- **C.** YAML
- **D.** XML

<details><summary>💡 Hint</summary>

It uses curly braces and name-value pairs.

</details>

<details><summary>✅ Answer</summary>

**B.** JSON

- A: CSV is a data format, not a template format.
- B: Correct. ARM templates describe resources in declarative JSON.
- C: YAML is used by many other tools, but ARM templates aren't YAML.
- D: ARM templates aren't XML.

A Resource Manager template is a JSON file that defines what you want to deploy.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 38. `lp3m3-038`

A new engineer joins a team that practices infrastructure as code (IaC). How should they expect the team to work?

- **A.** Defining infrastructure in code and templates, not by hand
- **B.** Storing source code in Azure Storage
- **C.** Writing application code that runs on virtual machines
- **D.** Letting Microsoft configure your infrastructure for you

<details><summary>💡 Hint</summary>

The setup is written in files that can be reviewed and reused.

</details>

<details><summary>✅ Answer</summary>

**A.** Defining infrastructure in code and templates, not by hand

- A: Correct. IaC means defining and managing infrastructure with code and templates.
- B: Where you store code is unrelated to IaC.
- C: That's application development, not infrastructure as code.
- D: With IaC you define the infrastructure yourself, in code.

IaC replaces manual clicking with code, from scripts up to ARM templates and Bicep.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 39. `lp3m3-039`

What does it mean that ARM templates use declarative syntax?

- **A.** You write every step and the exact order to create each resource
- **B.** You deploy each resource one at a time, by hand
- **C.** You declare a budget before each deployment
- **D.** You describe the desired end state, and ARM works out how to deploy it

<details><summary>✅ Answer</summary>

**D.** You describe the desired end state, and ARM works out how to deploy it

- A: That describes imperative scripting, where you control each step.
- B: ARM deploys in parallel when possible, not strictly one at a time.
- C: Templates aren't related to budgets.
- D: Correct. You define what you want; ARM handles the order and execution.

Declarative syntax means defining what to deploy rather than writing step-by-step commands.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 40. `lp3m3-040`

A team finds JSON templates hard to read and wants a simpler, more concise way to deploy Azure resources declaratively through ARM. What should they use?

- **A.** Azure Arc
- **B.** Bicep
- **C.** Azure DNS
- **D.** AzCopy

<details><summary>💡 Hint</summary>

Simpler than JSON, declarative, and still deployed through Resource Manager.

</details>

<details><summary>✅ Answer</summary>

**B.** Bicep

- A: Arc extends management to non-Azure resources. It isn't a template language.
- B: Correct. Bicep is a declarative language that deploys through ARM and is generally simpler and more concise than JSON templates.
- C: Azure DNS hosts domain names. It isn't a deployment language.
- D: AzCopy copies files and blobs. It doesn't deploy resources.

Bicep gives the same declarative, ARM-based deployment with simpler syntax.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 41. `lp3m3-041`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure validates an ARM template before deploying it. | ☐ |
| Bicep files deploy resources without using Azure Resource Manager. | ☐ |
| Deploying the same Bicep file twice is designed to give the same result. | ☐ |
| ARM templates always create resources one at a time, in the order they appear in the file. | ☐ |

<details><summary>💡 Hint</summary>

Bicep is converted to what Resource Manager understands. Resources without dependencies can be created in parallel.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure validates an ARM template before deploying it. | Yes | Learn says Azure validates the template before deployment. |
| Bicep files deploy resources without using Azure Resource Manager. | No | Bicep deploys Azure resources through ARM. |
| Deploying the same Bicep file twice is designed to give the same result. | Yes | Bicep files are idempotent, which gives consistent lifecycle deployments. |
| ARM templates always create resources one at a time, in the order they appear in the file. | No | ARM orchestrates by dependency and deploys in parallel when possible. |

Templates are validated first, Bicep runs through ARM, deployments are idempotent, and ARM parallelizes where it can.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 42. `lp3m3-042`

Match each ARM template benefit to its description.

Choices: **Repeatable results** · **Orchestration** · **Modularity** · **Extensibility**

- Use the same template for dev, test and production for consistent outcomes
- ARM handles dependency order and parallel deployment automatically
- Split a large template into reusable components and nested templates
- Add a deployment script to run setup steps after resources are created

<details><summary>💡 Hint</summary>

Same outcome each time, correct order, smaller pieces, or added scripts?

</details>

<details><summary>✅ Answer</summary>

- Use the same template for dev, test and production for consistent outcomes → **Repeatable results**. Reusing one template across environments gives repeatable results.
- ARM handles dependency order and parallel deployment automatically → **Orchestration**. That's orchestration.
- Split a large template into reusable components and nested templates → **Modularity**. That's modularity.
- Add a deployment script to run setup steps after resources are created → **Extensibility**. Deployment scripts extend what a template can do. That's extensibility.

ARM template benefits: declarative syntax, repeatable results, orchestration, modularity and extensibility.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 43. `lp3m3-043`

A team deploys a template that creates a virtual network, a subnet and two VMs. They run the same deployment again the next day without changing the file. What should they expect?

- **A.** The resources are deleted and rebuilt from scratch
- **B.** The deployment fails because the resources already exist
- **C.** Two more VMs are created, giving four in total
- **D.** The environment stays in the same desired state, without duplicates

<details><summary>💡 Hint</summary>

A template describes the end result, not a list of actions. What if that result already exists?

</details>

<details><summary>✅ Answer</summary>

**D.** The environment stays in the same desired state, without duplicates

- A: Redeploying doesn't tear down resources that already match the template.
- B: Redeploying an unchanged template is expected and supported. It doesn't fail because resources exist.
- C: Declarative templates describe an end state, so redeploying doesn't add duplicates.
- D: Correct. Redeploying gives a consistent state; Learn calls Bicep files idempotent and ARM redeployments consistent.

Declarative, idempotent deployments mean running the same file again keeps the environment in the same state.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 44. `lp3m3-044`

A team is new to infrastructure as code. According to Learn, where can it start?

- **A.** With Azure CLI or PowerShell scripts
- **B.** With Service Trust Portal documents
- **C.** By configuring resources by hand
- **D.** With Bicep, since scripts aren't IaC

<details><summary>✅ Answer</summary>

**A.** With Azure CLI or PowerShell scripts

- A: Correct. Learn: IaC can start with Azure CLI or PowerShell and grow into repeatable deployments with ARM templates and Bicep.
- B: The Service Trust Portal holds compliance documents.
- C: Manual configuration is what IaC replaces.
- D: Learn includes CLI and PowerShell as a starting point.

IaC path: scripts → ARM templates → Bicep.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

## 45. `lp3m3-045`

A team wants to reuse the same networking logic across many Bicep deployments. Which Bicep benefit fits?

- **A.** Credit alerts on each deployment
- **B.** Region pairs for the networking logic
- **C.** Modularity through Bicep modules
- **D.** The archive access tier for templates

<details><summary>💡 Hint</summary>

You want to write the networking part once and use it as a building block.

</details>

<details><summary>✅ Answer</summary>

**C.** Modularity through Bicep modules

- A: Credit alerts are about EA Prepayment.
- B: Region pairs are physical infrastructure.
- C: Correct. Learn: reuse logic by organizing deployments into Bicep modules.
- D: Archive is a storage tier.

Bicep benefits: current resource support, simple syntax, idempotent, built-in orchestration, modules.

📘 Source: [Describe Azure Resource Manager and Azure ARM templates](https://learn.microsoft.com/en-us/training/modules/describe-features-tools-manage-deploy-azure-resources/4-describe-azure-resource-manager-azure-arm-templates)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
