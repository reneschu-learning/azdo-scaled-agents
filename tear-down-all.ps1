. ./config.ps1

Write-Host "Setting subscription to $subscriptionId..."
az account set -s $subscriptionId

Write-Host "Deleting resource group $resourceGroup..."
az group delete -n $resourceGroup -f Microsoft.Compute/virtualMachineScaleSets Microsoft.Compute/virtualMachines --yes