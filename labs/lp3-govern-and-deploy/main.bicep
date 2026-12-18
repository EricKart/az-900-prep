// Same storage account + container as azuredeploy.json, written in Bicep.
// Bicep compiles to an ARM JSON template; ARM deploys it the same way.

@minLength(3)
@maxLength(11)
@description('3-11 lowercase letters or numbers. A unique suffix is added to make the full name.')
param storagePrefix string

@allowed([
  'Standard_LRS'
  'Standard_ZRS'
  'Standard_GRS'
])
param skuName string = 'Standard_LRS'

param location string = resourceGroup().location

var storageAccountName = '${toLower(storagePrefix)}${uniqueString(resourceGroup().id)}'

resource storage 'Microsoft.Storage/storageAccounts@2025-01-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: skuName
  }
  kind: 'StorageV2'
  tags: {
    course: 'AZ-900'
    purpose: 'arm-demo'
  }
  properties: {
    accessTier: 'Hot'
    minimumTlsVersion: 'TLS1_2'
    supportsHttpsTrafficOnly: true
    allowBlobPublicAccess: false
  }
}

// The parent chain gives Bicep the dependency automatically - no dependsOn needed.
resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2025-01-01' existing = {
  parent: storage
  name: 'default'
}

resource container 'Microsoft.Storage/storageAccounts/blobServices/containers@2025-01-01' = {
  parent: blobService
  name: 'lecture-files'
  properties: {
    publicAccess: 'None'
  }
}

output storageAccountName string = storage.name
output blobEndpoint string = storage.properties.primaryEndpoints.blob
