# Practice: LP1 · M2 Describe the benefits of using cloud services

> 50 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp1m2.md) · [interactive version](https://aryantripathi.dev/az-900/lp-1/describe-benefits-use-cloud-services)

## 1. `lp1m2-001`

A manager asks where to find the uptime guarantee for an Azure service the team plans to use. Where is it documented?

- **A.** In the Azure Marketplace listing
- **B.** In the resource group name
- **C.** In the service-level agreement (SLA)
- **D.** In the Azure pricing calculator

<details><summary>💡 Hint</summary>

Uptime promises are formal commitments. Which document states what the provider agrees to deliver?

</details>

<details><summary>✅ Answer</summary>

**C.** In the service-level agreement (SLA)

- A: Marketplace listings describe third-party offers, not Azure's own uptime guarantees.
- B: A resource group name is just a label for a container of resources.
- C: Correct. Azure's uptime guarantees, which depend on the service, are part of its SLAs.
- D: The pricing calculator estimates costs. It doesn't document uptime guarantees.

Uptime guarantees depend on the service and are part of the service-level agreements.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 2. `lp1m2-002`

A developer's VM is too slow, so they increase it from 2 CPUs to 8 CPUs and add RAM. Which type of scaling is this?

- **A.** Horizontal scaling out
- **B.** Vertical scaling down
- **C.** Horizontal scaling in
- **D.** Vertical scaling up

<details><summary>💡 Hint</summary>

The number of VMs stays at one. Only its power changes, and in which direction?

</details>

<details><summary>✅ Answer</summary>

**D.** Vertical scaling up

- A: Scaling out adds more resources. Here the same VM got bigger.
- B: Scaling down lowers CPU or RAM. Here they were increased.
- C: Scaling in removes resources.
- D: Correct. Adding CPUs or RAM to an existing VM is vertical scaling up.

Vertical = change the capabilities of a resource. More CPU/RAM = scale up.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 3. `lp1m2-003`

During a flash sale, a web shop goes from 3 web servers to 12 web servers. Which type of scaling is this?

- **A.** Horizontal scaling
- **B.** Governance
- **C.** Vertical scaling
- **D.** Predictability

<details><summary>💡 Hint</summary>

The servers didn't get bigger. There are simply more of them.

</details>

<details><summary>✅ Answer</summary>

**A.** Horizontal scaling

- A: Correct. Adding more VMs or containers is horizontal scaling (scaling out).
- B: Governance is about standards and compliance, not adding servers.
- C: Vertical scaling would make the existing servers bigger instead of adding more.
- D: Predictability is a separate cloud benefit, not a type of scaling.

Horizontal = change the number of resources. More servers = scale out.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 4. `lp1m2-004`

An app was given a large VM, but monitoring shows it never uses more than 20% of the CPU. What should the team do to stop overpaying?

- **A.** Scale out by adding more VMs
- **B.** Move the app to a different subscription
- **C.** Request a higher SLA
- **D.** Scale down to a smaller VM size

<details><summary>💡 Hint</summary>

The VM is too powerful for its job. Which direction of vertical scaling saves money?

</details>

<details><summary>✅ Answer</summary>

**D.** Scale down to a smaller VM size

- A: Adding VMs would raise costs and the app doesn't need more capacity.
- B: Changing the subscription doesn't change the VM size or its cost.
- C: An SLA is about uptime, not about matching size to demand.
- D: Correct. Learn: if you over-specified, you can vertically scale down by lowering CPU or RAM.

Scalability works both ways. Scaling down when you over-specified means you aren't overpaying.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 5. `lp1m2-005`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Horizontal scaling can happen automatically or manually. | ☐ |
| Scaling in means adding CPUs to a virtual machine. | ☐ |
| High availability focuses on keeping resources available regardless of disruptions or events. | ☐ |
| Every Azure service has the same uptime guarantee. | ☐ |

<details><summary>💡 Hint</summary>

"In" and "out" are about how many; "up" and "down" are about how big. Uptime promises differ by service.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Horizontal scaling can happen automatically or manually. | Yes | Learn says deployed resources can be scaled out or in either automatically or manually. |
| Scaling in means adding CPUs to a virtual machine. | No | Scaling in means removing resources. Adding CPUs is scaling up. |
| High availability focuses on keeping resources available regardless of disruptions or events. | Yes | That's how Learn defines high availability. |
| Every Azure service has the same uptime guarantee. | No | Uptime guarantees depend on the service. |

Out/in changes the count; up/down changes the size; SLAs vary by service.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 6. `lp1m2-006`

Traffic to a news site drops by 80% after an election. Which TWO actions are scalability actions that reduce cost? (Select two.)

- **A.** Scale down a VM's CPU and RAM
- **B.** Add a second region for disaster recovery
- **C.** Increase the SLA for the site
- **D.** Scale in by removing some VMs

<details><summary>✅ Answer</summary>

**A.** Scale down a VM's CPU and RAM  
**D.** Scale in by removing some VMs

- A: Correct. Lowering a resource's specification is scaling down, which lowers cost.
- B: A second region adds resources. It improves reliability, but doesn't reduce cost.
- C: An SLA describes uptime. It isn't a scaling action and doesn't cut cost.
- D: Correct. Removing resources when demand drops is scaling in, which lowers cost.

When demand falls, scale in (fewer resources) or scale down (smaller resources) and pay less.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 7. `lp1m2-007`

Match each action to the scaling term it describes.

Choices: **Scale up** · **Scale down** · **Scale out** · **Scale in**

- Add more containers to handle a traffic spike
- Lower the RAM of a VM that was over-specified
- Give a database VM more CPUs
- Remove VMs after a sale ends

<details><summary>✅ Answer</summary>

- Add more containers to handle a traffic spike → **Scale out**. More resources = scale out (horizontal).
- Lower the RAM of a VM that was over-specified → **Scale down**. Smaller resource = scale down (vertical).
- Give a database VM more CPUs → **Scale up**. Bigger resource = scale up (vertical).
- Remove VMs after a sale ends → **Scale in**. Fewer resources = scale in (horizontal).

Vertical: up/down. Horizontal: out/in.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 8. `lp1m2-008`

An architect is choosing services for an app that must stay online through disruptions. Which step does Learn say the architect needs to take?

- **A.** Use vertical scaling, which removes the need for an SLA
- **B.** Pick the cheapest service and add more VMs later
- **C.** Assume all Azure services have identical uptime
- **D.** Account for each service's availability guarantees in its SLA

<details><summary>💡 Hint</summary>

Uptime promises aren't the same for every service. Where would the architect look them up?

</details>

<details><summary>✅ Answer</summary>

**D.** Account for each service's availability guarantees in its SLA

- A: Scaling changes capacity. It doesn't replace availability guarantees.
- B: Cost alone doesn't address availability, and adding VMs later doesn't tell you the service's guarantee.
- C: Uptime guarantees depend on the service, so they aren't identical.
- D: Correct. Learn: when architecting, you need to account for service availability guarantees, which are part of the SLAs.

High availability planning starts with knowing each service's SLA.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 9. `lp1m2-009`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Vertical scaling changes the number of resources. | ☐ |
| Because the cloud is consumption-based, reducing resources when demand drops reduces costs. | ☐ |
| Adding containers to meet demand is an example of horizontal scaling. | ☐ |
| Scaling up a VM adds more VM instances. | ☐ |

<details><summary>💡 Hint</summary>

Vertical changes the power of one resource. Horizontal changes the count.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Vertical scaling changes the number of resources. | No | Vertical scaling changes the capabilities (CPU, RAM) of a resource. Horizontal changes the number. |
| Because the cloud is consumption-based, reducing resources when demand drops reduces costs. | Yes | Learn says scaling down or in means you aren't overpaying. |
| Adding containers to meet demand is an example of horizontal scaling. | Yes | Learn gives adding VMs or containers as horizontal scaling examples. |
| Scaling up a VM adds more VM instances. | No | Scaling up makes one VM bigger. Adding instances is scaling out. |

Horizontal = count, vertical = capability, and scaling down saves money.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 10. `lp1m2-010`

An app's single VM is already the largest size the team can afford, but traffic keeps rising. Which approach can keep adding capacity?

- **A.** Lower the SLA so fewer requests are served
- **B.** Scale down to free CPU for other users
- **C.** Scale out by adding more VM instances
- **D.** Scale up again to a bigger VM size

<details><summary>✅ Answer</summary>

**C.** Scale out by adding more VM instances

- A: An SLA is a guarantee, not a setting that limits traffic.
- B: Scaling down reduces capacity, which makes the problem worse.
- C: Correct. Horizontal scaling adds more instances, so capacity grows without making one VM bigger.
- D: The team can't afford a bigger size, so scaling up again isn't an option.

When one resource can't get bigger, add more resources: scale out.

📘 Source: [Describe the benefits of high availability and scalability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/2-high-availability-scalability-cloud)

</details>

## 11. `lp1m2-011`

A team lead says their new app is “reliable.” According to Learn, what should that mean?

- **A.** Forecasting next month's cloud bill from usage data
- **B.** Adjusting resources up and down to meet changes in demand
- **C.** Managing resources from a web portal or command line
- **D.** Recovering from failures and continuing to function

<details><summary>💡 Hint</summary>

Think about what happens after something breaks.

</details>

<details><summary>✅ Answer</summary>

**D.** Recovering from failures and continuing to function

- A: That's cost predictability.
- B: That's scalability.
- C: That's management in the cloud (manageability).
- D: Correct. That's Learn's definition of reliability.

Reliability: recover from failures and continue to function.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 12. `lp1m2-012`

Reliability is one of the pillars of which framework?

- **A.** The shared responsibility model
- **B.** The Azure capacity reservation model
- **C.** The Azure Well-Architected Framework
- **D.** The consumption-based pricing model

<details><summary>💡 Hint</summary>

It's Microsoft's set of guidance pillars for designing good cloud solutions.

</details>

<details><summary>✅ Answer</summary>

**C.** The Azure Well-Architected Framework

- A: The shared responsibility model divides tasks between you and the provider. It doesn't have pillars.
- B: There's no framework with this name in Learn.
- C: Correct. Learn says reliability is one of the pillars of the Azure Well-Architected Framework.
- D: The consumption-based model describes paying for what you use.

Reliability is a pillar of the Microsoft Azure Well-Architected Framework.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 13. `lp1m2-013`

A finance manager wants an estimate of what a planned Azure deployment might cost before it's built. Which tool does this Learn unit mention?

- **A.** Load balancing
- **B.** Autoscaling
- **C.** Azure Pricing Calculator
- **D.** The Well-Architected Framework reliability pillar

<details><summary>💡 Hint</summary>

The estimate comes before deployment, so look for a tool built for planning costs.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Pricing Calculator

- A: Load balancing spreads traffic. It doesn't estimate costs.
- B: Autoscaling adds and removes resources. It doesn't estimate costs.
- C: Correct. Learn says you can use tools like the Azure Pricing Calculator to estimate potential cloud spend.
- D: The reliability pillar is about recovering from failure, not estimating spend.

Cost predictability: track usage, analyze trends, and estimate with the Pricing Calculator.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 14. `lp1m2-014`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Predictability in the cloud can focus on performance or on cost. | ☐ |
| Load balancing is listed as supporting cost predictability. | ☐ |
| With the cloud, you can track resource use in real time. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Predictability in the cloud can focus on performance or on cost. | Yes | Learn names both performance predictability and cost predictability. |
| Load balancing is listed as supporting cost predictability. | No | Load balancing supports performance predictability. |
| With the cloud, you can track resource use in real time. | Yes | This supports cost predictability. |

Two kinds of predictability: performance (autoscale, load balancing, HA) and cost (tracking, analytics, calculator).

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 15. `lp1m2-015`

A natural disaster takes an entire Azure region offline. An app deployed across several regions keeps running. Which cloud benefit does this show?

- **A.** Cost predictability from usage tracking
- **B.** Reliability from decentralized design
- **C.** Vertical scaling of the app's VMs
- **D.** Management in the cloud through APIs

<details><summary>✅ Answer</summary>

**B.** Reliability from decentralized design

- A: Cost predictability is about forecasting spend, not surviving outages.
- B: Correct. With resources in regions around the world, other regions keep running if one has a catastrophic event.
- C: Vertical scaling makes a resource bigger. It doesn't survive a regional outage.
- D: Management in the cloud is about portals, CLI, APIs and PowerShell.

Decentralized, global design means one region's failure doesn't take everything down.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 16. `lp1m2-016`

Most of a website's traffic hits one group of servers while others sit nearly idle. What does Learn say helps here?

- **A.** The Azure Pricing Calculator
- **B.** Load balancing across the servers
- **C.** Moving the app to a private cloud
- **D.** Scaling down the busy servers

<details><summary>💡 Hint</summary>

Some servers are busy while others are idle. What spreads requests more evenly?

</details>

<details><summary>✅ Answer</summary>

**B.** Load balancing across the servers

- A: The Pricing Calculator estimates costs. It doesn't move traffic.
- B: Correct. Learn: if traffic is heavily focused on one area, load balancing redirects some of the overload to less stressed areas.
- C: Changing the cloud model doesn't spread traffic across servers.
- D: Scaling down the busy servers would make them slower.

Load balancing supports performance predictability by spreading load.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 17. `lp1m2-017`

Match each cloud feature to the benefit Learn lists it under.

Choices: **Performance predictability** · **Cost predictability** · **Reliability**

- Autoscaling adds resources when demand rises
- Data analytics finds usage patterns to plan deployments
- Resources in many regions keep the app running if one region fails
- Real-time tracking of resource use

<details><summary>💡 Hint</summary>

Group them by question: will it perform well, can I forecast the bill, or will it survive a failure?

</details>

<details><summary>✅ Answer</summary>

- Autoscaling adds resources when demand rises → **Performance predictability**. Autoscaling is listed under performance predictability.
- Data analytics finds usage patterns to plan deployments → **Cost predictability**. Analytics on usage helps forecast spend.
- Resources in many regions keep the app running if one region fails → **Reliability**. Decentralized design supports reliability.
- Real-time tracking of resource use → **Cost predictability**. Tracking usage in real time supports cost predictability.

Performance: autoscale, load balancing, HA. Cost: tracking, analytics, calculator. Reliability: decentralized design.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 18. `lp1m2-018`

A company wants both predictable performance and predictable cost for a new solution. What does Learn suggest building the solution around?

- **A.** Manual monthly capacity reviews
- **B.** A private cloud in its own datacenter
- **C.** A single large VM for the whole app
- **D.** The Azure Well-Architected Framework

<details><summary>✅ Answer</summary>

**D.** The Azure Well-Architected Framework

- A: Manual reviews help, but Learn points to the Well-Architected Framework.
- B: The cloud model doesn't by itself make performance or cost predictable.
- C: One large VM is a single point of failure and doesn't make cost or performance predictable.
- D: Correct. Learn: deploy a solution built around the Well-Architected Framework and its cost and performance are predictable.

Both performance and cost predictability are heavily influenced by the Azure Well-Architected Framework.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 19. `lp1m2-019`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In some cases, the cloud environment shifts to a different region automatically, with no action needed from you. | ☐ |
| Reliability means a system never experiences failures. | ☐ |
| Autoscaling can scale back when demand drops. | ☐ |
| Cost predictability is achieved by turning off all monitoring. | ☐ |

<details><summary>💡 Hint</summary>

Reliable systems still face failures; they recover. Forecasting costs needs monitoring, not less of it.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In some cases, the cloud environment shifts to a different region automatically, with no action needed from you. | Yes | Learn says this can happen in some cases. |
| Reliability means a system never experiences failures. | No | Reliability is the ability to recover from failures and keep functioning, not never failing. |
| Autoscaling can scale back when demand drops. | Yes | Learn: autoscaling deploys more resources for demand and scales back when demand drops. |
| Cost predictability is achieved by turning off all monitoring. | No | Monitoring and tracking usage help you predict costs. |

Reliability is about recovery; predictability comes from autoscale and from monitoring your usage.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 20. `lp1m2-020`

A CFO complains that cloud costs are hard to forecast. Which TWO practices from this Learn unit help with cost predictability? (Select two.)

- **A.** Deploy the app in more regions
- **B.** Track resource use in real time
- **C.** Apply data analytics to find usage patterns and trends
- **D.** Add load balancing in front of the web servers

<details><summary>💡 Hint</summary>

To forecast a bill, you need to see what is happening now and where it is heading.

</details>

<details><summary>✅ Answer</summary>

**B.** Track resource use in real time  
**C.** Apply data analytics to find usage patterns and trends

- A: More regions support reliability, not cost forecasting.
- B: Correct. Real-time tracking of resource use is listed under cost predictability.
- C: Correct. Analytics on usage helps you plan resource deployments and predict future costs.
- D: Load balancing supports performance predictability.

Cost predictability: real-time tracking, efficient-use monitoring, analytics, and the Pricing Calculator.

📘 Source: [Describe the benefits of reliability and predictability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/3-reliability-predictability-cloud)

</details>

## 21. `lp1m2-021`

A security team wants maximum control over the operating systems and installed software, including patching. Which cloud service type does Learn recommend?

- **A.** Platform as a service (PaaS)
- **B.** Infrastructure as a service (IaaS)
- **C.** Software as a service (SaaS)
- **D.** Any type gives the same control

<details><summary>💡 Hint</summary>

Patching the OS yourself is a duty that comes with control. Which type hands you the operating system?

</details>

<details><summary>✅ Answer</summary>

**B.** Infrastructure as a service (IaaS)

- A: PaaS handles patches and maintenance for you, so you have less control.
- B: Correct. IaaS provides physical resources but lets you manage the OS and installed software, including patches and maintenance.
- C: SaaS takes most of the work, and most control, away from you.
- D: Control differs a lot between IaaS, PaaS and SaaS.

Maximum security control = IaaS.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 22. `lp1m2-022`

A small company has no staff to patch servers and wants updates handled for them. Which cloud strategy does Learn suggest?

- **A.** A larger virtual machine size
- **B.** An on-premises datacenter
- **C.** PaaS or SaaS, which handle patching
- **D.** IaaS, because you patch the OS yourself

<details><summary>💡 Hint</summary>

Nobody is available to patch. Which service types take that job away from you?

</details>

<details><summary>✅ Answer</summary>

**C.** PaaS or SaaS, which handle patching

- A: VM size doesn't change who patches the VM.
- B: On-premises means the company patches everything itself.
- C: Correct. Learn: if you want patches and maintenance taken care of automatically, PaaS or SaaS may be best.
- D: In IaaS you are responsible for patching, which the company wants to avoid.

Automatic patches and maintenance → PaaS or SaaS.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 23. `lp1m2-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Cloud features support governance and compliance in both IaaS and SaaS deployments. | ☐ |
| Cloud providers are typically well suited to handle distributed denial of service (DDoS) attacks. | ☐ |
| Templates make it harder to keep resources aligned with regulatory requirements. | ☐ |

<details><summary>💡 Hint</summary>

Templates help you apply the same standard everywhere. Does that make compliance easier or harder?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Cloud features support governance and compliance in both IaaS and SaaS deployments. | Yes | Learn opens the unit with this statement. |
| Cloud providers are typically well suited to handle distributed denial of service (DDoS) attacks. | Yes | Learn says this makes your network more robust and secure. |
| Templates make it harder to keep resources aligned with regulatory requirements. | No | Templates help ensure deployed resources meet technical standards and regulatory requirements. |

Governance features apply across service types, and providers help defend against DDoS.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 24. `lp1m2-024`

A company's regulations change, and 300 existing resources must be updated to the new standard. Which cloud governance capability from Learn helps most?

- **A.** Increasing the SLA
- **B.** Waiting for the next hardware refresh
- **C.** Updating resources at scale using templates
- **D.** Patching each VM by hand

<details><summary>💡 Hint</summary>

Changing 300 resources one at a time is the problem. What lets you define the standard once and apply it widely?

</details>

<details><summary>✅ Answer</summary>

**C.** Updating resources at scale using templates

- A: An SLA describes uptime, not compliance.
- B: Cloud resources don't depend on a hardware refresh.
- C: Correct. Learn: templates help meet standards, and as standards change you can update resources at scale.
- D: Manual changes on 300 resources are slow and error-prone. The cloud benefit is updating at scale.

Templates + updates at scale keep resources aligned as standards change.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 25. `lp1m2-025`

An auditor wants to know which resources don't meet the company's security baseline and what to do about them. Which cloud feature from Learn does this?

- **A.** The consumption-based model
- **B.** Vertical scaling
- **C.** Cloud-based auditing
- **D.** Load balancing

<details><summary>✅ Answer</summary>

**C.** Cloud-based auditing

- A: The consumption model is about paying for use.
- B: Scaling changes capacity, not compliance.
- C: Correct. Cloud-based auditing flags out-of-compliance resources and provides mitigation strategies.
- D: Load balancing spreads traffic. It doesn't check compliance.

Auditing flags resources that drift from your baseline and suggests how to fix them.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 26. `lp1m2-026`

A CISO is preparing a cloud governance plan. Which TWO statements from Learn should go in it? (Select two.)

- **A.** Patches may be applied automatically, depending on the model
- **B.** Cloud-based auditing deploys new resources automatically
- **C.** IaaS removes all security responsibility from the customer
- **D.** Establishing good governance early keeps the cloud secure

<details><summary>💡 Hint</summary>

One statement is about who applies updates; the other is about when to start governing.

</details>

<details><summary>✅ Answer</summary>

**A.** Patches may be applied automatically, depending on the model  
**D.** Establishing good governance early keeps the cloud secure

- A: Correct. Learn says patches may be applied automatically depending on your operating model.
- B: Auditing flags out-of-compliance resources. It doesn't deploy resources.
- C: In IaaS you manage the OS and installed software, so you keep a lot of security responsibility.
- D: Correct. Learn ends the unit with this recommendation.

Automatic patching depends on the model; early governance keeps things secure and managed.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 27. `lp1m2-027`

Match each need to the cloud feature or strategy from Learn.

Choices: **Templates** · **Cloud-based auditing** · **IaaS** · **PaaS or SaaS**

- Deploy every resource to the same technical standard
- Find resources out of compliance with the baseline
- Full control over OS patches and installed software
- Have patches and maintenance done for you

<details><summary>✅ Answer</summary>

- Deploy every resource to the same technical standard → **Templates**. Templates ensure resources meet standards.
- Find resources out of compliance with the baseline → **Cloud-based auditing**. Auditing flags drift and suggests mitigations.
- Full control over OS patches and installed software → **IaaS**. IaaS gives maximum security control.
- Have patches and maintenance done for you → **PaaS or SaaS**. PaaS and SaaS handle patching automatically.

Templates deploy to standard; auditing finds drift; IaaS = control; PaaS/SaaS = less maintenance.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 28. `lp1m2-028`

A company is worried that a flood of malicious traffic could take its public website offline. What does Learn say about cloud providers and this threat?

- **A.** Cloud providers are typically well suited to handle DDoS attacks
- **B.** Customers handle DDoS attacks by scaling up a single VM
- **C.** DDoS attacks don't affect cloud-hosted websites
- **D.** DDoS protection is a private cloud feature

<details><summary>💡 Hint</summary>

Flooding a site with traffic is a capacity fight. Who has the larger network, one company or a global provider?

</details>

<details><summary>✅ Answer</summary>

**A.** Cloud providers are typically well suited to handle DDoS attacks

- A: Correct. Learn: cloud providers are typically well suited to handle distributed denial of service (DDoS) attacks.
- B: Making one VM bigger doesn't stop a DDoS attack.
- C: Cloud websites can be targeted. The point is that providers are well equipped to handle it.
- D: Learn says the opposite. Cloud providers' scale makes them well suited to handle DDoS.

DDoS = distributed denial of service. Cloud providers are typically well suited to handle it.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 29. `lp1m2-029`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Choosing IaaS means the cloud provider patches your guest operating system for you. | ☐ |
| Cloud-based auditing can provide mitigation strategies for out-of-compliance resources. | ☐ |
| Automatic patching can help with both governance and security. | ☐ |
| Governance is only something to add after an app is in production. | ☐ |

<details><summary>💡 Hint</summary>

With IaaS, the guest operating system is yours. Governance works best when it starts on day one.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Choosing IaaS means the cloud provider patches your guest operating system for you. | No | In IaaS you manage the OS and installed software, including patches. |
| Cloud-based auditing can provide mitigation strategies for out-of-compliance resources. | Yes | Learn says auditing flags non-compliant resources and provides mitigation strategies. |
| Automatic patching can help with both governance and security. | Yes | Learn says automatic patches and updates help with both. |
| Governance is only something to add after an app is in production. | No | Learn recommends establishing a good governance footprint early. |

IaaS = you patch; auditing flags and suggests fixes; govern early.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 30. `lp1m2-030`

Team A wants full control of OS hardening. Team B wants no patching work at all. According to Learn, which pair of choices fits?

- **A.** Team A: IaaS · Team B: PaaS or SaaS
- **B.** Team A: PaaS · Team B: IaaS or SaaS
- **C.** Team A: SaaS · Team B: IaaS
- **D.** Team A: IaaS · Team B: IaaS

<details><summary>✅ Answer</summary>

**A.** Team A: IaaS · Team B: PaaS or SaaS

- A: Correct. IaaS gives maximum security control; PaaS or SaaS takes care of patches and maintenance.
- B: PaaS doesn't give OS control, and IaaS gives Team B the most patching work.
- C: This is reversed. SaaS gives the least control and IaaS needs the most patching.
- D: Team B would be patching its own OS in IaaS.

Control → IaaS. Hands-off patching → PaaS or SaaS.

📘 Source: [Describe the benefits of security and governance in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/4-security-governance-cloud)

</details>

## 31. `lp1m2-031`

An admin manages the company's Azure resources day to day. Which activity is an example of management IN the cloud?

- **A.** Managing resources using PowerShell
- **B.** Receiving alerts based on configured metrics
- **C.** Automatically replacing failing resources
- **D.** Automatically scaling resources

<details><summary>💡 Hint</summary>

"In" the cloud is about how a person interacts with resources. "Of" the cloud is what the platform does by itself.

</details>

<details><summary>✅ Answer</summary>

**A.** Managing resources using PowerShell

- A: Correct. Management in the cloud is how you manage: web portal, CLI, APIs or PowerShell.
- B: Alerts are management of the cloud.
- C: That's management of the cloud (what happens to resources).
- D: Automatic scaling is management of the cloud.

IN the cloud = portal, CLI, APIs, PowerShell.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 32. `lp1m2-032`

Which TWO are ways to manage your cloud environment listed under management IN the cloud? (Select two.)

- **A.** A web portal
- **B.** APIs
- **C.** Service-level agreements
- **D.** Region pairs

<details><summary>💡 Hint</summary>

Look for ways in which you, or your code, talk to Azure.

</details>

<details><summary>✅ Answer</summary>

**A.** A web portal  
**B.** APIs

- A: Correct. A web portal is listed.
- B: Correct. APIs are listed.
- C: SLAs describe uptime guarantees.
- D: Region pairs are a reliability feature, not a management interface.

Portal, CLI, APIs and PowerShell.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 33. `lp1m2-033`

An ops team wants every new environment set up identically without clicking through settings by hand. Which manageability feature fits?

- **A.** Receive alerts when CPU usage is high
- **B.** Deploy from a preconfigured template
- **C.** Scale down the VMs to a smaller size
- **D.** Put a load balancer in front of the VMs

<details><summary>💡 Hint</summary>

They want the same result each time with no manual setup. What can be written once and reused?

</details>

<details><summary>✅ Answer</summary>

**B.** Deploy from a preconfigured template

- A: Alerts tell you about performance. They don't build environments.
- B: Correct. Learn: deploying from a preconfigured template removes the need for manual configuration.
- C: Scaling down changes size, not how environments are created.
- D: Load balancing spreads traffic.

Templates = consistent deployments with no manual configuration.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 34. `lp1m2-034`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In the cloud, you can monitor the health of resources and automatically replace failing ones. | ☐ |
| Management in the cloud describes automatic scaling of resources. | ☐ |
| You can manage cloud resources by using a command line interface. | ☐ |

<details><summary>💡 Hint</summary>

Automatic scaling is something the cloud does for you. Is that "of" or "in"?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In the cloud, you can monitor the health of resources and automatically replace failing ones. | Yes | This is listed under management of the cloud. |
| Management in the cloud describes automatic scaling of resources. | No | Automatic scaling is management of the cloud. Management in the cloud is about the tools you use. |
| You can manage cloud resources by using a command line interface. | Yes | CLI is listed under management in the cloud. |

OF = what the cloud can do for resources; IN = tools you use.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 35. `lp1m2-035`

A VM in a web tier fails at 3 a.m. Without anyone acting, a healthy replacement takes its place. Which manageability capability is this?

- **A.** Management of the cloud (self-healing)
- **B.** Cost predictability from analytics
- **C.** Management in the cloud through APIs
- **D.** Vertical scaling of the web tier

<details><summary>✅ Answer</summary>

**A.** Management of the cloud (self-healing)

- A: Correct. Learn lists monitoring health and automatically replacing failing resources under management of the cloud.
- B: Cost predictability is about forecasting spend.
- C: APIs are a way to manage. Here no one did anything, which points to automatic replacement.
- D: Vertical scaling makes a resource bigger. It doesn't replace a failed one.

Self-healing (automatic replacement) is management of the cloud.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 36. `lp1m2-036`

Classify each item as management OF the cloud or management IN the cloud.

Choices: **Management of the cloud** · **Management in the cloud**

- Get automatic alerts when a configured metric crosses a threshold
- Run a PowerShell script to stop test VMs
- Resources scale automatically with demand
- Call an API from your own tool to list resources

<details><summary>💡 Hint</summary>

Platform does it automatically: "of". You choose a tool to do it: "in".

</details>

<details><summary>✅ Answer</summary>

- Get automatic alerts when a configured metric crosses a threshold → **Management of the cloud**. Alerts on configured metrics are management of the cloud.
- Run a PowerShell script to stop test VMs → **Management in the cloud**. PowerShell is a tool you use to manage, so it's management in the cloud.
- Resources scale automatically with demand → **Management of the cloud**. Automatic scaling is management of the cloud.
- Call an API from your own tool to list resources → **Management in the cloud**. APIs are a way to manage, so they're management in the cloud.

OF: scale, templates, self-heal, alerts. IN: portal, CLI, APIs, PowerShell.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 37. `lp1m2-037`

Learn's example ops team deploys from templates, monitors health in the portal and automates recurring tasks with CLI or PowerShell scripts. What two results does Learn say this combination gives?

- **A.** Less manual effort and consistent configurations
- **B.** No further need for monitoring or alerts
- **C.** Physical access to the provider's datacenter racks
- **D.** Lower SLAs for the apps and higher monthly costs

<details><summary>💡 Hint</summary>

Templates and scripts remove repeated clicking. What does that save people, and how alike do the environments become?

</details>

<details><summary>✅ Answer</summary>

**A.** Less manual effort and consistent configurations

- A: Correct. Learn: the combination reduces manual effort and helps maintain consistent configurations.
- B: The example includes monitoring health, so monitoring is still used.
- C: Customers never get physical access to cloud datacenters.
- D: Nothing in the example lowers SLAs or raises costs.

Templates + portal monitoring + scripted automation = less manual work and consistent configs.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 38. `lp1m2-038`

An engineer says, “Our cloud is manageable because we can use the portal, the CLI and PowerShell.” Which type of manageability is that, and what is the other type?

- **A.** Governance. The other type is compliance
- **B.** Management in the cloud. The other type is management of the cloud (scaling, templates, health, alerts)
- **C.** Management of the cloud. The other type is management in the cloud (portal and CLI)
- **D.** Reliability. The other type is predictability

<details><summary>💡 Hint</summary>

Tools people use are one half of manageability. The other half is what the platform handles automatically.

</details>

<details><summary>✅ Answer</summary>

**B.** Management in the cloud. The other type is management of the cloud (scaling, templates, health, alerts)

- A: Governance and compliance are covered in a different unit. They aren't the two types of manageability.
- B: Correct. Portal, CLI, PowerShell and APIs are management in the cloud. Management of the cloud covers scaling, templates, health monitoring and alerts.
- C: It's reversed. The portal, CLI and PowerShell are management in the cloud.
- D: Reliability and predictability are separate benefits, not types of manageability.

Two manageability types: of the cloud (what the cloud does) and in the cloud (how you manage it).

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 39. `lp1m2-039`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Automatic alerts based on configured metrics help you know about performance in real time. | ☐ |
| Management in the cloud requires a graphical portal and can't be scripted. | ☐ |
| Deploying from a template still requires configuring each setting by hand. | ☐ |
| Automating recurring tasks with scripts helps maintain consistent configurations. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Automatic alerts based on configured metrics help you know about performance in real time. | Yes | Learn: you receive automatic alerts so you're aware of performance in real time. |
| Management in the cloud requires a graphical portal and can't be scripted. | No | You can use the CLI, APIs or PowerShell, which can all be scripted. |
| Deploying from a template still requires configuring each setting by hand. | No | Templates remove the need for manual configuration. |
| Automating recurring tasks with scripts helps maintain consistent configurations. | Yes | Learn says this reduces manual effort and keeps configurations consistent. |

Alerts in real time; manage by portal, CLI, APIs or PowerShell; templates avoid manual setup.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 40. `lp1m2-040`

A company wants its cloud resources to look after themselves as much as possible. Which THREE capabilities are listed under management OF the cloud? (Select three.)

- **A.** Automatically scale resources based on need
- **B.** Manage resources through a web portal
- **C.** Automatically replace failing resources
- **D.** Get automatic alerts on configured metrics
- **E.** Write and run scripts with Azure PowerShell

<details><summary>✅ Answer</summary>

**A.** Automatically scale resources based on need  
**C.** Automatically replace failing resources  
**D.** Get automatic alerts on configured metrics

- A: Correct. Automatic scaling is management of the cloud.
- B: A web portal is a way to manage, so it's management in the cloud.
- C: Correct. Health monitoring with automatic replacement is management of the cloud.
- D: Correct. Automatic alerts on configured metrics are management of the cloud.
- E: PowerShell is a management tool, so it's management in the cloud.

Management OF the cloud: scale, templates, self-healing, alerts.

📘 Source: [Describe the benefits of manageability in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5-manageability-cloud)

</details>

## 41. `lp1m2-041`

A development environment is used only during business hours. Which sustainability practice does Learn give as an example for this?

- **A.** Run it 24×7 so it's ready whenever needed
- **B.** Move it to a larger VM size for speed
- **C.** Shut it down overnight and on weekends
- **D.** Copy it to a second region for safety

<details><summary>💡 Hint</summary>

Nobody uses it at night. What's the simplest way to stop using energy then?

</details>

<details><summary>✅ Answer</summary>

**C.** Shut it down overnight and on weekends

- A: Running all the time wastes resources outside business hours.
- B: A larger VM uses more resources, not fewer.
- C: Correct. This is Learn's example: shut the environment down overnight and on weekends.
- D: A second copy doubles consumption.

Turning off resources that aren't in use reduces unnecessary consumption.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 42. `lp1m2-042`

A sustainability officer asks why moving from many small on-premises server rooms to a large cloud provider can improve resource utilization. What reason does Learn give?

- **A.** Each server has its own generator
- **B.** They operate at a very large scale
- **C.** They run their services without servers
- **D.** They charge one fixed price for all

<details><summary>💡 Hint</summary>

Think about how many customers share a big provider's infrastructure.

</details>

<details><summary>✅ Answer</summary>

**B.** They operate at a very large scale

- A: Cloud servers share the provider's datacenter power. Learn's reason is scale, not per-server generators.
- B: Correct. Learn: providers operate at large scale, which can improve utilization compared to many isolated on-premises environments.
- C: Cloud providers run huge numbers of servers.
- D: Cloud pricing is consumption-based, and pricing isn't the reason for better utilization.

Large scale can improve utilization versus many isolated datacenters.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 43. `lp1m2-043`

Which TWO practices does Learn list as supporting sustainability and cost efficiency? (Select two.)

- **A.** Leaving test VMs running just in case
- **B.** Overprovisioning everything to be safe
- **C.** Deallocating resources not in use
- **D.** Scaling down when demand decreases

<details><summary>💡 Hint</summary>

Both practices reduce capacity that nobody is using.

</details>

<details><summary>✅ Answer</summary>

**C.** Deallocating resources not in use  
**D.** Scaling down when demand decreases

- A: Idle running resources are waste.
- B: Learn recommends reducing overprovisioning, not adding it.
- C: Correct. Turning off or deallocating unused resources is listed.
- D: Correct. Scaling down when demand drops is listed.

Scale down, turn off idle resources, choose efficient configs, and monitor usage.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 44. `lp1m2-044`

A team moved to Azure but kept every VM at the size it had on-premises, running all day. Their manager asks why they haven't seen sustainability gains. What does Learn say?

- **A.** Gains come when teams actively optimize how resources are used
- **B.** Sustainability is decided by the region chosen, not by usage
- **C.** The cloud is sustainable by default, so gains will appear over time
- **D.** SaaS services are sustainable, but IaaS services can't be

<details><summary>✅ Answer</summary>

**A.** Gains come when teams actively optimize how resources are used

- A: Correct. Learn: cloud computing can support sustainability when teams actively optimize deployment and use.
- B: Learn doesn't limit sustainability to region choice. It focuses on practices like right-sizing and turning off idle resources.
- C: Learn says the opposite. Gains come from active optimization, not automatically.
- D: Learn doesn't restrict sustainability to one service type.

Moving to the cloud isn't enough. Right-size, automate, monitor and optimize.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 45. `lp1m2-045`

A new cloud team asks for a one-line summary of the operational habits that make cloud use sustainable. Which list matches Learn?

- **A.** Buy capacity early, keep it running, review yearly
- **B.** Move every workload to the largest region
- **C.** Right-size, automate, monitor and continuously optimize
- **D.** Overprovision, replicate, archive and forget

<details><summary>✅ Answer</summary>

**C.** Right-size, automate, monitor and continuously optimize

- A: Buying early and leaving resources running leads to idle capacity.
- B: Region size isn't one of the habits.
- C: Correct. Learn: sustainability is tied to good habits: right-size, automate, monitor, and continuously optimize.
- D: Overprovisioning and forgotten resources are the waste Learn warns about.

Learn: right-size, automate, monitor, and continuously optimize.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 46. `lp1m2-046`

Match each action to the sustainability habit it shows.

Choices: **Right-size** · **Automate** · **Monitor**

- Pick a smaller VM size that still meets the app's needs
- Schedule test VMs to shut down every night
- Use governance and monitoring to track usage trends

<details><summary>✅ Answer</summary>

- Pick a smaller VM size that still meets the app's needs → **Right-size**. Choosing efficient configurations to avoid overprovisioning is right-sizing.
- Schedule test VMs to shut down every night → **Automate**. An automatic shutdown schedule is automation.
- Use governance and monitoring to track usage trends → **Monitor**. Tracking usage trends over time is monitoring.

Right-size the resources, automate shutdowns, monitor usage trends.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 47. `lp1m2-047`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In Azure, matching deployed resources to actual demand reduces waste. | ☐ |
| Sustainability practices in the cloud usually raise costs. | ☐ |
| Governance and monitoring can help optimize deployments over time. | ☐ |
| Deallocating unused resources reduces sustainability. | ☐ |

<details><summary>💡 Hint</summary>

Using less also costs less. Check which rows claim the opposite.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In Azure, matching deployed resources to actual demand reduces waste. | Yes | Learn says this directly. |
| Sustainability practices in the cloud usually raise costs. | No | Learn lists these practices as supporting both sustainability and cost efficiency. |
| Governance and monitoring can help optimize deployments over time. | Yes | Using governance and monitoring to track usage trends is a listed practice. |
| Deallocating unused resources reduces sustainability. | No | Turning off or deallocating unused resources is a sustainability practice. |

Sustainable habits and cost-efficient habits are the same habits.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 48. `lp1m2-048`

A company wants one change that improves both its sustainability and its cloud bill. Which choice fits Learn's guidance best?

- **A.** Choose efficient services to cut overprovisioning
- **B.** Disable monitoring to save on resources
- **C.** Buy extra capacity early to avoid shortfalls
- **D.** Run a second copy of every environment

<details><summary>💡 Hint</summary>

One change should cut both waste and spending. Which option reduces unused capacity?

</details>

<details><summary>✅ Answer</summary>

**A.** Choose efficient services to cut overprovisioning

- A: Correct. Choosing efficient services and configurations to reduce overprovisioning supports sustainability and cost efficiency.
- B: Learn recommends using monitoring to track usage and optimize.
- C: Buying capacity in advance causes overprovisioning, which Learn advises against.
- D: A second copy of everything doubles consumption.

Reducing overprovisioning helps the planet and the budget.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 49. `lp1m2-049`

An auditor reviews a team's cloud habits for sustainability. Which TWO findings match Learn's recommended practices? (Select two.)

- **A.** Usage trends are reviewed monthly and deployments are adjusted
- **B.** All environments are sized for the busiest day of the year
- **C.** Idle VMs are deallocated at the end of each project
- **D.** Dev environments run all weekend in case someone logs in

<details><summary>💡 Hint</summary>

Look for habits that match capacity to real need, rather than to the busiest day.

</details>

<details><summary>✅ Answer</summary>

**A.** Usage trends are reviewed monthly and deployments are adjusted  
**C.** Idle VMs are deallocated at the end of each project

- A: Correct. Monitoring usage trends and continuously optimizing is recommended.
- B: Sizing everything for the peak is overprovisioning.
- C: Correct. Turning off or deallocating unused resources is recommended.
- D: Running dev environments at weekends is the unnecessary consumption Learn's example avoids.

Deallocate idle resources and keep optimizing from usage data.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

## 50. `lp1m2-050`

Traffic on a learning platform falls sharply after exam season ends. What is the sustainability-aligned response from Learn?

- **A.** Move the platform to a bigger region
- **B.** Keep resources at peak size until next year
- **C.** Add more VMs to be safe
- **D.** Scale resources down as demand decreases

<details><summary>💡 Hint</summary>

The exam season is over and fewer people use the platform. What should happen to capacity?

</details>

<details><summary>✅ Answer</summary>

**D.** Scale resources down as demand decreases

- A: Region size has nothing to do with reducing consumption.
- B: Keeping peak-sized resources wastes energy and money.
- C: Adding VMs increases consumption when demand is falling.
- D: Correct. Scaling resources down when demand decreases is a listed sustainability practice.

Scale down when demand falls. It's sustainable and cost-efficient.

📘 Source: [Describe sustainability considerations in the cloud](https://learn.microsoft.com/en-us/training/modules/describe-benefits-use-cloud-services/5a-describe-sustainability-cloud)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
