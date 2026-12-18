# Which service, tool or setting?

> One table for the whole AZ-900 syllabus: the need as the exam phrases it, the answer, and what people confuse it with.  
> Practise these at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900).

## Cloud concepts (LP1)

| You need… | Answer | Don't confuse with |
|---|---|---|
| Most control, you patch the OS, lift-and-shift | IaaS | PaaS removes OS patching |
| Build apps without managing OS or middleware | PaaS | SaaS is a finished app |
| Ready-made email or finance app, least effort | SaaS | Least flexible model |
| Public + private clouds connected | Hybrid cloud | Multicloud = several public providers |
| Two or more public cloud providers | Multicloud | Hybrid needs a private cloud |
| Pay as you consume, no up-front hardware | OpEx (consumption-based model) | Buying servers is CapEx |
| Add more VMs for a spike | Horizontal scaling (scale out) | Bigger VM = vertical (scale up) |
| Recover from failures and keep working | Reliability | Predictability is about cost/performance forecasts |

## Architecture and services (LP2)

| You need… | Answer | Don't confuse with |
|---|---|---|
| Separate datacenters inside one region | Availability zones | Region pairs are 300+ miles apart |
| Isolated Azure for US government or China | Sovereign regions | Not a normal region |
| Govern many subscriptions at once | Management groups | Resource groups can't be nested |
| Simplest single container | Azure Container Instances | AKS orchestrates fleets |
| Event-driven code, pay per execution | Azure Functions | WebJobs run inside App Service |
| Host web apps and APIs without managing servers | Azure App Service | VMs give full OS control |
| Cloud-hosted Windows desktops | Azure Virtual Desktop | Not a web hosting service |
| Private link that skips the internet | ExpressRoute | VPN is encrypted over the internet |
| One laptop to a VNet | Point-to-site VPN | Site-to-site connects a whole network |
| Cheapest redundancy, one datacenter | LRS | ZRS spreads across 3 zones |
| Read the secondary region before failover | RA-GRS / RA-GZRS | GRS secondary isn't readable by default |
| Ship 80 TB when bandwidth is limited | Azure Data Box | Azure Migrate assesses and migrates |
| Two-way sync of a Windows file server | Azure File Sync | AzCopy sync is one-way |
| Sync on-premises AD with the cloud | Microsoft Entra Connect | Domain Services = managed LDAP/Kerberos |
| Sign-in decisions by user, location, device | Conditional Access | Azure Policy governs resources |
| Store secrets, keys and certificates | Azure Key Vault | Not a storage account |
| Secure score, recommendations and threat alerts | Microsoft Defender for Cloud | Advisor covers broader best practices |

## Cost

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

## Governance and compliance

| You need… | Answer | Don't confuse with |
|---|---|---|
| Block or audit resource settings (regions, SKUs, tags) | Azure Policy | Locks don't look at settings; RBAC is about who |
| A group of related policies for one goal | Policy initiative | An initiative isn't a separate kind of rule |
| Stop accidental deletion, even by an Owner | Resource lock: Delete | ReadOnly also blocks updates |
| Nobody may change or delete it | Resource lock: ReadOnly | Works like giving everyone Reader |
| Who can do what at which scope | Azure RBAC | Policy controls what, not who |
| Discover, classify and trace YOUR data, including Amazon S3 | Microsoft Purview | Policy governs resources, not data |
| Read MICROSOFT's audit reports and compliance documents | Service Trust Portal | It doesn't check your resources |

## Managing and deploying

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

## Monitoring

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

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
