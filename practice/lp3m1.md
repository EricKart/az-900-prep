# Practice: LP3 · M1 Describe cost management in Azure

> 53 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp3m1.md) · [interactive version](https://aryantripathi.dev/az-900/lp-3/describe-cost-management-azure)

## 1. `lp3m1-001`

Your team creates the same storage account, with identical settings, in two different Azure regions. The prices are different. Which cost factor explains this?

- **A.** Geography
- **B.** Subscription type
- **C.** Azure Marketplace
- **D.** Maintenance

<details><summary>💡 Hint</summary>

Same resource, same settings. What's the single difference between the two?

</details>

<details><summary>✅ Answer</summary>

**A.** Geography

- A: Correct. Power, labor, taxes and fees differ by location, so the same resource can cost different amounts in different regions.
- B: Subscription type is about allowances such as free-trial credit. It doesn't change the price between two regions.
- C: Marketplace charges apply to third-party solutions. A plain Azure storage account isn't a Marketplace purchase.
- D: Maintenance is about leftover or unused resources. Both accounts are in use, so this doesn't explain a price difference.

Geography affects price because the cost of running a datacenter (power, labor, taxes and fees) varies by location.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 2. `lp3m1-002`

Microsoft Learn lists several things that affect the price of a virtual machine. Which TWO of the following are among them? (Select two.)

- **A.** The name you give the VM
- **B.** Licensing for the operating system or other software
- **C.** The number of processor cores
- **D.** The color theme you choose in the Azure portal

<details><summary>💡 Hint</summary>

Think of what you choose when you size a VM, and the software that runs on it.

</details>

<details><summary>✅ Answer</summary>

**B.** Licensing for the operating system or other software  
**C.** The number of processor cores

- A: A resource name is just a label. Renaming a VM doesn't change what it costs.
- B: Correct. OS and software licensing is part of the VM price, for example Windows Server licensing.
- C: Correct. More cores means more compute, which costs more.
- D: Portal settings are personal display preferences. They have nothing to do with billing.

For a VM, Learn lists OS/software licensing, the processor and number of cores, the attached storage and the network interface. The region also matters.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 3. `lp3m1-003`

A developer deletes a test VM, but next month the bill still shows charges related to it. What is the most likely reason?

- **A.** The subscription moved to a Reservation automatically
- **B.** Azure charges a fee for every resource that is deleted
- **C.** Deleted VMs are billed for one extra month by default
- **D.** The VM's disk and network resources weren't deleted with it

<details><summary>💡 Hint</summary>

Creating a VM also creates other resources. Were they all removed?

</details>

<details><summary>✅ Answer</summary>

**D.** The VM's disk and network resources weren't deleted with it

- A: Reservations are something you buy on purpose. Azure doesn't switch you to one automatically.
- B: Azure doesn't charge a deletion fee. The leftover charges come from resources that still exist.
- C: There's no 'extra month' rule. A deleted VM stops incurring compute charges.
- D: Correct. Creating a VM also creates disks and networking. These can stay behind after the VM is deleted and keep costing money.

This is the maintenance factor. Extra resources created with a VM may not be removed when the VM is, so keep an eye on what's still running.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 4. `lp3m1-004`

A storage account's monthly estimate went up after a change. Which change would most likely raise the price?

- **A.** Renaming the storage account
- **B.** Adding a tag called Owner to the storage account
- **C.** Moving the storage account into a different resource group
- **D.** Keeping more copies of the data in another region

<details><summary>✅ Answer</summary>

**D.** Keeping more copies of the data in another region

- A: A name is a label only. It has no effect on price.
- B: Tags are free metadata. They help you report on costs but don't add to them.
- C: A resource group is a logical folder. Moving a resource between groups doesn't change its price.
- D: Correct. Redundancy (how many copies you keep, and where) is one of the settings that changes a storage account's price.

For storage, the price depends on the data type, how fast you need to access it, how many copies you keep (redundancy) and the region.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 5. `lp3m1-005`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Two VMs with the same size and settings always cost the same, whatever region they run in. | ☐ |
| When you delete a VM, the disks and network resources created with it may still exist and still cost money. | ☐ |
| In Azure, costs scale with your actual usage of resources. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Two VMs with the same size and settings always cost the same, whatever region they run in. | No | Geography matters. Costs of power, labor, taxes and fees vary by location, so the same VM can cost different amounts in different regions. |
| When you delete a VM, the disks and network resources created with it may still exist and still cost money. | Yes | This is the maintenance factor. Extra resources can stay behind, intentionally or by mistake, after the VM is gone. |
| In Azure, costs scale with your actual usage of resources. | Yes | Azure is consumption-based. You pay for what you use during the billing cycle, so using more costs more and using less costs less. |

Region changes price, leftover resources keep costing money, and Azure billing follows your actual usage.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 6. `lp3m1-006`

Match each situation to the cost factor it shows.

Choices: **Resource type** · **Maintenance** · **Geography**

- Switching a VM from 4 cores to 16 cores raises its price
- Old disks from deleted VMs are still on the bill
- The same database is cheaper in one region than another

<details><summary>💡 Hint</summary>

What you deploy, whether you clean it up, or where you deploy it?

</details>

<details><summary>✅ Answer</summary>

- Switching a VM from 4 cores to 16 cores raises its price → **Resource type**. The VM's size (cores) is one of its settings, which is part of the resource type factor.
- Old disks from deleted VMs are still on the bill → **Maintenance**. Forgotten or orphaned resources are the maintenance factor. Cleaning them up lowers cost.
- The same database is cheaper in one region than another → **Geography**. Local power, labor, taxes and fees make prices differ between regions. That is geography.

Resource type covers what you deploy and how it's configured, maintenance covers cleaning up what you no longer need, and geography covers where it runs.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 7. `lp3m1-007`

A finance manager asks why the cloud bill can go down in a quiet month without anyone renegotiating a contract. Which explanation is correct?

- **A.** Azure bills for the resources you actually use during the billing cycle
- **B.** Azure applies an automatic loyalty discount after a few quiet months
- **C.** Azure moves quiet workloads into a cheaper region automatically
- **D.** Azure lowers its list prices whenever a customer's usage drops

<details><summary>✅ Answer</summary>

**A.** Azure bills for the resources you actually use during the billing cycle

- A: Correct. Azure is consumption-based, so a month with less usage produces a smaller bill.
- B: There's no automatic loyalty discount. Discounts such as Reservations are something you choose and commit to.
- C: Azure doesn't move your resources between regions. You choose the region when you create them.
- D: List prices aren't adjusted per customer based on usage. Your bill changes because your usage changes.

With consumption-based pricing, costs scale with your actual usage. Less usage in a billing cycle means you pay less.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 8. `lp3m1-008`

Learn lists six factors that affect Azure costs. Which TWO are on that list? (Select two.)

- **A.** Subscription type
- **B.** The Azure portal theme
- **C.** Azure Marketplace
- **D.** The number of tags on a resource

<details><summary>💡 Hint</summary>

Two of these change what you're charged. Tags and themes are only labels or looks.

</details>

<details><summary>✅ Answer</summary>

**A.** Subscription type  
**C.** Azure Marketplace

- A: Correct. Some subscription types include usage allowances that affect cost.
- B: Portal display settings have nothing to do with billing.
- C: Correct. Marketplace purchases can add the vendor's charges.
- D: Tags are free metadata and don't change price.

Resource type, consumption, maintenance, geography, subscription type, Azure Marketplace.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 9. `lp3m1-009`

A storage account's estimate changes after the team picks a different option, with the same region and number of copies. Which choice from Learn's storage example could explain this?

- **A.** The storage account's display name
- **B.** The tags on the resource group
- **C.** Who created the storage account
- **D.** How fast the data needs to be accessed

<details><summary>💡 Hint</summary>

Names, owners and tags don't affect price. What about storage performance?

</details>

<details><summary>✅ Answer</summary>

**D.** How fast the data needs to be accessed

- A: Names don't affect price.
- B: Tags don't change price, and resources don't inherit them anyway.
- C: The creator's identity doesn't affect price.
- D: Correct. Learn's storage example lists the type of data, how fast you need to access it, how many copies you keep and the region.

Storage price: data type, access speed (tier), number of copies (redundancy), region.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 10. `lp3m1-010`

A company's app sends and receives a lot of data. Its finance team asks which direction of data transfer is priced by billing zone. What's the answer?

- **A.** Data leaving Azure datacenters
- **B.** Data uploaded into Azure datacenters
- **C.** Data stored at rest in a storage account
- **D.** Data moving between two VMs on the same host

<details><summary>💡 Hint</summary>

One direction is usually free. Think about traffic your users download.

</details>

<details><summary>✅ Answer</summary>

**A.** Data leaving Azure datacenters

- A: Correct. Outbound data transfer pricing is based on billing zones.
- B: Some inbound transfers into Azure are free. Inbound isn't the direction described as priced by zone.
- C: Data at rest is billed as storage capacity. Bandwidth pricing is about data moving in or out.
- D: Learn's bandwidth pricing is about data moving in and out of Azure datacenters, not between VMs on one host.

Bandwidth is data moving in and out of Azure datacenters. Some inbound transfers are free; outbound transfers are priced by zone.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 11. `lp3m1-011`

When you buy a solution from a third-party vendor in Azure Marketplace, who sets its billing structure?

- **A.** The Azure region you deploy to
- **B.** Your subscription's account admin
- **C.** Microsoft, using the Azure list price
- **D.** The third-party vendor itself

<details><summary>💡 Hint</summary>

Microsoft hosts the store. Who makes the product?

</details>

<details><summary>✅ Answer</summary>

**D.** The third-party vendor itself

- A: The region can affect the price of the Azure resources underneath, but it doesn't define the vendor's billing structure.
- B: An admin manages your subscription. They don't set prices for Marketplace products.
- C: Microsoft sets prices for its own Azure services. Third-party Marketplace products are priced by the vendor.
- D: Correct. Learn says billing structures for Marketplace products are set by the vendor.

Through Marketplace you may pay for the Azure services you use plus the vendor's services or expertise, and the vendor sets that billing structure.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 12. `lp3m1-012`

What is a billing zone in Azure?

- **A.** A pair of regions used for disaster recovery
- **B.** A geographical grouping of Azure regions used for data transfer pricing
- **C.** A subscription that groups billing for several departments
- **D.** A physically separate datacenter inside an Azure region

<details><summary>💡 Hint</summary>

It only matters when traffic leaves Azure. It is not a building or a subscription.

</details>

<details><summary>✅ Answer</summary>

**B.** A geographical grouping of Azure regions used for data transfer pricing

- A: That describes region pairs, which are used for disaster recovery.
- B: Correct. A billing zone groups Azure regions for data transfer pricing.
- C: Grouping billing for departments is done with subscriptions and billing accounts, not billing zones.
- D: That describes an availability zone, which is for resiliency, not pricing.

Billing zones and availability zones are different. Billing zones group regions for data transfer pricing; availability zones are separate datacenters inside a region.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 13. `lp3m1-013`

According to Microsoft Learn, which TWO statements about the Azure free trial subscription are true? (Select two.)

- **A.** It provides access to some Azure products free for 12 months
- **B.** It includes unlimited free outbound data transfer
- **C.** It includes credit that can be spent within the first 30 days
- **D.** It makes every Azure service free for the first year

<details><summary>✅ Answer</summary>

**A.** It provides access to some Azure products free for 12 months  
**C.** It includes credit that can be spent within the first 30 days

- A: Correct. A number of Azure products are free for 12 months.
- B: Learn doesn't describe unlimited free egress. Data transfer pricing still applies.
- C: Correct. The free trial includes credit to spend within your first 30 days.
- D: Only some products are free for 12 months, plus 25+ always-free products. Not every service is free.

The free trial gives 12 months of selected free products, credit for the first 30 days and more than 25 always-free products.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 14. `lp3m1-014`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A billing zone is the same thing as an availability zone. | ☐ |
| Moving data within Europe usually costs less than moving data from Europe to Asia. | ☐ |
| Solutions in Azure Marketplace are certified and compliant with Azure policies and standards. | ☐ |

<details><summary>💡 Hint</summary>

The two "zones" share only a word. One is for pricing, the other for resilience.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A billing zone is the same thing as an availability zone. | No | They're different. A billing zone groups regions for data transfer pricing; an availability zone is a separate datacenter in a region for resiliency. |
| Moving data within Europe usually costs less than moving data from Europe to Asia. | Yes | Learn gives this example: data moving within Europe is cheaper than from Europe to Asia or South America. |
| Solutions in Azure Marketplace are certified and compliant with Azure policies and standards. | Yes | Learn says all Marketplace solutions are certified and compliant with Azure policies and standards. |

Billing zones are for pricing, traffic within a geography is cheaper than across continents, and Marketplace solutions are certified.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 15. `lp3m1-015`

A company runs a video site on Azure VMs in a European region. Most viewers are in Europe, but a new campaign brings large numbers of viewers from South America. Which cost is most likely to rise because of this traffic?

- **A.** Outbound data transfer charges for the videos sent to viewers
- **B.** The price of tags on the video resources
- **C.** Charges for data uploaded into the storage account
- **D.** The Azure free trial's 30-day credit allowance

<details><summary>💡 Hint</summary>

Viewers far away are downloading more. Which direction is that traffic, seen from Azure?

</details>

<details><summary>✅ Answer</summary>

**A.** Outbound data transfer charges for the videos sent to viewers

- A: Correct. Videos streamed to viewers are outbound data. Moving data from Europe to more distant destinations costs more than within Europe.
- B: Tags are free metadata and don't change in price.
- C: The viewers are downloading, not uploading. Inbound transfers are also often free.
- D: The free trial credit is a fixed allowance and isn't affected by viewer location.

Outbound data is priced by zone, and moving data from Europe to places such as Asia or South America costs more than moving it within Europe.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 16. `lp3m1-016`

Match each situation to the cost factor it describes.

Choices: **Network traffic** · **Subscription type** · **Azure Marketplace**

- Your bill includes a license fee from the company that built a firewall appliance you deployed
- A student's first year includes several Azure products at no charge
- Your bill rises after users in another continent start downloading large files

<details><summary>✅ Answer</summary>

- Your bill includes a license fee from the company that built a firewall appliance you deployed → **Azure Marketplace**. Third-party solutions from Marketplace can include the vendor's own charges, set by the vendor.
- A student's first year includes several Azure products at no charge → **Subscription type**. Some subscription types, such as the free trial, include usage allowances.
- Your bill rises after users in another continent start downloading large files → **Network traffic**. Data leaving Azure (outbound) is priced by billing zone, and long-distance transfer costs more.

Vendor fees are Marketplace, free allowances are subscription type, and data leaving Azure is network traffic.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 17. `lp3m1-017`

A company wants a VM that already has specialized third-party software installed, bought and billed through Azure. Where should it look?

- **A.** The pricing calculator
- **B.** The Service Trust Portal
- **C.** Azure Advisor
- **D.** Azure Marketplace

<details><summary>💡 Hint</summary>

Third-party software, already installed, billed through Azure: where is it sold?

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Marketplace

- A: The calculator estimates costs; it doesn't sell solutions.
- B: The Service Trust Portal shares Microsoft compliance documents.
- C: Advisor gives recommendations on your resources.
- D: Correct. Learn: Azure Marketplace sells Azure-based solutions from third-party vendors, such as a VM with specialized software already installed.

Preconfigured web servers, specialized VMs, managed backup → Azure Marketplace.

📘 Source: [Describe factors that can affect costs in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/2-describe-factors-affect-costs-azure)

</details>

## 18. `lp3m1-018`

Before building anything, a project manager needs an estimate of what the planned Azure services will cost. Which tool fits?

- **A.** Azure Service Health
- **B.** Azure Advisor
- **C.** Azure pricing calculator
- **D.** Cost analysis in Microsoft Cost Management

<details><summary>💡 Hint</summary>

Nothing is deployed yet, so tools that look at actual spending can't help.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure pricing calculator

- A: Service Health reports on outages and maintenance. It isn't a cost tool.
- B: Advisor makes recommendations about resources you already have. It doesn't estimate a planned deployment.
- C: Correct. The pricing calculator estimates costs for resources before you provision them.
- D: Cost analysis shows costs for resources you've already deployed, not a plan.

The pricing calculator is the planning tool: it estimates the cost of a configuration before anything is deployed.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 19. `lp3m1-019`

You add three VMs and a database to the pricing calculator. What happens in your Azure subscription?

- **A.** The resources are created in a stopped state
- **B.** Nothing is provisioned and you aren't charged
- **C.** You're charged a small fee for each estimate
- **D.** A budget is created automatically

<details><summary>✅ Answer</summary>

**B.** Nothing is provisioned and you aren't charged

- A: The calculator doesn't create resources in any state.
- B: Correct. The calculator is for information only. Nothing is provisioned and you aren't charged.
- C: Estimates are free. You aren't charged for anything you add.
- D: Budgets are created in Cost Management. The calculator doesn't create them.

The pricing calculator only produces estimates. It doesn't touch your subscription.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 20. `lp3m1-020`

Which TWO can you estimate or compare with the pricing calculator? (Select two.)

- **A.** Which of your existing VMs Microsoft recommends resizing
- **B.** Storage costs for different access tiers and redundancy options
- **C.** Monthly estimates for the same solution in different regions
- **D.** Actual spend on resources you deployed last month

<details><summary>✅ Answer</summary>

**B.** Storage costs for different access tiers and redundancy options  
**C.** Monthly estimates for the same solution in different regions

- A: Resize recommendations come from Azure Advisor, based on your real usage.
- B: Correct. The calculator accounts for storage type, access tier and redundancy.
- C: Correct. You can compare monthly estimates across regions, service tiers and redundancy options.
- D: Actual past spend is shown in Cost Management, not in the calculator.

The calculator estimates planned costs and lets you compare options. Actual spend lives in Cost Management, and recommendations come from Advisor.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 21. `lp3m1-021`

A team builds an estimate in the pricing calculator and uses it to get budget approval. Three months later, they redesign the architecture. What should they do with the estimate?

- **A.** Nothing, because the calculator updates itself from the live subscription
- **B.** Revisit it so the planned spend stays aligned with the new design
- **C.** Delete it, because estimates expire after one use
- **D.** Convert it into a Reservation so the price is locked

<details><summary>💡 Hint</summary>

The architecture has changed. Does the old figure still describe what will be built?

</details>

<details><summary>✅ Answer</summary>

**B.** Revisit it so the planned spend stays aligned with the new design

- A: The calculator isn't connected to your live resources. It only knows what you put into it.
- B: Correct. Learn recommends revisiting the estimate when architecture decisions change.
- C: Estimates aren't single-use. Learn says teams revisit them when architecture decisions change.
- D: A Reservation is a purchase commitment. An estimate can't be converted into one.

Teams use the estimate as a budget baseline and revisit it when the design changes, so planned spend stays aligned with what's built.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 22. `lp3m1-022`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| The pricing calculator shows what you actually spent on Azure last month. | ☐ |
| You can start a pricing calculator estimate from an example scenario. | ☐ |
| According to the current Microsoft Learn unit, the TCO calculator has been retired. | ☐ |
| Prices in the pricing calculator are guaranteed final prices. | ☐ |

<details><summary>💡 Hint</summary>

The calculator looks forward and gives estimates. Actual spending is shown by another tool.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| The pricing calculator shows what you actually spent on Azure last month. | No | The calculator produces estimates for planned resources. Actual spending is shown in Cost Management (cost analysis). |
| You can start a pricing calculator estimate from an example scenario. | Yes | Learn says you can estimate individual resources, build out a solution, or use an example scenario. |
| According to the current Microsoft Learn unit, the TCO calculator has been retired. | Yes | The current unit states that the Total Cost of Ownership calculator has been retired. |
| Prices in the pricing calculator are guaranteed final prices. | No | Learn notes that the prices are only an estimate, for information purposes. |

The calculator estimates future cost from your configuration or an example scenario. Its prices are estimates, and the TCO calculator is retired.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 23. `lp3m1-023`

Match each question to the tool that answers it.

Choices: **Pricing calculator** · **Cost analysis (Microsoft Cost Management)** · **Azure Advisor**

- "What will a new web app with a database cost per month if we deploy it in two regions?"
- "Which resource group made our spending jump last week?"
- "Are any of our running VMs underused, so we could save money?"

<details><summary>✅ Answer</summary>

- "What will a new web app with a database cost per month if we deploy it in two regions?" → **Pricing calculator**. A planned, not-yet-deployed design is estimated in the pricing calculator.
- "Which resource group made our spending jump last week?" → **Cost analysis (Microsoft Cost Management)**. Cost analysis breaks down actual costs by subscription, resource group, service and more.
- "Are any of our running VMs underused, so we could save money?" → **Azure Advisor**. Advisor's Cost category looks at your existing resources and recommends ways to reduce spending.

Before deployment → pricing calculator. Actual spend → cost analysis. Recommendations on running resources → Advisor.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 24. `lp3m1-024`

An architect says: "I'll put the production design into the pricing calculator so Azure starts reserving the capacity for us." What's wrong with this plan?

- **A.** Reserving capacity through the calculator needs an EA
- **B.** It estimates cost; it doesn't provision or reserve anything
- **C.** Reserved capacity from the calculator lasts one billing cycle
- **D.** The calculator estimates storage costs but not compute costs

<details><summary>💡 Hint</summary>

Think about what the tool produces: a number, or real resources?

</details>

<details><summary>✅ Answer</summary>

**B.** It estimates cost; it doesn't provision or reserve anything

- A: The calculator doesn't reserve capacity under any agreement type.
- B: Correct. Nothing is provisioned when you add resources to the calculator. To lower cost through commitment, you'd buy a Reservation separately.
- C: The calculator doesn't reserve capacity at all, for any period.
- D: The calculator estimates compute, storage and network costs, so compute is included.

The pricing calculator is for information only. To actually commit and save, you'd purchase a Reservation or savings plan.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 25. `lp3m1-025`

An architect wants the estimate for a design to include the network costs that go with its VMs and storage. Can the pricing calculator do this?

- **A.** No, network costs appear after deployment
- **B.** Yes, but just for free account users
- **C.** Yes, associated network costs are included
- **D.** No, it estimates VM prices and nothing else

<details><summary>💡 Hint</summary>

Learn says the calculator covers compute, storage and one more related cost.

</details>

<details><summary>✅ Answer</summary>

**C.** Yes, associated network costs are included

- A: Network costs can be estimated before deployment.
- B: Any user can use the calculator; it isn't tied to an account type.
- C: Correct. Learn: you can estimate compute, storage and associated network costs.
- D: It covers more than VMs, including storage options and network costs.

The calculator covers compute, storage and associated network costs, plus storage type, tier and redundancy.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 26. `lp3m1-026`

An older study guide tells students to use the Total Cost of Ownership (TCO) calculator. What does the current Learn unit say?

- **A.** Both calculators provision resources
- **B.** TCO is now part of Azure Advisor
- **C.** The TCO calculator has now been retired
- **D.** The TCO calculator replaced the pricing one

<details><summary>💡 Hint</summary>

Microsoft's tools change. Does this one still exist?

</details>

<details><summary>✅ Answer</summary>

**C.** The TCO calculator has now been retired

- A: Neither provisions anything; the pricing calculator is for information only.
- B: Advisor is a recommendations service, not a calculator.
- C: Correct. Learn: the Total Cost of Ownership (TCO) calculator has been retired.
- D: It's the other way round: TCO is retired and the pricing calculator remains.

Current Learn: TCO calculator retired. Older material still mentions it.

📘 Source: [Explore the pricing calculator](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/3-compare-pricing-total-cost-of-ownership-calculators)

</details>

## 27. `lp3m1-027`

Which THREE types of alerts can appear in Cost Management cost alerts? (Select three.)

- **A.** Credit alerts
- **B.** Service Health alerts
- **C.** Advisor score alerts
- **D.** Budget alerts
- **E.** Department spending quota alerts

<details><summary>💡 Hint</summary>

All three are about money: a limit you set, prepaid funds, and a limit for one team.

</details>

<details><summary>✅ Answer</summary>

**A.** Credit alerts  
**D.** Budget alerts  
**E.** Department spending quota alerts

- A: Correct. Credit alerts fire as your Azure Prepayment is consumed.
- B: Service Health alerts are about outages and maintenance. They're configured in Service Health, not cost alerts.
- C: Advisor isn't one of the three cost alert types listed in Learn.
- D: Correct. Budget alerts fire when spending reaches a threshold you set.
- E: Correct. Department spending quota alerts are for EA departments.

Cost alerts bring together budget alerts, credit alerts and department spending quota alerts.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 28. `lp3m1-028`

A finance analyst wants a quick visual of Azure costs broken down by billing cycle, region or resource. Which Cost Management feature fits?

- **A.** Cost analysis
- **B.** Azure Advisor
- **C.** Azure pricing calculator
- **D.** Resource Health

<details><summary>💡 Hint</summary>

They want to see actual spending by category in a visual way. Estimating or alerting isn't the goal.

</details>

<details><summary>✅ Answer</summary>

**A.** Cost analysis

- A: Correct. Cost analysis visualizes costs in many ways, such as by billing cycle, region and resource.
- B: Advisor makes recommendations, including cost ones, but the cost breakdown view is cost analysis.
- C: The pricing calculator estimates planned costs. It isn't part of Cost Management and doesn't show actual spending.
- D: Resource Health reports whether a single resource is working. It doesn't show costs.

Cost analysis is the part of Cost Management for exploring where costs accrue and spotting trends.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 29. `lp3m1-029`

Your monthly dev/test budget is ₹50,000. You want the team to be told when spending reaches ₹40,000 so they can investigate before going over. What should you set up?

- **A.** A resource lock on the dev/test resource group
- **B.** A credit alert at 90%
- **C.** A budget with an alert at 80%
- **D.** A department spending quota in Azure Advisor

<details><summary>✅ Answer</summary>

**C.** A budget with an alert at 80%

- A: A lock prevents deleting or changing resources. It doesn't notify anyone about spending.
- B: Credit alerts track Azure Prepayment for EA customers and are fixed at 90% and 100%. They aren't for your own budget thresholds.
- C: Correct. ₹40,000 is 80% of ₹50,000. A budget alert at 80% emails the recipients when spending reaches that level.
- D: Department quotas are for EA departments and aren't configured in Advisor.

Learn's example: set an alert at 80% of a monthly dev/test budget so the team can right-size resources before costs exceed the target.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 30. `lp3m1-030`

An Enterprise Agreement customer wants to know when its Azure Prepayment is nearly used up. Which alert does this, and at what levels?

- **A.** Service Health alert, at 80%
- **B.** Credit alert, at 90% and 100%
- **C.** Budget alert, at 50% and 75%
- **D.** Department spending quota alert, at 100%

<details><summary>💡 Hint</summary>

Azure Prepayment is money already committed. Which alert type tracks it? The thresholds are close to the end.

</details>

<details><summary>✅ Answer</summary>

**B.** Credit alert, at 90% and 100%

- A: Service Health alerts are about Azure service problems, not credit.
- B: Correct. Credit alerts are generated automatically at 90% and 100% of the Azure credit balance and emailed to account owners.
- C: Budget alerts use thresholds you choose and track a budget, not the Prepayment balance.
- D: Department quota alerts track a department's spending against its quota, not the Prepayment.

Credit alerts notify you when your Azure Prepayment (formerly monetary commitment) is consumed, at 90% and at 100%.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 31. `lp3m1-031`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A budget in Cost Management automatically shuts down resources when it is exceeded, even if nothing else is configured. | ☐ |
| You can create a budget with the Azure Consumption API and define it by usage instead of cost. | ☐ |
| Department spending quota alerts are specific to Enterprise Agreement customers. | ☐ |
| Credit alerts are emailed to the budget's alert recipients list. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A budget in Cost Management automatically shuts down resources when it is exceeded, even if nothing else is configured. | No | A budget raises alerts. It suspends or modifies resources only if you configure automation for it. |
| You can create a budget with the Azure Consumption API and define it by usage instead of cost. | Yes | In the portal, budgets are defined by cost. With the Consumption API you can also define them by consumption usage. |
| Department spending quota alerts are specific to Enterprise Agreement customers. | Yes | Learn says department spending quota alerts are specific to EA customers. |
| Credit alerts are emailed to the budget's alert recipients list. | No | Credit alerts are emailed to the account owners. Budget alerts go to the budget's recipients. |

Budgets alert unless automation is configured; the API supports usage-based budgets; department quotas are EA-only; and credit alerts go to account owners.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 32. `lp3m1-032`

Match each requirement to the Cost Management feature that meets it.

Choices: **Cost analysis** · **Budget alert** · **Budget with automation** · **Department spending quota alert**

- See which services made last month's costs higher than the month before
- Email the team lead when a project's spending reaches 75% of its monthly limit
- Stop non-production VMs once a budget threshold is reached
- Tell an EA department owner when the department has used 50% of its quota

<details><summary>✅ Answer</summary>

- See which services made last month's costs higher than the month before → **Cost analysis**. Cost analysis shows costs aggregated by service, resource group and more, over time.
- Email the team lead when a project's spending reaches 75% of its monthly limit → **Budget alert**. A budget alert fires when spending reaches a threshold you define and emails the recipients.
- Stop non-production VMs once a budget threshold is reached → **Budget with automation**. Budgets can trigger automation that suspends or modifies resources.
- Tell an EA department owner when the department has used 50% of its quota → **Department spending quota alert**. Department spending quota alerts are for EA customers and notify department owners at fixed thresholds.

Analysis answers "where did the money go", budget alerts notify, budgets with automation act, and department quotas serve EA departments.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 33. `lp3m1-033`

A cloud lead wants spending on the non-production subscription to be controlled automatically: at 100% of the monthly budget, all dev VMs should be shut down. What's the correct approach?

- **A.** Cap the monthly cost with the pricing calculator
- **B.** Create a budget that triggers shutdown automation at 100%
- **C.** Ask Azure Advisor to stop the VMs when the bill is too high
- **D.** Put a ReadOnly lock on the non-production subscription

<details><summary>💡 Hint</summary>

You need a spending limit that can start an action by itself when it is reached.

</details>

<details><summary>✅ Answer</summary>

**B.** Create a budget that triggers shutdown automation at 100%

- A: The pricing calculator only produces estimates. It can't cap or control real spending.
- B: Correct. Budgets can trigger automation that suspends or modifies resources when a threshold is reached.
- C: Advisor recommends actions. It doesn't stop resources based on your bill.
- D: A ReadOnly lock blocks changes to resources. It doesn't respond to spending, and running VMs would keep running.

Budgets can be wired to automation, for example to shut down non-production resources when a threshold is reached.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 34. `lp3m1-034`

A cloud lead suspects there are idle VMs in the non-production subscriptions that nobody uses. Which Azure tool set does Learn list for this common task?

- **A.** Microsoft Purview
- **B.** Microsoft Cost Management
- **C.** Azure DNS
- **D.** Azure Service Health

<details><summary>💡 Hint</summary>

Idle VMs are a spending problem. Which tool set deals with cost?

</details>

<details><summary>✅ Answer</summary>

**B.** Microsoft Cost Management

- A: Purview governs data, not spending.
- B: Correct. Learn lists identifying idle resources in nonproduction subscriptions as a common Cost Management task.
- C: DNS resolves names.
- D: Service Health reports Azure outages and maintenance.

Cost Management tasks: spot spend jumps, find idle non-prod resources, check tags and budgets work.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 35. `lp3m1-035`

A finance manager wants to see accumulated costs over time to judge whether the quarterly trend will stay within budget. Which feature fits?

- **A.** Cost analysis
- **B.** A credit alert
- **C.** A resource lock
- **D.** The pricing calculator

<details><summary>💡 Hint</summary>

They want to look at accumulated spending over time. Alerts only fire at a threshold.

</details>

<details><summary>✅ Answer</summary>

**A.** Cost analysis

- A: Correct. Cost analysis shows accumulated costs over time to estimate monthly, quarterly or yearly trends against a budget.
- B: Credit alerts fire at 90% and 100% of EA Prepayment; they don't show trends.
- C: Locks prevent deletion or changes.
- D: The calculator estimates planned designs, not actual accumulated spend.

Trends of actual spend against a budget → cost analysis.

📘 Source: [Describe the Microsoft Cost Management tool](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/6-describe-azure-tool)

</details>

## 36. `lp3m1-036`

What Azure feature can help you stay organized and track usage based on metadata associated with resources?

- **A.** Azure Arc
- **B.** Resource locks
- **C.** Region pairs
- **D.** Resource tags

<details><summary>💡 Hint</summary>

You want to attach your own metadata to resources.

</details>

<details><summary>✅ Answer</summary>

**D.** Resource tags

- A: Azure Arc extends Azure management to resources outside Azure. It isn't a metadata feature.
- B: Locks stop resources being deleted or changed. They don't add metadata for tracking.
- C: Region pairs are about disaster recovery between regions, not metadata.
- D: Correct. Tags are name/value metadata you attach to resources to organize them and report on usage and cost.

Tags provide metadata about resources, which you use to organize them and to track and report on usage and cost.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 37. `lp3m1-037`

What does a single Azure resource tag consist of?

- **A.** A policy definition and a scope
- **B.** A region and a resource group
- **C.** A name and a value
- **D.** A lock type and an owner

<details><summary>💡 Hint</summary>

Think of "Environment: Production". How many parts does it have?

</details>

<details><summary>✅ Answer</summary>

**C.** A name and a value

- A: Policy definitions and scopes belong to Azure Policy, not tags.
- B: Region and resource group are properties of a resource, not parts of a tag.
- C: Correct. A tag is a name and a value, such as CostCenter = 4410.
- D: Lock types (Delete, ReadOnly) belong to resource locks.

Each tag is a name/value pair, and you can assign one or more tags to each resource.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 38. `lp3m1-038`

You add the tag CostCenter = 4410 to a resource group. What happens to the resources inside that resource group?

- **A.** They don't receive the tag automatically
- **B.** They are blocked from being moved
- **C.** They receive the tag automatically
- **D.** They are deleted if they don't have the tag

<details><summary>✅ Answer</summary>

**A.** They don't receive the tag automatically

- A: Correct. Tags aren't inherited, so each resource needs the tag added directly (or by an Azure Policy).
- B: Tags don't block any operation. They're metadata.
- C: Resources don't inherit tags from resource groups or subscriptions.
- D: Tags never delete resources. Even Azure Policy doesn't delete resources for missing tags.

Resources don't inherit tags from subscriptions and resource groups, which lets you use different tagging schemes at each level.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 39. `lp3m1-039`

Your organization requires every new resource to have an Owner tag, and wants the tag added back if someone removes it. Which service should you use?

- **A.** Azure Policy
- **B.** Microsoft Purview
- **C.** Resource locks
- **D.** Azure Advisor

<details><summary>💡 Hint</summary>

The tag must be enforced and put back automatically. Which service checks resources against rules?

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Policy

- A: Correct. Azure Policy can require tags on new resources and reapply tags that have been removed.
- B: Purview governs data (discovery, classification, lineage). It doesn't enforce resource tags.
- C: Locks prevent deletion or changes, but they can't require or reapply tags.
- D: Advisor recommends improvements but doesn't enforce tagging.

Azure Policy enforces tagging rules and conventions, including requiring tags and reapplying removed ones.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 40. `lp3m1-040`

Match each tag to the purpose it mainly supports.

Choices: **Cost management** · **Operations management** · **Security** · **Governance and compliance**

- CostCenter = 4410
- Impact = Mission-critical
- DataClass = Confidential
- Compliance = ISO27001

<details><summary>💡 Hint</summary>

Ask who would use each tag: finance, operations, the security team or an auditor.

</details>

<details><summary>✅ Answer</summary>

- CostCenter = 4410 → **Cost management**. Grouping resources by cost center lets you report on costs and allocate them internally.
- Impact = Mission-critical → **Operations management**. Grouping by criticality helps operations teams formulate SLAs.
- DataClass = Confidential → **Security**. Classifying data by security level (public or confidential) is a security use of tags.
- Compliance = ISO27001 → **Governance and compliance**. Identifying resources that must meet a regulatory standard is a governance use of tags.

Learn lists tag uses for resource management, cost, operations, security, governance and compliance, and automation.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 41. `lp3m1-041`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You can add, change or delete tags with ARM templates and the REST API, not just the Azure portal. | ☐ |
| Every resource must have exactly the same set of tags. | ☐ |
| A tag can stop a user from deleting a resource. | ☐ |
| Tags can help tools such as Azure DevOps run automated tasks on the right resources. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You can add, change or delete tags with ARM templates and the REST API, not just the Azure portal. | Yes | Tags can be managed through the portal, PowerShell, the Azure CLI, ARM templates or the REST API. |
| Every resource must have exactly the same set of tags. | No | You don't need every tag on every resource. For example, only mission-critical resources might have an Impact tag. |
| A tag can stop a user from deleting a resource. | No | Tags are metadata only. To prevent deletion you'd use a resource lock. |
| Tags can help tools such as Azure DevOps run automated tasks on the right resources. | Yes | Learn lists workload optimization and automation, including Azure DevOps, as a tag use. |

Tags can be managed many ways, don't have to be on every resource, never block actions, and help with automation.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 42. `lp3m1-042`

A finance team wants a monthly report of Azure costs per department, but departments share subscriptions and even resource groups. What is the most practical approach?

- **A.** Use the pricing calculator to split last month's bill
- **B.** Put a Delete lock on each department's resources
- **C.** Tag resources by cost center, then group costs by tag
- **D.** Create a separate Azure region for each department

<details><summary>✅ Answer</summary>

**C.** Tag resources by cost center, then group costs by tag

- A: The calculator estimates future costs. It can't split actual past spending.
- B: Locks prevent deletion. They don't label resources for reporting.
- C: Correct. Tags let you group resources across subscriptions and resource groups, so you can report costs and allocate cost centers.
- D: Regions are physical locations. You can't create one, and region doesn't represent a department.

Tags support cost management: grouping resources by cost center or department lets you report on and allocate costs even when they share subscriptions or resource groups.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 43. `lp3m1-043`

A team is starting a tagging strategy. Which TWO tags are part of the practical starter set Learn suggests? (Select two.)

- **A.** VMSizeNumber
- **B.** Owner
- **C.** Environment
- **D.** FavoriteColor

<details><summary>💡 Hint</summary>

A useful starter tag tells you who to ask about a resource, or what stage it belongs to.

</details>

<details><summary>✅ Answer</summary>

**B.** Owner  
**C.** Environment

- A: Not a tag Learn suggests.
- B: Correct. Owner is in the starter set.
- C: Correct. The starter set is Environment, Owner, CostCenter and Workload.
- D: Not a tag Learn suggests.

Starter set: Environment, Owner, CostCenter, Workload.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 44. `lp3m1-044`

A company decides that only mission-critical resources get an Impact tag. An auditor says every resource must carry it. What does Learn say?

- **A.** Tags are inherited, so the subscription covers it
- **B.** Impact tags are blocked by Azure Policy by default
- **C.** Every resource is required to carry every tag
- **D.** Not every resource needs every tag

<details><summary>💡 Hint</summary>

Is tagging all-or-nothing? Think about whether a tag makes sense on every resource.

</details>

<details><summary>✅ Answer</summary>

**D.** Not every resource needs every tag

- A: Resources don't inherit tags from subscriptions or resource groups.
- B: Policy can enforce tags, but it doesn't block Impact tags.
- C: Learn says the opposite.
- D: Correct. Learn: you don't need to enforce a specific tag on all resources; non-tagged resources would not be considered mission-critical.

Tag where it's useful; the absence of a tag can carry meaning too.

📘 Source: [Describe the purpose of tags](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7-describe-purpose-of-tags)

</details>

## 45. `lp3m1-045`

You have a workload that can tolerate interruptions and should run at the lowest possible compute cost. Which option is typically the best fit?

- **A.** Azure savings plan for compute
- **B.** Spot Virtual Machines
- **C.** Reservations
- **D.** Pay-as-you-go

<details><summary>💡 Hint</summary>

"Can tolerate interruptions" and "lowest cost" appear together for one option.

</details>

<details><summary>✅ Answer</summary>

**B.** Spot Virtual Machines

- A: A savings plan discounts steady compute spend over 1 or 3 years. It doesn't use spare capacity, so Spot is cheaper for interruptible work.
- B: Correct. Spot VMs run on unused Azure capacity at lower prices. They can be evicted, which is fine for a workload that tolerates interruptions.
- C: Reservations lower cost for steady workloads, but they need a 1- or 3-year commitment and aren't the lowest-cost choice for interruptible jobs.
- D: Pay-as-you-go is the most flexible but not the cheapest. It's the standard rate.

Spot pricing uses spare Azure capacity at a lower price. The trade-off is eviction when Azure needs the capacity back, so it suits interruptible workloads.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 46. `lp3m1-046`

What do you commit to when you buy a Reservation in Azure?

- **A.** A fixed number of support tickets each month
- **B.** Running your resources in a single Azure region forever
- **C.** Specific resources for a one- or three-year term
- **D.** An hourly spend amount on any eligible compute service

<details><summary>✅ Answer</summary>

**C.** Specific resources for a one- or three-year term

- A: Support plans are separate from Reservations. A Reservation is about resource pricing.
- B: A Reservation has a term of one or three years, not a permanent region lock-in.
- C: Correct. A Reservation is a commitment to specific resources, such as a VM size, for one or three years, in exchange for a lower price.
- D: This describes the Azure savings plan for compute, which commits to spend rather than to specific resources.

Reservations reduce cost when you commit to specific resources (such as VMs, databases or storage) for one or three years.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 47. `lp3m1-047`

A company spends a steady amount on compute every hour, but its teams often switch between VM sizes and compute services. Which option lowers cost while keeping that flexibility?

- **A.** Azure Spot Virtual Machines
- **B.** Azure savings plan for compute
- **C.** Pay-as-you-go with no commitment
- **D.** A Reservation for one specific VM size

<details><summary>✅ Answer</summary>

**B.** Azure savings plan for compute

- A: Spot VMs can be evicted at any time, which doesn't suit a steady production workload.
- B: Correct. You commit to an hourly spend on eligible compute services, and Azure applies the best available price to whatever compute you use.
- C: Pay-as-you-go keeps flexibility but gives no discount for the steady spend.
- D: A Reservation commits to specific resources. If teams keep changing VM sizes, the reservation may stop matching their usage.

A savings plan commits you to an hourly spend amount rather than a specific VM type, so it suits steady spend with changing compute choices.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 48. `lp3m1-048`

A nightly batch job processes log files. If it's stopped halfway, it can restart from its last checkpoint. The team wants to reduce cost. Which option should they consider first?

- **A.** Pay-as-you-go with no commitment
- **B.** Spot Virtual Machines
- **C.** A three-year Reservation
- **D.** Moving the job to the most expensive region for better uptime

<details><summary>💡 Hint</summary>

The job can restart from a checkpoint, so being stopped isn't a problem.

</details>

<details><summary>✅ Answer</summary>

**B.** Spot Virtual Machines

- A: Pay-as-you-go is the standard rate, so it gives no extra saving.
- B: Correct. The job can handle interruptions, which is exactly the case Spot VMs are designed for. They use spare capacity at lower prices.
- C: A three-year commitment is meant for steady, always-on workloads. A nightly job that can be interrupted gets a bigger saving from Spot.
- D: Region choice affects price, but paying more isn't the way to cut cost, and Learn doesn't link price to uptime this way.

Learn's example for Spot is batch data processing: a workload that can handle being evicted when Azure needs the capacity back.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 49. `lp3m1-049`

Match each workload to the most suitable pricing option.

Choices: **Reservation** · **Azure savings plan for compute** · **Spot Virtual Machines** · **Pay-as-you-go**

- A database server that will run unchanged, 24×7, for the next three years
- Steady compute spend, but the team keeps changing VM families and services
- A rendering job that can be stopped and resumed at any time
- A two-week proof of concept with unpredictable usage

<details><summary>💡 Hint</summary>

Steady, flexible but committed, interruptible, or unpredictable? Match the pattern first.

</details>

<details><summary>✅ Answer</summary>

- A database server that will run unchanged, 24×7, for the next three years → **Reservation**. Steady and known for years: commit to the specific resource with a Reservation.
- Steady compute spend, but the team keeps changing VM families and services → **Azure savings plan for compute**. Commit to an hourly spend and let Azure apply the best price to whatever eligible compute is used.
- A rendering job that can be stopped and resumed at any time → **Spot Virtual Machines**. Interruptible work fits Spot, which uses spare capacity at a lower price.
- A two-week proof of concept with unpredictable usage → **Pay-as-you-go**. Short and unpredictable: no commitment, pay only for what you use.

Pick by commitment: specific resources for years → Reservation; steady spend with flexibility → savings plan; interruptible → Spot; unknown or short → pay-as-you-go.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 50. `lp3m1-050`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Reservations can apply to services such as virtual machines, databases and storage. | ☐ |
| Azure Spot Virtual Machines are guaranteed to keep running until you stop them. | ☐ |
| Reservations and the Azure savings plan for compute both use one- or three-year terms. | ☐ |
| With an Azure savings plan for compute, you choose which discount to apply to each VM by hand. | ☐ |

<details><summary>💡 Hint</summary>

One of these options can be evicted at any time. Another applies its discount automatically.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Reservations can apply to services such as virtual machines, databases and storage. | Yes | Learn says Reservations can apply to services such as VMs, databases and storage. |
| Azure Spot Virtual Machines are guaranteed to keep running until you stop them. | No | Spot VMs can be evicted when Azure needs the capacity back. That's why they're cheaper. |
| Reservations and the Azure savings plan for compute both use one- or three-year terms. | Yes | Both are commitments for one or three years. They differ in what you commit to: specific resources or an hourly spend. |
| With an Azure savings plan for compute, you choose which discount to apply to each VM by hand. | No | Azure automatically applies the best available price as usage occurs. You don't assign it by hand. |

Reservations cover VMs, databases and storage; Spot can be evicted; both commitment options use 1- or 3-year terms; and savings plan discounts are applied automatically.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 51. `lp3m1-051`

A customer-facing payment API must stay online at all times and will run for the next three years at a steady size. Which choice is the WORST fit?

- **A.** A three-year Reservation for the VMs
- **B.** Azure Spot Virtual Machines
- **C.** Pay-as-you-go, while the team measures usage
- **D.** Azure savings plan for compute

<details><summary>✅ Answer</summary>

**B.** Azure Spot Virtual Machines

- A: A Reservation is a good fit for a steady, long-running workload. It lowers cost without risking availability.
- B: Correct (worst fit). Spot VMs can be evicted when Azure needs the capacity, which would take a payment API offline.
- C: Pay-as-you-go costs more, but it's a sensible way to start while you learn the usage pattern. It doesn't risk availability.
- D: A savings plan is also a reasonable fit for steady compute spend over one or three years.

Spot is for workloads that can tolerate interruptions. A payment API that must always be available should use regular VMs, ideally with a Reservation or savings plan.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 52. `lp3m1-052`

A team has estimated its Azure costs and set up cost monitoring. According to the cost optimization unit, what is the next step?

- **A.** Delete every resource group and start again
- **B.** Move all workloads to Spot VMs
- **C.** Stop monitoring costs, because estimates are enough
- **D.** Choose the right pricing option for each workload profile

<details><summary>💡 Hint</summary>

Estimating and monitoring are done. What decision about how you pay comes next?

</details>

<details><summary>✅ Answer</summary>

**D.** Choose the right pricing option for each workload profile

- A: Nothing in the unit suggests deleting resources to optimize pricing.
- B: Spot only suits interruptible workloads, not every workload.
- C: Monitoring continues. Learn says to review pricing choices regularly as usage changes.
- D: Correct. Learn: after estimating and monitoring costs, the next step is choosing the right pricing option for each workload profile.

Estimate → monitor → pick the right pricing model per workload.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

## 53. `lp3m1-053`

A batch job started on Spot VMs because it could be interrupted. It has now become business-critical and must not be evicted. What does Learn advise?

- **A.** Move it to a more predictable model
- **B.** Delete the job's resource group to reset it
- **C.** Keep Spot, because pricing choices are permanent
- **D.** Move the job to the archive storage tier

<details><summary>💡 Hint</summary>

The workload's needs have changed. Is an option that can be evicted still suitable?

</details>

<details><summary>✅ Answer</summary>

**A.** Move it to a more predictable model

- A: Correct. Learn: review choices as usage changes; a workload that becomes business-critical may need to move from Spot to a more predictable model.
- B: Deleting the resource group removes the workload; it doesn't change the pricing.
- C: Learn says to review pricing choices regularly, so they aren't permanent.
- D: Archive is a blob storage tier, not a compute pricing model.

Re-evaluate pricing as workloads change: Spot → Reservation or savings plan when interruptions aren't acceptable.

📘 Source: [Describe cost optimization options in Azure](https://learn.microsoft.com/en-us/training/modules/describe-cost-management-azure/7a-describe-cost-optimization-options)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
