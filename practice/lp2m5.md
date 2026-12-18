# Practice: LP2 · M5 Describe Azure identity, access, and security

> 48 questions · try each one before opening the hint, then the answer · [lesson](../content/lessons/lp2m5.md) · [interactive version](https://aryantripathi.dev/az-900/lp-2/describe-azure-identity-access-security)

## 1. `lp2m5-001`

A company wants users to have the same identities on-premises and in the cloud, without maintaining two separate identity sets. Which tool synchronizes identities between on-premises Active Directory and Microsoft Entra ID?

- **A.** Microsoft Defender for Cloud
- **B.** Microsoft Entra Connect
- **C.** Azure Key Vault
- **D.** Microsoft Entra Domain Services

<details><summary>💡 Hint</summary>

You need the tool that links on-premises AD with the cloud directory, not a directory service itself.

</details>

<details><summary>✅ Answer</summary>

**B.** Microsoft Entra Connect

- A: Defender for Cloud manages security posture.
- B: Correct. Entra Connect synchronizes user identities between on-premises AD and Entra ID.
- C: Key Vault stores secrets, keys and certificates.
- D: Domain Services provides a managed domain. It doesn't sync from on-premises AD by itself.

Sync on-premises AD with Entra ID → Entra Connect.

📘 Source: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

</details>

## 2. `lp2m5-002`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Microsoft Entra ID is a cloud-based identity and access management service. | ☐ |
| Users can reset their own passwords with Microsoft Entra ID. | ☐ |
| On-premises Active Directory alone monitors sign-in behavior for suspicious attempts. | ☐ |

<details><summary>💡 Hint</summary>

Monitoring sign-ins for suspicious behavior is something the cloud service adds.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Microsoft Entra ID is a cloud-based identity and access management service. | Yes | That's Learn's definition. |
| Users can reset their own passwords with Microsoft Entra ID. | Yes | Self-service password reset is listed for users. |
| On-premises Active Directory alone monitors sign-in behavior for suspicious attempts. | No | On its own, on-premises AD doesn't monitor sign-in behavior. Connecting to Entra ID enables detection. |

Entra ID: cloud IAM, SSPR, and sign-in risk detection when connected.

📘 Source: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

</details>

## 3. `lp2m5-003`

A legacy app needs LDAP and Kerberos authentication, and the company is moving it to Azure. It doesn't want to deploy or patch domain controllers. Which service fits?

- **A.** Microsoft Entra Connect
- **B.** Microsoft Entra External ID
- **C.** Azure Virtual Desktop
- **D.** Microsoft Entra Domain Services

<details><summary>💡 Hint</summary>

LDAP and Kerberos with no domain controllers to patch. Look for a managed domain.

</details>

<details><summary>✅ Answer</summary>

**D.** Microsoft Entra Domain Services

- A: Entra Connect syncs identities. It doesn't provide LDAP or Kerberos.
- B: External ID is for users outside your tenant.
- C: AVD delivers desktops.
- D: Correct. Domain Services provides managed domain join, group policy, LDAP and Kerberos/NTLM without managing DCs.

Legacy apps needing classic domain features → Entra Domain Services.

📘 Source: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

</details>

## 4. `lp2m5-004`

An admin creates a user account directly in the Entra Domain Services managed domain. Will it appear in Microsoft Entra ID?

- **A.** No, because managed domains can't contain users
- **B.** No. Sync is one-way from Entra ID to the managed domain
- **C.** Yes, after Entra Connect runs
- **D.** Yes. Sync is two-way

<details><summary>💡 Hint</summary>

Which way does information flow between the cloud directory and the managed domain?

</details>

<details><summary>✅ Answer</summary>

**B.** No. Sync is one-way from Entra ID to the managed domain

- A: Managed domains can hold resources; they just don't sync back.
- B: Correct. Resources created directly in the managed domain aren't synchronized back to Entra ID.
- C: Entra Connect syncs on-premises AD with Entra ID, not the managed domain back to Entra ID.
- D: The managed domain syncs one-way from Entra ID.

Entra ID → Domain Services, one direction only.

📘 Source: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

</details>

## 5. `lp2m5-005`

A company is reviewing what Microsoft Entra ID provides. Which TWO capabilities does Learn list? (Select two.)

- **A.** Application management (My Apps)
- **B.** Virtual network peering across regions
- **C.** Blob storage access tiers for files
- **D.** Device management and registration

<details><summary>✅ Answer</summary>

**A.** Application management (My Apps)  
**D.** Device management and registration

- A: Correct. Application management includes Application Proxy, SaaS app integration and My Apps.
- B: Peering is a networking feature.
- C: Access tiers are a Blob storage feature.
- D: Correct. Entra ID supports device registration and management and device-based Conditional Access.

Entra ID: authentication, SSO, application management, device management.

📘 Source: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

</details>

## 6. `lp2m5-006`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Entra Domain Services deploys two Windows Server domain controllers, known as a replica set. | ☐ |
| With Entra Domain Services, the customer patches and backs up the domain controllers. | ☐ |
| Users can sign in to the managed domain with their existing Entra credentials. | ☐ |
| Microsoft 365 subscribers use a different identity service than Microsoft Entra ID. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Entra Domain Services deploys two Windows Server domain controllers, known as a replica set. | Yes | Learn describes the replica set this way. |
| With Entra Domain Services, the customer patches and backs up the domain controllers. | No | Azure handles the DCs, including backups and encryption at rest. |
| Users can sign in to the managed domain with their existing Entra credentials. | Yes | Domain Services integrates with your Entra tenant. |
| Microsoft 365 subscribers use a different identity service than Microsoft Entra ID. | No | Microsoft 365, Azure and Dynamics CRM Online subscribers already use Entra ID. |

Two managed DCs, existing credentials, and Entra ID behind Microsoft's online services.

📘 Source: [Describe Azure directory services](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/2-directory-services)

</details>

## 7. `lp2m5-007`

During sign-in, a user enters a password and then approves a notification on their phone. Which factor category is the phone notification?

- **A.** Something the user wants
- **B.** Something the user has
- **C.** Something the user knows
- **D.** Something the user is

<details><summary>💡 Hint</summary>

The password is in their head. The phone is in their hand.

</details>

<details><summary>✅ Answer</summary>

**B.** Something the user has

- A: There's no such factor category.
- B: Correct. A code or notification on a mobile phone is something the user has.
- C: Something you know is a password or challenge question.
- D: Something you are is biometric, such as a fingerprint.

Know = password; have = phone; are = biometric.

📘 Source: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

</details>

## 8. `lp2m5-008`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Single sign-on lets a user sign in once and access multiple trusted applications. | ☐ |
| Passwordless authentication provides high security and high convenience. | ☐ |
| A fingerprint is an example of something the user knows. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Single sign-on lets a user sign in once and access multiple trusted applications. | Yes | That's the definition of SSO. |
| Passwordless authentication provides high security and high convenience. | Yes | Learn's diagram places passwordless high on both. |
| A fingerprint is an example of something the user knows. | No | A fingerprint is something the user is. |

SSO = one sign-in; passwordless = secure + convenient; biometrics = something you are.

📘 Source: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

</details>

## 9. `lp2m5-009`

A company enables SSO for 30 apps. A security architect warns about one weakness. What is it?

- **A.** SSO is only as secure as the initial authenticator
- **B.** SSO can't be used with cloud apps
- **C.** SSO makes it harder to remove access when someone leaves
- **D.** SSO stores a separate password for each app

<details><summary>✅ Answer</summary>

**A.** SSO is only as secure as the initial authenticator

- A: Correct. Learn: SSO is only as secure as the initial authenticator, because later connections rely on it.
- B: SSO works with trusted cloud apps.
- C: SSO makes lifecycle management easier, because access is tied to one identity.
- D: SSO reduces password sprawl rather than storing a password per app.

Strengthen the first sign-in (for example with MFA) when using SSO.

📘 Source: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

</details>

## 10. `lp2m5-010`

An information worker has their own designated Windows PC and wants passwordless sign-in tied to that PC, with SSO to cloud and on-premises resources. Which option fits?

- **A.** A FIDO2 security key on a keyring
- **B.** Security questions at each sign-in
- **C.** Windows Hello for Business
- **D.** A password plus an SMS code

<details><summary>💡 Hint</summary>

The PC belongs to one person and the sign-in is tied to it. Which option is built into Windows?

</details>

<details><summary>✅ Answer</summary>

**C.** Windows Hello for Business

- A: A FIDO2 key also works, but Windows Hello for Business is Learn's fit for a designated personal PC.
- B: Security questions are something you know, not passwordless.
- C: Correct. Windows Hello for Business suits workers with their own designated Windows PC; credentials are tied to that PC, with PKI integration and SSO.
- D: Password plus SMS still uses a password.

Own designated Windows PC → Windows Hello for Business.

📘 Source: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

</details>

## 11. `lp2m5-011`

A company's staff keep falling for phishing pages that steal passwords. It wants a hardware-based method that has no password to expose. Which option fits?

- **A.** FIDO2 security keys
- **B.** Longer passwords
- **C.** Single sign-on with passwords
- **D.** Security questions

<details><summary>💡 Hint</summary>

Phishing needs a password to steal. Which option is a physical device that removes the password?

</details>

<details><summary>✅ Answer</summary>

**A.** FIDO2 security keys

- A: Correct. FIDO2 keys are unphishable hardware that authenticate without a username or password.
- B: Longer passwords can still be phished.
- C: SSO with passwords still relies on a password that can be phished.
- D: Security questions are another thing that can be phished.

Unphishable hardware, no password → FIDO2 security keys.

📘 Source: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

</details>

## 12. `lp2m5-012`

Match each passwordless method to its description.

Choices: **Windows Hello for Business** · **Microsoft Authenticator app** · **FIDO2 security keys**

- Match a number on screen, confirm with a fingerprint or PIN on your phone
- USB, Bluetooth or NFC hardware based on WebAuthn
- Biometric and PIN credentials tied to the user's own PC

<details><summary>💡 Hint</summary>

Tied to a PC, an app on a phone, or a separate hardware device?

</details>

<details><summary>✅ Answer</summary>

- Match a number on screen, confirm with a fingerprint or PIN on your phone → **Microsoft Authenticator app**. The Authenticator app turns a phone into a sign-in factor.
- USB, Bluetooth or NFC hardware based on WebAuthn → **FIDO2 security keys**. FIDO2 keys are built on WebAuthn.
- Biometric and PIN credentials tied to the user's own PC → **Windows Hello for Business**. Windows Hello for Business ties credentials to the PC.

Three passwordless options in Entra ID: Windows Hello for Business, Authenticator, FIDO2.

📘 Source: [Describe Azure authentication methods](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/3-authentication-methods)

</details>

## 13. `lp2m5-013`

A company invites a supplier's employees to use an internal app with their own work accounts. They should appear in the directory as guest users. Which capability fits?

- **A.** B2B direct connect
- **B.** Entra Domain Services
- **C.** Azure Key Vault
- **D.** B2B collaboration

<details><summary>💡 Hint</summary>

They use their own accounts but appear as guests in your directory. Which B2B option creates guest users?

</details>

<details><summary>✅ Answer</summary>

**D.** B2B collaboration

- A: B2B direct connect users aren't represented in your directory.
- B: Domain Services provides a managed domain.
- C: Key Vault stores secrets and keys.
- D: Correct. B2B collaboration lets external users sign in with their preferred identity and represents them as guest users.

Partners as guests in your directory → B2B collaboration.

📘 Source: [Describe Azure external identities](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/4-external-identities)

</details>

## 14. `lp2m5-014`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| External users can sign in with social identities such as Google or Facebook. | ☐ |
| With external identities, your organization creates and manages a new password for every guest. | ☐ |
| An external identity is a person, device or service outside your tenant. | ☐ |

<details><summary>💡 Hint</summary>

External users keep their own identity. Who manages their passwords?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| External users can sign in with social identities such as Google or Facebook. | Yes | Learn lists social identities as an option. |
| With external identities, your organization creates and manages a new password for every guest. | No | Guests use their existing credentials, so you don't manage separate local credentials. |
| An external identity is a person, device or service outside your tenant. | Yes | That's Learn's definition. |

Bring-your-own identity; no local credentials to manage.

📘 Source: [Describe Azure external identities](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/4-external-identities)

</details>

## 15. `lp2m5-015`

A retailer is building a shopping app for millions of consumers and wants Entra to handle their sign-up and sign-in. Which capability fits?

- **A.** B2B direct connect with a partner
- **B.** Microsoft Entra Connect sync
- **C.** A Conditional Access policy by itself
- **D.** External ID for customers

<details><summary>✅ Answer</summary>

**D.** External ID for customers

- A: Direct connect is a trust between Entra tenants, for Teams shared channels.
- B: Entra Connect syncs on-premises AD.
- C: Conditional Access enforces policies but isn't a consumer identity solution.
- D: Correct. External ID for customers (formerly Azure AD B2C) publishes apps to consumers and customers.

Consumers of your app → External ID for customers.

📘 Source: [Describe Azure external identities](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/4-external-identities)

</details>

## 16. `lp2m5-016`

Two companies, each with its own Entra tenant, want users to collaborate in Teams shared channels from their home Teams, without guest accounts in each other's directory. Which capability fits?

- **A.** B2B collaboration
- **B.** B2B direct connect
- **C.** Entra Domain Services
- **D.** External ID for customers

<details><summary>💡 Hint</summary>

Teams shared channels without guest accounts point to the option built on mutual trust between tenants.

</details>

<details><summary>✅ Answer</summary>

**B.** B2B direct connect

- A: B2B collaboration creates guest users in your directory.
- B: Correct. B2B direct connect is a mutual two-way trust, currently for Teams shared channels; users aren't represented in your directory.
- C: Domain Services is a managed domain.
- D: External ID for customers is for consumer apps.

Mutual trust, Teams shared channels, no directory presence → B2B direct connect.

📘 Source: [Describe Azure external identities](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/4-external-identities)

</details>

## 17. `lp2m5-017`

A security team worries that guest users keep access long after projects end. Which TWO steps from Learn address this? (Select two.)

- **A.** Convert every guest into an employee account
- **B.** Turn off external identities for the tenant
- **C.** Remove guests who no longer need access
- **D.** Run an access review of guest access

<details><summary>💡 Hint</summary>

First find out who still has access, then act on what you find.

</details>

<details><summary>✅ Answer</summary>

**C.** Remove guests who no longer need access  
**D.** Run an access review of guest access

- A: Converting guests to employees gives them more access, not less.
- B: Disabling external identities stops collaboration altogether, which isn't what Learn suggests.
- C: Correct. When the review finishes, you remove access for guests who no longer need it.
- D: Correct. Guests or a decision maker can recertify (attest) guests' access in an access review.

Access reviews keep guest access appropriate over time.

📘 Source: [Describe Azure external identities](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/4-external-identities)

</details>

## 18. `lp2m5-018`

A company wants admins to always use MFA, and other users to use MFA only when signing in from outside trusted networks. Which Microsoft Entra feature fits?

- **A.** Azure Policy
- **B.** Azure Key Vault
- **C.** Resource locks
- **D.** Conditional Access

<details><summary>💡 Hint</summary>

The rule depends on who signs in and from where. Which feature makes if-then decisions at sign-in?

</details>

<details><summary>✅ Answer</summary>

**D.** Conditional Access

- A: Azure Policy governs resource settings, not sign-in decisions.
- B: Key Vault stores secrets, keys and certificates. It doesn't make sign-in decisions.
- C: Locks prevent deletion or changes to resources.
- D: Correct. Conditional Access can require MFA based on role, location or network.

Sign-in decisions based on role and location → Conditional Access.

📘 Source: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

</details>

## 19. `lp2m5-019`

Put the Conditional Access process in order.

- Collect signals (user, location, device)
- Enforce the decision (allow, require MFA, or block)
- Make a decision based on the signals

<details><summary>💡 Hint</summary>

Information is collected first, a decision is made, and then the decision is applied.

</details>

<details><summary>✅ Answer</summary>

1. Collect signals (user, location, device)
2. Make a decision based on the signals
3. Enforce the decision (allow, require MFA, or block)

Signals → decision → enforcement.

📘 Source: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

</details>

## 20. `lp2m5-020`

A user signs in from their usual office and isn't asked for MFA. The next day they sign in from an unexpected country and are asked for a second factor. What explains this?

- **A.** MFA is applied at random to some sign-ins
- **B.** Azure Policy denied the first sign-in attempt
- **C.** The user's password expired overnight
- **D.** Conditional Access evaluated the location signal

<details><summary>✅ Answer</summary>

**D.** Conditional Access evaluated the location signal

- A: MFA here is based on signals, not randomness.
- B: Azure Policy doesn't evaluate sign-ins.
- C: An expired password would require a reset, not a second factor.
- D: Correct. Learn: a user might not be challenged at a known location but challenged at an unexpected one.

Conditional Access adapts MFA to the risk of each sign-in.

📘 Source: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

</details>

## 21. `lp2m5-021`

A security admin plans Conditional Access policies. Which TWO are scenarios Learn lists? (Select two.)

- **A.** Require access only from managed devices
- **B.** Block access from unknown or unexpected locations
- **C.** Move storage blobs to the archive tier
- **D.** Resize virtual machines automatically

<details><summary>💡 Hint</summary>

Choose options that look at a sign-in's device or location.

</details>

<details><summary>✅ Answer</summary>

**A.** Require access only from managed devices  
**B.** Block access from unknown or unexpected locations

- A: Correct. Conditional Access can require managed devices that meet your security and compliance standards.
- B: Correct. Conditional Access can block untrusted sources such as unknown locations.
- C: Access tiers are a storage feature.
- D: VM resizing isn't a Conditional Access action.

MFA by role/location, approved client apps, managed devices, block untrusted sources.

📘 Source: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

</details>

## 22. `lp2m5-022`

A company wants only its approved email apps to connect to its email service, so a personal third-party mail app can't sync company mail. Which Conditional Access scenario is this?

- **A.** Use Azure Policy to deny the mail region
- **B.** Require MFA for every administrator
- **C.** Put a resource lock on each mailbox
- **D.** Require approved client applications

<details><summary>💡 Hint</summary>

The company controls which apps can connect. Which scenario mentions apps?

</details>

<details><summary>✅ Answer</summary>

**D.** Require approved client applications

- A: Azure Policy governs resource settings, not client apps.
- B: MFA for admins doesn't restrict which apps connect.
- C: Locks protect Azure resources from deletion or change.
- D: Correct. Learn: you could limit which email applications are able to connect to your email service.

Approved client apps only → Conditional Access.

📘 Source: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

</details>

## 23. `lp2m5-023`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Conditional Access uses signals such as the user's device and the application being accessed. | ☐ |
| Conditional Access can only allow or block. It can't ask for MFA. | ☐ |
| Conditional Access helps users be productive wherever and whenever. | ☐ |
| Conditional Access is configured in Azure Policy. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Conditional Access uses signals such as the user's device and the application being accessed. | Yes | Learn lists user, location, device and the application. |
| Conditional Access can only allow or block. It can't ask for MFA. | No | Enforcement can allow, block, or require a second factor. |
| Conditional Access helps users be productive wherever and whenever. | Yes | That's one of the two goals Learn lists. |
| Conditional Access is configured in Azure Policy. | No | Conditional Access is a Microsoft Entra ID tool. |

Signals include device and app; outcomes include MFA; it's part of Entra ID.

📘 Source: [Describe Azure conditional access](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/5-conditional-access)

</details>

## 24. `lp2m5-024`

An auditor only needs to view resources in a subscription and must not change anything. Which built-in role fits, following least privilege?

- **A.** Reader
- **B.** Owner
- **C.** User Access Administrator
- **D.** Contributor

<details><summary>💡 Hint</summary>

The auditor must view everything and change nothing. Which role grants no write access at all?

</details>

<details><summary>✅ Answer</summary>

**A.** Reader

- A: Correct. Reader lets an observer review without making updates, in line with least privilege.
- B: Owner gives full control, far more than needed.
- C: User Access Administrator manages access, which isn't needed.
- D: Contributor can make changes.

View only → Reader. Least privilege means no more access than the task needs.

📘 Source: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

</details>

## 25. `lp2m5-025`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Azure RBAC lets you define your own custom roles. | ☐ |
| A resource group is one of the scopes where RBAC can be applied. | ☐ |
| Permissions granted at a subscription don't apply to resources inside it. | ☐ |

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Azure RBAC lets you define your own custom roles. | Yes | Learn: Azure provides built-in roles, and you can define your own. |
| A resource group is one of the scopes where RBAC can be applied. | Yes | Scopes: management group, subscription, resource group, resource. |
| Permissions granted at a subscription don't apply to resources inside it. | No | RBAC is hierarchical. Child scopes inherit permissions. |

Built-in and custom roles; four scopes; inheritance downward.

📘 Source: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

</details>

## 26. `lp2m5-026`

A user has Reader on a resource group from one assignment and Contributor on the same group from another. What can the user do?

- **A.** Read, as the strictest role wins
- **B.** Write, as the newest role wins
- **C.** Read and write, as roles add up
- **D.** Nothing, as the roles conflict

<details><summary>💡 Hint</summary>

Azure RBAC is an allow model. What happens to permissions from several assignments?

</details>

<details><summary>✅ Answer</summary>

**C.** Read and write, as roles add up

- A: There's no 'most restrictive wins' rule in the allow model.
- B: Assignment age doesn't matter.
- C: Correct. RBAC is an allow model; permissions from multiple assignments add up.
- D: Roles don't cancel each other out.

Allow model: assignments are additive.

📘 Source: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

</details>

## 27. `lp2m5-027`

A new engineer joins. The company wants them to get the same Azure access as other engineers, now and on resources added later, without per-person setup. What does Learn recommend?

- **A.** Add the engineer to the RBAC group for engineers
- **B.** Give the engineer Owner on the subscription
- **C.** Create a custom role for each new engineer
- **D.** Share another engineer's account

<details><summary>💡 Hint</summary>

Avoid per-person setup. Where would one assignment cover everyone in the same job?

</details>

<details><summary>✅ Answer</summary>

**A.** Add the engineer to the RBAC group for engineers

- A: Correct. Adding them to the group gives the same access, including on new resources RBAC points at.
- B: Owner breaks least privilege.
- C: A role per person is the tedious approach RBAC avoids.
- D: Sharing accounts breaks identity security.

Assign roles to groups; membership controls access.

📘 Source: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

</details>

## 28. `lp2m5-028`

A developer has Owner on an Azure SQL resource but still can't read rows in the app's customer table, which is controlled by the app. Why?

- **A.** RBAC applies to virtual machines and nothing else
- **B.** The developer needs Reader instead of Owner
- **C.** Owner can't manage any database resources
- **D.** RBAC doesn't control app-level data access

<details><summary>✅ Answer</summary>

**D.** RBAC doesn't control app-level data access

- A: RBAC applies to all Azure resources through Resource Manager.
- B: Reader has fewer permissions, not more.
- C: Owner can manage the Azure resource; the app's data permissions are separate.
- D: Correct. Learn: RBAC is enforced on actions through Resource Manager; application-level security is handled by the application.

RBAC controls management of Azure resources, not data access rules inside your app.

📘 Source: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

</details>

## 29. `lp2m5-029`

Match each RBAC assignment to its effect.

Choices: **Manage everything in every subscription under the group** · **View every resource group and resource in the subscription** · **Change only that one resource**

- Owner assigned at a management group
- Reader assigned at a subscription
- Contributor assigned on a single VM

<details><summary>💡 Hint</summary>

Look at the scope first: how far down does each assignment reach?

</details>

<details><summary>✅ Answer</summary>

- Owner assigned at a management group → **Manage everything in every subscription under the group**. Owner at the management group inherits down to all its subscriptions.
- Reader assigned at a subscription → **View every resource group and resource in the subscription**. Reader at the subscription can view everything within it.
- Contributor assigned on a single VM → **Change only that one resource**. The scope is one resource, so permissions apply only there.

Scope decides how far permissions reach; they inherit downward.

📘 Source: [Describe Azure role-based access control](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/6-role-based-access-control)

</details>

## 30. `lp2m5-030`

A CISO says, “We'll stop trusting devices just because they're on the office network.” Which security model is this?

- **A.** Shared responsibility
- **B.** Perimeter-based security
- **C.** Zero Trust security
- **D.** Consumption-based model

<details><summary>✅ Answer</summary>

**C.** Zero Trust security

- A: Shared responsibility divides tasks between you and the provider.
- B: Perimeter-based security trusts devices inside the network.
- C: Correct. Zero Trust grants access based on authentication rather than network location.
- D: The consumption model is about pricing.

Access by authentication, not location → Zero Trust.

📘 Source: [Describe Zero Trust model](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/7-describe-zero-trust-model)

</details>

## 31. `lp2m5-031`

Which THREE are the guiding principles of Zero Trust? (Select three.)

- **A.** Verify explicitly
- **B.** Assume breach
- **C.** Allow by default
- **D.** Use least privilege access
- **E.** Trust the internal network

<details><summary>💡 Hint</summary>

Zero Trust never relies on location or on allowing by default. Remove those two.

</details>

<details><summary>✅ Answer</summary>

**A.** Verify explicitly  
**B.** Assume breach  
**D.** Use least privilege access

- A: Correct. Always authenticate and authorize on all available data points.
- B: Correct. Limit impact, segment access, use analytics.
- C: Zero Trust doesn't allow by default.
- D: Correct. Limit access with JIT/JEA and risk-based policies.
- E: Zero Trust doesn't trust the internal network by default.

Verify explicitly, least privilege, assume breach.

📘 Source: [Describe Zero Trust model](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/7-describe-zero-trust-model)

</details>

## 32. `lp2m5-032`

Admins get elevated rights only for the hours they need them, and only the rights required for the task. Which Zero Trust principle does this apply?

- **A.** Trust the network perimeter
- **B.** Use least privilege access
- **C.** Assume breach and segment access
- **D.** Verify explicitly on every request

<details><summary>💡 Hint</summary>

Limited hours and limited rights: which principle is about giving just enough?

</details>

<details><summary>✅ Answer</summary>

**B.** Use least privilege access

- A: Perimeter trust is the old model Zero Trust replaces.
- B: Correct. JIT/JEA is how Learn describes least privilege access.
- C: Assume breach is about limiting impact and segmenting access.
- D: Verify explicitly is about authenticating on all data points.

JIT/JEA → least privilege.

📘 Source: [Describe Zero Trust model](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/7-describe-zero-trust-model)

</details>

## 33. `lp2m5-033`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Zero Trust assumes breach at the outset. | ☐ |
| In Zero Trust, a device is trusted because it's inside the corporate network. | ☐ |
| Using analytics to drive threat detection is part of the assume breach principle. | ☐ |

<details><summary>💡 Hint</summary>

Being on the company network isn't proof of anything in this model.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Zero Trust assumes breach at the outset. | Yes | Learn says Zero Trust assumes breach and verifies each request. |
| In Zero Trust, a device is trusted because it's inside the corporate network. | No | Zero Trust grants access based on authentication rather than location. |
| Using analytics to drive threat detection is part of the assume breach principle. | Yes | Learn lists analytics under assume breach. |

Assume breach, authenticate everyone, use analytics.

📘 Source: [Describe Zero Trust model](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/7-describe-zero-trust-model)

</details>

## 34. `lp2m5-034`

A user signs in from an unmanaged laptop on a café's public Wi-Fi. Following Learn's Zero Trust example, what's the right approach?

- **A.** Block every sign-in from outside the office network
- **B.** Allow everything because the password was correct
- **C.** Trust the laptop because it has signed in before
- **D.** Decide per app based on identity, device and risk

<details><summary>💡 Hint</summary>

Zero Trust neither allows everything nor blocks everything. What signals should it look at?

</details>

<details><summary>✅ Answer</summary>

**D.** Decide per app based on identity, device and risk

- A: Zero Trust supports a mobile workforce; it doesn't block all remote access.
- B: A correct password alone isn't enough under verify explicitly.
- C: Past use isn't a reason to trust without verification.
- D: Correct. Zero Trust decisions are continuous and context-aware, based on identity, device state and risk.

Context-aware decisions: allow, step up with MFA, or block.

📘 Source: [Describe Zero Trust model](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/7-describe-zero-trust-model)

</details>

## 35. `lp2m5-035`

A team adds DDoS protection and perimeter firewalls. Which defense-in-depth layer is this?

- **A.** Data
- **B.** Compute
- **C.** Identity and access
- **D.** Perimeter

<details><summary>✅ Answer</summary>

**D.** Perimeter

- A: Data is about controlling access to and encrypting data.
- B: Compute secures VMs and endpoints.
- C: Identity and access covers SSO, MFA and auditing.
- D: Correct. The perimeter layer uses DDoS protection and perimeter firewalls.

DDoS + perimeter firewalls → perimeter layer.

📘 Source: [Describe defense-in-depth](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/8-describe-defense-depth)

</details>

## 36. `lp2m5-036`

A network team configures subnets so resources can talk only where required and everything else is denied by default. Which layer is this?

- **A.** Network
- **B.** Application
- **C.** Physical security
- **D.** Perimeter

<details><summary>💡 Hint</summary>

Limiting which resources can communicate, with deny by default. Subnets belong to which layer?

</details>

<details><summary>✅ Answer</summary>

**A.** Network

- A: Correct. The network layer limits communication between resources and denies by default.
- B: Application focuses on secure code and secrets.
- C: Physical security protects buildings and hardware.
- D: Perimeter handles DDoS and perimeter firewalls.

Deny by default, segment communication → network layer.

📘 Source: [Describe defense-in-depth](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/8-describe-defense-depth)

</details>

## 37. `lp2m5-037`

Match each control to its defense-in-depth layer.

Choices: **Identity and access** · **Compute** · **Application** · **Data**

- Store app secrets in Azure Key Vault
- Keep VMs patched and use endpoint protection
- Encrypt customer records at rest and in transit
- Use MFA and audit sign-in events

<details><summary>💡 Hint</summary>

Who gets in, the virtual machine, the code you write, or the stored information?

</details>

<details><summary>✅ Answer</summary>

- Store app secrets in Azure Key Vault → **Application**. The application layer stores secrets securely.
- Keep VMs patched and use endpoint protection → **Compute**. The compute layer secures VMs and endpoints.
- Encrypt customer records at rest and in transit → **Data**. The data layer protects data with encryption.
- Use MFA and audit sign-in events → **Identity and access**. The identity and access layer uses SSO, MFA and auditing.

Each layer has its own controls; together they slow an attacker.

📘 Source: [Describe defense-in-depth](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/8-describe-defense-depth)

</details>

## 38. `lp2m5-038`

Order the defense-in-depth layers from OUTERMOST to INNERMOST.

- Application
- Compute
- Data
- Identity and access
- Network
- Perimeter
- Physical security

<details><summary>💡 Hint</summary>

Begin with the building's locks and finish with what everyone is trying to protect.

</details>

<details><summary>✅ Answer</summary>

1. Physical security
2. Identity and access
3. Perimeter
4. Network
5. Compute
6. Application
7. Data

Physical → identity and access → perimeter → network → compute → application → data at the center.

📘 Source: [Describe defense-in-depth](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/8-describe-defense-depth)

</details>

## 39. `lp2m5-039`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Defense-in-depth removes reliance on any single layer of protection. | ☐ |
| Physical security is the innermost layer, closest to the data. | ☐ |
| Defense-in-depth slows down an attack and provides alert information. | ☐ |
| Restricting inbound internet access is part of the data layer. | ☐ |

<details><summary>💡 Hint</summary>

Each layer backs up the next. Which layer would an intruder meet first, and which last?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Defense-in-depth removes reliance on any single layer of protection. | Yes | If one layer is breached, the next is already in place. |
| Physical security is the innermost layer, closest to the data. | No | Physical security is the first, outermost line of defense. Data is at the center. |
| Defense-in-depth slows down an attack and provides alert information. | Yes | Learn says this. |
| Restricting inbound internet access is part of the data layer. | No | It's part of the network layer. |

Layers back each other up; physical is outermost; network restricts inbound access.

📘 Source: [Describe defense-in-depth](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/8-describe-defense-depth)

</details>

## 40. `lp2m5-040`

A developer has a database connection string hard-coded in the app's configuration file. Which Azure service should store it instead?

- **A.** Azure Advisor
- **B.** Azure DNS
- **C.** Azure Queue Storage
- **D.** Azure Key Vault

<details><summary>💡 Hint</summary>

Connection strings are secrets. Which service is made to hold secrets?

</details>

<details><summary>✅ Answer</summary>

**D.** Azure Key Vault

- A: Advisor gives recommendations; it doesn't store secrets.
- B: DNS resolves names.
- C: Queues store messages.
- D: Correct. Key Vault securely stores secrets such as connection strings and passwords, instead of code or config files.

Secrets, keys and certificates → Azure Key Vault.

📘 Source: [Describe encryption and key management in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9a-describe-encryption-key-management)

</details>

## 41. `lp2m5-041`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Encryption in transit protects data while it moves between services, apps and users. | ☐ |
| Encryption at rest protects data stored in databases, disks and storage accounts. | ☐ |
| A strong security posture usually needs only one of the two: at rest or in transit. | ☐ |

<details><summary>💡 Hint</summary>

One protects stored information and the other protects moving information. Does having one replace the other?

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Encryption in transit protects data while it moves between services, apps and users. | Yes | That's Learn's definition. |
| Encryption at rest protects data stored in databases, disks and storage accounts. | Yes | That's Learn's definition. |
| A strong security posture usually needs only one of the two: at rest or in transit. | No | A strong posture generally includes both. |

Protect data both stored and moving.

📘 Source: [Describe encryption and key management in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9a-describe-encryption-key-management)

</details>

## 42. `lp2m5-042`

An app needs a password from Key Vault at runtime, and the security team doesn't want any credential stored in the app to reach Key Vault. What does Learn suggest?

- **A.** Email the secret to the developers
- **B.** Store the Key Vault password in the app's config file
- **C.** Use a managed identity for the app to retrieve the secret
- **D.** Put the secret in a public blob

<details><summary>✅ Answer</summary>

**C.** Use a managed identity for the app to retrieve the secret

- A: Emailing secrets spreads them, the opposite of secure management.
- B: That just moves a hard-coded credential into config.
- C: Correct. Retrieving secrets at runtime with managed identities reduces hard-coded credentials.
- D: A public blob exposes the secret.

Managed identities + Key Vault avoid hard-coded credentials.

📘 Source: [Describe encryption and key management in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9a-describe-encryption-key-management)

</details>

## 43. `lp2m5-043`

A compliance team wants better key hygiene for encryption keys. Which TWO practices does Learn describe? (Select two.)

- **A.** Keep one key forever so nothing breaks
- **B.** Separate who can view, use and rotate keys
- **C.** Give every developer full access to keys
- **D.** Rotate keys, with alerts before expiry

<details><summary>💡 Hint</summary>

Good key hygiene means keys don't live forever and no single person controls everything.

</details>

<details><summary>✅ Answer</summary>

**B.** Separate who can view, use and rotate keys  
**D.** Rotate keys, with alerts before expiry

- A: Learn recommends rotating keys over time.
- B: Correct. Separating duties reduces risk and supports compliance reporting.
- C: Broad access breaks the control Learn recommends.
- D: Correct. Rotation policies and alerting help avoid service disruption.

Control access, rotate, audit, and separate duties.

📘 Source: [Describe encryption and key management in Azure](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9a-describe-encryption-key-management)

</details>

## 44. `lp2m5-044`

A security team wants one service that shows its security posture, gives recommendations and raises alerts across Azure, on-premises and AWS. Which service fits?

- **A.** Azure DNS with alias records
- **B.** Microsoft Defender for Cloud
- **C.** Azure Advisor recommendations
- **D.** Azure Policy by itself

<details><summary>💡 Hint</summary>

Posture, recommendations and alerts, across several clouds. Look for the dedicated security service.

</details>

<details><summary>✅ Answer</summary>

**B.** Microsoft Defender for Cloud

- A: DNS resolves names.
- B: Correct. Defender for Cloud is a posture management and threat protection service across cloud, on-premises, hybrid and multicloud.
- C: Advisor gives general recommendations; it isn't the threat protection service.
- D: Defender builds on Azure Policy, but Policy alone doesn't raise threat alerts.

Security posture + threat protection across environments → Defender for Cloud.

📘 Source: [Describe Microsoft Defender for Cloud](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9-describe-microsoft-defender-for-cloud)

</details>

## 45. `lp2m5-045`

For each statement, select Yes if the statement is true. Otherwise, select No.

| Statement | Yes / No |
|---|---|
| Defender for Cloud can protect resources in AWS and GCP. | ☐ |
| Defender for Cloud calculates a secure score from grouped recommendations. | ☐ |
| Defender for Cloud works only for Azure resources. | ☐ |

<details><summary>💡 Hint</summary>

The service covers more than one cloud. Check the row that says otherwise.

</details>

<details><summary>✅ Answer</summary>

| Statement | Answer | Why |
|---|---|---|
| Defender for Cloud can protect resources in AWS and GCP. | Yes | Learn says so. |
| Defender for Cloud calculates a secure score from grouped recommendations. | Yes | Recommendations are grouped into security controls to calculate a secure score. |
| Defender for Cloud works only for Azure resources. | No | It also covers on-premises, hybrid and multicloud resources. |

Multicloud coverage and a secure score.

📘 Source: [Describe Microsoft Defender for Cloud](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9-describe-microsoft-defender-for-cloud)

</details>

## 46. `lp2m5-046`

A company wants Defender for Cloud protection on its on-premises Windows servers. What does Learn say to do?

- **A.** Nothing, because on-premises servers aren't covered
- **B.** Use AzCopy to copy the servers into Azure
- **C.** Move every server into an Azure region first
- **D.** Deploy Azure Arc and enable enhanced security

<details><summary>💡 Hint</summary>

Servers outside Azure must be connected to it first. Which service does that?

</details>

<details><summary>✅ Answer</summary>

**D.** Deploy Azure Arc and enable enhanced security

- A: Learn says non-Azure servers can be protected.
- B: AzCopy copies files, not servers.
- C: You don't need to migrate first.
- D: Correct. To extend protection to on-premises machines, deploy Azure Arc and enable enhanced security features.

On-premises protection → Azure Arc + Defender enhanced security.

📘 Source: [Describe Microsoft Defender for Cloud](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9-describe-microsoft-defender-for-cloud)

</details>

## 47. `lp2m5-047`

Match each Defender for Cloud activity to its pillar.

Choices: **Continuously assess** · **Secure** · **Defend**

- Generate a security alert with remediation steps when a threat is detected
- Run vulnerability assessment on VMs and SQL servers
- Harden resources with the Microsoft cloud security benchmark

<details><summary>💡 Hint</summary>

Know your state, harden what you have, or respond to threats?

</details>

<details><summary>✅ Answer</summary>

- Generate a security alert with remediation steps when a threat is detected → **Defend**. Alerts and threat protection are the defend pillar.
- Run vulnerability assessment on VMs and SQL servers → **Continuously assess**. Vulnerability assessment is part of continuously assessing.
- Harden resources with the Microsoft cloud security benchmark → **Secure**. Hardening with MCSB is the secure pillar.

Assess → Secure → Defend.

📘 Source: [Describe Microsoft Defender for Cloud](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9-describe-microsoft-defender-for-cloud)

</details>

## 48. `lp2m5-048`

Several security alerts fire across different VMs. The team wants to see the full story of one attack: where it started, which resources were affected and its impact. Which Defender for Cloud capability helps?

- **A.** Just-in-time VM access on each VM
- **B.** Kill-chain analysis of related alerts
- **C.** Azure DNS alias records for each VM
- **D.** Moving logs to the blob archive tier

<details><summary>✅ Answer</summary>

**B.** Kill-chain analysis of related alerts

- A: JIT VM access reduces exposure; it doesn't correlate alerts.
- B: Correct. Defender uses kill-chain analysis to automatically correlate related alerts and show the full attack story.
- C: Alias records are DNS features.
- D: Archive is a storage tier.

Correlate alerts into one attack story → kill-chain analysis.

📘 Source: [Describe Microsoft Defender for Cloud](https://learn.microsoft.com/en-us/training/modules/describe-azure-identity-access-security/9-describe-microsoft-defender-for-cloud)

</details>

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900) · Practice questions written from the public Microsoft Learn course AZ-900T00. Not real exam questions. Not affiliated with Microsoft.
