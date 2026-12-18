# PowerShell version. Same steps, same order, as bash.sh
# @@ vars
$RG = "rg-az900-storage"
$LOCATION = "centralindia"
$SA = "staz900$(Get-Random -Maximum 999999999)"
$SA

# @@ create
az group create --name $RG --location $LOCATION --output table

az storage account create --name $SA --resource-group $RG --location $LOCATION `
  --sku Standard_LRS --kind StorageV2 --min-tls-version TLS1_2 `
  --allow-blob-public-access false --output table

# @@ role
$ME = az ad signed-in-user show --query id --output tsv
$SCOPE = az storage account show --name $SA --resource-group $RG --query id --output tsv

az role assignment create --assignee-object-id $ME --assignee-principal-type User `
  --role "Storage Blob Data Contributor" --scope $SCOPE --query roleDefinitionName --output tsv

# @@ upload
"Hello from AZ-900" | Out-File -Encoding utf8 hello.txt

az storage container create --name notes --account-name $SA --auth-mode login --output table
az storage blob upload --account-name $SA --container-name notes --name hello.txt `
  --file hello.txt --auth-mode login --overwrite --output none
az storage blob list --account-name $SA --container-name notes --auth-mode login `
  --query "[].{name:name, tier:properties.blobTier}" --output table

# @@ tier
az storage blob set-tier --account-name $SA --container-name notes --name hello.txt `
  --tier Cool --auth-mode login
az storage blob show --account-name $SA --container-name notes --name hello.txt `
  --auth-mode login --query properties.blobTier --output tsv

# @@ redundancy
az storage account update --name $SA --resource-group $RG --sku Standard_GRS --output none
az storage account show --name $SA --resource-group $RG `
  --query "{sku:sku.name, primary:primaryLocation, secondary:secondaryLocation}" --output table

# @@ cleanup
az group delete --name $RG --yes
az group exists --name $RG
