# Govern a resource group, then deploy with a template

> You set tags, a policy and a lock on one resource group, watch each one do its job, then deploy the same storage account from Bicep twice and get no duplicate.  
> Part of [AZ-900 Prep](../../README.md) · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900)

## What you'll do

- Tag a resource group
- Assign a built-in policy and see a wrong deployment blocked
- Preview and deploy a Bicep file, then deploy it again
- Lock the group and see a delete refused
- Remove the lock and clean up

## Before you start

- An Azure subscription, and **Owner** on it or on the resource group (policies and locks need it).
- [Azure Cloud Shell](https://shell.azure.com), or the Azure CLI after `az login`.
- The [main.bicep](main.bicep) file from this folder in your current folder. [azuredeploy.json](azuredeploy.json) is the same thing as an ARM template, so you can compare them.

## Cost

Close to zero. Tags, policies, locks and templates are free. The only billed resource is one empty storage account for a few minutes.

## Steps

### 1. Set your names

Use a region you are allowed to deploy to. The policy will allow only this one.

```bash
RG="rg-az900-govern"
LOCATION="centralindia"
OTHER="westeurope"
```

<details><summary>PowerShell</summary>

```powershell
$RG = "rg-az900-govern"
$LOCATION = "centralindia"
$OTHER = "westeurope"
```

</details>

### 2. Create a tagged resource group

A tag is a name and a value. Note that resources you create later will **not** inherit it.

```bash
az group create --name "$RG" --location "$LOCATION" \
  --tags Environment=Training CostCenter=AZ900 --query tags --output json
```

<details><summary>PowerShell</summary>

```powershell
az group create --name $RG --location $LOCATION `
  --tags Environment=Training CostCenter=AZ900 --query tags --output json
```

</details>

### 3. Allow only one region

`Allowed locations` is a built-in policy. Assigned here, it covers everything in the group, for everyone, Owners included. A new assignment can take several minutes (Microsoft says up to 30) to take effect.

```bash
POLICY=$(az policy definition list --query "[?displayName=='Allowed locations'].name | [0]" --output tsv)
SCOPE=$(az group show --name "$RG" --query id --output tsv)

az policy assignment create --name only-one-region --policy "$POLICY" --scope "$SCOPE" \
  --params "{\"listOfAllowedLocations\":{\"value\":[\"$LOCATION\"]}}" --query name --output tsv
```

<details><summary>PowerShell</summary>

```powershell
$POLICY = az policy definition list --query "[?displayName=='Allowed locations'].name | [0]" --output tsv
$SCOPE = az group show --name $RG --query id --output tsv

@{ listOfAllowedLocations = @{ value = @($LOCATION) } } | ConvertTo-Json -Depth 4 | Out-File -Encoding utf8 params.json
az policy assignment create --name only-one-region --policy $POLICY --scope $SCOPE `
  --params params.json --query name --output tsv
```

</details>

### 4. Try to break the rule

Expect an error that contains `RequestDisallowedByPolicy`. If the deployment works instead, the assignment isn't active yet. Wait a few minutes and try again.

```bash
az deployment group create --resource-group "$RG" --template-file main.bicep \
  --parameters storagePrefix=az900demo location="$OTHER"
```

<details><summary>PowerShell</summary>

```powershell
az deployment group create --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo location=$OTHER
```

</details>

### 5. Preview, then deploy

`what-if` shows what would change without changing it. The template is **declarative**: it says what should exist, and Azure Resource Manager works out the steps.

```bash
az deployment group what-if --resource-group "$RG" --template-file main.bicep \
  --parameters storagePrefix=az900demo

az deployment group create --name first --resource-group "$RG" --template-file main.bicep \
  --parameters storagePrefix=az900demo --query properties.provisioningState --output tsv
```

<details><summary>PowerShell</summary>

```powershell
az deployment group what-if --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo

az deployment group create --name first --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo --query properties.provisioningState --output tsv
```

</details>

### 6. Deploy the same file again

You still have one storage account. Same template in, same result out: that's what repeatable means.

```bash
az deployment group create --name second --resource-group "$RG" --template-file main.bicep \
  --parameters storagePrefix=az900demo --query properties.provisioningState --output tsv
az resource list --resource-group "$RG" --query "[].{name:name, type:type}" --output table
```

<details><summary>PowerShell</summary>

```powershell
az deployment group create --name second --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo --query properties.provisioningState --output tsv
az resource list --resource-group $RG --query "[].{name:name, type:type}" --output table
```

</details>

### 7. Lock the group and try to delete it

The delete should fail with `ScopeLocked`, even though you are Owner. A lock applies to everyone until somebody removes it.

```bash
az lock create --name do-not-delete --resource-group "$RG" --lock-type CanNotDelete --output table
az group delete --name "$RG" --yes
```

<details><summary>PowerShell</summary>

```powershell
az lock create --name do-not-delete --resource-group $RG --lock-type CanNotDelete --output table
az group delete --name $RG --yes
```

</details>

## Clean up

Remove the lock first, then delete. Deleting the group also removes the policy assignment on it.

```bash
az lock delete --name do-not-delete --resource-group "$RG"
az group delete --name "$RG" --yes
az group exists --name "$RG"
```

<details><summary>PowerShell</summary>

```powershell
az lock delete --name do-not-delete --resource-group $RG
az group delete --name $RG --yes
az group exists --name $RG
```

</details>

The last command should print `false`.

## Tested

Every command and option was checked against the Azure CLI help on 18 Dec 2026. The lab **hasn't been run live yet**, in Bash or PowerShell. Please [report](../../CONTRIBUTING.md) anything that fails.

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900)
