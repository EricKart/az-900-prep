# LP2 cheat sheet: Describe Azure architecture and services

> Skill area 2 (35–40% of the exam) · one page to review before the exam · full lessons in [content/lessons](../lessons/) · practise at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-2)

## Which one?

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

## Must remember

### M1: Describe the core architectural components of Azure

- Moving apps to VMs is a **good start**, not the end goal. Learn encourages **modernizing one workload at a time**.
- Language, vision, speech and generative AI capabilities come from **Azure AI services** and **Azure OpenAI Service**.
- Free account credit lasts **30 days**. Student credit ($100) lasts **12 months**.
- The credit card on the free account is for **identity verification**. No charge until you upgrade.
- The student account **doesn't need a credit card**.
- One account can have **many subscriptions**.
- Heads-up: the Azure accounts unit (LP2) says the free account has **more than 65** always-free services, while the cost-management unit (LP3) says **more than 25** always-free products. Learn quotes both. The exam is far more likely to test **12 months / 30 days / credit card for verification** than the exact number.
- Zone-enabled regions have **at least three** zones, but **not every region** has zones.
- A zone is **one or more datacenters**, not a single server rack.
- **Zonal** = you pick the zone. **Zone-redundant** = Azure replicates for you.
- Entra ID, Traffic Manager and Azure DNS are **global**. You don't pick a region for them.
- Pairs are in the **same geography**, at least **300 miles** apart. **Brazil South** is the exception (paired outside its geography, one direction).
- Automatic failover isn't universal. Some services need the **customer** to configure replication and recovery.
- Planned updates go to **one region of a pair at a time**.
- China regions are run with **21Vianet**. US Gov regions use **screened U.S. personnel**.
- Resource groups: **no nesting**, **no renaming**, **one group per resource**.
- Subscription boundaries: **billing** (separate invoices) and **access control**.
- Deleting a resource group **deletes everything inside**.
- **Management groups** can be nested (6 levels). **Resource groups** can't.
- Inherited policies **can't be overridden** by subscription or resource owners.
- **10,000** management groups per directory, **one parent** each.

Lesson: [lp2m1](../lessons/lp2m1.md) · Practice: [lp2m1](../../practice/lp2m1.md)

### M2: Describe Azure compute services

- VMs are **IaaS**: you patch the OS.
- **Scale set** = identical VMs that autoscale. **Availability set** = spread across update and fault domains.
- Update domain = **planned maintenance** reboots. Fault domain = shared **power/network failure** point.
- Availability sets are **free**. You pay for the VMs.
- AVD delivers **desktops and apps**. It isn't for hosting a website.
- Data stays in Azure sessions, which **reduces exposure on lost or stolen devices**.
- Supports **multi-session Windows** as well as single-session.
- You **don't manage the OS** for a container. You do for a VM.
- **ACI** = simplest. **Container Apps** = adds load balancing and scaling. **AKS** = orchestration of many containers.
- Microservices: scale **one part** (such as the back end) without touching the others.
- Functions = **event-driven** and **short-running** (seconds or less).
- Billing is for **CPU time while running**. No events means no compute charge for running code.
- Stateless is the **default**. Stateful = **Durable Functions**.
- Prebuilt = **AI services**. Custom training = **Azure Machine Learning**.
- IoT Hub = **bi-directional** communication. IoT Central = **SaaS**. IoT Edge = run **near the devices**.
- Agentic AI is a **pattern**, not a compute service.
- App Service is **PaaS for HTTP-based apps**. You don't manage the infrastructure.
- **WebJobs** run background tasks inside App Service. Don't confuse them with Azure Functions.
- Hosting spectrum: **VMs** (most control) → **containers** → **App Service** (least operational effort).

Lesson: [lp2m2](../lessons/lp2m2.md) · Practice: [lp2m2](../../practice/lp2m2.md)

### M3: Describe Azure networking services

- Peering traffic stays on the **Microsoft backbone**, not the public internet, and works **across regions**.
- NSG = **rules**. Network virtual appliance = a **VM doing a network function** (such as a firewall).
- Point-to-**site**: one **device**. Site-to-site: a whole **network**.
- **One VPN gateway per VNet**, but it can connect many locations.
- Need point-to-site, multisite, VNet-to-VNet or ExpressRoute coexistence? **Route-based**.
- Default HA = **active/standby**. Active/active needs **BGP**.
- A VPN can be the **failover path** for ExpressRoute.
- ExpressRoute **doesn't use the public internet**. A VPN does (encrypted).
- **Global Reach** = connect your own sites to each other via Microsoft's network.
- Exception: **DNS, CRL checks and CDN** requests still use the internet.
- Azure DNS **hosts** domains. It doesn't **sell** them.
- Anycast: the **closest** DNS server answers.
- Alias records **follow IP changes** of the Azure resource automatically.
- Protected by **RBAC, activity logs and resource locks** through Resource Manager.

