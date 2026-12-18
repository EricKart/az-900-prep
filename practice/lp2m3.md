# Practice: LP2 · M3 Describe Azure networking services

> 30 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m3.md) · [interactive version](https://aryantripathi.dev/az-900/lp-2/describe-azure-networking-services)

## 1. `lp2m3-001`

An admin wants to allow traffic to a subnet on port 443 and block everything else, based on source IP, port and protocol. Which Azure feature fits?

- **A.** Service endpoint
- **B.** Virtual network peering
- **C.** Network security group (NSG)
- **D.** Azure DNS alias record

<details><summary>💡 Hint</summary>

You need rules that allow or deny by source, port and protocol. It works like a small built-in firewall.

</details>

<details><summary>✅ Answer</summary>

**C.** Network security group (NSG)

- A: Service endpoints connect Azure services such as SQL and Storage to a VNet.
- B: Peering connects networks. It doesn't filter by port.
- C: Correct. NSGs contain inbound and outbound rules that allow or block traffic by source and destination IP, port and protocol.
- D: Alias records are DNS records.

Filter traffic by IP, port and protocol → NSG.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 2. `lp2m3-002`

A company has a VNet in West Europe and one in East US. It wants them to communicate privately without traffic touching the public internet. Which feature fits?

- **A.** Virtual network peering
- **B.** A public load balancer
- **C.** A public IP address on each VM
- **D.** A network security group

<details><summary>💡 Hint</summary>

Two virtual networks, private traffic over Microsoft's backbone. Which feature joins VNets directly?

</details>

<details><summary>✅ Answer</summary>

**A.** Virtual network peering

- A: Correct. Peering connects VNets directly; traffic is private on the Microsoft backbone, and the VNets can be in separate regions.
- B: A public load balancer accepts traffic from the internet.
- C: Public IPs expose resources to the internet.
- D: An NSG filters traffic; it doesn't connect two networks.

Connect VNets privately, even across regions → peering.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 3. `lp2m3-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A private endpoint has a private IP address from the virtual network's address space. | ☐ |
| A virtual network's private IP range is routable on the internet. | ☐ |
| You can enable incoming internet connections by putting a resource behind a public load balancer. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A private endpoint has a private IP address from the virtual network's address space. | Yes | That's Learn's definition. |
| A virtual network's private IP range is routable on the internet. | No | The IP range only exists within the virtual network and isn't internet routable. |
| You can enable incoming internet connections by putting a resource behind a public load balancer. | Yes | Learn lists a public IP or a public load balancer. |

Private endpoints use VNet addresses; VNet ranges aren't internet routable; public IPs or public load balancers allow inbound.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 4. `lp2m3-004`

A security team needs a firewall appliance that inspects traffic between subnets. Which Azure option from this unit fits?

- **A.** Azure DNS private zone
- **B.** A public endpoint
- **C.** A network virtual appliance
- **D.** A route table with no rules

<details><summary>✅ Answer</summary>

**C.** A network virtual appliance

- A: A private DNS zone resolves names.
- B: A public endpoint is an address reachable from the internet.
- C: Correct. A network virtual appliance is a specialized VM that performs a network function such as a firewall or WAN optimization.
- D: A route table directs traffic, but by itself it doesn't inspect it.

Firewall or WAN optimization in a VNet → network virtual appliance.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 5. `lp2m3-005`

A remote employee needs an encrypted connection from their laptop to an Azure virtual network. Which option fits?

- **A.** Point-to-site VPN
- **B.** Site-to-site VPN
- **C.** ExpressRoute
- **D.** Virtual network peering

<details><summary>💡 Hint</summary>

One person on one laptop connects to the network. Count what is at each end of the tunnel.

</details>

<details><summary>✅ Answer</summary>

**A.** Point-to-site VPN

- A: Correct. In point-to-site, the client computer initiates an encrypted VPN connection to the VNet.
- B: Site-to-site connects a whole on-premises VPN device or network.
- C: ExpressRoute is a dedicated private connection for sites, not single laptops.
- D: Peering connects two virtual networks.

One device → point-to-site. A whole site → site-to-site.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 6. `lp2m3-006`

An admin wants an Azure SQL database and a storage account to connect to a VNet with better security and optimal routing. Which TWO statements from Learn apply? (Select two.)

- **A.** Service endpoints link Azure resources to VNets to improve security and routing
- **B.** Use a point-to-site VPN for each database
- **C.** Deploy a separate VPN gateway for each storage account
- **D.** Use service endpoints

<details><summary>💡 Hint</summary>

The two statements go together: the first names a feature, and the second explains what it does.

</details>

<details><summary>✅ Answer</summary>

**A.** Service endpoints link Azure resources to VNets to improve security and routing  
**D.** Use service endpoints

- A: Correct. Learn says service endpoints improve security and provide optimal routing between resources.
- B: Point-to-site connects individual client computers.
- C: Each VNet can have only one VPN gateway, and VPN gateways aren't how Azure services connect to VNets.
- D: Correct. Service endpoints connect resource types such as Azure SQL databases and storage accounts.

Azure SQL / Storage to a VNet → service endpoints.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 7. `lp2m3-007`

Match each routing or filtering need to the feature Learn describes.

Choices: **User-defined routes** · **Border Gateway Protocol (BGP)** · **Network security group** · **Network virtual appliance**

- Override Azure's default routing between subnets
- Propagate on-premises routes to Azure through a VPN gateway or ExpressRoute
- Block inbound traffic on port 3389
- Run WAN optimization inside the VNet

<details><summary>💡 Hint</summary>

Custom paths, routes shared with on-premises, allow/deny rules, or a specialized VM. Match each need to one.

</details>

<details><summary>✅ Answer</summary>

- Override Azure's default routing between subnets → **User-defined routes**. UDRs control routing tables between subnets or VNets.
- Propagate on-premises routes to Azure through a VPN gateway or ExpressRoute → **Border Gateway Protocol (BGP)**. BGP propagates on-premises routes to Azure VNets.
- Block inbound traffic on port 3389 → **Network security group**. NSG rules allow or block by port and protocol.
- Run WAN optimization inside the VNet → **Network virtual appliance**. A network virtual appliance performs network functions such as WAN optimization.

Routing: route tables, UDR, BGP. Filtering: NSGs, network virtual appliances.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 8. `lp2m3-008`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| By default, Azure routes traffic between subnets, connected virtual networks, on-premises networks and the internet. | ☐ |
| Traffic between peered virtual networks travels over the public internet. | ☐ |
| A site-to-site VPN connection is encrypted and works over the internet. | ☐ |
| ExpressRoute connectivity travels over the public internet. | ☐ |

<details><summary>💡 Hint</summary>

Peered networks use Microsoft's backbone, and ExpressRoute is private. Which connection does use the internet?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| By default, Azure routes traffic between subnets, connected virtual networks, on-premises networks and the internet. | Yes | Learn says Azure does this by default, and you can override it. |
| Traffic between peered virtual networks travels over the public internet. | No | Peered traffic is private and travels on the Microsoft backbone. |
| A site-to-site VPN connection is encrypted and works over the internet. | Yes | Learn says so. |
| ExpressRoute connectivity travels over the public internet. | No | ExpressRoute provides dedicated private connectivity that doesn't travel over the internet. |

Default routing, private peering, encrypted S2S over the internet, ExpressRoute bypasses it.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 9. `lp2m3-009`

A company wants Azure VMs to appear as if they're on its local office network, connected through its on-premises VPN device over the internet. Which option fits?

- **A.** Site-to-site VPN
- **B.** Point-to-site VPN
- **C.** A public endpoint
- **D.** Virtual network peering

<details><summary>✅ Answer</summary>

**A.** Site-to-site VPN

- A: Correct. Site-to-site links your on-premises VPN device to the Azure VPN gateway, so Azure devices can appear to be on the local network.
- B: Point-to-site connects individual computers, not the whole office network.
- C: A public endpoint exposes a resource to the internet.
- D: Peering connects Azure VNets to each other.

On-premises VPN device ↔ Azure VPN gateway over the internet → site-to-site.

📘 Source: [Describe Azure virtual networking](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/2-virtual-network)

</details>

## 10. `lp2m3-010`

An admin wants to add a second VPN gateway to the same virtual network. What does Learn say?

- **A.** VPN gateways are deployed per region, not per VNet
- **B.** You can deploy only one VPN gateway in each virtual network
- **C.** You can deploy up to ten per virtual network
- **D.** Each subnet gets its own VPN gateway

<details><summary>💡 Hint</summary>

There's a fixed limit per virtual network. One gateway can still serve many locations.

</details>

<details><summary>✅ Answer</summary>

**B.** You can deploy only one VPN gateway in each virtual network

- A: Learn ties the limit to the virtual network.
- B: Correct. One VPN gateway per VNet, though one gateway can connect to multiple locations.
- C: Learn says one, not ten.
- D: The gateway lives in one dedicated subnet. Subnets don't each get one.

One gateway per VNet; it can still connect many locations.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 11. `lp2m3-011`

A team is setting up a VPN gateway. Which authentication method does Azure use, regardless of VPN type?

- **A.** An SMS code
- **B.** A username and password per packet
- **C.** A smart card
- **D.** A preshared key

<details><summary>💡 Hint</summary>

Both ends must know the same secret before the tunnel starts.

</details>

<details><summary>✅ Answer</summary>

**D.** A preshared key

- A: SMS codes are used in MFA, not VPN gateway authentication.
- B: Packets aren't authenticated with usernames.
- C: Smart cards aren't the VPN gateway authentication method in Learn.
- D: Correct. In Azure, regardless of VPN type, the authentication method is a preshared key.

Azure VPN gateways authenticate with a preshared key.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 12. `lp2m3-012`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A VPN encrypts traffic while it travels over an untrusted network such as the internet. | ☐ |
| A VPN gateway is deployed in a dedicated subnet of the virtual network. | ☐ |
| A point-to-site connection links two virtual networks. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A VPN encrypts traffic while it travels over an untrusted network such as the internet. | Yes | This is the purpose of a VPN. |
| A VPN gateway is deployed in a dedicated subnet of the virtual network. | Yes | Learn says so. |
| A point-to-site connection links two virtual networks. | No | Point-to-site connects individual devices. Network-to-network links VNets. |

Encrypted tunnel over the internet; dedicated gateway subnet; P2S = devices.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 13. `lp2m3-013`

A company needs point-to-site connections for remote staff AND a connection that coexists with its ExpressRoute gateway. Which VPN type must it choose?

- **A.** Policy-based
- **B.** Route-based
- **C.** Neither type supports this
- **D.** Either type works

<details><summary>💡 Hint</summary>

Policy-based gateways are static and limited. Remote users and coexistence need the more dynamic type.

</details>

<details><summary>✅ Answer</summary>

**B.** Route-based

- A: Policy-based doesn't support these connection types in Learn's list.
- B: Correct. Use route-based for point-to-site, VNet-to-VNet, multisite and coexistence with ExpressRoute.
- C: Route-based supports them.
- D: Learn says to use route-based for these needs.

P2S, multisite, VNet-to-VNet, ExpressRoute coexistence → route-based.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 14. `lp2m3-014`

The active instance of a VPN gateway fails unexpectedly. What happens with the default configuration?

- **A.** Connections stay down until an admin rebuilds the gateway
- **B.** The standby instance takes over automatically, usually within 90 seconds
- **C.** Traffic switches over to an ExpressRoute circuit
- **D.** The gateway moves to the paired region

<details><summary>💡 Hint</summary>

By default, a gateway is deployed as two instances. Is the switch between them automatic or manual?

</details>

<details><summary>✅ Answer</summary>

**B.** The standby instance takes over automatically, usually within 90 seconds

- A: No admin action is needed. The standby takes over automatically.
- B: Correct. Default is active/standby. For unplanned disruptions, connections are typically restored within 90 seconds, with no user intervention.
- C: ExpressRoute failover is a separate configuration, not the default.
- D: The gateway doesn't move to another region.

Active/standby: seconds for planned maintenance, within 90 seconds for unplanned.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 15. `lp2m3-015`

A bank uses ExpressRoute but worries a cut cable could take the whole circuit down. What backup does Learn suggest?

- **A.** Virtual network peering to the on-premises site
- **B.** Azure DNS alias records
- **C.** A second subnet in the same VNet
- **D.** A VPN gateway over the internet as a secure failover path

<details><summary>✅ Answer</summary>

**D.** A VPN gateway over the internet as a secure failover path

- A: Peering connects Azure VNets, not on-premises sites.
- B: Alias records are DNS features.
- C: An extra subnet doesn't give an alternative path to on-premises.
- D: Correct. You can provision a VPN gateway that uses the internet as an alternative path, so there's always a connection.

ExpressRoute failover: VPN gateway over the internet.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 16. `lp2m3-016`

An architect wants a VPN gateway that survives a zone failure in a zone-enabled region. Which TWO requirements does Learn mention for zone-redundant gateways? (Select two.)

- **A.** Different gateway SKUs
- **B.** Standard public IP addresses instead of Basic
- **C.** A policy-based VPN type
- **D.** A second VPN gateway in the same VNet

<details><summary>💡 Hint</summary>

Zone redundancy changes two things you pick at deployment: the gateway size and the kind of IP address.

</details>

<details><summary>✅ Answer</summary>

**A.** Different gateway SKUs  
**B.** Standard public IP addresses instead of Basic

- A: Correct. Zone-redundant gateways require different gateway SKUs.
- B: Correct. They use Standard public IP addresses instead of Basic.
- C: Learn doesn't require policy-based for zone redundancy.
- D: There's only one VPN gateway per VNet.

Zone-redundant gateways: different SKUs, Standard public IPs.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 17. `lp2m3-017`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Active/active VPN gateway configurations use BGP and a unique public IP per instance. | ☐ |
| Policy-based VPNs use IP routing to choose a tunnel interface for each packet. | ☐ |
| Route-based VPNs are more resilient to topology changes such as new subnets. | ☐ |
| One VPN gateway can connect to only one location. | ☐ |

<details><summary>💡 Hint</summary>

One type uses fixed address combinations, the other uses routing tables. Which one adapts when subnets change?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Active/active VPN gateway configurations use BGP and a unique public IP per instance. | Yes | Learn describes active/active this way. |
| Policy-based VPNs use IP routing to choose a tunnel interface for each packet. | No | That's route-based. Policy-based statically specifies IP addresses per tunnel. |
| Route-based VPNs are more resilient to topology changes such as new subnets. | Yes | Learn says this, and that route-based is preferred for on-premises devices. |
| One VPN gateway can connect to only one location. | No | One gateway can connect to multiple locations. |

Active/active = BGP + unique IPs; route-based uses routing and handles change better.

📘 Source: [Describe Azure virtual private networks](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/3-virtual-private-networks)

</details>

## 18. `lp2m3-018`

A hospital needs a private connection from its datacenter to Azure that doesn't travel over the public internet. Which service fits?

- **A.** Point-to-site VPN
- **B.** Site-to-site VPN
- **C.** Azure ExpressRoute
- **D.** A public load balancer

<details><summary>💡 Hint</summary>

"Doesn't travel over the public internet" rules out every VPN.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure ExpressRoute

- A: Point-to-site is for individual devices and uses the internet.
- B: Site-to-site VPN is encrypted but travels over the internet.
- C: Correct. ExpressRoute connections don't go over the public internet.
- D: A public load balancer accepts internet traffic.

Private, no public internet → ExpressRoute.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 19. `lp2m3-019`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| An ExpressRoute connection is called an ExpressRoute circuit. | ☐ |
| ExpressRoute connects on-premises networks to the Microsoft cloud with the help of a connectivity provider. | ☐ |
| ExpressRoute can't connect to Microsoft 365. | ☐ |

<details><summary>💡 Hint</summary>

A connectivity provider helps you reach Microsoft's cloud services, and that means more than Azure alone.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| An ExpressRoute connection is called an ExpressRoute circuit. | Yes | Learn uses this term. |
| ExpressRoute connects on-premises networks to the Microsoft cloud with the help of a connectivity provider. | Yes | Learn: you extend on-premises networks over a private connection, with the help of a connectivity provider. |
| ExpressRoute can't connect to Microsoft 365. | No | ExpressRoute can connect to Microsoft cloud services such as Azure and Microsoft 365. |

Circuit, provider, and access to Azure and Microsoft 365.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 20. `lp2m3-020`

A company has an office in Asia and a datacenter in Europe, each with its own ExpressRoute circuit. It wants them to exchange data without the public internet. Which feature fits?

- **A.** Azure DNS private zones
- **B.** Virtual network peering
- **C.** ExpressRoute Global Reach
- **D.** A point-to-site VPN

<details><summary>💡 Hint</summary>

Both sites already have their own circuits. Which add-on lets the sites exchange data through Microsoft's network?

</details>

<details><summary>✅ Answer</summary>

**C.** ExpressRoute Global Reach

- A: Private DNS zones resolve names.
- B: Peering connects Azure VNets, not on-premises sites.
- C: Correct. Global Reach connects your ExpressRoute circuits so your on-premises sites can communicate without the public internet.
- D: Point-to-site is for individual devices over the internet.

Connect your own sites through Microsoft's network → Global Reach.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 21. `lp2m3-021`

A company has ExpressRoute. A network engineer is surprised to see some traffic still using the internet. Which traffic does Learn say goes over the internet anyway?

- **A.** Traffic sent to Azure virtual machines
- **B.** DNS queries, CRL checks and CDN requests
- **C.** None, because ExpressRoute carries every request
- **D.** Traffic sent to Azure Storage accounts

<details><summary>✅ Answer</summary>

**B.** DNS queries, CRL checks and CDN requests

- A: Azure VMs are reachable over ExpressRoute.
- B: Correct. Learn: even with ExpressRoute, these are still sent over the public internet.
- C: Learn lists exceptions that still use the internet.
- D: Azure Storage is listed among services ExpressRoute can reach directly.

DNS, CRL checks and CDN requests still go over the internet.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 22. `lp2m3-022`

A trading firm is choosing between VPN and ExpressRoute. Which TWO reasons from Learn favor ExpressRoute? (Select two.)

- **A.** Strict compliance or data-transfer requirements
- **B.** It's set up in minutes over any home internet connection
- **C.** It uses the public internet, so it's cheapest
- **D.** Predictable latency and high-throughput network performance

<details><summary>💡 Hint</summary>

ExpressRoute takes more effort and money. What do you get back in speed, consistency and regulation?

</details>

<details><summary>✅ Answer</summary>

**A.** Strict compliance or data-transfer requirements  
**D.** Predictable latency and high-throughput network performance

- A: Correct. Learn: choose it when you have strict compliance or data-transfer requirements.
- B: ExpressRoute needs a connectivity provider and circuit, not a home connection.
- C: ExpressRoute bypasses the public internet.
- D: Correct. Learn: choose ExpressRoute when you need predictable latency and high throughput.

Choose ExpressRoute for private, consistent, compliant, predictable connectivity.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 23. `lp2m3-023`

Match each ExpressRoute feature to what it gives you.

Choices: **Global Reach** · **Dynamic routing (BGP)** · **Built-in redundancy**

- Exchange routes between on-premises networks and Azure automatically
- Connect your own offices to each other through their circuits
- Redundant devices in every peering location for high availability

<details><summary>✅ Answer</summary>

- Exchange routes between on-premises networks and Azure automatically → **Dynamic routing (BGP)**. BGP enables dynamic routing between your network and Microsoft.
- Connect your own offices to each other through their circuits → **Global Reach**. Global Reach links your circuits.
- Redundant devices in every peering location for high availability → **Built-in redundancy**. Each provider uses redundant devices; you can add circuits too.

Global Reach, BGP dynamic routing, and built-in redundancy.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 24. `lp2m3-024`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| ExpressRoute provides connectivity to Microsoft cloud services across all regions in the geopolitical region. | ☐ |
| Each office that connects with ExpressRoute shares one circuit with every other office automatically. | ☐ |
| Compared with typical internet connections, ExpressRoute offers more consistent latency. | ☐ |
| A site-to-site VPN and ExpressRoute both avoid the public internet. | ☐ |

<details><summary>💡 Hint</summary>

Each location gets its own circuit. Site-to-site VPN is encrypted, but what does it travel over?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| ExpressRoute provides connectivity to Microsoft cloud services across all regions in the geopolitical region. | Yes | This is a listed benefit. |
| Each office that connects with ExpressRoute shares one circuit with every other office automatically. | No | Each location has its own ExpressRoute circuit. |
| Compared with typical internet connections, ExpressRoute offers more consistent latency. | Yes | Bypassing the internet gives more reliability, speed, consistent latency and security. |
| A site-to-site VPN and ExpressRoute both avoid the public internet. | No | Site-to-site VPN travels over the internet (encrypted). ExpressRoute doesn't. |

Geopolitical-region reach, one circuit per location, consistent latency, private path.

📘 Source: [Describe Azure ExpressRoute](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/4-expressroute)

</details>

## 25. `lp2m3-025`

A startup wants to buy a new domain name directly in Azure DNS. What does Learn say?

- **A.** Azure DNS sells domain names for a monthly fee
- **B.** Domain names are bought through an ExpressRoute circuit
- **C.** Domain names come free with any Azure subscription
- **D.** Buy it elsewhere, then host it in Azure DNS

<details><summary>💡 Hint</summary>

Azure DNS hosts the records. Does it also sell the name?

</details>

<details><summary>✅ Answer</summary>

**D.** Buy it elsewhere, then host it in Azure DNS

- A: Azure DNS doesn't sell domain names.
- B: ExpressRoute is a network connection, not a domain shop.
- C: Domains aren't included free with subscriptions.
- D: Correct. Azure DNS hosts domains. You buy them through App Service domains or a third-party registrar, then host them in Azure DNS.

Buy elsewhere (App Service domains or a registrar), host in Azure DNS.

📘 Source: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

</details>

## 26. `lp2m3-026`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure DNS uses anycast networking so the closest available DNS server answers each query. | ☐ |
| Azure DNS records can be protected with resource locks. | ☐ |
| Azure DNS can be managed only through the Azure portal. | ☐ |

<details><summary>💡 Hint</summary>

Azure DNS is a normal Azure resource, so several tools can manage it.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure DNS uses anycast networking so the closest available DNS server answers each query. | Yes | Learn says so. |
| Azure DNS records can be protected with resource locks. | Yes | Azure DNS is based on Resource Manager, which provides RBAC, activity logs and locks. |
| Azure DNS can be managed only through the Azure portal. | No | You can also use PowerShell, the CLI, the REST API and SDKs. |

Anycast, Resource Manager security, many management tools.

📘 Source: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

</details>

## 27. `lp2m3-027`

A website's DNS record points to an Azure public IP address. The team worries the record will break if the IP changes. Which Azure DNS feature handles this?

- **A.** A preshared key
- **B.** A private DNS zone
- **C.** An alias record set
- **D.** Anycast networking

<details><summary>💡 Hint</summary>

The record should point to the Azure resource itself, so that it follows any change of address.

</details>

<details><summary>✅ Answer</summary>

**C.** An alias record set

- A: A preshared key is VPN authentication.
- B: Private DNS zones are for custom names inside virtual networks.
- C: Correct. An alias record set points to the Azure resource and updates itself during resolution if the IP changes.
- D: Anycast picks the closest DNS server. It doesn't track IP changes.

Alias records track the underlying Azure resource's IP.

📘 Source: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

</details>

## 28. `lp2m3-028`

A company wants VMs in its private virtual network to use custom names like db01.corp.contoso.com instead of Azure-provided names. Which Azure DNS feature fits?

- **A.** Private DNS domains
- **B.** Public anycast name servers
- **C.** ExpressRoute Global Reach
- **D.** Alias records for CDN endpoints

<details><summary>💡 Hint</summary>

These names only need to work inside the virtual network, not on the internet.

</details>

<details><summary>✅ Answer</summary>

**A.** Private DNS domains

- A: Correct. Private DNS domains let you use custom domain names in private virtual networks.
- B: Public name servers serve public domains, not private VNet names.
- C: Global Reach connects ExpressRoute circuits.
- D: Alias records point to Azure resources such as CDN endpoints. They aren't what provides private names.

Custom names inside VNets → Azure DNS private domains.

📘 Source: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

</details>

## 29. `lp2m3-029`

A security auditor asks how Azure DNS records are protected from unauthorized changes. Which TWO features does Learn mention? (Select two.)

- **A.** Resource locks
- **B.** Azure RBAC
- **C.** Anycast networking
- **D.** Alias record sets

<details><summary>✅ Answer</summary>

**A.** Resource locks  
**B.** Azure RBAC

- A: Correct. Resource locks help protect DNS resources and records.
- B: Correct. Azure DNS uses Resource Manager features, including Azure RBAC.
- C: Anycast is about performance and availability, not access control.
- D: Alias records track Azure resource IPs. They aren't a protection feature.

Azure DNS security: RBAC, activity logs, resource locks.

📘 Source: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

</details>

## 30. `lp2m3-030`

Match each Azure DNS benefit to the feature behind it.

Choices: **Reliability and performance** · **Security** · **Ease of use** · **Alias records**

- The closest DNS server answers each query through anycast
- Activity logs show who changed a record
- Same credentials, support contract and billing as other Azure services
- A record automatically follows a Traffic Manager profile

<details><summary>✅ Answer</summary>

- The closest DNS server answers each query through anycast → **Reliability and performance**. Global name servers and anycast give reliability and performance.
- Activity logs show who changed a record → **Security**. Resource Manager features such as activity logs support security.
- Same credentials, support contract and billing as other Azure services → **Ease of use**. Learn lists this under ease of use.
- A record automatically follows a Traffic Manager profile → **Alias records**. Alias record sets refer to Azure resources such as Traffic Manager profiles.

Benefits: reliability/performance, security, ease of use, private domains, alias records.

📘 Source: [Describe Azure DNS](https://learn.microsoft.com/en-us/training/modules/describe-azure-networking-services/5-domain-name-system)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
