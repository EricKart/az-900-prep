# Practice: LP2 · M1 Describe the core architectural components of Azure

> 40 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m1.md) · [interactive version](https://aryantripathi.dev/az-900/lp-2/describe-core-architectural-components-of-azure)

## 1. `lp2m1-001`

A developer wants to add generative AI and speech capabilities to an existing app on Azure. Which Azure offerings from this unit fit?

- **A.** Region pairs
- **B.** Azure AI services and Azure OpenAI Service
- **C.** Azure DNS and Azure Traffic Manager
- **D.** Resource groups and subscriptions

<details><summary>💡 Hint</summary>

Generative AI and speech are ready-made AI capabilities. Networking and billing items won't add them.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure AI services and Azure OpenAI Service

- A: Region pairs are about resilience, not AI.
- B: Correct. Learn: Azure AI services and Azure OpenAI Service add language, vision, speech and generative AI to apps.
- C: These are networking services, not AI capabilities.
- D: These organize and bill resources. They don't add AI features.

Language, vision, speech and generative AI → Azure AI services and Azure OpenAI Service.

📘 Source: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

</details>

## 2. `lp2m1-002`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure provides hundreds of services. | ☐ |
| Azure only supports running existing apps on virtual machines. | ☐ |
| Azure is a continually expanding set of cloud services. | ☐ |

<details><summary>💡 Hint</summary>

Azure keeps growing, and it supports new kinds of apps as well as existing ones.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure provides hundreds of services. | Yes | Learn says Azure provides hundreds of services. |
| Azure only supports running existing apps on virtual machines. | No | Azure also supports new paradigms such as intelligent bots and generative AI. |
| Azure is a continually expanding set of cloud services. | Yes | This is how Learn defines Azure. |

Azure: hundreds of services, from VMs to bots and generative AI, and still growing.

📘 Source: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

</details>

## 3. `lp2m1-003`

A company has moved its apps to Azure VMs. Its architect asks, “What's the next step Learn recommends as our skills grow?”

- **A.** Buy more VMs for each app as it grows
- **B.** Move every workload back on-premises
- **C.** Stop monitoring apps once they're migrated
- **D.** Modernize one workload at a time

<details><summary>💡 Hint</summary>

Running on VMs is the first step. Does Learn suggest a big-bang change or a gradual one?

</details>

<details><summary>✅ Answer</summary>

**D.** Modernize one workload at a time

- A: More VMs isn't modernization. Learn says the cloud is much more than a place to run VMs.
- B: Learn doesn't suggest moving back. It says VMs are a good start.
- C: Monitoring remains important. Learn's example uses a centralized dashboard.
- D: Correct. Learn: as skills grow, modernize one workload at a time, such as moving to managed databases, autoscaling web apps or event-driven services.

VMs are a starting point. Modernize workloads gradually.

📘 Source: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

</details>

## 4. `lp2m1-004`

An internal app has seasonal spikes. Which TWO approaches from Learn's practical example help? (Select two.)

- **A.** Buy servers sized for the yearly peak demand
- **B.** Run the app in a single datacenter you own
- **C.** Scale up or out with demand, then back down
- **D.** Store the data in managed databases

<details><summary>✅ Answer</summary>

**C.** Scale up or out with demand, then back down  
**D.** Store the data in managed databases

- A: Buying for the peak leaves capacity unused most of the year.
- B: Owning a datacenter doesn't match Azure's on-demand approach.
- C: Correct. Learn's example scales up or out with demand and back again, so you don't pay for unused capacity.
- D: Correct. The example stores data in managed databases.

Host on VMs or managed services, use managed databases, monitor centrally, and scale with demand.

📘 Source: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

</details>

## 5. `lp2m1-005`

Match each need to the Azure modernization option Learn mentions.

Choices: **Managed databases** · **Autoscaling web apps** · **Event-driven services** · **Azure Machine Learning**

- Stop patching and backing up database servers by hand
- A website that adds capacity when visitors increase
- Run code each time a file arrives or an order is placed
- Train models to predict outcomes from data

<details><summary>✅ Answer</summary>

- Stop patching and backing up database servers by hand → **Managed databases**. Managed databases replace manually managed database servers.
- A website that adds capacity when visitors increase → **Autoscaling web apps**. Autoscaling web apps adjust capacity automatically.
- Run code each time a file arrives or an order is placed → **Event-driven services**. Event-driven services react to events.
- Train models to predict outcomes from data → **Azure Machine Learning**. Azure Machine Learning is listed among Azure's AI offerings.

Learn's modernization path: managed databases, autoscaling web apps, event-driven services, plus AI and ML services.

📘 Source: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

</details>

## 6. `lp2m1-006`

An executive says, “The cloud is just someone else's computer for running our VMs.” Which statement from Learn best answers this?

- **A.** Azure VMs run without an operating system, unlike on-premises
- **B.** The cloud can't run virtual machines at all, so this is wrong
- **C.** Azure offers one main service, which is virtual machines
- **D.** VMs are a good start, but the cloud is much more than that

<details><summary>💡 Hint</summary>

The executive is partly right. Which answer accepts VMs but shows they're only the beginning?

</details>

<details><summary>✅ Answer</summary>

**D.** VMs are a good start, but the cloud is much more than that

- A: Azure VMs run an operating system.
- B: Azure does run VMs. Many teams start there.
- C: Azure offers hundreds of services.
- D: Correct. Learn says exactly this, and mentions services that aren't feasible without the cloud.

VMs are where many start; managed services, AI, IoT and dynamic storage go much further.

📘 Source: [What is Microsoft Azure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/2-what-microsoft-azure)

</details>

## 7. `lp2m1-007`

A student wants to try Azure but doesn't have a credit card. Which offer fits?

- **A.** Enterprise Agreement
- **B.** Azure free student account
- **C.** Azure free account
- **D.** Pay-as-you-go subscription

<details><summary>💡 Hint</summary>

The missing credit card is the clue. One offer is made for learners.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure free student account

- A: An Enterprise Agreement is for organizations, not individual students.
- B: Correct. The Azure free student account can be signed up for without a credit card.
- C: The free account needs a credit card for identity verification.
- D: Pay-as-you-go needs a payment method.

Student account: $100 credit, free dev tools, no credit card needed.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 8. `lp2m1-008`

A new user signs up for the Azure free account. How long can they use the included credit?

- **A.** Forever
- **B.** The first 30 days
- **C.** The first 7 days
- **D.** The first 12 months

<details><summary>💡 Hint</summary>

The credit and the free services have different durations. The credit is the shorter one.

</details>

<details><summary>✅ Answer</summary>

**B.** The first 30 days

- A: Credit expires. Only the 65+ always-free services stay free.
- B: Correct. The free account includes a credit to use for the first 30 days.
- C: Learn says 30 days, not 7.
- D: 12 months is for free access to popular products, not the credit.

Free account: 12 months of popular products, credit for 30 days, 65+ always-free services.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 9. `lp2m1-009`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| When you create an Azure account, a subscription is created for you. | ☐ |
| An Azure account can have only one subscription. | ☐ |
| You can buy Azure through a Microsoft partner. | ☐ |

<details><summary>💡 Hint</summary>

An account can hold more than one billing container. Azure is sold through more than one channel.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| When you create an Azure account, a subscription is created for you. | Yes | Learn says this directly. |
| An Azure account can have only one subscription. | No | You're free to create additional subscriptions. |
| You can buy Azure through a Microsoft partner. | Yes | Learn lists buying directly, through a representative, or through a partner. |

Account → subscription created for you → add more subscriptions as needed.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 10. `lp2m1-010`

A user signing up for the Azure free account worries about entering a credit card. What does Learn say the card is used for?

- **A.** An automatic monthly fee for the free account
- **B.** Identity verification, with no charge until you upgrade
- **C.** Paying for the 65 services listed as always free
- **D.** A deposit that is returned after 12 months

<details><summary>💡 Hint</summary>

The free account shouldn't cost anything. So why would Microsoft need a card at all?

</details>

<details><summary>✅ Answer</summary>

**B.** Identity verification, with no charge until you upgrade

- A: There's no automatic monthly fee on the free account.
- B: Correct. The card is used for identity verification only. You aren't charged until you upgrade to a paid subscription.
- C: Always-free services are free.
- D: Learn doesn't describe any deposit.

Free account card = identity verification; charges start only after upgrading.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 11. `lp2m1-011`

A team uses one Azure account. Which TWO setups match Learn's guidance on subscriptions? (Select two.)

- **A.** Put resources outside of any subscription
- **B.** Create a new Azure account for every resource
- **C.** Separate subscriptions for dev, test and production
- **D.** Add subscriptions after the account exists

<details><summary>✅ Answer</summary>

**C.** Separate subscriptions for dev, test and production  
**D.** Add subscriptions after the account exists

- A: Resources are created within subscriptions.
- B: You don't need a new account per resource. Resources are created inside subscriptions.
- C: Correct. Learn gives this as an example of using one account with several subscriptions.
- D: Correct. After creating an account, you're free to create additional subscriptions.

One account, many subscriptions; resources live inside subscriptions.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 12. `lp2m1-012`

Match each offer detail to the right Azure offer.

Choices: **Azure free account** · **Azure free student account**

- Credit to use for the first 30 days
- $100 credit to use in the first 12 months
- More than 65 services that are always free
- Free access to certain software developer tools
- Requires a phone number, a credit card and a Microsoft or GitHub account

<details><summary>✅ Answer</summary>

- Credit to use for the first 30 days → **Azure free account**. The free account's credit is for the first 30 days.
- $100 credit to use in the first 12 months → **Azure free student account**. The student account gives $100 for the first 12 months.
- More than 65 services that are always free → **Azure free account**. Learn lists this for the free account.
- Free access to certain software developer tools → **Azure free student account**. The student offer includes free developer tools.
- Requires a phone number, a credit card and a Microsoft or GitHub account → **Azure free account**. These are the free account sign-up requirements.

Free account: 30-day credit, 65+ always free, card for verification. Student: $100 for 12 months, dev tools, no card.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 13. `lp2m1-013`

A company wants a partner to provide a complete managed-cloud solution for Azure, rather than buying directly. Which option from Learn fits?

- **A.** The Azure free student account offer
- **B.** A Cloud Solution Provider (CSP) partner
- **C.** A management group for the partner
- **D.** A sovereign region for the company

<details><summary>💡 Hint</summary>

They want someone else to deliver the whole managed solution. Look for a type of partner.

</details>

<details><summary>✅ Answer</summary>

**B.** A Cloud Solution Provider (CSP) partner

- A: The student account is a free offer for students.
- B: Correct. Learn: Cloud Solution Provider partners offer a range of complete managed-cloud solutions for Azure.
- C: Management groups organize subscriptions. They aren't a way to buy Azure.
- D: Sovereign regions are isolated Azure instances for compliance.

Buy Azure directly, through a Microsoft representative, or through a partner such as a CSP.

📘 Source: [Get started with Azure accounts](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/3-get-started-azure-accounts)

</details>

## 14. `lp2m1-014`

What is an Azure availability zone?

- **A.** A pair of regions at least 300 miles apart
- **B.** Physically separate datacenters within a region
- **C.** A folder that groups related Azure resources
- **D.** An isolated instance of Azure for governments

<details><summary>💡 Hint</summary>

The scope is inside one region, and the point is surviving the loss of a building.

</details>

<details><summary>✅ Answer</summary>

**B.** Physically separate datacenters within a region

- A: That's a region pair.
- B: Correct. Availability zones are physically separate datacenters within a region, each with independent power, cooling and networking.
- C: That's a resource group.
- D: That's a sovereign region.

Availability zone = physically separate datacenter(s) inside one region.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 15. `lp2m1-015`

An admin is deploying an app to an Azure region that supports availability zones. What is the minimum number of zones the region has?

- **A.** Three
- **B.** Seven
- **C.** Two
- **D.** One

<details><summary>✅ Answer</summary>

**A.** Three

- A: Correct. A minimum of three separate zones are present in all zone-enabled regions.
- B: Seven isn't the stated minimum.
- C: Learn says a minimum of three.
- D: Zone-enabled regions have more than one zone.

Zone-enabled regions: at least three availability zones.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 16. `lp2m1-016`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Every Azure region supports availability zones. | ☐ |
| Each availability zone has independent power, cooling and networking. | ☐ |
| Customers choose which individual datacenter to deploy a VM into. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Every Azure region supports availability zones. | No | Learn: not all Azure regions currently support availability zones. |
| Each availability zone has independent power, cooling and networking. | Yes | This is what makes a zone an isolation boundary. |
| Customers choose which individual datacenter to deploy a VM into. | No | You don't interact with individual datacenters. You choose regions and zones. |

Zones are independent and isolated; you pick regions and zones, not datacenters.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 17. `lp2m1-017`

A team deploys a VM and pins it to Zone 2 in its region. Which availability zone service category is this?

- **A.** Sovereign service
- **B.** Zonal service
- **C.** Zone-redundant service
- **D.** Non-regional service

<details><summary>💡 Hint</summary>

The team chose one specific zone for the VM. Which category describes pinning?

</details>

<details><summary>✅ Answer</summary>

**B.** Zonal service

- A: There's no 'sovereign' availability zone category.
- B: Correct. Zonal services are pinned to a specific zone. VMs, managed disks and IP addresses are examples.
- C: Zone-redundant services are replicated across zones by the platform automatically.
- D: Non-regional services are always available from Azure geographies.

Zonal = you pin the resource to a zone.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 18. `lp2m1-018`

A developer can't find a specific VM size in the region they picked, although it exists in other regions. What's the most likely reason?

- **A.** VM sizes are the same in every region, so it's a portal error
- **B.** Some VM sizes and storage types are available only in certain regions
- **C.** Availability zones block large VM sizes
- **D.** The subscription has reached its resource group limit

<details><summary>💡 Hint</summary>

The VM size exists, just not here. What differs from region to region?

</details>

<details><summary>✅ Answer</summary>

**B.** Some VM sizes and storage types are available only in certain regions

- A: Learn says availability varies by region.
- B: Correct. Learn: some services or VM features are only available in certain regions, such as specific VM sizes or storage types.
- C: Zones don't block VM sizes.
- D: Resource group limits don't hide VM sizes in one region.

Feature and SKU availability varies by region.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 19. `lp2m1-019`

A company wants its database to keep running if one datacenter in its region fails, without having to manage replicas itself. Which option fits best?

- **A.** Deploying to a region without availability zones
- **B.** A zone-redundant service such as SQL Database
- **C.** A larger VM size
- **D.** A single VM pinned to one zone

<details><summary>💡 Hint</summary>

They don't want to manage copies. Which option spreads itself across zones for you?

</details>

<details><summary>✅ Answer</summary>

**B.** A zone-redundant service such as SQL Database

- A: A region without zones offers no zone-level isolation.
- B: Correct. Zone-redundant services are replicated automatically across zones by the platform. Learn names SQL Database as an example.
- C: Size doesn't protect against a datacenter failure.
- D: A single zonal VM goes down with its zone.

Survive a zone failure with no replica management → a zone-redundant service.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 20. `lp2m1-020`

An architect designs a multi-zone solution and reads the availability zones section of Learn. Which TWO statements should the architect plan for? (Select two.)

- **A.** Duplicating services across zones may cost more
- **B.** Zones in a region share one power supply
- **C.** Zones remove the need for any other resilience plans
- **D.** Zones are linked by private fiber-optic networks

<details><summary>💡 Hint</summary>

One statement is about the bill for extra copies; the other is about how the buildings are connected.

</details>

<details><summary>✅ Answer</summary>

**A.** Duplicating services across zones may cost more  
**D.** Zones are linked by private fiber-optic networks

- A: Correct. Learn warns that duplicating services and transferring data between zones could cost money.
- B: Each zone has independent power, cooling and networking.
- C: A very large event could affect several zones, which is why region pairs exist.
- D: Correct. Zones are connected through high-speed, private fiber-optic networks.

Zones are linked by private fiber, have independent power, and duplication may add cost.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 21. `lp2m1-021`

Match each Azure service to its availability zone category.

Choices: **Zonal** · **Zone-redundant** · **Non-regional**

- A virtual machine you place in Zone 1
- Zone-redundant storage
- A managed disk attached to a VM in Zone 3
- A service always available from Azure geographies, resilient to region-wide outages

<details><summary>💡 Hint</summary>

Pinned to one zone, spread automatically across zones, or always available in the geography? Sort by those three.

</details>

<details><summary>✅ Answer</summary>

- A virtual machine you place in Zone 1 → **Zonal**. VMs are zonal services pinned to a zone.
- Zone-redundant storage → **Zone-redundant**. The platform replicates it across zones automatically.
- A managed disk attached to a VM in Zone 3 → **Zonal**. Managed disks are listed as zonal.
- A service always available from Azure geographies, resilient to region-wide outages → **Non-regional**. That's Learn's description of non-regional services.

Zonal: VMs, managed disks, IPs. Zone-redundant: ZRS, SQL Database. Non-regional: geography-level availability.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 22. `lp2m1-022`

How far apart are paired Azure regions, at minimum, according to Learn?

- **A.** At least 300 miles
- **B.** At least 30 miles
- **C.** They're in the same datacenter
- **D.** At least 3,000 miles

<details><summary>💡 Hint</summary>

The distance has to be large enough that one disaster is unlikely to hit both.

</details>

<details><summary>✅ Answer</summary>

**A.** At least 300 miles

- A: Correct. Most regions are paired with another region in the same geography at least 300 miles away.
- B: 30 miles isn't the figure Learn gives.
- C: Paired regions are far apart so one disaster can't hit both.
- D: Pairs are within the same geography, so 3,000 miles isn't the rule.

Region pairs: same geography, at least 300 miles apart.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 23. `lp2m1-023`

A U.S. federal agency needs Azure datacenters that are isolated from the main Azure instance and operated by screened U.S. personnel. What should it use?

- **A.** Any public region that has availability zones
- **B.** The Brazil South region and its pair
- **C.** An extra availability zone in East US
- **D.** A sovereign region such as US Gov Virginia

<details><summary>✅ Answer</summary>

**D.** A sovereign region such as US Gov Virginia

- A: Zones add resilience but don't provide government isolation.
- B: Brazil South is a regular region with a one-way pairing.
- C: A zone is part of a regular region.
- D: Correct. US Gov regions are isolated instances for U.S. government agencies and partners, operated by screened U.S. personnel.

Sovereign regions = isolated Azure instances for compliance or legal needs.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 24. `lp2m1-024`

A company in the U.S. deploys to West US. Which region is its pair, according to Learn's example?

- **A.** East Asia
- **B.** North Europe
- **C.** East US
- **D.** Brazil South

<details><summary>💡 Hint</summary>

The pair stays within the same geography, on the opposite coast.

</details>

<details><summary>✅ Answer</summary>

**C.** East US

- A: East Asia is paired with Southeast Asia, not West US.
- B: Pairs stay in the same geography, and North Europe isn't in the US.
- C: Correct. Learn gives West US paired with East US.
- D: Brazil South is paired with South Central US, one way.

Learn examples: West US ↔ East US, Southeast Asia ↔ East Asia.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 25. `lp2m1-025`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Every Azure service automatically replicates its data to the paired region. | ☐ |
| Planned Azure updates are rolled out to paired regions one region at a time. | ☐ |
| Microsoft directly maintains the datacenters in the China sovereign regions. | ☐ |
| In an extensive outage, one region in every pair is prioritized for restoration. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Every Azure service automatically replicates its data to the paired region. | No | Learn: not all services automatically replicate. The customer may need to configure it. |
| Planned Azure updates are rolled out to paired regions one region at a time. | Yes | This minimizes downtime and the risk of an outage. |
| Microsoft directly maintains the datacenters in the China sovereign regions. | No | China regions run through a partnership with 21Vianet. Microsoft doesn't directly maintain them. |
| In an extensive outage, one region in every pair is prioritized for restoration. | Yes | This is one of the listed advantages of region pairs. |

Replication isn't always automatic; updates and restores are staggered across a pair.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 26. `lp2m1-026`

A company runs its primary workload in Brazil South with a secondary in South Central US. It assumes South Central US also backs up to Brazil South. Is that correct?

- **A.** Yes. Every region pair is bidirectional by design
- **B.** No, because Brazil South has no pair of any kind
- **C.** Yes, because both regions are in the same geography
- **D.** No. The pairing works in one direction

<details><summary>💡 Hint</summary>

Most pairs work both ways, but Learn names this one as an exception.

</details>

<details><summary>✅ Answer</summary>

**D.** No. The pairing works in one direction

- A: Most pairs are bidirectional, but Brazil South is a one-direction exception.
- B: Brazil South does have a pair: South Central US, one way.
- C: Brazil South is paired with a region outside its geography.
- D: Correct. Learn: Brazil South's secondary is South Central US, but the secondary of South Central US isn't Brazil South.

Brazil South: one-direction pairing, outside its geography.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 27. `lp2m1-027`

A company deploys to Italy North, which has no traditional region pair. Which TWO resilience options does Learn say such regions rely on? (Select two.)

- **A.** Automatic failover to a paired region
- **B.** Availability zones
- **C.** A sovereign region in the same country
- **D.** Geo-redundant storage

<details><summary>💡 Hint</summary>

With no partner region, protection comes from inside the region and from copies kept further away.

</details>

<details><summary>✅ Answer</summary>

**B.** Availability zones  
**D.** Geo-redundant storage

- A: There's no traditional pair to fail over to.
- B: Correct. Regions without a traditional pair rely on availability zones.
- C: Sovereign regions are for compliance and legal needs, not a substitute pair.
- D: Correct. They also rely on geo-redundant storage.

No traditional pair (Italy North, Poland Central, Israel Central) → availability zones + geo-redundant storage.

📘 Source: [Describe Azure physical infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/5-describe-azure-physical-infrastructure)

</details>

## 28. `lp2m1-028`

A developer set up a temporary test environment with a VM, a database and a virtual network, all in one resource group. The test is over. What is the quickest way to remove everything?

- **A.** Rename the resource group
- **B.** Delete the resource group
- **C.** Nest the resource group inside another one
- **D.** Move the resource group into a subscription

<details><summary>✅ Answer</summary>

**B.** Delete the resource group

- A: Resource groups can't be renamed after creation, and renaming wouldn't delete anything.
- B: Correct. Deleting a resource group deletes everything in it, which is why Learn suggests grouping temporary environments.
- C: Resource groups can't be nested.
- D: Resource groups are already in a subscription.

Group temporary resources together and delete the whole group when done.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 29. `lp2m1-029`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A resource can belong to two resource groups at the same time. | ☐ |
| Resource groups can be nested inside other resource groups. | ☐ |
| Granting access on a resource group applies to all its resources. | ☐ |

<details><summary>💡 Hint</summary>

A resource has exactly one parent group, and groups are flat. Access flows down to what's inside.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A resource can belong to two resource groups at the same time. | No | Every resource belongs to exactly one resource group at a time. |
| Resource groups can be nested inside other resource groups. | No | Resource groups can't be nested. |
| Granting access on a resource group applies to all its resources. | Yes | Actions on a group affect all resources inside it. |

One group per resource, no nesting, and group-level actions apply to everything inside.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 30. `lp2m1-030`

Finance wants a separate invoice for the production workload and another for dev/test. What does Learn recommend?

- **A.** Rename the subscription each month
- **B.** Deploy the workloads to two zones
- **C.** Create two resource groups in one subscription
- **D.** Create separate subscriptions for each

<details><summary>💡 Hint</summary>

Invoices are generated per billing boundary. Which container is that?

</details>

<details><summary>✅ Answer</summary>

**D.** Create separate subscriptions for each

- A: Renaming doesn't separate invoices.
- B: Zones are physical infrastructure, not billing units.
- C: Resource groups don't produce separate invoices.
- D: Correct. The subscription is a billing boundary. Azure generates separate billing reports and invoices for each subscription.

Separate invoices → separate subscriptions (billing boundary).

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 31. `lp2m1-031`

An admin made a typo when naming a resource group called “prodution-web”. What can the admin do?

- **A.** Create a new group and move the resources
- **B.** Nest the old group inside a new, correctly named one
- **C.** Change the group's name by applying a resource lock
- **D.** Rename the group from its Overview page in the portal

<details><summary>💡 Hint</summary>

A group's name is fixed after creation. What can still be changed is where the resources live.

</details>

<details><summary>✅ Answer</summary>

**A.** Create a new group and move the resources

- A: Correct. Resource groups can't be renamed, but you can create a new group and move resources that support it.
- B: Resource groups can't be nested.
- C: Locks prevent changes or deletion. They don't rename anything.
- D: Learn: resource groups can't be renamed after creation.

Choose names carefully: resource groups can't be renamed.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 32. `lp2m1-032`

A company has one Azure account. Which TWO reasons from Learn justify creating additional subscriptions? (Select two.)

- **A.** Nest resource groups inside each other for each team
- **B.** Track costs separately for workloads
- **C.** Separate dev and production environments
- **D.** Be able to rename existing resource groups

<details><summary>💡 Hint</summary>

Think of the two boundaries that a subscription gives you: who can access what, and billing.

</details>

<details><summary>✅ Answer</summary>

**B.** Track costs separately for workloads  
**C.** Separate dev and production environments

- A: Resource groups can't be nested.
- B: Correct. Billing is a reason: track costs separately.
- C: Correct. Environments are a reason for separate subscriptions, and access control occurs at subscription level.
- D: Subscriptions don't make resource groups renameable.

Separate subscriptions for environments, team/workload boundaries, and billing.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 33. `lp2m1-033`

Dev and production must have different spending limits and different access rules. Which subscription boundary does this use?

- **A.** Availability zone boundary
- **B.** Access control boundary
- **C.** Billing boundary
- **D.** Resource group nesting

<details><summary>💡 Hint</summary>

Each subscription can have its own rules about who can do what. Which boundary type is that?

</details>

<details><summary>✅ Answer</summary>

**B.** Access control boundary

- A: Availability zones are physical infrastructure.
- B: Correct. Learn's example: a dev subscription and a prod subscription, each with different spending limits and access rules, uses the access control boundary.
- C: The billing boundary is about separate billing reports and invoices.
- D: Resource groups can't be nested.

Access-management policies are applied at the subscription level.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 34. `lp2m1-034`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| An Azure subscription links to an Azure account, which is an identity in Microsoft Entra ID. | ☐ |
| Deleting a resource group leaves its resources behind as orphans. | ☐ |
| Learn sets strict rules for how resource groups must be structured. | ☐ |
| A subscription is a unit of management, billing and scale. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| An Azure subscription links to an Azure account, which is an identity in Microsoft Entra ID. | Yes | Learn says this, or an identity in a directory that Entra ID trusts. |
| Deleting a resource group leaves its resources behind as orphans. | No | Deleting a resource group deletes everything in it. |
| Learn sets strict rules for how resource groups must be structured. | No | There are no hard rules. Choose what works for your situation. |
| A subscription is a unit of management, billing and scale. | Yes | That's how Learn describes subscriptions. |

Subscriptions link to Entra identities; deleting a group deletes its resources; structure is flexible.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 35. `lp2m1-035`

A company has 40 subscriptions across several departments and wants to apply one compliance rule to all of them at once. Which Azure feature fits?

- **A.** Availability zones
- **B.** Region pairs
- **C.** Management groups
- **D.** Resource groups

<details><summary>💡 Hint</summary>

You need a level above subscriptions, so that one rule reaches all 40.

</details>

<details><summary>✅ Answer</summary>

**C.** Management groups

- A: Zones are physical infrastructure.
- B: Region pairs are about resilience, not governance.
- C: Correct. Management groups sit above subscriptions; conditions applied to a group are inherited by all its subscriptions.
- D: Resource groups sit below subscriptions, so they can't group subscriptions.

Govern many subscriptions at once → management groups.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 36. `lp2m1-036`

Order the Azure management hierarchy from the TOP (broadest) to the BOTTOM.

- Management groups
- Resource groups
- Resources
- Subscriptions

<details><summary>✅ Answer</summary>

1. Management groups
2. Subscriptions
3. Resource groups
4. Resources

Resources go into resource groups, which go into subscriptions, which go into management groups.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 37. `lp2m1-037`

A Production management group has a policy limiting VMs to the US West region. A subscription owner under that group tries to override it. What happens?

- **A.** The owner can't override it, because it's inherited from the management group
- **B.** The policy is removed from the whole tenant
- **C.** The override works, because owners control their subscriptions
- **D.** The policy applies to new subscriptions, not existing ones

<details><summary>💡 Hint</summary>

Settings applied higher up flow down. Can a lower level cancel them?

</details>

<details><summary>✅ Answer</summary>

**A.** The owner can't override it, because it's inherited from the management group

- A: Correct. Learn: the policy inherits to all subscriptions and the resource or subscription owner can't override it.
- B: Nothing removes the policy tenant-wide.
- C: Learn says the owner can't override an inherited management-group policy.
- D: It applies to all subscriptions under the group, existing ones included.

Management group policies are inherited and can't be overridden lower down.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 38. `lp2m1-038`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Management groups can be nested up to six levels deep, not counting the root or subscription level. | ☐ |
| A subscription can have two parent management groups. | ☐ |
| Every Microsoft Entra tenant has a single top-level Tenant Root Group. | ☐ |

<details><summary>💡 Hint</summary>

Each child has a single parent. Compare that with every row.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Management groups can be nested up to six levels deep, not counting the root or subscription level. | Yes | Learn gives this limit. |
| A subscription can have two parent management groups. | No | Each management group and subscription can have only one parent. |
| Every Microsoft Entra tenant has a single top-level Tenant Root Group. | Yes | All management groups and subscriptions fold up to it. |

6 levels deep, one parent each, one Tenant Root Group per tenant.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 39. `lp2m1-039`

A security team must give auditors Reader access to all 25 subscriptions in the Finance department, and keep it in place as new subscriptions are added. What's the best approach from Learn?

- **A.** One RBAC assignment on a management group
- **B.** One resource group that contains all 25 subscriptions
- **C.** A scripted RBAC assignment in each of the 25 subscriptions
- **D.** Nest the 25 subscriptions inside each other in a chain

<details><summary>✅ Answer</summary>

**A.** One RBAC assignment on a management group

- A: Correct. One RBAC assignment on the management group is inherited by everything underneath, with no scripting per subscription.
- B: Resource groups can't contain subscriptions.
- C: Learn says management groups remove the need to script RBAC across individual subscriptions.
- D: Subscriptions can't be nested inside each other.

One RBAC assignment on a management group is inherited by all subscriptions and resources below.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

## 40. `lp2m1-040`

An architect designs a management group hierarchy for a large enterprise. Which TWO facts from Learn are limits they must respect? (Select two.)

- **A.** Each management group and subscription can have only one parent
- **B.** Management groups can be nested up to 20 levels deep
- **C.** Each subscription can belong to several management groups at once
- **D.** A single directory supports up to 10,000 management groups

<details><summary>💡 Hint</summary>

One limit is a count for the whole directory. The other is about how many parents a child may have.

</details>

<details><summary>✅ Answer</summary>

**A.** Each management group and subscription can have only one parent  
**D.** A single directory supports up to 10,000 management groups

- A: Correct. Learn: each management group and subscription can have only one parent.
- B: The limit is six levels, not 20.
- C: A subscription has only one parent.
- D: Correct. Learn: a single directory supports up to 10,000 management groups.

10,000 groups per directory, one parent each, six levels deep.

📘 Source: [Describe Azure management infrastructure](https://learn.microsoft.com/en-us/training/modules/describe-core-architectural-components-of-azure/6-describe-azure-management-infrastructure)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
