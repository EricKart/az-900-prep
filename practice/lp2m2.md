# Practice: LP2 · M2 Describe Azure compute services

> 42 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m2.md) · [interactive version](https://aryantripathi.dev/az-900/lp-2/describe-azure-compute-networking-services)

## 1. `lp2m2-001`

A team needs total control over the operating system and wants to run custom software. Which Azure compute option does Learn say fits?

- **A.** Azure App Service
- **B.** Azure Container Instances
- **C.** Azure Virtual Machines
- **D.** Azure Functions

<details><summary>💡 Hint</summary>

Total control over the OS means you need a full server, not a managed platform.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Virtual Machines

- A: App Service manages the infrastructure for you.
- B: Container Instances are PaaS. You don't manage the OS.
- C: Correct. VMs are a good fit for total OS control, custom software and custom hosting configurations.
- D: Functions are serverless. You don't control the OS.

Total OS control + custom software → VMs (IaaS).

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 2. `lp2m2-002`

An admin is about to deploy an Azure VM. What does Learn call the template that already includes an OS and tools such as web hosting components?

- **A.** A scale set
- **B.** A VM image
- **C.** A resource group
- **D.** An availability set

<details><summary>💡 Hint</summary>

It's a ready-made template used to create the VM, with software already on it.

</details>

<details><summary>✅ Answer</summary>

**B.** A VM image

- A: A scale set manages a group of identical VMs.
- B: Correct. An image is a template that includes an OS and tools, so you can deploy VMs quickly.
- C: A resource group holds resources. It isn't an OS template.
- D: An availability set spreads VMs across update and fault domains.

Deploy VMs quickly from prebuilt images.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 3. `lp2m2-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure VMs are an infrastructure as a service (IaaS) offering. | ☐ |
| With Azure VMs, Microsoft patches the OS inside your VM. | ☐ |
| Availability sets add an extra charge on top of the VMs. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure VMs are an infrastructure as a service (IaaS) offering. | Yes | Learn: you run virtualized servers in Azure as IaaS. |
| With Azure VMs, Microsoft patches the OS inside your VM. | No | As an IaaS service, you still manage patching, updates and configuration inside the VM. |
| Availability sets add an extra charge on top of the VMs. | No | Availability sets don't add cost. You pay for the VM instances. |

VMs = IaaS; you patch; availability sets are free.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 4. `lp2m2-004`

A company needs a VM for a large in-memory database. Which VM family does Learn's table suggest?

- **A.** F-series (compute optimized)
- **B.** L-series (storage optimized)
- **C.** B-series (burstable)
- **D.** E-series (memory optimized)

<details><summary>✅ Answer</summary>

**D.** E-series (memory optimized)

- A: F-series is for CPU-intensive app tiers.
- B: L-series is for high-throughput storage and data processing.
- C: B-series is burstable, for dev/test with occasional spikes.
- D: Correct. E-series is memory optimized, for in-memory databases and analytics.

In-memory databases → E-series. Very large enterprise databases → M-series.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 5. `lp2m2-005`

An admin sees a VM size called Standard_D2s_v5. What does the “2” mean?

- **A.** It runs in 2 availability zones
- **B.** It's hardware generation 2
- **C.** It has 2 virtual CPUs (vCPUs)
- **D.** It supports 2 premium disks

<details><summary>💡 Hint</summary>

In the name D2s_v5, the version comes at the end and features are letters. What would the first number count?

</details>

<details><summary>✅ Answer</summary>

**C.** It has 2 virtual CPUs (vCPUs)

- A: VM names don't encode zones.
- B: The hardware generation is v5.
- C: Correct. In Standard_D2s_v5, 2 is the number of vCPUs.
- D: The s means Premium SSD support. The 2 isn't a disk count.

D = family, 2 = vCPUs, s = Premium SSD support, v5 = hardware generation.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 6. `lp2m2-006`

A web app runs on 4 identical VMs. Traffic varies a lot, and the team is tired of manually keeping configurations consistent and adjusting instance counts. Which feature fits?

- **A.** Availability sets
- **B.** A second resource group
- **C.** Virtual machine scale sets
- **D.** A larger VM size

<details><summary>✅ Answer</summary>

**C.** Virtual machine scale sets

- A: Availability sets improve resiliency but don't scale automatically.
- B: A resource group is a container. It doesn't scale anything.
- C: Correct. Scale sets manage identical, load-balanced VMs with central configuration and automatic scale out/in.
- D: A bigger VM doesn't automate instance counts.

Identical VMs + autoscale + load balancing → scale sets.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 7. `lp2m2-007`

Match each VM use case from Learn to the example.

Choices: **Datacenter extension** · **Disaster recovery** · **Lift and shift migration** · **Testing and development**

- Keep failover capacity in Azure in case the main site goes down
- Move existing servers to Azure with minimal redesign
- Connect the on-premises network to a virtual network and host workloads there
- Try a new OS configuration, then delete the VM

<details><summary>💡 Hint</summary>

Match by purpose: extra capacity, a fallback site, moving as is, or short-lived environments.

</details>

<details><summary>✅ Answer</summary>

- Keep failover capacity in Azure in case the main site goes down → **Disaster recovery**. Disaster recovery keeps failover capacity in Azure.
- Move existing servers to Azure with minimal redesign → **Lift and shift migration**. Lift and shift moves workloads with minimal app redesign.
- Connect the on-premises network to a virtual network and host workloads there → **Datacenter extension**. Datacenter extension extends the on-premises network into Azure.
- Try a new OS configuration, then delete the VM → **Testing and development**. Testing and development: create configurations quickly, remove when done.

VM use cases: dev/test, app hosting, datacenter extension, DR, lift and shift.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 8. `lp2m2-008`

Two VMs in an availability set are placed in different update domains. What does this protect against?

- **A.** Both VMs rebooting together during planned maintenance
- **B.** A whole Azure region going offline after a disaster
- **C.** Someone in the team deleting both VMs by mistake
- **D.** The subscription running out of vCPU quota

<details><summary>💡 Hint</summary>

Update domains and fault domains protect against different events. Fault domains cover power and network. What is left?

</details>

<details><summary>✅ Answer</summary>

**A.** Both VMs rebooting together during planned maintenance

- A: Correct. An update domain groups VMs that can be rebooted together during planned maintenance. Different update domains aren't rebooted together.
- B: Availability sets work inside a region. They don't protect against a regional outage.
- C: Deletion is prevented by locks, not availability sets.
- D: Quota isn't related to update domains.

Update domain = planned maintenance; fault domain = shared power or network failure point.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 9. `lp2m2-009`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| A fault domain groups VMs that share a potential power or network failure point. | ☐ |
| In regions with availability zones, zone-based designs are often preferred over availability sets. | ☐ |
| Scale sets require you to keep each VM's configuration consistent by hand. | ☐ |
| The N-series family is designed for large enterprise databases. | ☐ |

<details><summary>💡 Hint</summary>

N-series is named for its GPUs. Scale sets exist so that you don't configure every VM yourself.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| A fault domain groups VMs that share a potential power or network failure point. | Yes | That's Learn's definition. |
| In regions with availability zones, zone-based designs are often preferred over availability sets. | Yes | Zones provide broader failure isolation. |
| Scale sets require you to keep each VM's configuration consistent by hand. | No | Scale sets centralize configuration, so you don't do this by hand. |
| The N-series family is designed for large enterprise databases. | No | N-series is GPU-enabled for AI and graphics. M-series is for large enterprise databases. |

Fault vs update domains, zones preferred where available, scale sets automate consistency.

📘 Source: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

</details>

## 10. `lp2m2-010`

Contractors around the world need secure access to the same Windows desktop and apps from their own devices. Which Azure service fits?

- **A.** Azure Virtual Desktop
- **B.** Azure Container Instances
- **C.** Azure DNS
- **D.** Azure Functions

<details><summary>💡 Hint</summary>

They need a full Windows desktop delivered to any device.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Virtual Desktop

- A: Correct. Azure Virtual Desktop gives secure access to Windows desktops and apps from many device types and locations.
- B: Container Instances run containers, not user desktops.
- C: Azure DNS resolves domain names.
- D: Functions run event-driven code, not desktops.

Cloud-hosted Windows desktops and apps → Azure Virtual Desktop.

📘 Source: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

</details>

## 11. `lp2m2-011`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Virtual Desktop integrates with Microsoft Entra ID for identity and access control. | ☐ |
| With Azure Virtual Desktop, apps and data must be stored on each user's laptop. | ☐ |
| Azure Virtual Desktop supports multi-session Windows experiences. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Virtual Desktop integrates with Microsoft Entra ID for identity and access control. | Yes | Learn lists this as a key point. |
| With Azure Virtual Desktop, apps and data must be stored on each user's laptop. | No | Apps and data can remain in Azure-hosted sessions. |
| Azure Virtual Desktop supports multi-session Windows experiences. | Yes | It supports single-session and multi-session. |

AVD: Entra ID integration, data stays in Azure, single- or multi-session.

📘 Source: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

</details>

## 12. `lp2m2-012`

A company is worried that sensitive data on employees' laptops could leak if a laptop is stolen. How does Azure Virtual Desktop help?

- **A.** Apps and data stay in Azure-hosted sessions
- **B.** It turns every laptop into a domain controller
- **C.** It blocks stolen laptops from reaching the internet
- **D.** It encrypts each laptop's physical disk for you

<details><summary>💡 Hint</summary>

If the laptop is stolen, what was actually stored on it?

</details>

<details><summary>✅ Answer</summary>

**A.** Apps and data stay in Azure-hosted sessions

- A: Correct. Learn: AVD helps reduce data exposure on local devices because apps and data stay in Azure-hosted sessions.
- B: AVD doesn't turn laptops into domain controllers.
- C: AVD is accessed over the network, so it doesn't block internet access.
- D: Learn doesn't describe AVD as a disk encryption tool for laptops.

Data stays in the cloud session, not on the device.

📘 Source: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

</details>

## 13. `lp2m2-013`

A support center runs three shifts and wants every agent to get the same tools, access policies and security controls. What does Learn suggest?

- **A.** A storage account per agent
- **B.** A separate physical PC configured by hand for each agent
- **C.** Standardized cloud-hosted desktops with Azure Virtual Desktop
- **D.** Azure Functions triggered at each shift change

<details><summary>✅ Answer</summary>

**C.** Standardized cloud-hosted desktops with Azure Virtual Desktop

- A: Storage accounts store data. They aren't desktops.
- B: Configuring PCs by hand doesn't give centralized, consistent desktops.
- C: Correct. This is Learn's support-team example: standardized cloud-hosted desktops give each shift the same tools, policies and controls.
- D: Functions run short pieces of code. They don't deliver desktops.

Centralized, consistent desktops for shifts and hybrid workers → AVD.

📘 Source: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

</details>

## 14. `lp2m2-014`

An IT team plans to build separate VM-based desktop environments for each of 12 user groups. A consultant suggests Azure Virtual Desktop instead. What reason from Learn supports the consultant?

- **A.** AVD is a database service for desktop data
- **B.** It's often easier to operate for many users
- **C.** AVD removes the need for any user identities
- **D.** AVD is the one supported way to run Windows in Azure

<details><summary>💡 Hint</summary>

Twelve separate environments mean twelve sets of VMs to run. What does a managed desktop service simplify?

</details>

<details><summary>✅ Answer</summary>

**B.** It's often easier to operate for many users

- A: AVD is desktop and app virtualization, not a database.
- B: Correct. Learn: for a full desktop for many users with centralized management, AVD is often easier to operate than separate VM-based desktops.
- C: AVD uses Microsoft Entra ID for identity.
- D: Windows can also run on regular Azure VMs.

Many users + centralized management → AVD is simpler to run than per-group VM desktops.

📘 Source: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

</details>

## 15. `lp2m2-015`

A hybrid-work company is evaluating Azure Virtual Desktop. Which TWO statements from Learn are true? (Select two.)

- **A.** It replaces Microsoft Entra ID for sign-in
- **B.** It supports single- and multi-session Windows
- **C.** Desktops and apps stay in the cloud
- **D.** It's mainly used to host REST APIs

<details><summary>💡 Hint</summary>

Think about where the desktop runs, and whether one user or many can share a session host.

</details>

<details><summary>✅ Answer</summary>

**B.** It supports single- and multi-session Windows  
**C.** Desktops and apps stay in the cloud

- A: AVD integrates with Entra ID. It doesn't replace it.
- B: Correct. AVD supports both single-session and multi-session.
- C: Correct. Learn: desktops and apps stay in the cloud instead of on local devices.
- D: REST APIs are hosted on services such as App Service.

AVD: managed, cloud-hosted desktops, single- or multi-session, integrated with Entra ID.

📘 Source: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

</details>

## 16. `lp2m2-016`

A developer wants the fastest and simplest way to run a single container in Azure, with no VMs to manage and no extra services. Which service fits?

- **A.** Azure Container Instances
- **B.** Azure Virtual Machines
- **C.** Azure Virtual Desktop
- **D.** Azure Kubernetes Service

<details><summary>💡 Hint</summary>

One container, nothing else to set up. An orchestrator would be too much.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure Container Instances

- A: Correct. Learn: ACI is the fastest and simplest way to run a container in Azure.
- B: A VM means managing a full OS.
- C: AVD delivers desktops, not containers.
- D: AKS orchestrates fleets of containers, which is more than needed here.

Simplest single container → Azure Container Instances.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 17. `lp2m2-017`

A company runs hundreds of containers and needs a service to manage their whole lifecycle. Which service does Learn describe for this?

- **A.** Azure Container Instances
- **B.** Azure Functions
- **C.** Azure Kubernetes Service (AKS)
- **D.** Azure App Service WebJobs

<details><summary>💡 Hint</summary>

Hundreds of containers need an orchestrator.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Kubernetes Service (AKS)

- A: ACI is for running containers simply, not orchestrating a large fleet.
- B: Functions run event-driven code.
- C: Correct. AKS is a container orchestration service that manages the lifecycle of containers and simplifies fleet management.
- D: WebJobs run background tasks for App Service apps.

Fleet of containers → orchestration → AKS.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 18. `lp2m2-018`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| You manage the operating system for each container you run. | ☐ |
| Azure supports Docker. | ☐ |
| Azure Container Instances is a platform as a service (PaaS) offering. | ☐ |

<details><summary>💡 Hint</summary>

A container doesn't include an OS for you to look after, which is the main difference from a VM.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| You manage the operating system for each container you run. | No | Unlike VMs, you don't manage the OS for a container. |
| Azure supports Docker. | Yes | Learn says Docker is a popular container engine and Azure supports it. |
| Azure Container Instances is a platform as a service (PaaS) offering. | Yes | Learn says ACI is PaaS. |

Containers: no OS to manage, Docker supported, ACI is PaaS.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 19. `lp2m2-019`

A team wants to run containers with no management overhead, and wants built-in load balancing and scaling for changing demand. Which service fits best?

- **A.** A single VM running Docker
- **B.** Azure Container Instances
- **C.** Azure Virtual Desktop
- **D.** Azure Container Apps

<details><summary>💡 Hint</summary>

No management overhead, but with load balancing and scaling built in. It sits between a single container and full orchestration.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Container Apps

- A: A single VM means managing the OS and building your own scaling.
- B: ACI is simplest but Learn highlights built-in load balancing and scaling for Container Apps.
- C: AVD delivers desktops.
- D: Correct. Container Apps are like ACI but include built-in load balancing and scaling.

Container Apps = ACI-style simplicity + built-in load balancing and scaling.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 20. `lp2m2-020`

A website runs as three containers: front end, back end and storage. Only the back end is overloaded. What can the team do?

- **A.** Scale every container equally
- **B.** Scale only the back-end container
- **C.** Move the front end to Azure DNS
- **D.** Rebuild the whole site as one VM

<details><summary>💡 Hint</summary>

Splitting an app into containers lets each part change size separately.

</details>

<details><summary>✅ Answer</summary>

**B.** Scale only the back-end container

- A: There's no need to scale parts that aren't stressed.
- B: Correct. In a microservice architecture each part can be scaled independently.
- C: DNS resolves names. It doesn't host front ends.
- D: A single VM would remove the benefit of independent scaling.

Microservices: maintain, scale or update each part independently.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 21. `lp2m2-021`

An app crashes occasionally and must be back within seconds. The team also wants to run many instances on one host. Which statement explains why containers suit this better than VMs?

- **A.** Each container needs its own full operating system
- **B.** Containers are a type of Azure storage account
- **C.** Containers can't be scaled out once deployed
- **D.** They're lightweight and restart quickly

<details><summary>✅ Answer</summary>

**D.** They're lightweight and restart quickly

- A: That's VMs. Each VM runs its own OS.
- B: Containers are a compute virtualization environment.
- C: Containers are designed to be scaled out dynamically.
- D: Correct. Learn: containers are lightweight, agile, restart quickly after a crash, and multiple containers can run on one host.

Lightweight, fast to restart, many per host → containers.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 22. `lp2m2-022`

Match each requirement to the container service Learn describes.

Choices: **Azure Container Instances** · **Azure Container Apps** · **Azure Kubernetes Service**

- Run one container quickly with nothing else to set up
- Run containers with built-in load balancing and scaling, no management overhead
- Manage the lifecycle of a large fleet of containers

<details><summary>✅ Answer</summary>

- Run one container quickly with nothing else to set up → **Azure Container Instances**. ACI is the fastest and simplest option.
- Run containers with built-in load balancing and scaling, no management overhead → **Azure Container Apps**. Container Apps add load balancing and scaling.
- Manage the lifecycle of a large fleet of containers → **Azure Kubernetes Service**. AKS is the orchestration service.

ACI → simplest; Container Apps → adds scale and load balancing; AKS → orchestration.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 23. `lp2m2-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Kubernetes Service is a container orchestration service. | ☐ |
| Each Azure VM can run multiple operating systems at the same time. | ☐ |
| Containers help you respond to changes on demand. | ☐ |
| Azure Container Apps require you to manage the virtual machines that run them. | ☐ |

<details><summary>💡 Hint</summary>

A VM runs one operating system at a time. Serverless containers hide the servers from you.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Kubernetes Service is a container orchestration service. | Yes | Learn defines AKS this way. |
| Each Azure VM can run multiple operating systems at the same time. | No | VMs are limited to a single operating system per VM. |
| Containers help you respond to changes on demand. | Yes | Learn says containers are agile and respond to changes on demand. |
| Azure Container Apps require you to manage the virtual machines that run them. | No | Container Apps remove container management overhead and are PaaS. |

AKS orchestrates; VMs run one OS each; containers are agile; Container Apps are PaaS.

📘 Source: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

</details>

## 24. `lp2m2-024`

A developer wants to run a few lines of code each time an order message arrives, without managing VMs or containers. Which service fits?

- **A.** Azure Kubernetes Service
- **B.** Azure Virtual Desktop
- **C.** Azure VMs
- **D.** Azure Functions

<details><summary>💡 Hint</summary>

A small piece of code that runs when an event arrives, with no servers to look after.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Functions

- A: AKS manages container fleets.
- B: AVD delivers desktops.
- C: VMs must keep running and need OS management.
- D: Correct. Functions are event-driven and serverless, with no VMs or containers to maintain.

Event-driven code, no infrastructure → Azure Functions.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 25. `lp2m2-025`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure Functions is an event-driven, serverless compute option. | ☐ |
| Azure Functions are stateful by default. | ☐ |
| Azure Functions scale automatically based on demand. | ☐ |

<details><summary>💡 Hint</summary>

Functions start fresh each time unless you choose a special type.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure Functions is an event-driven, serverless compute option. | Yes | That's Learn's definition. |
| Azure Functions are stateful by default. | No | Stateless is the default. Stateful functions are Durable Functions. |
| Azure Functions scale automatically based on demand. | Yes | Learn says Functions scale automatically, which suits variable demand. |

Event-driven, serverless, stateless by default, autoscaling.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 26. `lp2m2-026`

A function runs for 2 seconds each time a file is uploaded, about 50 times a day. How does Learn say Azure charges for it?

- **A.** A fixed monthly fee for a running server
- **B.** For a VM that runs 24×7
- **C.** Per user who signs in
- **D.** Only for the CPU time used while the function runs

<details><summary>✅ Answer</summary>

**D.** Only for the CPU time used while the function runs

- A: There's no always-running server to pay for.
- B: No VM needs to keep running for Functions.
- C: Functions aren't billed per signed-in user.
- D: Correct. Azure deallocates resources when the function finishes and charges only for CPU time used while it runs.

Pay for CPU time while running; resources are deallocated after.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 27. `lp2m2-027`

A workflow function must remember what happened in earlier steps. Which Azure Functions option fits?

- **A.** Stateless functions, the default
- **B.** Durable Functions (stateful)
- **C.** An availability set
- **D.** A WebJob

<details><summary>💡 Hint</summary>

The function must remember earlier steps. By default it doesn't, so look for the special type.

</details>

<details><summary>✅ Answer</summary>

**B.** Durable Functions (stateful)

- A: Stateless functions behave as if they restart for every event, so they don't remember earlier steps.
- B: Correct. Stateful functions are called Durable Functions. The runtime passes context to track prior activity.
- C: Availability sets are for VM resiliency.
- D: WebJobs are an App Service feature for background tasks.

Need state across steps → Durable Functions.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 28. `lp2m2-028`

A team is deciding whether Azure Functions suits a new task. Which TWO characteristics make it a good fit? (Select two.)

- **A.** The work completes within seconds or less
- **B.** The work runs continuously for weeks without stopping
- **C.** The team needs full control of the operating system
- **D.** The work is triggered by an event such as a timer or REST request

<details><summary>💡 Hint</summary>

Good fits start because something happened, and finish quickly.

</details>

<details><summary>✅ Answer</summary>

**A.** The work completes within seconds or less  
**D.** The work is triggered by an event such as a timer or REST request

- A: Correct. Learn: work that can be completed quickly, within seconds or less.
- B: Long continuous work isn't the event-driven, short-task pattern Learn describes.
- C: OS control points to VMs, not Functions.
- D: Correct. Functions respond to events, timers or messages.

Event-triggered + quick to finish → Functions.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 29. `lp2m2-029`

A company built its app with Azure Functions. It now needs the functions to run on a virtual network and be fully isolated. What does Learn say?

- **A.** Switch to Durable Functions to get isolation
- **B.** Functions can't connect to virtual networks at all
- **C.** Deploy the project in a non-serverless environment
- **D.** The app has to be rewritten to run on VMs

<details><summary>💡 Hint</summary>

Isolation on a virtual network is a hosting choice. It isn't about rewriting the code.

</details>

<details><summary>✅ Answer</summary>

**C.** Deploy the project in a non-serverless environment

- A: Durable Functions are about state, not isolation.
- B: Learn says the opposite. Running on virtual networks is possible.
- C: Correct. Learn: you can deploy the project in a non-serverless environment to manage scaling, run on virtual networks, and completely isolate the functions.
- D: No rewrite is needed. The same project can be deployed differently.

Functions are also a general compute platform; non-serverless hosting gives VNets and isolation.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 30. `lp2m2-030`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| With Azure Functions, resources stay provisioned even when no events occur. | ☐ |
| Azure Functions are a key component of serverless computing. | ☐ |
| Apps built on VMs or containers need those resources running for the app to function. | ☐ |
| Stateless functions keep a record of previous events by default. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| With Azure Functions, resources stay provisioned even when no events occur. | No | An event wakes the function, so you don't keep resources provisioned without events. |
| Azure Functions are a key component of serverless computing. | Yes | Learn says this directly. |
| Apps built on VMs or containers need those resources running for the app to function. | Yes | This is the contrast Learn draws with Functions. |
| Stateless functions keep a record of previous events by default. | No | Stateless functions behave as if they restart for every event. |

Functions wake on events; VMs and containers must keep running; stateless means no memory of past events.

📘 Source: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

</details>

## 31. `lp2m2-031`

A company wants to add text translation and image recognition to its app through APIs, without training its own model. Which service fits?

- **A.** Azure IoT Edge
- **B.** Azure AI services
- **C.** Azure Machine Learning
- **D.** Azure Kubernetes Service

<details><summary>💡 Hint</summary>

They don't want to train a model. Look for ready-made models called through APIs.

</details>

<details><summary>✅ Answer</summary>

**B.** Azure AI services

- A: IoT Edge runs workloads near devices.
- B: Correct. Azure AI services provide prebuilt language, speech, vision and document capabilities through APIs.
- C: Azure Machine Learning is for building and training custom models.
- D: AKS orchestrates containers.

Prebuilt AI through APIs → Azure AI services.

📘 Source: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

</details>

## 32. `lp2m2-032`

A factory needs secure, two-way communication between thousands of sensors and its cloud services. Which service fits?

- **A.** Azure AI services
- **B.** Azure IoT Central
- **C.** Azure Virtual Desktop
- **D.** Azure IoT Hub

<details><summary>💡 Hint</summary>

The key phrase is two-way communication with devices at scale. One service is the central message point.

</details>

<details><summary>✅ Answer</summary>

**D.** Azure IoT Hub

- A: AI services provide prebuilt AI features.
- B: IoT Central is a simplified SaaS IoT platform. The specific need here is the two-way communication hub.
- C: AVD delivers desktops.
- D: Correct. IoT Hub enables secure, bi-directional communication between cloud services and IoT devices.

Bi-directional device ↔ cloud communication → IoT Hub.

📘 Source: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

</details>

## 33. `lp2m2-033`

Data scientists need to experiment, train custom models and manage the model lifecycle. Which service does Learn recommend?

- **A.** Azure AI services
- **B.** Azure IoT Central
- **C.** Azure Machine Learning
- **D.** Azure IoT Hub

<details><summary>💡 Hint</summary>

Training custom models and managing their lifecycle is work for data scientists. Which platform is built for that?

</details>

<details><summary>✅ Answer</summary>

**C.** Azure Machine Learning

- A: AI services are prebuilt. You don't train your own model first.
- B: IoT Central is a simplified SaaS IoT platform, not a model training service.
- C: Correct. Azure Machine Learning is for building, training and managing custom models, including experimentation and lifecycle management.
- D: IoT Hub handles device communication.

Custom model development → Azure Machine Learning.

📘 Source: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

</details>

## 34. `lp2m2-034`

Match each IoT service to what Learn says it does.

Choices: **Azure IoT Hub** · **Azure IoT Central** · **Azure IoT Edge**

- A simplified software as a service (SaaS) IoT platform
- Runs some workloads close to where data is generated
- Secure, bi-directional communication between cloud and devices

<details><summary>✅ Answer</summary>

- A simplified software as a service (SaaS) IoT platform → **Azure IoT Central**. IoT Central is the SaaS IoT platform.
- Runs some workloads close to where data is generated → **Azure IoT Edge**. IoT Edge extends cloud capabilities to edge devices.
- Secure, bi-directional communication between cloud and devices → **Azure IoT Hub**. IoT Hub provides two-way communication.

Hub = communication; Central = SaaS platform; Edge = run near devices.

📘 Source: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

</details>

## 35. `lp2m2-035`

A team builds an assistant that uses a language model, instructions and tools to complete multistep tasks. A manager asks which compute category this falls into. What does Learn say?

- **A.** An IoT Edge workload that runs next to devices
- **B.** A separate compute category called Agent Compute
- **C.** An application pattern, not a compute category
- **D.** A type of Azure Virtual Desktop session host

<details><summary>✅ Answer</summary>

**C.** An application pattern, not a compute category

- A: IoT Edge runs workloads near devices. It isn't required for agents.
- B: Learn says it isn't a separate compute category.
- C: Correct. Learn: treat agentic AI as an application pattern built from Azure AI capabilities, not as a separate compute service category.
- D: AVD delivers desktops.

Agentic AI = AI model + instructions + context + tools, built with Azure AI services and Azure OpenAI Service plus your app logic.

📘 Source: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

</details>

## 36. `lp2m2-036`

A smart-building company sends telemetry from devices to the cloud, analyzes it, and pushes model updates back to run near the devices. Which TWO services from Learn's flow are used? (Select two.)

- **A.** Azure IoT Hub to receive telemetry
- **B.** Azure IoT Edge to run near devices
- **C.** Azure DNS to store the trained models
- **D.** Azure Virtual Desktop to show the data

<details><summary>💡 Hint</summary>

One service receives data in the cloud. The other runs models close to the devices.

</details>

<details><summary>✅ Answer</summary>

**A.** Azure IoT Hub to receive telemetry  
**B.** Azure IoT Edge to run near devices

- A: Correct. Learn's flow starts with devices sending telemetry through IoT Hub.
- B: Correct. The IoT Edge runtime applies insights and model updates near the devices.
- C: DNS resolves domain names. It doesn't store models.
- D: AVD delivers desktops. It's not part of this flow.

Devices → IoT Hub → cloud analytics → IoT Edge near devices (IoT Central can simplify management).

📘 Source: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

</details>

## 37. `lp2m2-037`

A team wants to host a Python website with automatic scaling and high availability, without managing any infrastructure. Which service fits?

- **A.** Azure Virtual Desktop
- **B.** Azure IoT Hub
- **C.** Azure App Service
- **D.** Azure Virtual Machines

<details><summary>💡 Hint</summary>

A website with scaling, and no infrastructure to manage. It's the platform service for web apps.

</details>

<details><summary>✅ Answer</summary>

**C.** Azure App Service

- A: AVD delivers desktops.
- B: IoT Hub connects devices.
- C: Correct. App Service hosts web apps in many languages without managing infrastructure and offers autoscale and HA.
- D: VMs mean managing the OS and infrastructure.

Web app, no infrastructure to manage → App Service.

📘 Source: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

</details>

## 38. `lp2m2-038`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure App Service supports both Windows and Linux. | ☐ |
| App Service supports automated deployments from GitHub and Azure DevOps. | ☐ |
| App Service is mainly used to run virtual desktops. | ☐ |

<details><summary>💡 Hint</summary>

App Service hosts web apps, APIs and back ends. Virtual desktops are a different service.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure App Service supports both Windows and Linux. | Yes | Learn says App Service supports Windows and Linux. |
| App Service supports automated deployments from GitHub and Azure DevOps. | Yes | It supports continuous deployment from GitHub, Azure DevOps or any Git repo. |
| App Service is mainly used to run virtual desktops. | No | App Service hosts web apps, APIs, WebJobs and mobile back ends. |

App Service: Windows or Linux, CI/CD from Git, for web-oriented apps.

📘 Source: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

</details>

## 39. `lp2m2-039`

A web app needs a script that resizes images in the background each night, running in the same context as the app. Which App Service feature fits?

- **A.** API apps
- **B.** WebJobs
- **C.** Azure DNS
- **D.** Mobile apps

<details><summary>✅ Answer</summary>

**B.** WebJobs

- A: API apps host REST APIs.
- B: Correct. WebJobs run a program or script in the same context as an app, scheduled or triggered, often for background tasks.
- C: DNS resolves domain names.
- D: Mobile apps build back ends for iOS and Android.

Background program or script inside App Service → WebJobs.

📘 Source: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

</details>

## 40. `lp2m2-040`

A startup builds an iOS and Android app and needs a back end that stores data in a cloud SQL database, lets users sign in with Google, and sends push notifications. Which App Service type fits?

- **A.** WebJobs
- **B.** Mobile apps
- **C.** API apps with Swagger support
- **D.** Azure Virtual Desktop

<details><summary>💡 Hint</summary>

Sign-in with Google, push notifications, iOS and Android: who uses this app, and on what?

</details>

<details><summary>✅ Answer</summary>

**B.** Mobile apps

- A: WebJobs run background tasks.
- B: Correct. Mobile Apps in App Service provide data storage, social authentication and push notifications.
- C: API apps host REST APIs, but the push notifications and social sign-in features described are Mobile Apps features.
- D: AVD delivers desktops.

Mobile back end with social sign-in and push → App Service Mobile apps.

📘 Source: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

</details>

## 41. `lp2m2-041`

Order these hosting options from MOST control over the environment to LEAST operational effort, as Learn's hosting spectrum shows.

- Azure App Service
- Containers
- Virtual machines

<details><summary>✅ Answer</summary>

1. Virtual machines
2. Containers
3. Azure App Service

VMs give maximum control, containers sit in the middle, and App Service needs the least operational effort.

📘 Source: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

</details>

## 42. `lp2m2-042`

A company wants to publish a REST API that partners can find and use. Which TWO App Service capabilities does Learn describe for API apps? (Select two.)

- **A.** Packaging and publishing the API in Azure Marketplace
- **B.** Running Windows desktops for partners
- **C.** Bi-directional communication with IoT devices
- **D.** Full Swagger support

<details><summary>💡 Hint</summary>

Partners need to read a description of the API and be able to find it. Which options cover those two needs?

</details>

<details><summary>✅ Answer</summary>

**A.** Packaging and publishing the API in Azure Marketplace  
**D.** Full Swagger support

- A: Correct. You can package and publish your API in Azure Marketplace.
- B: Desktops are Azure Virtual Desktop.
- C: Device communication is IoT Hub.
- D: Correct. App Service provides full Swagger support for API apps.

API apps: REST APIs, Swagger, publish in Azure Marketplace, callable from any HTTP/HTTPS client.

📘 Source: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
