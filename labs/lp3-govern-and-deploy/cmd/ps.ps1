# PowerShell version. Same steps, same order, as bash.sh
# @@ vars
$RG = "rg-az900-govern"
$LOCATION = "centralindia"
$OTHER = "westeurope"

# @@ group
az group create --name $RG --location $LOCATION `
  --tags Environment=Training CostCenter=AZ900 --query tags --output json

# @@ policy
$POLICY = az policy definition list --query "[?displayName=='Allowed locations'].name | [0]" --output tsv
$SCOPE = az group show --name $RG --query id --output tsv

@{ listOfAllowedLocations = @{ value = @($LOCATION) } } | ConvertTo-Json -Depth 4 | Out-File -Encoding utf8 params.json
az policy assignment create --name only-one-region --policy $POLICY --scope $SCOPE `
  --params params.json --query name --output tsv

# @@ blocked
az deployment group create --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo location=$OTHER

# @@ deploy
az deployment group what-if --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo

az deployment group create --name first --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo --query properties.provisioningState --output tsv

# @@ again
az deployment group create --name second --resource-group $RG --template-file main.bicep `
  --parameters storagePrefix=az900demo --query properties.provisioningState --output tsv
az resource list --resource-group $RG --query "[].{name:name, type:type}" --output table

# @@ lock
az lock create --name do-not-delete --resource-group $RG --lock-type CanNotDelete --output table
az group delete --name $RG --yes

# @@ cleanup
az lock delete --name do-not-delete --resource-group $RG
az group delete --name $RG --yes
az group exists --name $RG
