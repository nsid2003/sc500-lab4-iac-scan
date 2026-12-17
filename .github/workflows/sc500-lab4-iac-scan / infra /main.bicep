param location string = resourceGroup().location
param nomStockage string = 'stlab4iac${uniqueString(resourceGroup().id)}'

resource stockage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: nomStockage
  location: location
  sku: { name: 'Standard_LRS' }
  kind: 'StorageV2'
  properties: {
    supportsHttpsTrafficOnly: false // HTTP accepté
    minimumTlsVersion: 'TLS1_0'     // TLS obsolète
    allowBlobPublicAccess: true     // conteneurs publics possibles
  }
}
