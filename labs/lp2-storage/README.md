# Store and protect files in Azure Storage

> You create a storage account, upload a file to a container, change its access tier, and raise the redundancy. These are four exam topics in about 15 minutes.  
> Part of [AZ-900 Prep](../../README.md) · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900)

## What you'll do

- Create a resource group and a storage account with locally redundant storage (LRS)
- Create a container and upload a file
- Move the file from the Hot to the Cool tier
- Change the account from LRS to GRS and see the second region appear
- Delete everything with one command

## Before you start

- An Azure subscription. A free account or Azure for Students is enough.
- [Azure Cloud Shell](https://shell.azure.com) (nothing to install), or the Azure CLI on your computer after `az login`.
- A role that can create resources, and the right to give yourself a data role (Owner, or User Access Administrator).

## Cost

Close to zero: one tiny file for a few minutes. GRS costs more per gigabyte than LRS, and changing tiers is billed per operation, but at this size it is a fraction of a cent. Check the current price on the [Blob Storage pricing page](https://azure.microsoft.com/pricing/details/storage/blobs/).

## Steps

### 1. Set your names

A storage account name must be unique in all of Azure, 3 to 24 characters, lowercase letters and numbers only. The random number takes care of that.

```bash
RG="rg-az900-storage"
LOCATION="centralindia"
SA="staz900$RANDOM$RANDOM"
echo "$SA"
```

<details><summary>PowerShell</summary>

```powershell
$RG = "rg-az900-storage"
$LOCATION = "centralindia"
$SA = "staz900$(Get-Random -Maximum 999999999)"
$SA
```

</details>

### 2. Create the group and the account

`Standard_LRS` keeps three copies in one datacenter. It's the cheapest option.

```bash
az group create --name "$RG" --location "$LOCATION" --output table

az storage account create --name "$SA" --resource-group "$RG" --location "$LOCATION" \
  --sku Standard_LRS --kind StorageV2 --min-tls-version TLS1_2 \
  --allow-blob-public-access false --output table
```

<details><summary>PowerShell</summary>

```powershell
az group create --name $RG --location $LOCATION --output table

az storage account create --name $SA --resource-group $RG --location $LOCATION `
  --sku Standard_LRS --kind StorageV2 --min-tls-version TLS1_2 `
  --allow-blob-public-access false --output table
```

</details>

### 3. Let yourself read and write data

Being Owner of the account lets you manage it, but not read the files inside. That needs a data role. This is RBAC in action: who, what, where. The role can take a few minutes to start working.

```bash
ME=$(az ad signed-in-user show --query id --output tsv)
SCOPE=$(az storage account show --name "$SA" --resource-group "$RG" --query id --output tsv)

az role assignment create --assignee-object-id "$ME" --assignee-principal-type User \
  --role "Storage Blob Data Contributor" --scope "$SCOPE" --query roleDefinitionName --output tsv
```

<details><summary>PowerShell</summary>

```powershell
$ME = az ad signed-in-user show --query id --output tsv
$SCOPE = az storage account show --name $SA --resource-group $RG --query id --output tsv

az role assignment create --assignee-object-id $ME --assignee-principal-type User `
  --role "Storage Blob Data Contributor" --scope $SCOPE --query roleDefinitionName --output tsv
```

</details>

### 4. Create a container and upload a file

If you see a permission error, the role isn't active yet. Wait a minute and run it again.

```bash
echo "Hello from AZ-900" > hello.txt

az storage container create --name notes --account-name "$SA" --auth-mode login --output table
az storage blob upload --account-name "$SA" --container-name notes --name hello.txt \
  --file hello.txt --auth-mode login --overwrite --output none
az storage blob list --account-name "$SA" --container-name notes --auth-mode login \
  --query "[].{name:name, tier:properties.blobTier}" --output table
```

<details><summary>PowerShell</summary>

```powershell
"Hello from AZ-900" | Out-File -Encoding utf8 hello.txt

az storage container create --name notes --account-name $SA --auth-mode login --output table
az storage blob upload --account-name $SA --container-name notes --name hello.txt `
  --file hello.txt --auth-mode login --overwrite --output none
az storage blob list --account-name $SA --container-name notes --auth-mode login `
  --query "[].{name:name, tier:properties.blobTier}" --output table
```

</details>

### 5. Change the access tier

The list showed `Hot`, the account's default. Cool is cheaper to keep and dearer to read. Cool, Cold and Archive also have a minimum number of days (30, 90 and 180) before early deletion stops costing extra.

```bash
az storage blob set-tier --account-name "$SA" --container-name notes --name hello.txt \
  --tier Cool --auth-mode login
az storage blob show --account-name "$SA" --container-name notes --name hello.txt \
  --auth-mode login --query properties.blobTier --output tsv
```

<details><summary>PowerShell</summary>

```powershell
az storage blob set-tier --account-name $SA --container-name notes --name hello.txt `
  --tier Cool --auth-mode login
az storage blob show --account-name $SA --container-name notes --name hello.txt `
  --auth-mode login --query properties.blobTier --output tsv
```

</details>

### 6. Survive a region failure

Switching to GRS adds a copy in the paired region. Look at `secondary`: you didn't choose it, Azure did, because regions come in pairs.

```bash
az storage account update --name "$SA" --resource-group "$RG" --sku Standard_GRS --output none
az storage account show --name "$SA" --resource-group "$RG" \
  --query "{sku:sku.name, primary:primaryLocation, secondary:secondaryLocation}" --output table
```

<details><summary>PowerShell</summary>

```powershell
az storage account update --name $SA --resource-group $RG --sku Standard_GRS --output none
az storage account show --name $SA --resource-group $RG `
  --query "{sku:sku.name, primary:primaryLocation, secondary:secondaryLocation}" --output table
```

</details>

## Clean up

Deleting the resource group deletes everything in it. That's why a temporary project gets its own group.

```bash
az group delete --name "$RG" --yes
az group exists --name "$RG"
```

<details><summary>PowerShell</summary>

```powershell
az group delete --name $RG --yes
az group exists --name $RG
```

</details>

The last command should print `false`.

## Tested

Every command and option was checked against the Azure CLI help on 18 Dec 2026. The lab **hasn't been run live yet**, in Bash or PowerShell. Please [report](../../CONTRIBUTING.md) anything that fails.

---

Part of **AZ-900 Prep**, a free course by Aryan Tripathi · [aryantripathi.dev/az-900](https://aryantripathi.dev/az-900)
