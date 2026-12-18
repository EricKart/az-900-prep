# LP2 · M4: Describe Azure storage services

> **Learning path 2:** Describe Azure architecture and services · **Skill area 2:** Describe Azure architecture and services (35–40%) · about 36 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-2/describe-azure-storage-services)

Where does the data live, how many copies exist, what does it cost to keep, and how do you move it in? This module covers storage accounts, redundancy, the storage services, access tiers and the migration tools.

**In this lesson**

1. [Describe Azure storage accounts](#describe-azure-storage-accounts)
2. [Describe Azure storage redundancy](#describe-azure-storage-redundancy)
3. [Describe Azure storage services](#describe-azure-storage-services)
4. [Identify Azure data migration options](#identify-azure-data-migration-options)
5. [Identify Azure file movement options](#identify-azure-file-movement-options)

## Describe Azure storage accounts

📘 Microsoft Learn: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

A storage account is your **own address on Azure's street**. The name must be unique worldwide, so the URL (yourname.blob.core.windows.net) always reaches your data.

```mermaid
---
title: What a storage account fixes
---
flowchart LR
    A["Storage account<br/>name unique in all of Azure,<br/>3 to 24 lowercase letters<br/>and numbers"] --> T["Account type<br/>standard or premium"]
    T --> S["Which services<br/>blob, file, queue, table"]
    T --> R["Which redundancy<br/>options"]
    A --> E["Endpoint<br/>account name plus service,<br/>for example name.blob.core.windows.net"]
```

**Key facts**

- A storage account gives a **unique namespace** for your data, accessible from anywhere over **HTTP or HTTPS**. Data is **secure, highly available, durable and massively scalable**.
- The **account type** determines the **storage services and redundancy options** available.
- **Standard general-purpose v2**: Blob (including Data Lake Storage), Queue, Table and Azure Files. All redundancy options (LRS, GRS, RA-GRS, ZRS, GZRS, RA-GZRS). **Recommended for most scenarios.**
- **Premium block blobs**: block and append blobs. LRS, ZRS. For **high transaction rates**, smaller objects or **consistently low latency**.
- **Premium file shares**: Azure Files only. LRS, ZRS. For high-scale/high-performance apps, and when you need **both SMB and NFS** file shares.
- **Premium page blobs**: page blobs only. LRS only.
- Names: **3 to 24 characters**, **numbers and lowercase letters only**, and **unique within Azure**.
- Endpoints: **blob**.core.windows.net · **dfs** (Data Lake Storage Gen2) · **file** · **queue** · **table**, prefixed with the account name.

| Account type | Services | Redundancy |
|---|---|---|
| Standard general-purpose v2 | Blob (incl. Data Lake), Queue, Table, Files | LRS, GRS, RA-GRS, ZRS, GZRS, RA-GZRS |
| Premium block blobs | Block and append blobs | LRS, ZRS |
| Premium file shares | Azure Files (SMB and NFS) | LRS, ZRS |
| Premium page blobs | Page blobs only | LRS |

> [!WARNING]
> **Exam traps**
>
> - Names: **3–24 chars, lowercase letters and numbers only**, globally unique. No hyphens, no capitals.
> - Want **NFS** in Azure Files? Use **premium file shares**.
> - **Data Lake Storage Gen2** endpoint is **dfs**.core.windows.net.

## Describe Azure storage redundancy

📘 Microsoft Learn: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

**LRS**: three photocopies in one office. **ZRS**: one copy in each of three buildings in town. **GRS**: three in one office, plus three in a far-away city. **GZRS**: one in each of three buildings, plus three in the far-away city. Add **RA-** to be allowed to read the far-away copy any time.

<!-- widget: StorageRedundancy -->

```mermaid
---
title: Choose the redundancy
---
flowchart TD
    Q{"What must the<br/>data survive?"}
    Q -->|"A disk or rack failure"| L["LRS<br/>3 copies, one datacenter"]
    Q -->|"A whole zone failing"| Z["ZRS<br/>3 zones, one region"]
    Q -->|"A whole region failing"| G{"Zones in the<br/>primary too?"}
    G -->|"No"| G1["GRS<br/>LRS here + LRS there"]
    G -->|"Yes"| G2["GZRS<br/>ZRS here + LRS there"]
    G1 -->|"Read the second region<br/>at any time"| R1["RA-GRS"]
    G2 -->|"Read the second region<br/>at any time"| R2["RA-GZRS"]
```

**Key facts**

- Data in Azure Storage is **always replicated three times in the primary region**, using **LRS** or **ZRS**.
- **LRS**: three copies **within a single datacenter**. At least **11 nines** durability. **Lowest cost**. Protects against rack and drive failures, but a datacenter-level disaster can still cause data loss.
- **ZRS**: copies **synchronously across three availability zones** in the primary region. At least **12 nines**. Data stays readable and writable if one zone is unavailable. Recommended for **high availability in-region** and for keeping replication **within a country or region**.
- Secondary region: Azure assigns the **paired region**. **GRS** = LRS in both regions. **GZRS** = ZRS in primary + LRS in secondary. Both at least **16 nines**.
- Secondary-region data **isn't readable unless failover occurs**, by default. You can fail over so the secondary becomes primary.
- Replication to the secondary is **asynchronous**, so data loss is possible. The gap is the **recovery point objective (RPO)**, typically **under 15 minutes**, but there's **no SLA** on replication time.
- Microsoft recommends **GZRS** for maximum consistency, availability and disaster recovery resilience.
- **RA-GRS** and **RA-GZRS** let you **read secondary-region data before failover**. Secondary data may not be up to date because of RPO.

| Option | Primary region | Secondary region | Durability (≥) |
|---|---|---|---|
| LRS | 3 copies, one datacenter | — | 11 nines |
| ZRS | 3 copies across 3 zones | — | 12 nines |
| GRS | LRS | LRS (paired region) | 16 nines |
| GZRS | ZRS | LRS (paired region) | 16 nines |
| RA-GRS / RA-GZRS | As GRS / GZRS | Readable before failover | 16 nines |

> [!WARNING]
> **Exam traps**
>
> - Primary region **always** has three copies (LRS or ZRS).
> - Secondary data is **not readable by default**. Read before failover needs **RA-**.
> - Geo-replication is **asynchronous**: RPO usually < 15 min, **no SLA**.
> - LRS = cheapest, one datacenter. GZRS = Microsoft's recommendation for maximum resilience.

## Describe Azure storage services

📘 Microsoft Learn: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

### Azure Storage services: Blobs, Files, Queues, Disks, Tables

Storage services are different **containers for different stuff**: Blobs are a giant bin for any file, Files is a shared network drive, Queues is a to-do list between apps, Disks are a VM's hard drives, and Tables is a simple notebook of structured records.

```mermaid
---
title: Which storage service?
---
flowchart TD
    Q{"What are you storing?"}
    Q -->|"Images, video, backups,<br/>any unstructured data"| B["Blob Storage"]
    Q -->|"Shared folders,<br/>SMB or NFS"| F["Azure Files"]
    Q -->|"Messages between<br/>parts of an app"| M["Queue Storage"]
    Q -->|"Disks for a VM"| D["Azure managed disks"]
    Q -->|"Simple structured rows,<br/>no SQL joins"| T["Table Storage"]
    B --> H["Hot, cool, cold<br/>and archive tiers"]
```

**Key facts**

- **Azure Blobs**: massively scalable **object store for text and binary data**, with big data analytics through **Data Lake Storage Gen2**.
- **Azure Files**: **managed file shares** for cloud or on-premises deployments.
- **Azure Queues**: messaging store for reliable messaging between application components.
- **Azure Disks**: **block-level storage volumes for Azure VMs** (managed disks).
- **Azure Tables**: **NoSQL** option for structured, non-relational data.
- Benefits: **durable and highly available**; **secure** (all data written is **encrypted by the service**, fine-grained access control); **scalable**; **managed** (Azure handles hardware, updates, critical issues); **accessible** (HTTP/HTTPS via REST, SDKs, CLI, PowerShell, portal, Storage Explorer).
- Blob storage is ideal for: **serving images or documents to a browser**, files for distributed access, **streaming video and audio**, **backup, DR and archiving**, and data for analysis.
- Azure Files: **SMB** (Windows, Linux, macOS) or **NFS** (Linux, macOS) shares that cloud or on-premises machines can mount **concurrently**. SMB shares can be **cached on Windows Servers with Azure File Sync**. Fully managed: no hardware or OS patching.
- Queues: hold **millions of messages**, each up to **64 KB**, accessed by authenticated HTTP/HTTPS calls. Commonly paired with **Azure Functions** so messages trigger background actions.

| Service | Stores | Typical use |
|---|---|---|
| Blobs | Unstructured objects (text, binary) | Images, video streaming, backups, analytics data |
| Files | Managed SMB/NFS file shares | Lift-and-shift file servers, shared config |
| Queues | Messages up to 64 KB | Decouple app components, trigger Functions |
| Disks | Block-level volumes | OS and data disks for VMs |
| Tables | NoSQL structured, non-relational data | Large amounts of structured data |

> [!WARNING]
> **Exam traps**
>
> - **Disks** = for **VMs**. **Files** = shares (SMB/NFS). **Blobs** = objects.
> - Queue messages are up to **64 KB**.
> - All data written to a storage account is **encrypted by the service**.
> - NFS shares: **Linux and macOS**. SMB shares: Windows, Linux and macOS.

### Blob access tiers: hot, cool, cold, archive

Access tiers are like where you keep things at home: the **kitchen counter** (hot) for daily items, the **cupboard** (cool), the **garage** (cold), and the **storage unit across town** (archive). Further away is cheaper to keep but slower and dearer to fetch.

**Key facts**

- Access tiers balance **storage cost against retrieval speed**.
- **Hot**: data accessed **frequently** (website images).
- **Cool**: infrequently accessed, stored **at least 30 days** (customer invoices).
- **Cold**: infrequently accessed, stored **at least 90 days**.
- **Archive**: rarely accessed, stored **at least 180 days**, with **flexible latency** requirements (long-term backups).
- **Hot, cool and cold** can be set at the **account level**. **Archive isn't available at account level.**
- All four tiers can be set at the **blob level**, during or after upload.
- Cool and cold: **lower storage cost**, but **higher access cost** and **lower availability SLAs**. Archive: **lowest storage cost**, **highest rehydration latency and access cost**.

| Tier | Access pattern | Minimum storage | Example |
|---|---|---|---|
| Hot | Frequent | — | Website images |
| Cool | Infrequent | 30 days | Customer invoices |
| Cold | Infrequent | 90 days | Older records |
| Archive | Rare, flexible latency | 180 days | Long-term backups |

> [!WARNING]
> **Exam traps**
>
> - 30 / 90 / 180 days for cool / cold / archive.
> - Archive **can't be set at account level**, only on blobs.
> - Cheaper to store = more expensive and slower to read.

## Identify Azure data migration options

📘 Microsoft Learn: [Identify Azure data migration options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/6-identify-azure-data-migration-options)

Moving house: **Azure Migrate** is the moving company's **planning office** that surveys your home and runs the move. **Data Box** is the **sealed truck** they send when there's far too much to carry over the internet.

```mermaid
---
title: Online or offline migration?
---
flowchart LR
    Q{"How much data,<br/>how good is the network?"}
    Q -->|"Servers, databases, web apps<br/>over the network"| M["Azure Migrate"]
    M --> M1["Discover and assess"]
    M1 --> M2["Migrate and track"]
    Q -->|"Tens of terabytes,<br/>slow or limited network"| B["Azure Data Box"]
    B --> B1["Microsoft ships a device"]
    B1 --> B2["Copy your data, ship it back"]
    B2 --> B3["Data is uploaded,<br/>the device is wiped"]
```

**Key facts**

- Azure supports **real-time migration** with **Azure Migrate** and **asynchronous (offline) migration** of data with **Azure Data Box**.
- **Azure Migrate** is a **hub** to manage the **assessment and migration** of your on-premises datacenter to Azure: a **unified migration platform** (one portal to start, run and track), a **range of tools** (Discovery and assessment, Server Migration) and integration with other Azure services and **ISV** tools.
- Integrated options: **discovery and assessment, server migration, database migration and web app migration**.
- **Azure Data Box** is a **physical migration service**. Microsoft ships a rugged device with up to **80 TB** usable capacity, via a regional carrier.
- Order it in the **Azure portal** to **import or export** data. Set it up with the local web UI. For imports, data is **uploaded automatically** when Microsoft receives it back. The whole process is tracked in the portal.
- Best for very large data sets (tens of TB or more) when **network bandwidth is limited**: one-time bulk migration, periodic large uploads, or **exporting** large data from Azure for recovery or regulatory needs.
- After an import upload, the disks are **wiped to NIST 800-88r1** standards. For exports, disks are erased when the device reaches the Azure datacenter.

> [!WARNING]
> **Exam traps**
>
> - Data Box works **both ways**: **import and export**.
> - Data Box = **80 TB** usable, shipped by carrier, for **limited bandwidth**.
> - Azure Migrate = **assess + migrate** hub (servers, databases, web apps).

## Identify Azure file movement options

📘 Microsoft Learn: [Identify Azure file movement options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/7-identify-azure-file-movement-options)

**AzCopy** is a command-line **courier**: it carries files one way, from A to B. **Storage Explorer** is the same courier with a **friendly app**. **File Sync** is a **two-way mirror** between your office file server and Azure.

```mermaid
---
title: Which tool moves the files?
---
flowchart TD
    Q{"How do you want<br/>to move files?"}
    Q -->|"Command line or script"| A["AzCopy<br/>one-way sync, also works<br/>with other clouds"]
    Q -->|"A desktop app<br/>with a window"| S["Storage Explorer<br/>uses AzCopy underneath"]
    Q -->|"Keep a Windows file server<br/>in step with Azure"| F["Azure File Sync<br/>two-way sync, cloud tiering"]
```

**Key facts**

- For individual files or small groups: **AzCopy**, **Azure Storage Explorer** and **Azure File Sync**.
- **AzCopy**: a **command-line utility** to upload, download, copy between storage accounts and synchronize blobs or files. It can work with **other cloud providers**.
- AzCopy sync is **one-direction**: you set the source and destination. It **doesn't sync bi-directionally** based on timestamps or metadata.
- **Azure Storage Explorer**: a standalone app with a **graphical interface** on **Windows, macOS and Linux**. It **uses AzCopy on the back end**.
- **Azure File Sync**: centralize shares in **Azure Files** while keeping a Windows file server's flexibility. Installed on a local **Windows server**, it stays **bi-directionally synced**.
- With File Sync you can use any Windows Server protocol (**SMB, NFS, FTPS**), have **as many caches as you need**, **replace a failed server** by installing File Sync on a new one, and use **cloud tiering** (frequently accessed files local, others in the cloud).

| Tool | Interface | Direction |
|---|---|---|
| AzCopy | Command line | One direction (source → destination) |
| Azure Storage Explorer | Graphical app (Windows, macOS, Linux) | Upload, download, move (uses AzCopy) |
| Azure File Sync | Agent on Windows Server | Bi-directional sync with Azure Files |

> [!WARNING]
> **Exam traps**
>
> - AzCopy sync is **one-way**. File Sync is **two-way**.
> - Storage Explorer **uses AzCopy** behind the scenes.
> - Cloud tiering: **hot files local, the rest in Azure**.

## Check yourself

- **Practice questions:** [lp2m4 on GitHub](../../practice/lp2m4.md), or [on the site](https://aryantripathi.dev/az-900/lp-2/describe-azure-storage-services/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Hands-on lab:** [lp2-storage](../../labs/lp2-storage/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
