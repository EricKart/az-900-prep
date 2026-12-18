# LP2 · M3: Describe Azure networking services

> **Learning path 2:** Describe Azure architecture and services · **Skill area 2:** Describe Azure architecture and services (35–40%) · about 24 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-2/describe-azure-networking-services)

Resources have to reach each other, the internet and your own offices. This module covers virtual networks, VPN Gateway, ExpressRoute and Azure DNS, and when each one is the answer.

**In this lesson**

1. [Describe Azure virtual networking](#describe-azure-virtual-networking)
2. [Describe Azure virtual private networks](#describe-azure-virtual-private-networks)
3. [Describe Azure ExpressRoute](#describe-azure-expressroute)
4. [Describe Azure DNS](#describe-azure-dns)

## Describe Azure virtual networking

📘 Microsoft Learn: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

A virtual network is your **private office floor in Azure**. Subnets are rooms, NSGs are the door guards with a rule list, and peering is a **private corridor** between two floors, even in different buildings (regions).

```mermaid
---
title: Inside a virtual network
---
flowchart LR
    I["Internet"] --> L["Public IP or<br/>load balancer"]
    L --> N["Network security group<br/>allow or deny rules"]
    N --> W["Subnet: web<br/>10.0.1.0/24"]
    W --> D["Subnet: data<br/>10.0.2.0/24"]
    D --> P["Private endpoint<br/>to a PaaS service"]
    W -.->|"peering"| V["Another virtual network"]
```

**Key facts**

- Virtual networks and subnets let Azure resources (VMs, web apps, databases) talk to **each other**, to **internet users** and to **on-premises computers**. Think of it as an **extension of your on-premises network**.
- Capabilities: **isolation and segmentation**, **internet communications**, **communicate between Azure resources**, **communicate with on-premises resources**, **route traffic**, **filter traffic**, **connect virtual networks**.
- **Public endpoints** have a public IP and can be reached from anywhere. **Private endpoints** exist within a virtual network and have a private IP from its address space.
- Isolation: you define a private IP address space (from public or private ranges) that **isn't internet routable**, and divide it into **subnets**. Name resolution: Azure's built-in service, or an internal or external DNS server.
- Internet: enable incoming connections by assigning a **public IP** or putting the resource behind a **public load balancer**.
- Between Azure resources: **virtual networks** (VMs, AKS, scale sets…) and **service endpoints** (Azure SQL databases, storage accounts) for better security and optimal routing.
- To on-premises: **point-to-site VPN** (a client computer starts an encrypted connection), **site-to-site VPN** (on-prem VPN device to Azure VPN gateway, encrypted over the internet), **ExpressRoute** (dedicated private connectivity that doesn't use the internet).
- Routing: Azure routes between subnets, connected networks, on-premises and the internet **by default**. Override with **route tables**, **BGP** (with VPN gateways, Route Server or ExpressRoute) and **user-defined routes (UDR)**.
- Filtering: **network security groups (NSGs)** hold inbound and outbound rules (source/destination IP, port, protocol). **Network virtual appliances** are specialized VMs for functions such as a **firewall** or **WAN optimization**.
- **Virtual network peering** connects two networks directly. Traffic is **private** and travels on the **Microsoft backbone**, never the public internet. Peered networks can be in **different regions**.

| Need | Feature |
|---|---|
| Allow/deny traffic by IP, port, protocol | Network security group (NSG) |
| Firewall or WAN optimization appliance | Network virtual appliance |
| Control routing between subnets | Route tables / user-defined routes |
| Connect two VNets privately (even across regions) | Virtual network peering |
| Link Azure SQL or storage to a VNet | Service endpoints |
| One laptop to a VNet | Point-to-site VPN |
| Office network to a VNet over the internet | Site-to-site VPN |
| Private, dedicated link that skips the internet | ExpressRoute |

> [!WARNING]
> **Exam traps**
>
> - Peering traffic stays on the **Microsoft backbone**, not the public internet, and works **across regions**.
> - NSG = **rules**. Network virtual appliance = a **VM doing a network function** (such as a firewall).
> - Point-to-**site**: one **device**. Site-to-site: a whole **network**.

## Describe Azure virtual private networks

📘 Microsoft Learn: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

A VPN is a **sealed, armored tube** laid through a busy public street (the internet). People can see the tube, but not what's inside. The VPN gateway is the door at Azure's end of the tube.

```mermaid
---
title: Site-to-site or point-to-site?
---
flowchart LR
    O["Office network<br/>VPN device"] -->|"Site-to-site<br/>encrypted tunnel"| G["VPN gateway<br/>in its own subnet"]
    U["One laptop<br/>VPN client"] -->|"Point-to-site"| G
    V2["Another virtual network"] -->|"Network-to-network"| G
    G --> V["Your virtual network"]
```

**Key facts**

- A VPN uses an **encrypted tunnel within another network**, typically connecting trusted private networks over an **untrusted network (the internet)**.
- A VPN gateway is a type of **virtual network gateway**, deployed in a **dedicated subnet** of the VNet. It supports **site-to-site** (datacenters), **point-to-site** (individual devices) and **network-to-network** (VNet to VNet).
- All data is **encrypted inside a private tunnel** across the internet. **Only one VPN gateway per virtual network**, but one gateway can connect to **multiple locations**.
- You choose a VPN type: **policy-based** or **route-based**. Authentication is a **preshared key** for both types.
- **Policy-based**: statically specifies the IP addresses of packets to encrypt through each tunnel.
- **Route-based**: tunnels are modeled as a network interface; IP routing chooses the tunnel. **Preferred for on-premises devices** and more resilient to topology changes. Use it for **VNet-to-VNet, point-to-site, multisite** and **coexistence with an ExpressRoute gateway**.
- **Active/standby** (default): two instances; the standby takes over automatically. Connections come back in **a few seconds** (planned) or **within 90 seconds** (unplanned).
- **Active/active**: with **BGP**, each instance gets a unique public IP and separate tunnels.
- **ExpressRoute failover**: a VPN gateway over the internet as a backup path for ExpressRoute.
- **Zone-redundant gateways**: in zone-enabled regions, VPN and ExpressRoute gateways can span zones. They need different SKUs and **Standard** (not Basic) public IPs.

|   | Policy-based | Route-based |
|---|---|---|
| How traffic is chosen | Static IP address sets per tunnel | IP routing chooses a tunnel interface |
| Authentication | Preshared key | Preshared key |
| Point-to-site, VNet-to-VNet, multisite, ExpressRoute coexistence | — | ✔ Use route-based |
| Preferred for on-premises devices | — | ✔ |

> [!WARNING]
> **Exam traps**
>
> - **One VPN gateway per VNet**, but it can connect many locations.
> - Need point-to-site, multisite, VNet-to-VNet or ExpressRoute coexistence? **Route-based**.
> - Default HA = **active/standby**. Active/active needs **BGP**.
> - A VPN can be the **failover path** for ExpressRoute.

## Describe Azure ExpressRoute

📘 Microsoft Learn: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

A VPN is a sealed tube on the public road. **ExpressRoute is your own private road** to Microsoft, built with a connectivity provider. No public traffic, more predictable speed.

```mermaid
---
title: VPN or ExpressRoute?
---
flowchart LR
    O["On-premises network"] --> Q{"How should it connect?"}
    Q -->|"Encrypted, over the<br/>public internet"| V["VPN Gateway<br/>quicker and cheaper to set up"]
    Q -->|"Private, through a<br/>connectivity provider"| E["ExpressRoute circuit<br/>steady latency,<br/>high throughput"]
    V --> A["Azure"]
    E --> A
    E --> M["Microsoft 365"]
    V -.->|"can be the backup path for"| E
```

**Key facts**

- ExpressRoute extends on-premises networks into the Microsoft cloud over a **private connection** with a **connectivity provider**. The connection is an **ExpressRoute circuit**. Each location has its own circuit.
- It connects to Microsoft cloud services such as **Azure and Microsoft 365**.
- Connectivity can be **any-to-any (IP VPN)**, **point-to-point Ethernet**, or a **virtual cross-connection at a colocation facility**.
- Connections **don't go over the public internet**, so they offer **more reliability, faster speeds, consistent latencies and higher security**.
- Benefits: connectivity across all regions in the **geopolitical region**; **global connectivity with ExpressRoute Global Reach**; **dynamic routing via BGP**; **built-in redundancy** in every peering location.
- Direct access to **Microsoft Office 365, Dynamics 365, Azure compute (VMs) and Azure cloud services (Cosmos DB, Storage)**.
- **Global Reach** connects your on-premises sites to each other through their circuits (for example, an office in Asia and a datacenter in Europe) without using the public internet.
- Choose ExpressRoute for **private, consistent connectivity**, **strict compliance or data-transfer requirements**, **predictable latency and high throughput**, and to **keep critical traffic off the internet**.
- Even with ExpressRoute, **DNS queries, certificate revocation list checking and Azure Content Delivery Network requests** still go over the public internet.

> [!WARNING]
> **Exam traps**
>
> - ExpressRoute **doesn't use the public internet**. A VPN does (encrypted).
> - **Global Reach** = connect your own sites to each other via Microsoft's network.
> - Exception: **DNS, CRL checks and CDN** requests still use the internet.

## Describe Azure DNS

📘 Microsoft Learn: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

Azure DNS is the **phone book** for your domain names, hosted on Azure's worldwide network. It doesn't **sell** you the name; you buy the name elsewhere, then let Azure DNS look it up for people.

```mermaid
---
title: How a name becomes an address
---
flowchart LR
    U["Browser asks for<br/>www.contoso.com"] --> D["Azure DNS<br/>nearest server answers"]
    D --> R["Record set<br/>A, AAAA, CNAME or alias"]
    R --> I["IP address or<br/>Azure resource"]
    I --> W["Browser connects<br/>to the web app"]
    G["Registrar<br/>where you buy the name"] -.->|"not Azure DNS"| D
```

**Key facts**

- Azure DNS is a **hosting service for DNS domains** that provides **name resolution** using Azure infrastructure. Manage records with the **same credentials, APIs, tools and billing** as other Azure services.
- Benefits: **reliability and performance**, **security**, **ease of use**, **customizable virtual networks**, **alias records**.
- Domains are hosted on Azure's **global network of DNS name servers**. **Anycast** networking means the **closest available DNS server** answers each query.
- Security comes from **Azure Resource Manager**: **Azure RBAC, activity logs and resource locks** protect DNS resources and records.
- Manage with the **portal, Azure PowerShell and Azure CLI**. Automate with the **REST API and SDKs**.
- **Private DNS domains**: use your own custom domain names in private virtual networks instead of Azure-provided names.
- **Alias record sets** point to an Azure resource such as a **public IP address, a Traffic Manager profile or an Azure Content Delivery Network (CDN) endpoint**. If the resource's IP changes, the alias **updates itself** during resolution.
- **You can't use Azure DNS to buy a domain name.** Buy one with **App Service domains** or a **third-party registrar**, then host it in Azure DNS.

> [!WARNING]
> **Exam traps**
>
> - Azure DNS **hosts** domains. It doesn't **sell** them.
> - Anycast: the **closest** DNS server answers.
> - Alias records **follow IP changes** of the Azure resource automatically.
> - Protected by **RBAC, activity logs and resource locks** through Resource Manager.

## Check yourself

- **Practice questions:** [lp2m3 on GitHub](../../practice/lp2m3.md), or [on the site](https://aryantripathi.dev/az-900/lp-2/describe-azure-networking-services/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Hands-on lab:** [lp2-storage](../../labs/lp2-storage/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
