# LP2 · M2: Describe Azure compute services

> **Learning path 2:** Describe Azure architecture and services · **Skill area 2:** Describe Azure architecture and services (35–40%) · about 33 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-2/describe-azure-compute-networking-services)

Azure can run your code in many ways, from a full virtual machine to a function that exists only while it runs. You'll learn what each compute option gives you, what it asks of you, and how to choose.

**In this lesson**

1. [Describe Azure virtual machines](#describe-azure-virtual-machines)
2. [Describe Azure virtual desktop](#describe-azure-virtual-desktop)
3. [Describe Azure containers](#describe-azure-containers)
4. [Describe Azure functions](#describe-azure-functions)
5. [Describe AI, machine learning, and IoT/Edge services in Azure](#describe-ai-machine-learning-and-iotedge-services-in-azure)
6. [Describe application hosting options](#describe-application-hosting-options)

## Describe Azure virtual machines

📘 Microsoft Learn: [Describe Azure virtual machines](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/2-virtual-machines)

A VM is a **rented computer you fully control**: you pick its size, install anything, and patch it yourself. **Scale sets** are a team of identical VMs that grows and shrinks. **Availability sets** spread VMs so one repair or one broken rack doesn't take them all down.

```mermaid
---
title: One VM, a scale set or an availability set?
---
flowchart TD
    Q{"What do you need?"}
    Q -->|"Full control of one OS"| V["Azure virtual machine"]
    Q -->|"Many identical VMs that<br/>grow and shrink with load"| S["Virtual machine scale set<br/>load balanced, autoscale"]
    Q -->|"A few VMs that must not all<br/>go down together"| A["Availability set"]
    A --> U["Update domains<br/>reboot in turns"]
    A --> F["Fault domains<br/>separate power and<br/>network switch"]
```

**Key facts**

- Azure VMs run virtualized servers as **IaaS**. You control the **OS and installed software**. Good fit when you need **total control over the OS**, **custom software**, or **custom hosting configurations**.
- VMs remove the need to buy physical hardware, but **you still manage patching, updates and configuration** inside the VM. Deploy quickly from **images** (templates that include an OS and tools).
- Use cases: **testing and development**, **cloud application hosting**, **datacenter extension**, **disaster recovery**, **lift-and-shift migration**.
- When provisioning you choose **size** (purpose, cores, RAM), **storage disks** (HDD, SSD) and **networking** (virtual network, public IP, ports).
- Families: **B** burstable (dev/test) · **D** general purpose (web servers) · **E** memory optimized (in-memory databases) · **F** compute optimized (CPU-heavy) · **M** large memory (large enterprise databases) · **L** storage optimized · **N** GPU (AI and graphics).
- **Standard_D2s_v5**: **D** = family, **2** = vCPUs, **s** = Premium SSD support, **v5** = hardware generation.
- **Scale sets**: groups of **identical, load-balanced VMs**, centrally configured, that **scale out or in automatically** based on demand or schedules.
- **Availability sets**: improve resiliency **inside a region** by grouping VMs by **update domain** (rebooted together in planned maintenance) and **fault domain** (share a power or network failure point). They **don't add cost**, you pay for the VMs. In zone-enabled regions, **zone-based designs are often preferred**.

| Family | Focus | Example use |
|---|---|---|
| B | Burstable, cost-efficient | Dev/test with occasional CPU spikes |
| D | General purpose | Web servers, small-to-medium app servers |
| E | Memory optimized | In-memory databases, analytics |
| F | Compute optimized | CPU-intensive app tiers |
| M | Large memory footprint | Large enterprise databases |
| L | Storage optimized | High-throughput storage and data processing |
| N | GPU enabled | AI training/inference, graphics |

> [!WARNING]
> **Exam traps**
>
> - VMs are **IaaS**: you patch the OS.
> - **Scale set** = identical VMs that autoscale. **Availability set** = spread across update and fault domains.
> - Update domain = **planned maintenance** reboots. Fault domain = shared **power/network failure** point.
> - Availability sets are **free**. You pay for the VMs.

## Describe Azure virtual desktop

📘 Microsoft Learn: [Describe Azure virtual desktop](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/4-virtual-desktop)

Azure Virtual Desktop puts the **whole Windows desktop in the cloud**. Staff sign in from a laptop, tablet or home PC and get the same desktop and apps, while the data **stays in Azure**.

```mermaid
---
title: How a user reaches a virtual desktop
---
flowchart LR
    U["User on any device<br/>Windows, Mac, phone, browser"] --> E["Microsoft Entra ID<br/>sign-in and MFA"]
    E --> A["Azure Virtual Desktop"]
    A --> H["Session host VM<br/>Windows multi-session"]
    H --> D["Data stays in Azure<br/>not on the device"]
```

**Key facts**

- Azure Virtual Desktop is a **desktop and application virtualization service**. Users securely access **Windows desktops and apps** from many **device types and locations**.
- Desktops and apps **stay in the cloud instead of on local devices**. It's a managed option for remote desktop access.
- Use it when a team needs **centralized desktop and app access** across distributed users, contractors or hybrid workers. Example: a support team uses standardized desktops so every shift has the same tools, policies and controls.
- For a full desktop for many users with centralized management, it's often **easier to operate** than building separate VM-based desktop environments.
- It **integrates with Microsoft Entra ID** for identity and access controls.
- It helps **reduce data exposure on local devices** because apps and data can remain in Azure-hosted sessions.
- It supports **single-session and multi-session Windows** experiences.

> [!WARNING]
> **Exam traps**
>
> - AVD delivers **desktops and apps**. It isn't for hosting a website.
> - Data stays in Azure sessions, which **reduces exposure on lost or stolen devices**.
> - Supports **multi-session Windows** as well as single-session.

## Describe Azure containers

📘 Microsoft Learn: [Describe Azure containers](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/5-containers)

If a VM is a **whole house**, a container is a **room** in a shared building. Rooms are quick to set up, use less space, and you don't look after the building's foundations (the OS).

```mermaid
---
title: Which container service?
---
flowchart TD
    C["You have a container image"] --> Q{"What do you need<br/>around it?"}
    Q -->|"Just run it, fast and simple"| I["Azure Container Instances"]
    Q -->|"Scaling and load balancing,<br/>no cluster to manage"| A["Azure Container Apps"]
    Q -->|"Full orchestration of<br/>many containers"| K["Azure Kubernetes Service"]
```

**Key facts**

- VMs are limited to **one OS per VM**. To run **multiple instances of an app on a single host**, containers are an excellent choice.
- Containers are a **virtualization environment**. You run multiple containers on one physical or virtual host. **You don't manage the OS for a container.**
- Containers are **lightweight**, designed to be **created, scaled out and stopped dynamically**, and **restart quickly** after a crash. **Docker** is a popular container engine, and Azure supports it.
- **Azure Container Instances (ACI)**: the **fastest and simplest** way to run a container in Azure, with no VMs to manage and no extra services. It's **PaaS**.
- **Azure Container Apps**: like ACI (quick start, PaaS, no container management overhead), plus **built-in load balancing and scaling**.
- **Azure Kubernetes Service (AKS)**: a **container orchestration** service that manages the lifecycle of containers. It makes managing a **fleet** of containers simpler.
- Containers suit a **microservice architecture**: split a solution into smaller independent pieces (front end, back end, storage) and **maintain, scale or update each independently**.

| Service | Best for | Type |
|---|---|---|
| Azure Container Instances | Fastest, simplest way to run a container | PaaS |
| Azure Container Apps | Quick start plus built-in load balancing and scaling | PaaS |
| Azure Kubernetes Service | Orchestrating a fleet of containers | Orchestration service |

> [!WARNING]
> **Exam traps**
>
> - You **don't manage the OS** for a container. You do for a VM.
> - **ACI** = simplest. **Container Apps** = adds load balancing and scaling. **AKS** = orchestration of many containers.
> - Microservices: scale **one part** (such as the back end) without touching the others.

## Describe Azure functions

📘 Microsoft Learn: [Describe Azure functions](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/6-functions)

Azure Functions is a **motion-sensor light**. It switches on when something happens (an event), does its job in seconds, then switches off. You pay only while it's on.

```mermaid
---
title: Life of a function
---
flowchart LR
    I["Nothing running"] --> E["Event<br/>HTTP request, timer<br/>or message"]
    E --> R["Function runs<br/>your code"]
    R --> S["More events:<br/>more instances"]
    S --> D["Work is done:<br/>resources are released"]
    D --> I
```

**Key facts**

- Azure Functions is an **event-driven, serverless** compute option that doesn't require maintaining **VMs or containers**.
- VMs and containers must be **running** for your app to work. With Functions, **an event wakes the function**, so you don't keep resources provisioned when there are no events.
- Ideal when you're only concerned with **the code**, not the platform or infrastructure. Common triggers: a **REST request**, a **timer**, or a **message from another Azure service**, for work that completes **within seconds or less**.
- Functions **scale automatically** based on demand, which suits **variable demand**.
- Azure runs your code when triggered and **deallocates resources when it finishes**. You're charged **only for the CPU time used** while it runs.
- Functions are **stateless by default** (as if they restart for every event). **Stateful** functions are called **Durable Functions**: the runtime passes context to track prior activity.
- If needs change, you can deploy the project in an environment that **isn't serverless**, to manage scaling, run on **virtual networks**, or **isolate** the functions.

> [!WARNING]
> **Exam traps**
>
> - Functions = **event-driven** and **short-running** (seconds or less).
> - Billing is for **CPU time while running**. No events means no compute charge for running code.
> - Stateless is the **default**. Stateful = **Durable Functions**.

## Describe AI, machine learning, and IoT/Edge services in Azure

📘 Microsoft Learn: [Describe AI, machine learning, and IoT/Edge services in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/12a-describe-ai-ml-iot-edge-services)

Need a **ready-made skill** (read text, recognize images)? Use **Azure AI services**. Need to **train your own model**? Use **Azure Machine Learning**. Have **devices and sensors**? Use **Azure IoT services**.

```mermaid
---
title: Which AI or IoT service?
---
flowchart TD
    Q{"What are you building?"}
    Q -->|"Ready-made vision, speech,<br/>language through an API"| A["Azure AI services"]
    Q -->|"Chat or content generation"| O["Azure OpenAI Service"]
    Q -->|"Your own trained model"| M["Azure Machine Learning"]
    Q -->|"Two-way messages<br/>with devices"| H["Azure IoT Hub"]
    Q -->|"Ready-made IoT app<br/>platform, SaaS"| C["Azure IoT Central"]
    Q -->|"Run workloads on<br/>the device itself"| E["Azure IoT Edge"]
```

**Key facts**

- **Azure AI services**: prebuilt capabilities for common AI scenarios such as **language, speech, vision and document processing**, used through **APIs** instead of training your own model first.
- **Azure OpenAI Service**: generative AI scenarios such as **chat and content generation**, with built-in security and governance controls.
- **Agentic AI**: apps that combine an AI model with instructions, context and tool use to complete multistep goals. Treat it as an **application pattern** built from Azure AI capabilities, **not a separate compute service category**.
- **Azure Machine Learning**: build, train and manage **custom** ML models, when you need model development, experimentation and lifecycle management.
- **Azure IoT Hub**: secure, **bi-directional** communication between cloud services and IoT devices.
- **Azure IoT Central**: a simplified **SaaS IoT platform** for solution builders.
- **Azure IoT Edge**: extends cloud capabilities to **edge devices** so some workloads run **closer to where data is generated**.
- Decision pattern: **prebuilt AI via APIs → AI services**; **custom models → Azure Machine Learning**; **connected devices and telemetry → IoT services**.

| Need | Choose |
|---|---|
| Add language, speech, vision or document AI through APIs | Azure AI services |
| Chat and content generation (generative AI) | Azure OpenAI Service |
| Build, train and manage your own models | Azure Machine Learning |
| Secure two-way messaging with devices | Azure IoT Hub |
| Simplified SaaS IoT platform | Azure IoT Central |
| Run workloads on devices near the data | Azure IoT Edge |

> [!WARNING]
> **Exam traps**
>
> - Prebuilt = **AI services**. Custom training = **Azure Machine Learning**.
> - IoT Hub = **bi-directional** communication. IoT Central = **SaaS**. IoT Edge = run **near the devices**.
> - Agentic AI is a **pattern**, not a compute service.

## Describe application hosting options

📘 Microsoft Learn: [Describe application hosting options](https://learn.microsoft.com/en-us/training/modules/describe-azure-compute-networking-services/7-describe-application-hosting-options)

App Service is a **serviced office** for web apps. You bring your code; Azure provides the building, the security desk, the extra rooms when you grow, and keeps the lights on.

```mermaid
---
title: Which hosting option?
---
flowchart TD
    Q{"What must you control?"}
    Q -->|"The operating system"| V["Virtual machine"]
    Q -->|"A portable package of<br/>app and dependencies"| C["Containers"]
    Q -->|"Only the web app<br/>and its settings"| A["Azure App Service"]
    Q -->|"Only a piece of code<br/>that reacts to events"| F["Azure Functions"]
    A --> T["Web apps, API apps,<br/>WebJobs, mobile apps"]
```

**Key facts**

- VMs give **maximum control** and may be the most familiar hosting method. Containers let you **isolate and individually manage** parts of the solution. Azure also offers **App Service**.
- App Service lets you build and host **web apps, background jobs, mobile back ends and RESTful APIs** in the language of your choice **without managing infrastructure**. It offers **automatic scaling and high availability**.
- It supports **Windows and Linux**, and automated deployments from **GitHub, Azure DevOps or any Git repo** for continuous deployment.
- App Service is **HTTP-based**. Languages and frameworks include **.NET, .NET Core, Java, PHP, Python and Node.js**.
- App styles: **Web apps**, **API apps**, **WebJobs**, **Mobile apps**.
- App Service integrates deployment and management, can secure endpoints, scales sites quickly, and its built-in **load balancing and traffic manager** provide high availability.
- **API apps**: REST APIs with full **Swagger** support; you can package and publish your API in **Azure Marketplace**.
- **WebJobs**: run a program or script (.exe, Java, PHP, Python, Node.js, .cmd, .bat, PowerShell, Bash) in the same context as an app, **scheduled or triggered**, often for **background tasks**.
- **Mobile apps**: build a back end for iOS and Android: store data in a cloud SQL database, authenticate with social providers (MSA, Google, X, Facebook), send **push notifications**, run custom back-end logic in C# or Node.js.

| App Service type | Use it for |
|---|---|
| Web apps | Websites on Windows or Linux in many languages |
| API apps | REST APIs with Swagger, publishable in Azure Marketplace |
| WebJobs | Background programs or scripts, scheduled or triggered |
| Mobile apps | Back ends for iOS/Android: data, social sign-in, push notifications |

> [!WARNING]
> **Exam traps**
>
> - App Service is **PaaS for HTTP-based apps**. You don't manage the infrastructure.
> - **WebJobs** run background tasks inside App Service. Don't confuse them with Azure Functions.
> - Hosting spectrum: **VMs** (most control) → **containers** → **App Service** (least operational effort).

## Check yourself

- **Practice questions:** [lp2m2 on GitHub](../../practice/lp2m2.md), or [on the site](https://aryantripathi.dev/az-900/lp-2/describe-azure-compute-networking-services/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Hands-on lab:** [lp2-storage](../../labs/lp2-storage/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
