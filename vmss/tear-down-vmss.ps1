. ../config.ps1
. ./vmss-config.ps1

Write-Host "Setting subscription to $subscriptionId..."
az account set -s $subscriptionId

Write-Host "Deleting VMSS $vmssName in resource group $resourceGroup..."
az vmss delete --name $vmssName `
               --resource-group $resourceGroup

Write-Host "Deleting VMSS vNet $($vmssName)VNET in resource group $resourceGroup..."
az network vnet delete --name "$($vmssName)VNET" `
                       --resource-group $resourceGroup