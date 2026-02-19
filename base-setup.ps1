Write-Host "Setting subscription to $subscriptionId..."
az account set -s $subscriptionId

Write-Host "Creating resource group $resourceGroup in location $location..."
az group create -n $resourceGroup -l $location