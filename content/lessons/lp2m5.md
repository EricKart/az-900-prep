# LP2 · M5: Describe Azure identity, access, and security

> **Learning path 2:** Describe Azure architecture and services · **Skill area 2:** Describe Azure architecture and services (35–40%) · about 47 min on Microsoft Learn  
> Study it interactively at [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900/lp-2/describe-azure-identity-access-security)

The largest module in the course. It covers who you are (Microsoft Entra ID), how you prove it, what you may do (RBAC), and how Azure protects the rest with Zero Trust, defense-in-depth, encryption and Defender for Cloud.

**In this lesson**

1. [Describe Azure directory services](#describe-azure-directory-services)
2. [Describe Azure authentication methods](#describe-azure-authentication-methods)
3. [Describe Azure external identities](#describe-azure-external-identities)
4. [Describe Azure conditional access](#describe-azure-conditional-access)
5. [Describe Azure role-based access control](#describe-azure-role-based-access-control)
6. [Describe Zero Trust model](#describe-zero-trust-model)
7. [Describe defense-in-depth](#describe-defense-in-depth)
8. [Describe encryption and key management in Azure](#describe-encryption-and-key-management-in-azure)
9. [Describe Microsoft Defender for Cloud](#describe-microsoft-defender-for-cloud)

## Describe Azure directory services

📘 Microsoft Learn: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

Microsoft Entra ID is the **cloud reception desk** that checks who you are before you enter any app. **Entra Connect** keeps the office's old visitor list (on-premises AD) in step with it. **Domain Services** gives old apps the classic domain they expect, without you running domain controllers.

```mermaid
---
title: Entra ID and your existing directory
---
flowchart LR
    A["On-premises<br/>Active Directory"] -->|"Entra Connect<br/>synchronizes identities"| E["Microsoft Entra ID<br/>cloud identity"]
    E --> S["Azure, Microsoft 365,<br/>other SaaS apps"]
    E -->|"one-way sync"| D["Entra Domain Services<br/>managed domain"]
    D --> L["Older apps that need<br/>domain join, LDAP<br/>or Kerberos"]
```

**Key facts**

- **Microsoft Entra ID** is Microsoft's **cloud-based identity and access management** service, for Microsoft cloud apps and apps you develop.
- Compared with on-premises AD: **you control the identity accounts** while **Microsoft keeps the service available globally**.
- Connected to Entra ID, Microsoft can **detect suspicious sign-in attempts at no extra cost** (unexpected locations or unknown devices). On-premises AD alone doesn't monitor sign-in behavior.
- Users: **IT administrators**, **app developers** (add SSO, use existing credentials), **users** (self-service password reset), **online service subscribers** (Microsoft 365, Azure, Dynamics CRM Online).
- Services: **authentication** (SSPR, MFA, banned password lists, smart lockout), **single sign-on**, **application management** (Application Proxy, SaaS integration, My Apps), **device management** (registration, Intune, device-based Conditional Access).
- **Microsoft Entra Connect** **synchronizes user identities** between on-premises AD and Entra ID, so users get a consistent experience (SSO, MFA, SSPR) on-premises and in the cloud.
- **Microsoft Entra Domain Services** provides managed **domain join, group policy, LDAP and Kerberos/NTLM** without deploying or maintaining domain controllers. Useful for **legacy apps** that can't use modern authentication.
- Domain Services deploys **two Windows Server domain controllers** (a replica set) in your region. Azure manages them, including backups and encryption at rest.
- Sync is **one-way from Entra ID to Domain Services**. Resources created in the managed domain **aren't synced back**.

> [!WARNING]
> **Exam traps**
>
> - Entra **Connect** = sync on-premises AD ↔ Entra ID. Entra **Domain Services** = managed domain (LDAP, Kerberos, group policy) for legacy apps.
> - Domain Services sync is **one-way**: Entra ID → managed domain.
> - Suspicious sign-in detection comes **at no extra cost** once connected to Entra ID.

## Describe Azure authentication methods

📘 Microsoft Learn: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

A password is a **house key anyone can copy**. MFA adds a **second lock** that needs your phone or fingerprint. Passwordless **throws the copyable key away** and uses your face, fingerprint or a hardware key instead.

```mermaid
---
title: From password to passwordless
---
flowchart LR
    P["Password only<br/>convenient, weak"] --> M["Password + MFA<br/>strong, less convenient"]
    M --> W["Passwordless<br/>strong and convenient"]
    W --> H["Windows Hello<br/>for Business"]
    W --> A["Microsoft<br/>Authenticator app"]
    W --> F["FIDO2<br/>security keys"]
```

**Key facts**

- Authentication establishes the identity of a **person, service or device** by requiring credentials. Methods: **passwords, SSO, MFA, passwordless**.
- Passwords alone: **low security, high convenience**. Passwordless: **high security and high convenience**.
- **SSO**: sign in once, access multiple trusted apps. Reduces password sprawl and lockout/reset overhead, and makes it easier to update or remove access. **SSO is only as secure as the initial authenticator.**
- **MFA** asks for an extra factor so a stolen password isn't enough. Factors: **something you know** (password, challenge question), **something you have** (code sent to a phone), **something you are** (fingerprint, face).
- **Microsoft Entra multifactor authentication** lets users choose an extra form of authentication, such as a **phone call or mobile app notification**.
- Passwordless replaces the password with a **trusted device plus a biometric or PIN**. Entra ID supports **Windows Hello for Business**, the **Microsoft Authenticator app**, and **FIDO2 security keys**.
- **Windows Hello for Business**: for workers with their **own designated Windows PC**. Credentials are tied to the PC, with PKI integration and built-in SSO.
- **Microsoft Authenticator**: turns an iOS or Android phone into a sign-in factor. Match a number on screen, confirm with biometric or PIN.
- **FIDO2 security keys**: open standard on **WebAuthn**. **Unphishable** hardware (USB, Bluetooth or NFC) that authenticates without a username or password.

| Method | Security | Convenience |
|---|---|---|
| Password only | Low | High |
| Multifactor authentication | High | Lower (extra step) |
| Passwordless | High | High |

> [!WARNING]
> **Exam traps**
>
> - SSO is **only as secure as the first sign-in**. Pair it with MFA.
> - Know / have / are: **password** / **phone code** / **fingerprint or face**.
> - Windows Hello for Business = **own designated PC**. FIDO2 = **hardware key**, unphishable.

## Describe Azure external identities

📘 Microsoft Learn: [Describe Azure external identities](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/4-external-identities)

External identities are **visitor badges**. Partners sign in with **their own** company or social account; you decide which rooms (apps) the badge opens, and you review badges regularly.

```mermaid
---
title: Which external identity option?
---
flowchart TD
    Q{"Who is the outsider?"}
    Q -->|"Partner working<br/>in your apps"| B["B2B collaboration<br/>a guest user in your directory"]
    Q -->|"Another Entra organization,<br/>in Teams shared channels"| D["B2B direct connect<br/>mutual trust, not in<br/>your directory"]
    Q -->|"Customers of an app<br/>you publish"| C["External ID for customers"]
```

**Key facts**

- An **external identity** is a person, device or service **outside your tenant**. **Microsoft Entra External ID** covers secure interaction with users beyond your tenant.
- Partners, suppliers, vendors and contractors use their **existing credentials**, while your team **enforces access policies**. No separate local credentials per guest.
- External users can bring **work accounts, government-issued digital identities, or social identities** such as Google or Facebook.
- The **external identity provider manages authentication**; **you manage authorization** to your apps.
- **B2B collaboration**: external users sign in with their preferred identity to your Microsoft or other internal apps. They're represented in your directory, **typically as guest users**.
- **B2B direct connect**: a **mutual, two-way trust** with another Entra tenant. Currently supports **Teams shared channels**. These users **aren't represented in your directory**.
- **Microsoft Entra External ID for customers** (formerly Azure AD B2C): publish SaaS or custom apps (not Microsoft apps) to **consumers and customers**.
- **Access reviews**: guests or a decision maker recertify (attest) guests' access, and you remove access for guests who no longer need it.

> [!WARNING]
> **Exam traps**
>
> - B2B collaboration users appear as **guests** in your directory. B2B direct connect users **don't**.
> - Direct connect currently = **Teams shared channels**.
> - Consumers/customers of your app → **External ID for customers** (formerly Azure AD B2C).
> - The external provider **authenticates**; you **authorize**.

## Describe Azure conditional access

📘 Microsoft Learn: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

Conditional Access is a **smart security guard**. It looks at **who** you are, **where** you are and **what device** you're on, then decides: walk in, show extra ID (MFA), or no entry.

```mermaid
---
title: How Conditional Access decides
---
flowchart LR
    S["Signals<br/>who, where,<br/>which device"] --> D{"Decision"}
    D -->|"Nothing unusual"| A["Allow"]
    D -->|"Unusual or sensitive"| M["Allow after MFA"]
    D -->|"Untrusted source"| B["Block"]
```

**Key facts**

- Conditional Access is a tool **Microsoft Entra ID** uses to **allow or deny access** based on **identity signals**: who the user is, where they are, and what device they use.
- It helps admins **empower users to be productive anywhere** and **protect critical assets**.
- It gives a more **granular MFA experience**: no second factor from a known location; a second factor when signals are unusual.
- Flow: **signals → decision → enforcement** (allow, require MFA, or block).
- Use it to: **require MFA** depending on role, location or network (for example for admins); require **approved client apps**; require **managed devices** (meet your security and compliance standards); **block untrusted sources** such as unknown locations.

> [!WARNING]
> **Exam traps**
>
> - Conditional Access is part of **Microsoft Entra ID**. It works on **sign-in signals**, not on resource settings (that's Azure Policy).
> - Outcome isn't just allow/deny: it can **require MFA**.
> - Signals: **user (role), location, device, application**.

## Describe Azure role-based access control

📘 Microsoft Learn: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

RBAC is a **key ring by job title**. Instead of cutting keys for each person, you give the Engineers ring to whoever joins Engineering, and they open exactly the doors on that ring, in the building (scope) you chose.

```mermaid
---
title: The three parts of a role assignment
---
flowchart LR
    W["WHO<br/>user, group, service<br/>principal, managed identity"] --> R["WHAT<br/>role: Reader, Contributor,<br/>Owner or custom"]
    R --> S["WHERE<br/>scope"]
    S --> M["Management group"]
    M -->|"inherited"| U["Subscription"]
    U -->|"inherited"| G["Resource group"]
    G -->|"inherited"| X["Resource"]
```

**Key facts**

- **Least privilege**: grant access only up to the level needed for a task (read access to one blob, not write, not other blobs).
- Azure RBAC provides **built-in roles** and lets you **define your own**. Assign individuals or groups to roles and they get the role's permissions.
- Add a new engineer to the engineers group and they get the same access. Point RBAC at new resources and the group gets access to them too.
- RBAC is applied to a **scope**: a **management group**, a **subscription**, a **resource group** or a **single resource**.
- RBAC is **hierarchical**: access granted at a parent scope is **inherited** by all child scopes. Owner at a management group → manage everything in its subscriptions. Reader at a subscription → view every resource group and resource in it.
- RBAC is enforced on actions that pass through **Azure Resource Manager** (portal, Cloud Shell, PowerShell, CLI).
- RBAC **doesn't enforce permissions at the application or data level**. Application security is handled by your application.
- RBAC uses an **allow model**: read from one assignment plus write from another = **read and write**.

> [!WARNING]
> **Exam traps**
>
> - Scopes: **management group → subscription → resource group → resource**. Permissions **inherit downward**.
> - Allow model: permissions from several roles **add up**.
> - RBAC protects **Azure management actions** through Resource Manager, not data inside your app.
> - RBAC is about **who can do what**. Policy is about **what settings are allowed**.

## Describe Zero Trust model

📘 Microsoft Learn: [Describe Zero Trust model](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/7-describe-zero-trust-model)

Old security was a **castle with a moat**: once inside, you were trusted. Zero Trust is an **airport**: everyone is checked at every gate, no matter where they came from.

```mermaid
---
title: Zero Trust on every request
---
flowchart LR
    R["Request arrives<br/>inside or outside<br/>the network"] --> V["Verify explicitly<br/>check all data points"]
    V --> L["Use least privilege<br/>just enough, just in time"]
    L --> A["Assume breach<br/>segment, encrypt, monitor"]
    A --> O["Access to one resource,<br/>not the whole network"]
```

**Key facts**

- Zero Trust **assumes the worst case**: it **assumes breach** and verifies each request as though it came from an uncontrolled network.
- Principles: **Verify explicitly** (authenticate and authorize on all available data points); **Use least privilege access** (JIT/JEA, risk-based adaptive policies, data protection); **Assume breach** (limit impact, segment access, verify end-to-end encryption, use analytics).
- Traditional **perimeter-based** networks assumed the inside was safe. Zero Trust **requires everyone to authenticate** and grants access based on **authentication, not location**.
- Example: sign-in from an unmanaged device on a public network → evaluate identity, device state and risk; allow low-risk apps, **require MFA** for sensitive ones, or **block** if risk is too high.
- Zero Trust decisions are **continuous and context-aware**, not based only on where the request comes from.

> [!WARNING]
> **Exam traps**
>
> - Three principles: **verify explicitly**, **least privilege**, **assume breach**.
> - Zero Trust doesn't trust the **internal network** either.
> - JIT/JEA = **Just-In-Time / Just-Enough-Access** (least privilege).

## Describe defense-in-depth

📘 Microsoft Learn: [Describe defense-in-depth](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/8-describe-defense-depth)

Defense-in-depth is an **onion**: data in the middle, wrapped in seven layers. An attacker who peels one layer meets the next, and every layer slows them down and sets off alarms.

<!-- widget: DefenseLayers -->

```mermaid
---
title: Seven layers around the data
---
flowchart LR
    P["Physical security"] --> I["Identity and access"]
    I --> E["Perimeter"]
    E --> N["Network"]
    N --> C["Compute"]
    C --> A["Application"]
    A --> D["Data"]
```

**Key facts**

- Goal: protect information and prevent it being stolen. A series of mechanisms **slows the advance** of an attack.
- Layers (outside → inside): **Physical security → Identity and access → Perimeter → Network → Compute → Application → Data**.
- If one layer is breached, the next is already in place. No reliance on a single layer; it slows attacks and gives alert information.
- **Physical**: protect buildings and hardware (first line of defense).
- **Identity and access**: control access to infrastructure and change control; use **SSO and MFA**; **audit events and changes**.
- **Perimeter**: **DDoS protection** and **perimeter firewalls**.
- **Network**: limit communication between resources, **deny by default**, restrict inbound internet and limit outbound, secure on-premises connectivity.
- **Compute**: secure access to VMs, **endpoint protection**, keep systems **patched**.
- **Application**: free of vulnerabilities, store secrets in **Azure Key Vault**, security as a design requirement.
- **Data**: control access to data; **encryption at rest and in transit**. Attackers usually want data in databases, VM disks, SaaS apps and cloud storage.

> [!WARNING]
> **Exam traps**
>
> - Order: **Physical, Identity & access, Perimeter, Network, Compute, Application, Data**.
> - **DDoS** belongs to the **perimeter** layer. **Deny by default** belongs to the **network** layer.
> - Secrets in Key Vault = **application** layer.

## Describe encryption and key management in Azure

📘 Microsoft Learn: [Describe encryption and key management in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9a-describe-encryption-key-management)

Encryption puts data in a **locked box**, both when it sits on the shelf (at rest) and when it's in the van (in transit). **Key Vault** is the **bank safe for the keys**, so they're never taped to the box (hard-coded in your app).

```mermaid
---
title: Two kinds of encryption, one place for keys
---
flowchart LR
    U["User or app"] -->|"In transit<br/>protected while moving"| S["Azure service"]
    S -->|"At rest<br/>protected while stored"| D["Database, disk,<br/>storage account"]
    K["Azure Key Vault<br/>secrets, keys, certificates"] --> A["Controls who can use them,<br/>rotates and audits"]
    A --> S
```

**Key facts**

- Encryption protects **confidentiality** by making data unreadable to unauthorized users.
- **Encryption at rest** protects stored data (databases, disks, storage accounts). **Encryption in transit** protects data moving between services, apps and users. A strong posture includes **both**.
- **Azure Key Vault** securely stores and controls access to **secrets** (connection strings, passwords), **encryption keys** and **certificates**.
- Key Vault **centralizes** secret and key management instead of storing them in code or configuration files.
- Key management helps you **control access** to keys, **rotate** keys, and **audit** usage. You can **separate duties** (who can view, use and rotate keys).
- Set **rotation policies and alerts** before keys expire to avoid disruption.
- Apps can fetch secrets at runtime using **managed identities**, reducing hard-coded credentials.
- Key Vault is the **primary Azure service for secure key and secret storage**.

> [!WARNING]
> **Exam traps**
>
> - At rest = **stored**. In transit = **moving**.
> - Key Vault stores **secrets, keys and certificates**.
> - Managed identities + Key Vault = **no hard-coded credentials**.

## Describe Microsoft Defender for Cloud

📘 Microsoft Learn: [Describe Microsoft Defender for Cloud](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9-describe-microsoft-defender-for-cloud)

Defender for Cloud is a **security inspector plus alarm system**. It checks your setup and gives you a score with a fix list, and it raises the alarm when someone actually breaks in, across Azure, your own servers and other clouds.

```mermaid
---
title: Assess, secure, defend
---
flowchart LR
    A["Continuously assess<br/>find weak spots"] --> S["Secure<br/>harden, raise the<br/>secure score"]
    S --> D["Defend<br/>detect and respond<br/>to threats"]
    D --> A
    X["Azure, on-premises,<br/>AWS and GCP"] --> A
    D --> L["Security alerts<br/>can start a logic app"]
```

**Key facts**

- A **security posture management and threat protection** service for **cloud, on-premises, hybrid and multicloud** resources, with recommendations and alerts.
- It's **Azure-native**: many Azure services are monitored without extra deployment. **Azure Arc** extends Defender plans to non-Azure machines; **CSPM** can assess multicloud resources **agentlessly**.
- Azure protections: **PaaS services** (App Service, Azure SQL, Storage), **data services**, and **networks** (just-in-time VM access, restrictive port policies).
- Other clouds: **AWS and GCP**. For AWS: CSPM recommendations, Defender for Containers on **EKS**, Defender for Servers on **EC2**.
- Three needs: **Continuously assess** (know your posture, vulnerabilities), **Secure** (harden with the **Microsoft cloud security benchmark**), **Defend** (detect and resolve threats).
- Secure builds on **Azure Policy**. Recommendations are grouped into security controls and produce a **secure score**.
- **Security alerts** describe affected resources, suggest remediation, and can trigger a **logic app**. **Kill-chain analysis** correlates related alerts.
- **Advanced threat protection**: just-in-time VM access, adaptive application controls.

> [!WARNING]
> **Exam traps**
>
> - Assess, **Secure**, Defend. Secure score comes from **grouped recommendations**.
> - On-premises machines: deploy **Azure Arc** and enable enhanced security features.
> - Covers **AWS and GCP**, not only Azure.

## Check yourself

- **Practice questions:** [lp2m5 on GitHub](../../practice/lp2m5.md), or [on the site](https://aryantripathi.dev/az-900/lp-2/describe-azure-identity-access-security/practice) with hints and saved progress
- **Cheat sheet:** [Learning path 2](../cheatsheets/lp2.md)
- **Hands-on lab:** [lp2-storage](../../labs/lp2-storage/README.md)

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Written from the public Microsoft Learn course AZ-900T00. Not affiliated with Microsoft.
