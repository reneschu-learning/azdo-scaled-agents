Write-Host "Creating custom role 'DevOps Infrastructure Network Contributor' on resource group $resourceGroup..."
$roleDefinitionTemplate = Get-Content -Raw -Path ./DevOpsInfrastructureNetworkContributor.json
$roleDefinition = $roleDefinitionTemplate -replace "{subscriptionId}", $subscriptionId -replace "{resourceGroup}", $resourceGroup
$roleDefinition | Out-File -FilePath ./CustomRoleDefinition.json -Force

az role definition create --role-definition ./CustomRoleDefinition.json
Remove-Item -Path ./CustomRoleDefinition.json

Write-Host "Creating virtual network $vNetName..."
az network vnet create --name $vNetName `
                       --resource-group $resourceGroup `
                       --location $location `
                       --address-prefixes 10.0.0.0/16

Write-Host "Assigning 'DevOps Infrastructure Network Contributor' role to MDP on virtual network $vNetName..."
$oid = az ad sp list --display-name DevOpsInfrastructure --query "[0].{id:id}" -o tsv
az role assignment create --assignee $oid `
                          --role "DevOps Infrastructure Network Contributor" `
                          --scope "/subscriptions/$subscriptionId/resourceGroups/$resourceGroup/providers/Microsoft.Network/virtualNetworks/$vNetName"

Write-Host "Creating subnet $resourceSubnetName for resources..."
az network subnet create --name $resourceSubnetName `
                         --resource-group $resourceGroup `
                         --vnet-name $vNetName `
                         --address-prefixes 10.0.1.0/24

Write-Host "Creating subnet $mdpSubnetName for MDP..."
az network subnet create --name $mdpSubnetName `
                         --resource-group $resourceGroup `
                         --vnet-name $vNetName `
                         --address-prefixes 10.0.2.0/24 `
                         --delegations Microsoft.DevOpsInfrastructure/pools