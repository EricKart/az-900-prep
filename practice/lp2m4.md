# Practice: LP2 · M4 Describe Azure storage services

> 40 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m4.md) · [interactive version](https://aryantripathi.dev/az-900/lp-2/describe-azure-storage-services)

## 1. `lp2m4-001`

An admin tries to create a storage account named “Contoso-Data”. Why is the name rejected?

- **A.** The name doesn't start with “azure”
- **B.** Capitals and hyphens aren't allowed
- **C.** The name is shorter than 24 characters
- **D.** The name doesn't include the region

<details><summary>💡 Hint</summary>

Check which characters the name may contain. Length is not the problem here.

</details>

<details><summary>✅ Answer</summary>

**B.** Capitals and hyphens aren't allowed

- A: There's no prefix rule.
- B: Correct. Storage account names use numbers and lowercase letters only, so capitals and hyphens aren't allowed.
- C: Names can be 3 to 24 characters, so being shorter than 24 is fine.
- D: Region isn't part of the name rules.

3–24 characters, lowercase letters and numbers, unique within Azure.

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 2. `lp2m4-002`

A team needs one storage account for blobs, file shares, queues and tables. Which account type does Learn recommend for most scenarios?

- **A.** Standard general-purpose v2
- **B.** Premium page blobs account
- **C.** Premium file shares account
- **D.** Premium block blobs account

<details><summary>✅ Answer</summary>

**A.** Standard general-purpose v2

- A: Correct. Standard general-purpose v2 supports Blob, Queue, Table and Files and is recommended for most scenarios.
- B: Premium page blobs support page blobs only.
- C: Premium file shares support Azure Files only.
- D: Premium block blobs support block and append blobs only.

Most scenarios → Standard general-purpose v2.

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 3. `lp2m4-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Every storage account name must be unique within Azure. | ☐ |
| Storage account data can be accessed over HTTP or HTTPS from anywhere in the world. | ☐ |
| Premium page blob accounts support all six redundancy options. | ☐ |

<details><summary>💡 Hint</summary>

Premium account types support fewer copies options than Standard.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Every storage account name must be unique within Azure. | Yes | This gives every account a unique, accessible namespace. |
| Storage account data can be accessed over HTTP or HTTPS from anywhere in the world. | Yes | Learn says so. |
| Premium page blob accounts support all six redundancy options. | No | Premium page blobs support LRS only. |

Unique names, global HTTP/HTTPS access, and redundancy depends on account type.

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 4. `lp2m4-004`

A developer has a storage account named “salesdata01”. What is its Queue Storage endpoint?

- **A.** `https://queue.salesdata01.core.windows.net`
- **B.** `https://salesdata01.core.windows.net/queue`
- **C.** `https://salesdata01.dfs.core.windows.net`
- **D.** `https://salesdata01.queue.core.windows.net`

<details><summary>💡 Hint</summary>

The account name comes first, then the service, then the common Azure ending.

</details>

<details><summary>✅ Answer</summary>

**D.** `https://salesdata01.queue.core.windows.net`

- A: The account name comes first, then the service.
- B: The service is part of the host name, not the path.
- C: dfs is the Data Lake Storage Gen2 endpoint.
- D: Correct. The format is `https://<account-name>.queue.core.windows.net`.

Endpoint = account name + service (blob, dfs, file, queue, table) + .core.windows.net.

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 5. `lp2m4-005`

An app needs file shares that support both SMB and NFS with high performance. Which storage account type fits?

- **A.** Premium block blobs
- **B.** Premium file shares
- **C.** Standard general-purpose v2
- **D.** Premium page blobs

<details><summary>💡 Hint</summary>

SMB and NFS are protocols for one kind of storage, and "high performance" tells you the tier.

</details>

<details><summary>✅ Answer</summary>

**B.** Premium file shares

- A: Block blobs aren't file shares.
- B: Correct. Learn: use premium file shares for a storage account that supports both SMB and NFS file shares.
- C: Learn says to use premium file shares if you want NFS support in Azure Files.
- D: Page blobs aren't file shares.

SMB + NFS file shares → premium file shares.

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 6. `lp2m4-006`

Match each Azure Storage service to its endpoint subdomain.

Choices: **blob** · **dfs** · **file** · **table**

- Data Lake Storage Gen2
- Azure Files
- Blob Storage
- Table Storage

<details><summary>✅ Answer</summary>

- Data Lake Storage Gen2 → **dfs**. Data Lake Storage Gen2 uses dfs.core.windows.net.
- Azure Files → **file**. Azure Files uses file.core.windows.net.
- Blob Storage → **blob**. Blob Storage uses blob.core.windows.net.
- Table Storage → **table**. Table Storage uses table.core.windows.net.

blob, dfs, file, queue, table — each prefixed with the account name.

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 7. `lp2m4-007`

An IoT app writes millions of small objects and needs consistently low storage latency. Its architect also wants zone redundancy. Which choice fits?

- **A.** Standard general-purpose v2 with archive tier
- **B.** Premium block blobs with ZRS
- **C.** Premium page blobs with ZRS
- **D.** Premium file shares with GRS

<details><summary>💡 Hint</summary>

Millions of small objects with low latency: choose the blob kind, then check the account supports copies across zones.

</details>

<details><summary>✅ Answer</summary>

**B.** Premium block blobs with ZRS

- A: Archive is for rarely accessed data, the opposite of this workload.
- B: Correct. Premium block blobs suit high transaction rates, smaller objects and low latency, and support LRS or ZRS.
- C: Premium page blobs support LRS only.
- D: Premium file shares are for file shares and support LRS or ZRS, not GRS.

High transactions + small objects + low latency → premium block blobs (LRS/ZRS).

📘 Source: [Describe Azure storage accounts](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/2-accounts)

</details>

## 8. `lp2m4-008`

A test environment needs the lowest-cost storage redundancy. Which option fits?

- **A.** Geo-zone-redundant storage (GZRS)
- **B.** Read-access geo-redundant storage (RA-GRS)
- **C.** Locally redundant storage (LRS)
- **D.** Zone-redundant storage (ZRS)

<details><summary>💡 Hint</summary>

Fewer copies in fewer places cost less. Which option stays in a single datacenter?

</details>

<details><summary>✅ Answer</summary>

**C.** Locally redundant storage (LRS)

- A: GZRS replicates across zones and to another region, so it costs more.
- B: RA-GRS adds a secondary region and read access.
- C: Correct. LRS is the lowest-cost option.
- D: ZRS spreads copies across three zones, costing more than LRS.

Cheapest → LRS (three copies in one datacenter).

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 9. `lp2m4-009`

How many copies of data does Azure Storage always keep in the primary region?

- **A.** Two
- **B.** Three
- **C.** One
- **D.** Twelve

<details><summary>✅ Answer</summary>

**B.** Three

- A: There are always three copies, not two.
- B: Correct. Data is always replicated three times in the primary region.
- C: There are always three copies, not one.
- D: There are three copies in the primary region, not twelve.

Primary region: always three copies (LRS or ZRS).

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 10. `lp2m4-010`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| ZRS replicates data across three availability zones in the primary region. | ☐ |
| With GRS, you can read the secondary region's data at any time by default. | ☐ |
| LRS keeps all three copies within a single datacenter. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| ZRS replicates data across three availability zones in the primary region. | Yes | That's how Learn defines ZRS. |
| With GRS, you can read the secondary region's data at any time by default. | No | Secondary-region data isn't readable unless failover occurs. Read access needs RA-GRS. |
| LRS keeps all three copies within a single datacenter. | Yes | That's why a datacenter-level disaster can still cause data loss. |

ZRS = three zones; GRS secondary not readable by default; LRS = one datacenter.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 11. `lp2m4-011`

A company must keep data in its country but wants it to stay readable and writable if one datacenter zone goes down. Which option does Microsoft recommend?

- **A.** Geo-redundant storage (GRS)
- **B.** Locally redundant storage (LRS)
- **C.** Zone-redundant storage (ZRS)
- **D.** Archive tier

<details><summary>💡 Hint</summary>

Data must stay in the country, so avoid a second region. Which option survives losing one zone?

</details>

<details><summary>✅ Answer</summary>

**C.** Zone-redundant storage (ZRS)

- A: GRS copies data to a paired secondary region, outside the zone-only design asked for.
- B: LRS keeps everything in one datacenter, so a datacenter problem affects all copies.
- C: Correct. Microsoft recommends ZRS for high availability in-region and for keeping replication within a country or region.
- D: Archive is an access tier, not redundancy.

In-region HA, stay in country → ZRS.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 12. `lp2m4-012`

An app uses GRS. The team wants to read data from the secondary region even before any failover. What should they change to?

- **A.** LRS
- **B.** RA-GRS
- **C.** Premium page blobs
- **D.** ZRS

<details><summary>💡 Hint</summary>

Same protection as today, plus permission to read the second region.

</details>

<details><summary>✅ Answer</summary>

**B.** RA-GRS

- A: LRS has no secondary region.
- B: Correct. Read-access geo-redundant storage lets you read secondary-region data before failover.
- C: Page blobs are an account type, and support LRS only.
- D: ZRS has no secondary region.

Read the secondary before failover → add read access: RA-GRS or RA-GZRS.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 13. `lp2m4-013`

Match each redundancy option to how it stores data.

Choices: **LRS** · **ZRS** · **GRS** · **GZRS**

- Three copies in one datacenter, nothing in a second region
- Three zones in the primary region, then LRS in the paired region
- LRS in the primary region and LRS in the paired region
- Three zones in the primary region, no secondary region

<details><summary>💡 Hint</summary>

Two questions per option: is the primary spread over zones, and is there a second region?

</details>

<details><summary>✅ Answer</summary>

- Three copies in one datacenter, nothing in a second region → **LRS**. LRS: three copies in one datacenter.
- Three zones in the primary region, then LRS in the paired region → **GZRS**. GZRS: ZRS primary + LRS secondary.
- LRS in the primary region and LRS in the paired region → **GRS**. GRS uses LRS in both regions.
- Three zones in the primary region, no secondary region → **ZRS**. ZRS: three zones, primary region only.

LRS → ZRS → GRS → GZRS, adding zones and/or a second region.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 14. `lp2m4-014`

A primary region suffers a disaster and can't be recovered. The storage account used GRS. What risk does Learn describe?

- **A.** No data can be lost, because replication is synchronous to both regions
- **B.** The secondary region has no copy of the data
- **C.** Recent writes may be lost, because replication to the secondary is asynchronous
- **D.** Data loss is covered by an SLA on replication time

<details><summary>💡 Hint</summary>

Data reaches the second region with a delay. What about changes from the last few minutes?

</details>

<details><summary>✅ Answer</summary>

**C.** Recent writes may be lost, because replication to the secondary is asynchronous

- A: Only the primary-region copies are synchronous. The secondary is asynchronous.
- B: GRS does keep copies in the secondary region.
- C: Correct. Replication to the secondary is asynchronous; the gap (RPO) means recent writes may be lost.
- D: Learn: there's currently no SLA on how long replication to the secondary takes.

RPO typically < 15 minutes, no SLA, so some recent data can be lost.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 15. `lp2m4-015`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| GZRS is designed to provide at least 16 nines of durability over a year. | ☐ |
| Azure Storage guarantees by SLA that secondary-region replication finishes within 15 minutes. | ☐ |
| You choose the secondary region yourself when using GRS. | ☐ |
| Data in the secondary region may not be up to date when you read it with RA-GZRS. | ☐ |

<details><summary>💡 Hint</summary>

Microsoft picks the paired region, and there's no promise about how quickly copies arrive there.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| GZRS is designed to provide at least 16 nines of durability over a year. | Yes | Learn gives at least 16 nines for GZRS (and GRS). |
| Azure Storage guarantees by SLA that secondary-region replication finishes within 15 minutes. | No | RPO is typically under 15 minutes, but there's no SLA on replication time. |
| You choose the secondary region yourself when using GRS. | No | You choose the primary; Azure assigns the paired secondary region. |
| Data in the secondary region may not be up to date when you read it with RA-GZRS. | Yes | Because of RPO, secondary data may lag behind. |

16 nines for geo options; no replication SLA; Azure picks the pair; secondary can lag.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 16. `lp2m4-016`

A bank wants its storage to survive a zone failure AND a regional disaster, and to read data in the secondary region during an outage before failing over. Which TWO statements are true? (Select two.)

- **A.** LRS keeps a copy in the paired region
- **B.** ZRS alone protects against a regional disaster
- **C.** RA-GZRS meets these needs
- **D.** GZRS uses ZRS in the primary region and LRS in the secondary

<details><summary>💡 Hint</summary>

Needs: zone protection, regional protection, and reads before failover. Check the prefix and the name carefully.

</details>

<details><summary>✅ Answer</summary>

**C.** RA-GZRS meets these needs  
**D.** GZRS uses ZRS in the primary region and LRS in the secondary

- A: LRS keeps all copies in one datacenter in the primary region.
- B: ZRS stays within the primary region, so a regional disaster affects all its copies.
- C: Correct. RA-GZRS combines zone redundancy, geo-replication and read access to the secondary before failover.
- D: Correct. That's how Learn describes GZRS.

Zone + region + read secondary before failover → RA-GZRS.

📘 Source: [Describe Azure storage redundancy](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/3-redundancy)

</details>

## 17. `lp2m4-017`

A media company wants to stream video and audio files to users and serve images directly to browsers. Which storage service fits?

- **A.** Azure Tables
- **B.** Azure Disks
- **C.** Azure Blobs
- **D.** Azure Queues

<details><summary>💡 Hint</summary>

Video, audio and images are unstructured files served over HTTP.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Blobs

- A: Tables store structured NoSQL data.
- B: Disks are block volumes for VMs.
- C: Correct. Blob storage is ideal for streaming video and audio and serving images or documents to a browser.
- D: Queues store messages between app components.

Unstructured media and files → Azure Blobs.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 18. `lp2m4-018`

An app's front end must hand work to a back-end processor reliably, as messages, without the two talking directly. Which storage service fits?

- **A.** Azure Queues
- **B.** Azure Files
- **C.** Azure Blobs archive tier
- **D.** Azure Disks

<details><summary>💡 Hint</summary>

One part leaves work, the other picks it up later. Think "messages".

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Queues

- A: Correct. Azure Queues is a messaging store for reliable messaging between application components.
- B: Files provides file shares.
- C: Archive is for rarely accessed blob data.
- D: Disks are VM volumes.

Messages between app components → Azure Queues.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 19. `lp2m4-019`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| All data written to an Azure storage account is encrypted by the service. | ☐ |
| Azure Disks provide block-level storage volumes for Azure VMs. | ☐ |
| Azure Tables is a relational SQL database. | ☐ |

<details><summary>💡 Hint</summary>

Table storage is NoSQL. Encryption at rest is automatic.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| All data written to an Azure storage account is encrypted by the service. | Yes | Learn lists this under security. |
| Azure Disks provide block-level storage volumes for Azure VMs. | Yes | That's how Learn describes managed disks. |
| Azure Tables is a relational SQL database. | No | Azure Tables is a NoSQL option for structured, non-relational data. |

Encrypted by default; Disks for VMs; Tables are NoSQL.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 20. `lp2m4-020`

A company has Windows and Linux servers on-premises and in Azure that all need to mount the same file share at the same time over SMB. Which service fits?

- **A.** Azure Files
- **B.** Azure Queues
- **C.** Azure Tables
- **D.** Azure Blobs

<details><summary>💡 Hint</summary>

Several machines mounting the same share over SMB at the same time is the clue.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Files

- A: Correct. Azure file shares can be mounted concurrently by cloud or on-premises deployments, and SMB shares work from Windows, Linux and macOS.
- B: Queues hold messages.
- C: Tables hold structured NoSQL data.
- D: Blobs are object storage, not SMB file shares.

Shared SMB/NFS file shares → Azure Files.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 21. `lp2m4-021`

A developer wants each message dropped into a queue to automatically trigger a background action. Which pairing does Learn mention?

- **A.** Azure Tables with Azure Virtual Desktop
- **B.** Azure Queues with Azure Functions
- **C.** Azure Disks with Azure DNS
- **D.** Azure Files with ExpressRoute

<details><summary>💡 Hint</summary>

One service holds the messages; the other runs code when an event happens.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Queues with Azure Functions

- A: AVD delivers desktops, not background processing.
- B: Correct. Learn: Queue storage is commonly paired with Azure Functions so messages trigger background actions.
- C: DNS resolves names.
- D: ExpressRoute is a network connection.

Queues + Functions = messages trigger background work.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 22. `lp2m4-022`

Match each requirement to the Azure Storage service.

Choices: **Azure Blobs** · **Azure Files** · **Azure Queues** · **Azure Disks** · **Azure Tables**

- Store large amounts of structured, non-relational data
- An OS disk for a virtual machine
- Store log files and analytics datasets as objects
- Hold millions of messages up to 64 KB each
- A managed share accessed with NFS from Linux

<details><summary>💡 Hint</summary>

Objects, shares, messages, VM volumes or NoSQL rows? Decide which one each requirement describes.

</details>

<details><summary>✅ Answer</summary>

- Store large amounts of structured, non-relational data → **Azure Tables**. Tables is the NoSQL option.
- An OS disk for a virtual machine → **Azure Disks**. Disks are block-level volumes for VMs.
- Store log files and analytics datasets as objects → **Azure Blobs**. Blobs are designed for log files and analytics datasets.
- Hold millions of messages up to 64 KB each → **Azure Queues**. Queues hold millions of messages up to 64 KB.
- A managed share accessed with NFS from Linux → **Azure Files**. Azure Files supports NFS shares from Linux or macOS.

Blobs, Files, Queues, Disks, Tables — five core data services.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 23. `lp2m4-023`

A team wants to manage Azure Files shares without patching anything. Which TWO statements about Azure Files are true according to Learn? (Select two.)

- **A.** NFS shares are accessible from Windows clients
- **B.** It stores queue messages of up to 64 KB
- **C.** SMB shares can be cached with File Sync
- **D.** It's fully managed, with no OS patching

<details><summary>✅ Answer</summary>

**C.** SMB shares can be cached with File Sync  
**D.** It's fully managed, with no OS patching

- A: NFS shares are accessible from Linux or macOS clients.
- B: 64 KB messages are an Azure Queues fact.
- C: Correct. SMB shares can be cached on Windows Servers with Azure File Sync.
- D: Correct. Learn lists 'fully managed' as a key benefit.

Azure Files: fully managed, SMB and NFS, cacheable with File Sync.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 24. `lp2m4-024`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Storage data can be accessed with Azure Storage Explorer. | ☐ |
| NFS Azure file shares are accessible from Windows clients. | ☐ |
| Azure handles hardware maintenance and critical issues for Azure Storage. | ☐ |
| Each Azure Queue message can be up to 64 MB. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Storage data can be accessed with Azure Storage Explorer. | Yes | Learn lists REST APIs, SDKs, CLI, PowerShell, the portal and Storage Explorer. |
| NFS Azure file shares are accessible from Windows clients. | No | NFS shares are accessible from Linux or macOS clients. |
| Azure handles hardware maintenance and critical issues for Azure Storage. | Yes | Learn lists 'managed' as a benefit. |
| Each Azure Queue message can be up to 64 MB. | No | Messages can be up to 64 KB. |

Many access tools; NFS for Linux/macOS; managed by Azure; 64 KB messages.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 25. `lp2m4-025`

A website serves product images to visitors all day. Which blob access tier fits?

- **A.** Archive
- **B.** Hot
- **C.** Cold
- **D.** Cool

<details><summary>💡 Hint</summary>

The images are read all day. Which tier has the lowest access cost?

</details>

<details><summary>✅ Answer</summary>

**B.** Hot

- A: Archive is for rarely accessed data with flexible latency.
- B: Correct. Hot is optimized for frequently accessed data, such as website images.
- C: Cold is for infrequently accessed data stored at least 90 days.
- D: Cool is for infrequently accessed data stored at least 30 days.

Frequent access → hot.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 26. `lp2m4-026`

A company must keep backups for years and rarely reads them. Hours of delay to retrieve them is acceptable. Which tier is cheapest to store them in?

- **A.** Cool
- **B.** Premium block blobs
- **C.** Archive
- **D.** Hot

<details><summary>💡 Hint</summary>

Rare access and hours of delay are acceptable. Which tier is offline?

</details>

<details><summary>✅ Answer</summary>

**C.** Archive

- A: Cool costs more to store than archive.
- B: Premium block blobs are an account type for low latency, not cheap long-term storage.
- C: Correct. Archive has the lowest storage cost and is for rarely accessed data with flexible latency.
- D: Hot has the highest storage cost.

Rare access + flexible latency + long retention → archive.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 27. `lp2m4-027`

An admin tries to set the archive tier as the default at the storage account level. What happens?

- **A.** Setting archive deletes the account's existing data
- **B.** It works the same way as hot, cool and cold
- **C.** It isn't possible at the account level
- **D.** It works, and archive then can't be set on blobs

<details><summary>✅ Answer</summary>

**C.** It isn't possible at the account level

- A: Tier changes don't delete data.
- B: Archive is the exception at account level.
- C: Correct. Hot, cool and cold can be set at the account level; archive can't.
- D: Archive can be set at the blob level, during or after upload.

Account level: hot, cool, cold. Blob level: all four.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 28. `lp2m4-028`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| The cool tier is for data stored for at least 30 days. | ☐ |
| The cold tier has a lower access cost than the hot tier. | ☐ |
| Tiers can be set on a blob after it's uploaded. | ☐ |
| The archive tier has the fastest retrieval of all tiers. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| The cool tier is for data stored for at least 30 days. | Yes | Learn gives 30 days for cool. |
| The cold tier has a lower access cost than the hot tier. | No | Cool and cold have lower storage costs but higher access costs. |
| Tiers can be set on a blob after it's uploaded. | Yes | All tiers can be set at blob level, during or after upload. |
| The archive tier has the fastest retrieval of all tiers. | No | Archive has the highest rehydration latency. |

30/90/180 days; cheaper storage = pricier, slower access.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 29. `lp2m4-029`

Order the blob access tiers by minimum storage period, from SHORTEST to LONGEST.

- Archive
- Cold
- Cool
- Hot

<details><summary>💡 Hint</summary>

One tier has no minimum. The rest rise from 30 days, to 90, to 180.

</details>

<details><summary>✅ Answer</summary>

1. Hot
2. Cool
3. Cold
4. Archive

Hot has no minimum in Learn; cool 30, cold 90, archive 180 days.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 30. `lp2m4-030`

A company moved its monthly reports to the cool tier to save money, but they now read every report several times a day. What does Learn say about the result?

- **A.** Access costs rise for the frequent reads
- **B.** Costs fall, because cool has the cheapest access
- **C.** The reports are deleted automatically after 30 days
- **D.** Nothing changes, because tiers affect storage size

<details><summary>💡 Hint</summary>

Cooler tiers are cheaper to store in. What gets more expensive in exchange?

</details>

<details><summary>✅ Answer</summary>

**A.** Access costs rise for the frequent reads

- A: Correct. Cool and cold have lower storage cost but higher access cost and lower availability SLAs, so frequent reads cost more.
- B: Cool doesn't have the cheapest access. Hot is optimized for frequent access.
- C: The 30-day figure is a minimum storage period, not an automatic deletion.
- D: Tiers change storage and access costs and SLAs.

Match the tier to the access pattern. Frequent reads belong in hot.

📘 Source: [Describe Azure storage services](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/4-describe-azure-storage-services)

</details>

## 31. `lp2m4-031`

A company must move 60 TB of archives to Azure, but its internet connection is slow. Which service fits?

- **A.** Azure File Sync
- **B.** Azure Data Box
- **C.** AzCopy over the existing connection
- **D.** Azure DNS

<details><summary>💡 Hint</summary>

60 TB over a slow connection would take far too long. Think about moving it physically.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure Data Box

- A: File Sync keeps file servers in sync over the network.
- B: Correct. Data Box is a physical device for moving very large data sets when network bandwidth is limited.
- C: AzCopy uses the network, which is the bottleneck here.
- D: DNS resolves names.

Huge data + limited bandwidth → Data Box.

📘 Source: [Identify Azure data migration options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/6-identify-azure-data-migration-options)

</details>

## 32. `lp2m4-032`

An IT team wants one portal to discover and assess its on-premises servers, then migrate them to Azure. Which service fits?

- **A.** Azure Migrate
- **B.** Azure Data Box
- **C.** Azure Files
- **D.** Azure Storage Explorer

<details><summary>💡 Hint</summary>

They want one place to discover, assess and then move servers.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Migrate

- A: Correct. Azure Migrate is a hub for assessment and migration with one portal to start, run and track it.
- B: Data Box ships data physically. It doesn't assess servers.
- C: Azure Files provides file shares.
- D: Storage Explorer manages files and blobs.

Assess + migrate servers, databases and web apps → Azure Migrate.

📘 Source: [Identify Azure data migration options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/6-identify-azure-data-migration-options)

</details>

## 33. `lp2m4-033`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Data Box can be used to export large data sets from Azure. | ☐ |
| An Azure Data Box device has a maximum usable capacity of 80 TB. | ☐ |
| Azure Migrate works only with Microsoft tools and doesn't integrate with ISV offerings. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Data Box can be used to export large data sets from Azure. | Yes | Learn lists exporting for recovery or regulatory needs. |
| An Azure Data Box device has a maximum usable capacity of 80 TB. | Yes | Learn gives 80 terabytes. |
| Azure Migrate works only with Microsoft tools and doesn't integrate with ISV offerings. | No | Azure Migrate integrates with independent software vendor (ISV) offerings. |

Data Box imports and exports, 80 TB; Migrate integrates with ISV tools.

📘 Source: [Identify Azure data migration options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/6-identify-azure-data-migration-options)

</details>

## 34. `lp2m4-034`

After a Data Box import order finishes uploading to Azure, a compliance officer asks what happens to the data on the device. What does Learn say?

- **A.** The data stays on the device for 180 days
- **B.** The device is shipped back to the customer with the data
- **C.** The disks are wiped clean to NIST 800-88r1 standards
- **D.** The disks are moved to the archive tier

<details><summary>💡 Hint</summary>

Think about how the device is treated before another customer uses it.

</details>

<details><summary>✅ Answer</summary>

**C.** The disks are wiped clean to NIST 800-88r1 standards

- A: Learn doesn't describe any retention on the device.
- B: Data isn't returned on the device after import.
- C: Correct. After an import order's data is uploaded, the disks are wiped according to NIST 800-88r1.
- D: Archive is a blob tier, not something that happens to device disks.

Import: wiped to NIST 800-88r1 after upload. Export: erased when the device reaches the datacenter.

📘 Source: [Identify Azure data migration options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/6-identify-azure-data-migration-options)

</details>

## 35. `lp2m4-035`

A migration lead lists the integrated options in the Azure Migrate hub. Which TWO are listed in Learn? (Select two.)

- **A.** Domain name registration
- **B.** Web app migration
- **C.** Database migration
- **D.** Physical disk shipping

<details><summary>💡 Hint</summary>

The hub covers servers and two other kinds of workloads. Shipping disks and buying names aren't among them.

</details>

<details><summary>✅ Answer</summary>

**B.** Web app migration  
**C.** Database migration

- A: Domain registration isn't part of Azure Migrate.
- B: Correct. Web app migration is an integrated option.
- C: Correct. Database migration is an integrated option.
- D: Physical shipping is Azure Data Box, not Azure Migrate.

Azure Migrate: discovery and assessment, server, database and web app migration.

📘 Source: [Identify Azure data migration options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/6-identify-azure-data-migration-options)

</details>

## 36. `lp2m4-036`

An admin who prefers a graphical app on macOS wants to upload and download blobs. Which tool fits?

- **A.** AzCopy command line
- **B.** Azure File Sync agent
- **C.** Azure Storage Explorer
- **D.** Azure Migrate hub

<details><summary>✅ Answer</summary>

**C.** Azure Storage Explorer

- A: AzCopy is command-line.
- B: File Sync keeps Windows file servers in sync with Azure Files.
- C: Correct. Storage Explorer is a standalone graphical app for Windows, macOS and Linux.
- D: Azure Migrate assesses and migrates datacenters.

GUI for blobs and files → Storage Explorer.

📘 Source: [Identify Azure file movement options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/7-identify-azure-file-movement-options)

</details>

## 37. `lp2m4-037`

A branch office's Windows file server must stay synced both ways with Azure Files, with frequently used files kept locally. Which tool fits?

- **A.** Azure Storage Explorer
- **B.** Azure Data Box
- **C.** Azure File Sync
- **D.** AzCopy

<details><summary>💡 Hint</summary>

"Both ways" and "keeps frequently used files locally" describe one tool.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure File Sync

- A: Storage Explorer doesn't keep a server continuously in sync.
- B: Data Box ships data physically.
- C: Correct. File Sync keeps a Windows server bi-directionally synced and supports cloud tiering.
- D: AzCopy sync is one-direction only.

Two-way sync + cloud tiering on Windows Server → File Sync.

📘 Source: [Identify Azure file movement options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/7-identify-azure-file-movement-options)

</details>

## 38. `lp2m4-038`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Storage Explorer uses AzCopy on the back end. | ☐ |
| AzCopy synchronizes files bi-directionally based on timestamps. | ☐ |
| AzCopy can be configured to move files to and from other cloud providers. | ☐ |

<details><summary>💡 Hint</summary>

AzCopy goes in one direction. The graphical tool uses it behind the scenes.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Storage Explorer uses AzCopy on the back end. | Yes | Learn says Storage Explorer uses AzCopy for all file and blob tasks. |
| AzCopy synchronizes files bi-directionally based on timestamps. | No | AzCopy sync is one-direction, from source to destination. |
| AzCopy can be configured to move files to and from other cloud providers. | Yes | Learn says so. |

Storage Explorer = GUI over AzCopy; AzCopy sync is one-way and multi-cloud capable.

📘 Source: [Identify Azure file movement options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/7-identify-azure-file-movement-options)

</details>

## 39. `lp2m4-039`

A branch's file server dies. It used Azure File Sync. What's the recovery approach Learn describes?

- **A.** Rebuild the share from the AzCopy job logs
- **B.** Restore every file from the blob archive tier
- **C.** Order a Data Box to bring the files back
- **D.** Install File Sync on a new server

<details><summary>💡 Hint</summary>

The files are also in Azure. What's the quickest way to turn a new machine into a synced copy?

</details>

<details><summary>✅ Answer</summary>

**D.** Install File Sync on a new server

- A: AzCopy logs don't rebuild file shares.
- B: The files are in Azure Files, not necessarily in the blob archive tier.
- C: Data Box is for bulk transfers, not replacing a synced server.
- D: Correct. Learn: replace a failed local server by installing File Sync on a new server in the same datacenter.

File Sync makes a local server replaceable: the data lives in Azure Files.

📘 Source: [Identify Azure file movement options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/7-identify-azure-file-movement-options)

</details>

## 40. `lp2m4-040`

Match each requirement to the file movement tool.

Choices: **AzCopy** · **Azure Storage Explorer** · **Azure File Sync**

- Script a nightly one-way copy of blobs between two storage accounts
- Drag and drop files into a storage account with a GUI
- Keep several global caches of a file share, synced with Azure
- Access synced files locally over SMB, NFS or FTPS

<details><summary>💡 Hint</summary>

Command line, graphical app, or continuous sync for Windows servers? Match by how each is used.

</details>

<details><summary>✅ Answer</summary>

- Script a nightly one-way copy of blobs between two storage accounts → **AzCopy**. AzCopy is a command-line tool with one-direction sync.
- Drag and drop files into a storage account with a GUI → **Azure Storage Explorer**. Storage Explorer is the graphical app.
- Keep several global caches of a file share, synced with Azure → **Azure File Sync**. File Sync supports as many caches as you need.
- Access synced files locally over SMB, NFS or FTPS → **Azure File Sync**. File Sync lets you use any protocol available on Windows Server.

AzCopy = command line, one-way; Storage Explorer = GUI; File Sync = two-way server sync.

📘 Source: [Identify Azure file movement options](https://learn.microsoft.com/en-us/training/modules/describe-azure-storage-services/7-identify-azure-file-movement-options)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