Lesson: [lp2m3](../lessons/lp2m3.md) · Practice: [lp2m3](../../practice/lp2m3.md)

### M4: Describe Azure storage services

- Names: **3–24 chars, lowercase letters and numbers only**, globally unique. No hyphens, no capitals.
- Want **NFS** in Azure Files? Use **premium file shares**.
- **Data Lake Storage Gen2** endpoint is **dfs**.core.windows.net.
- Primary region **always** has three copies (LRS or ZRS).
- Secondary data is **not readable by default**. Read before failover needs **RA-**.
- Geo-replication is **asynchronous**: RPO usually < 15 min, **no SLA**.
- LRS = cheapest, one datacenter. GZRS = Microsoft's recommendation for maximum resilience.
- **Disks** = for **VMs**. **Files** = shares (SMB/NFS). **Blobs** = objects.
- Queue messages are up to **64 KB**.
- All data written to a storage account is **encrypted by the service**.
- NFS shares: **Linux and macOS**. SMB shares: Windows, Linux and macOS.
- 30 / 90 / 180 days for cool / cold / archive.
- Archive **can't be set at account level**, only on blobs.
- Cheaper to store = more expensive and slower to read.
- Data Box works **both ways**: **import and export**.
- Data Box = **80 TB** usable, shipped by carrier, for **limited bandwidth**.
- Azure Migrate = **assess + migrate** hub (servers, databases, web apps).
- AzCopy sync is **one-way**. File Sync is **two-way**.
- Storage Explorer **uses AzCopy** behind the scenes.
- Cloud tiering: **hot files local, the rest in Azure**.

Lesson: [lp2m4](../lessons/lp2m4.md) · Practice: [lp2m4](../../practice/lp2m4.md)

### M5: Describe Azure identity, access, and security

- Entra **Connect** = sync on-premises AD ↔ Entra ID. Entra **Domain Services** = managed domain (LDAP, Kerberos, group policy) for legacy apps.
- Domain Services sync is **one-way**: Entra ID → managed domain.
- Suspicious sign-in detection comes **at no extra cost** once connected to Entra ID.
- SSO is **only as secure as the first sign-in**. Pair it with MFA.
- Know / have / are: **password** / **phone code** / **fingerprint or face**.
- Windows Hello for Business = **own designated PC**. FIDO2 = **hardware key**, unphishable.
- B2B collaboration users appear as **guests** in your directory. B2B direct connect users **don't**.
- Direct connect currently = **Teams shared channels**.
- Consumers/customers of your app → **External ID for customers** (formerly Azure AD B2C).
- The external provider **authenticates**; you **authorize**.
- Conditional Access is part of **Microsoft Entra ID**. It works on **sign-in signals**, not on resource settings (that's Azure Policy).
- Outcome isn't just allow/deny: it can **require MFA**.
- Signals: **user (role), location, device, application**.
- Scopes: **management group → subscription → resource group → resource**. Permissions **inherit downward**.
- Allow model: permissions from several roles **add up**.
- RBAC protects **Azure management actions** through Resource Manager, not data inside your app.
- RBAC is about **who can do what**. Policy is about **what settings are allowed**.
- Three principles: **verify explicitly**, **least privilege**, **assume breach**.
- Zero Trust doesn't trust the **internal network** either.
- JIT/JEA = **Just-In-Time / Just-Enough-Access** (least privilege).
- Order: **Physical, Identity & access, Perimeter, Network, Compute, Application, Data**.
- **DDoS** belongs to the **perimeter** layer. **Deny by default** belongs to the **network** layer.
- Secrets in Key Vault = **application** layer.
- At rest = **stored**. In transit = **moving**.
- Key Vault stores **secrets, keys and certificates**.
- Managed identities + Key Vault = **no hard-coded credentials**.
- Assess, **Secure**, Defend. Secure score comes from **grouped recommendations**.
- On-premises machines: deploy **Azure Arc** and enable enhanced security features.
- Covers **AWS and GCP**, not only Azure.

Lesson: [lp2m5](../lessons/lp2m5.md) · Practice: [lp2m5](../../practice/lp2m5.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
