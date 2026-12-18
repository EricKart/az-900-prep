# Practice: LP1 · M3 Describe cloud service types

> 30 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp1m3.md) · [interactive version](https://aryantripathi.dev/az-900/lp-1/describe-cloud-service-types)

## 1. `lp1m3-001`

Which cloud service type is described in Learn as the most flexible and gives the maximum control over cloud resources?

- **A.** IaaS
- **B.** SaaS
- **C.** Serverless
- **D.** PaaS

<details><summary>💡 Hint</summary>

More control means more of the stack is yours to manage. Which type gives you the most layers?

</details>

<details><summary>✅ Answer</summary>

**A.** IaaS

- A: Correct. IaaS is the most flexible category and provides the maximum amount of control.
- B: SaaS is the least flexible service type.
- C: Serverless isn't one of the three service types in this module.
- D: PaaS is a middle ground with less control than IaaS.

IaaS: most flexible, maximum control.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 2. `lp1m3-002`

A company wants to move its existing on-premises servers to the cloud with as few changes as possible. Which IaaS scenario is this?

- **A.** Development framework
- **B.** Analytics or business intelligence
- **C.** Lift-and-shift migration
- **D.** Email and messaging

<details><summary>💡 Hint</summary>

"As few changes as possible" is the phrase to match. The servers move as they are.

</details>

<details><summary>✅ Answer</summary>

**C.** Lift-and-shift migration

- A: A development framework is a PaaS scenario.
- B: Analytics or BI is a PaaS scenario.
- C: Correct. Lift-and-shift: set up cloud resources similar to your datacenter and move workloads to IaaS.
- D: Email and messaging is a SaaS scenario.

Lift-and-shift is the classic IaaS migration scenario.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 3. `lp1m3-003`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In IaaS, the cloud provider is responsible for physical security. | ☐ |
| In IaaS, the cloud provider installs and maintains your operating system. | ☐ |
| With IaaS, you're essentially renting hardware in a cloud datacenter. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In IaaS, the cloud provider is responsible for physical security. | Yes | The provider maintains hardware, internet connectivity and physical security. |
| In IaaS, the cloud provider installs and maintains your operating system. | No | OS installation, configuration and maintenance are your responsibility in IaaS. |
| With IaaS, you're essentially renting hardware in a cloud datacenter. | Yes | That's how Learn describes IaaS. |

Provider: hardware, connectivity, physical security. You: OS, network config, database/storage config.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 4. `lp1m3-004`

A company runs a VM in Azure (IaaS). A new security patch is released for its Windows Server OS. Who should install it?

- **A.** Nobody, IaaS VMs need no patches
- **B.** Microsoft, automatically
- **C.** The company that runs the VM
- **D.** The VM's paired region

<details><summary>✅ Answer</summary>

**C.** The company that runs the VM

- A: IaaS VMs run a full OS that needs patching, just like on-premises.
- B: In IaaS, the OS isn't maintained by the provider.
- C: Correct. In IaaS you manage operating systems, patching and configuration.
- D: A region pair is a reliability concept, not someone who patches VMs.

IaaS: you manage the OS, including patches.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 5. `lp1m3-005`

A test team needs to copy an established configuration many times, start and stop environments quickly, and keep complete control. Which service type and scenario fits?

- **A.** SaaS: productivity applications
- **B.** SaaS: finance and expense tracking
- **C.** PaaS: analytics or business intelligence
- **D.** IaaS: testing and development

<details><summary>💡 Hint</summary>

"Complete control" narrows the service type. Then match quick start and stop to a scenario.

</details>

<details><summary>✅ Answer</summary>

**D.** IaaS: testing and development

- A: Productivity apps are ready-made SaaS. They don't give control of environments.
- B: Finance tracking is a SaaS scenario.
- C: Analytics/BI is a PaaS scenario for finding insights in data.
- D: Correct. Learn lists testing and development as an IaaS scenario: replicate configurations quickly with complete control.

Dev/test with complete control → IaaS.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 6. `lp1m3-006`

An admin moves a database server to an Azure VM. Which TWO tasks are the admin's responsibility under IaaS? (Select two.)

- **A.** Physical security of the datacenter
- **B.** Replacing failed hardware
- **C.** Network configuration
- **D.** Database and storage configuration

<details><summary>✅ Answer</summary>

**C.** Network configuration  
**D.** Database and storage configuration

- A: Physical security is maintained by the provider.
- B: Hardware is maintained by the provider.
- C: Correct. Network configuration is the customer's job in IaaS.
- D: Correct. Learn lists database and storage configuration as the customer's job in IaaS.

In IaaS you configure the OS, network, and database/storage. The provider handles hardware and physical security.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 7. `lp1m3-007`

A CTO says, “We want the most control possible, and we accept the largest operational responsibility.” Which statement about IaaS matches this?

- **A.** It has maximum flexibility and the most responsibility
- **B.** It removes the need to manage security controls
- **C.** It's the most complete model from a product view
- **D.** It has the least flexibility but the easiest setup

<details><summary>💡 Hint</summary>

Control and responsibility rise together. Which statement shows both at their highest?

</details>

<details><summary>✅ Answer</summary>

**A.** It has maximum flexibility and the most responsibility

- A: Correct. Learn: IaaS gives maximum flexibility and the largest operational responsibility.
- B: In IaaS you manage many security controls yourself.
- C: The most complete model from a product perspective is SaaS.
- D: Least flexible and easiest setup describes SaaS.

Control and responsibility go together: IaaS has the most of both.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 8. `lp1m3-008`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In IaaS, the provider maintains network connectivity to the internet. | ☐ |
| In IaaS, the customer manages many security controls. | ☐ |
| Lift-and-shift migration is a common PaaS scenario. | ☐ |
| IaaS gives the customer the smallest operational responsibility. | ☐ |

<details><summary>💡 Hint</summary>

The provider covers hardware and internet connectivity. Moving servers unchanged suits the type with the most control.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In IaaS, the provider maintains network connectivity to the internet. | Yes | Internet connectivity is listed as the provider's responsibility. |
| In IaaS, the customer manages many security controls. | Yes | Learn: you manage OS, patching, configuration and many security controls. |
| Lift-and-shift migration is a common PaaS scenario. | No | Lift-and-shift is listed as an IaaS scenario. |
| IaaS gives the customer the smallest operational responsibility. | No | IaaS gives the largest operational responsibility. |

IaaS: provider runs physical and connectivity; you run the rest, with the most responsibility.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 9. `lp1m3-009`

Match each IaaS task to who is responsible for it.

Choices: **Cloud provider** · **Customer**

- Configuring the database and storage for the app
- Keeping the datacenter hardware running
- Installing and configuring the operating system
- Providing the connection to the internet

<details><summary>💡 Hint</summary>

Hardware and the building belong to one side. The operating system and everything above it belong to the other.

</details>

<details><summary>✅ Answer</summary>

- Configuring the database and storage for the app → **Customer**. Database and storage configuration is the customer's in IaaS.
- Keeping the datacenter hardware running → **Cloud provider**. Hardware is maintained by the provider.
- Installing and configuring the operating system → **Customer**. OS installation, configuration and maintenance are the customer's.
- Providing the connection to the internet → **Cloud provider**. Network connectivity to the internet is the provider's.

IaaS split: provider = hardware, internet connectivity, physical security; customer = everything else.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 10. `lp1m3-010`

A retailer wants to move 40 on-premises servers before its datacenter lease ends in two months. There's no time to rewrite the apps. Which choice fits best?

- **A.** Rewrite the apps for a PaaS development framework first
- **B.** Keep the servers and extend the datacenter lease
- **C.** Lift-and-shift the servers to IaaS
- **D.** Replace every app with SaaS products

<details><summary>💡 Hint</summary>

Two months and no time to rewrite. Which option moves the servers as they are?

</details>

<details><summary>✅ Answer</summary>

**C.** Lift-and-shift the servers to IaaS

- A: Rewriting 40 apps in two months isn't realistic, and the company has no time to rewrite.
- B: Extending the lease doesn't move anything to the cloud.
- C: Correct. Lift-and-shift sets up cloud resources similar to on-premises and moves workloads as they are.
- D: Replacing every app may not be possible, and it isn't a migration of the existing servers.

Tight deadline + no rewrite = lift-and-shift to IaaS.

📘 Source: [Describe Infrastructure as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/2-describe-infrastructure-service)

</details>

## 11. `lp1m3-011`

An architect wants something between renting datacenter space and paying for a complete, deployed solution. Which service type does Learn describe as this middle ground?

- **A.** PaaS
- **B.** IaaS
- **C.** SaaS
- **D.** On-premises

<details><summary>💡 Hint</summary>

It's the middle ground: more done for you than renting infrastructure, less finished than a ready-made app.

</details>

<details><summary>✅ Answer</summary>

**A.** PaaS

- A: Correct. PaaS sits between IaaS and SaaS.
- B: IaaS is renting datacenter space, one end of the comparison.
- C: SaaS is the complete deployed solution, the other end.
- D: On-premises isn't a cloud service type.

PaaS = middle ground between IaaS and SaaS.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 12. `lp1m3-012`

A development team wants a complete development environment without maintaining any of the development infrastructure. Which service type fits?

- **A.** An on-premises datacenter
- **B.** IaaS
- **C.** A private hardware lease
- **D.** PaaS

<details><summary>💡 Hint</summary>

They want to write code, with the tools and platform looked after by someone else.

</details>

<details><summary>✅ Answer</summary>

**D.** PaaS

- A: On-premises means maintaining everything.
- B: IaaS means maintaining the OS and much of the stack yourself.
- C: Leasing hardware still means maintaining infrastructure.
- D: Correct. PaaS is well suited to a complete development environment without the infrastructure headache.

Complete dev environment, no infrastructure to maintain → PaaS.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 13. `lp1m3-013`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In PaaS, the provider maintains the operating systems and middleware. | ☐ |
| In PaaS, you handle licensing and patching for the database engine. | ☐ |
| In PaaS, you focus on your application code, data and access controls. | ☐ |

<details><summary>💡 Hint</summary>

The platform includes the OS, middleware and database licensing. Who maintains a platform service?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In PaaS, the provider maintains the operating systems and middleware. | Yes | Learn lists OS, middleware, development tools and analytics services as the provider's. |
| In PaaS, you handle licensing and patching for the database engine. | No | Learn: you don't have to worry about licensing or patching for OSs and databases. |
| In PaaS, you focus on your application code, data and access controls. | Yes | That's Learn's description of the customer's focus. |

PaaS: provider runs the platform; you bring code, data and access controls.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 14. `lp1m3-014`

A business team wants hosted tools to mine sales data, find patterns and predict outcomes. Which PaaS scenario is this?

- **A.** Email and messaging
- **B.** Testing and development with complete control
- **C.** Lift-and-shift migration
- **D.** Analytics or business intelligence

<details><summary>💡 Hint</summary>

Mining data and predicting outcomes: what kind of work is that?

</details>

<details><summary>✅ Answer</summary>

**D.** Analytics or business intelligence

- A: Email and messaging is a SaaS scenario.
- B: Dev/test with complete control is an IaaS scenario.
- C: Lift-and-shift is an IaaS scenario.
- D: Correct. PaaS analytics/BI tools let teams analyze and mine data, find insights and predict outcomes.

Analytics or BI is one of the two PaaS scenarios in Learn.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 15. `lp1m3-015`

Developers build an app on PaaS. The app gets scalability, high availability and multitenant capability without the team writing code for them. Why?

- **A.** The provider writes the team's business logic for it
- **B.** The team scaled its VMs vertically for the launch
- **C.** PaaS apps are built without application code
- **D.** The PaaS framework includes these features

<details><summary>✅ Answer</summary>

**D.** The PaaS framework includes these features

- A: The team still owns its application code and logic.
- B: There are no VMs for the team to scale in this scenario. The platform provides it.
- C: You still write your application code in PaaS.
- D: Correct. Learn: in a PaaS development framework, scalability, HA and multitenancy are included, which reduces coding.

PaaS frameworks include built-in cloud features, so developers write less code.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 16. `lp1m3-016`

A company moves its web app from IaaS VMs to a PaaS service. Which TWO tasks does it STOP doing? (Select two.)

- **A.** Licensing and patching the database engine
- **B.** Writing the application code
- **C.** Patching the operating system
- **D.** Managing access to the app's data

<details><summary>✅ Answer</summary>

**A.** Licensing and patching the database engine  
**C.** Patching the operating system

- A: Correct. Learn: in PaaS you don't worry about licensing or patching for OSs and databases.
- B: Application code stays with the customer.
- C: Correct. The provider maintains the OS in PaaS.
- D: Access controls stay with the customer in PaaS.

Moving to PaaS drops OS and database licensing/patching; code, data and access stay with you.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 17. `lp1m3-017`

In a PaaS deployment, a security review finds that some networking and application security settings are configured by both the provider and the customer. Is that expected?

- **A.** Yes, but just in a private cloud
- **B.** No, the customer controls all networking
- **C.** No, the provider controls all security
- **D.** Yes, some settings can be shared

<details><summary>💡 Hint</summary>

In the responsibility model, PaaS has rows that belong to both sides.

</details>

<details><summary>✅ Answer</summary>

**D.** Yes, some settings can be shared

- A: Learn doesn't tie shared settings to a private cloud.
- B: The provider handles infrastructure and connectivity, so the customer doesn't control all networking.
- C: Learn says some settings are shared, so the provider doesn't control all security.
- D: Correct. Learn: depending on service configuration, some networking and application security settings are shared.

PaaS: some networking and app security settings are shared, depending on configuration.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 18. `lp1m3-018`

Match each scenario to the service type Learn associates it with.

Choices: **IaaS** · **PaaS** · **SaaS**

- Developers customize cloud apps using built-in software components
- Move workloads as-is from an on-premises datacenter
- Mine data to find patterns and predict outcomes
- Use a ready-made email service
- Replicate test environments quickly with complete control

<details><summary>💡 Hint</summary>

Full control of servers, a place to build, or a finished app? Sort each scenario into one of the three.

</details>

<details><summary>✅ Answer</summary>

- Developers customize cloud apps using built-in software components → **PaaS**. A development framework is a PaaS scenario.
- Move workloads as-is from an on-premises datacenter → **IaaS**. Lift-and-shift is an IaaS scenario.
- Mine data to find patterns and predict outcomes → **PaaS**. Analytics or BI is a PaaS scenario.
- Use a ready-made email service → **SaaS**. Email and messaging is a SaaS scenario.
- Replicate test environments quickly with complete control → **IaaS**. Testing and development is an IaaS scenario.

IaaS: lift-and-shift, dev/test. PaaS: dev framework, analytics/BI. SaaS: email, productivity, finance.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 19. `lp1m3-019`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| PaaS includes development tools and analytics services maintained by the provider. | ☐ |
| In PaaS, customers manage the middleware. | ☐ |
| Moving from IaaS to PaaS reduces the coding developers must do for scalability. | ☐ |
| PaaS is the most complete cloud service model from a product perspective. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| PaaS includes development tools and analytics services maintained by the provider. | Yes | Learn lists development tools and analytics services as provider-maintained. |
| In PaaS, customers manage the middleware. | No | Middleware is maintained by the provider in PaaS. |
| Moving from IaaS to PaaS reduces the coding developers must do for scalability. | Yes | Built-in scalability, HA and multitenancy reduce coding. |
| PaaS is the most complete cloud service model from a product perspective. | No | That's SaaS. |

Provider runs the platform (OS, middleware, tools); SaaS is the most complete product.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 20. `lp1m3-020`

A startup's three developers spend half their time patching servers and renewing database licenses instead of building features. Which change from this module addresses this?

- **A.** Add another region
- **B.** Move from IaaS to PaaS
- **C.** Move from PaaS to IaaS
- **D.** Buy larger VMs

<details><summary>💡 Hint</summary>

The pain is patching and licensing. Which service type moves those jobs to the provider?

</details>

<details><summary>✅ Answer</summary>

**B.** Move from IaaS to PaaS

- A: More regions add reliability, not less maintenance.
- B: Correct. In PaaS the provider handles OS and database licensing and patching, so developers focus on code.
- C: Moving to IaaS adds more patching and maintenance work.
- D: VM size doesn't change who patches and licenses.

PaaS frees developers from infrastructure maintenance and licensing.

📘 Source: [Describe Platform as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/3-describe-platform-service)

</details>

## 21. `lp1m3-021`

A company signs up for a ready-made online email service for its staff. Which cloud service type is this?

- **A.** Private cloud
- **B.** IaaS
- **C.** PaaS
- **D.** SaaS

<details><summary>✅ Answer</summary>

**D.** SaaS

- A: Private cloud is a deployment model, not a service type.
- B: IaaS would mean renting VMs and building the email system yourself.
- C: PaaS would mean building your own email app on a platform.
- D: Correct. Email is a classic SaaS example: you use a fully developed application.

Email, messaging, productivity and finance apps are typical SaaS.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 22. `lp1m3-022`

A non-technical small business wants the easiest cloud option to get running, with the least technical knowledge needed. Which service type fits?

- **A.** IaaS
- **B.** SaaS
- **C.** Hybrid
- **D.** PaaS

<details><summary>💡 Hint</summary>

Least technical knowledge means the most finished product.

</details>

<details><summary>✅ Answer</summary>

**B.** SaaS

- A: IaaS needs the most technical work.
- B: Correct. SaaS is the easiest to get up and running and needs the least technical expertise.
- C: Hybrid is a deployment model, not a service type.
- D: PaaS still needs developers to build apps.

SaaS: least flexible, but easiest and least expertise needed.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 23. `lp1m3-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| SaaS is the most complete cloud service model from a product perspective. | ☐ |
| SaaS is the most flexible cloud service type. | ☐ |
| Finance and expense tracking is a common SaaS scenario. | ☐ |

<details><summary>💡 Hint</summary>

Complete and flexible are opposites here. The most finished product is the hardest to reshape.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| SaaS is the most complete cloud service model from a product perspective. | Yes | Learn describes SaaS this way. |
| SaaS is the most flexible cloud service type. | No | SaaS may be the least flexible. IaaS is the most flexible. |
| Finance and expense tracking is a common SaaS scenario. | Yes | Learn lists finance and expense tracking as a SaaS scenario. |

SaaS = complete product, least flexible, common for email, productivity and finance.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 24. `lp1m3-024`

A team uses a SaaS collaboration platform. Which task stays with the team rather than the provider?

- **A.** User onboarding and access controls
- **B.** Patching the infrastructure
- **C.** Applying application updates
- **D.** Keeping the service available

<details><summary>💡 Hint</summary>

The provider keeps the app updated and running. Who decides which colleagues get in?

</details>

<details><summary>✅ Answer</summary>

**A.** User onboarding and access controls

- A: Correct. Learn's example: the team focuses on user onboarding, access controls and data governance.
- B: Infrastructure patching is handled by the provider.
- C: Application updates are handled by the provider in SaaS.
- D: Availability is the provider's responsibility in SaaS.

In SaaS you manage data, identity and access, and device access. The provider runs the rest.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 25. `lp1m3-025`

In SaaS, which THREE areas does Learn say the customer primarily manages? (Select three.)

- **A.** Identity and access settings
- **B.** Device access posture
- **C.** Their data
- **D.** Infrastructure patching
- **E.** Application maintenance

<details><summary>💡 Hint</summary>

The provider runs the app and its infrastructure. The three answers are about your information, people and equipment.

</details>

<details><summary>✅ Answer</summary>

**A.** Identity and access settings  
**B.** Device access posture  
**C.** Their data

- A: Correct. Identity and access settings are the customer's.
- B: Correct. Device access posture is the customer's.
- C: Correct. Data is always the customer's.
- D: Infrastructure patching is the provider's job.
- E: Application maintenance is the provider's job in SaaS.

SaaS customer focus: data, identity and access, device access posture.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 26. `lp1m3-026`

A CIO wants the lowest operational overhead possible for a new expense-tracking system and doesn't need customization. Which service type fits?

- **A.** SaaS
- **B.** PaaS
- **C.** Lift-and-shift
- **D.** IaaS

<details><summary>✅ Answer</summary>

**A.** SaaS

- A: Correct. SaaS has the lowest operational overhead, and finance/expense tracking is a SaaS scenario.
- B: PaaS still means building and running your own app.
- C: Lift-and-shift is an IaaS migration scenario.
- D: IaaS has the largest operational responsibility.

Lowest overhead + standard app → SaaS.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 27. `lp1m3-027`

Match each SaaS responsibility to who owns it.

Choices: **Provider** · **Customer**

- Rolling out a new version of the application
- Deciding which employees can access the app
- Keeping the service highly available
- Governing the data stored in the app

<details><summary>✅ Answer</summary>

- Rolling out a new version of the application → **Provider**. Application updates are the provider's in SaaS.
- Deciding which employees can access the app → **Customer**. Identity and access settings are the customer's.
- Keeping the service highly available → **Provider**. Availability is handled by the provider.
- Governing the data stored in the app → **Customer**. Data governance is the customer's.

SaaS: provider = infrastructure, platform, app updates, availability; customer = data, identity, devices.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 28. `lp1m3-028`

A company wants a messaging app that matches its unusual internal workflow exactly, including changes to the app's code. What's the trade-off if it chooses SaaS?

- **A.** Deep customization may not be possible
- **B.** The company would have to patch the SaaS servers
- **C.** SaaS has the highest operational overhead of the three
- **D.** SaaS needs the most technical expertise of any type

<details><summary>💡 Hint</summary>

You're using someone else's finished product. Can you change how it was built?

</details>

<details><summary>✅ Answer</summary>

**A.** Deep customization may not be possible

- A: Correct. SaaS may be the least flexible model. You use the app as developed.
- B: In SaaS the provider handles infrastructure patching.
- C: SaaS has the lowest operational overhead.
- D: SaaS needs the least technical expertise.

SaaS trades flexibility for ease and low overhead.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 29. `lp1m3-029`

Order the service types from LEAST flexible to MOST flexible.

- IaaS
- PaaS
- SaaS

<details><summary>💡 Hint</summary>

Flexibility follows control: start with the finished app and end with the one where you manage the OS.

</details>

<details><summary>✅ Answer</summary>

1. SaaS
2. PaaS
3. IaaS

SaaS may be the least flexible, PaaS sits in the middle, and IaaS is the most flexible.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

## 30. `lp1m3-030`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| In SaaS, the provider handles application updates and availability. | ☐ |
| Choosing SaaS removes the customer's responsibility for data governance. | ☐ |
| SaaS requires more technical expertise to use fully than IaaS. | ☐ |
| Connectivity software is listed as a common SaaS example. | ☐ |

<details><summary>💡 Hint</summary>

Your information stays your responsibility in every type. Finished apps need the least expertise.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| In SaaS, the provider handles application updates and availability. | Yes | Learn's example lists these as provider tasks. |
| Choosing SaaS removes the customer's responsibility for data governance. | No | The customer still manages data and data governance. |
| SaaS requires more technical expertise to use fully than IaaS. | No | SaaS requires the least technical knowledge. |
| Connectivity software is listed as a common SaaS example. | Yes | Learn lists email, financial software, messaging and connectivity software. |

Provider runs the app; you keep data and access; SaaS is the easiest to use.

📘 Source: [Describe Software as a Service](https://learn.microsoft.com/en-us/training/modules/describe-cloud-service-types/4-describe-software-service)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
