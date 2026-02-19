. ../config.ps1
. ./mdp-config.ps1

Write-Host "Setting subscription to $subscriptionId..."
az account set -s $subscriptionId

Write-Host "Deleting MDP $mdpPoolName..."
az mdp pool delete --name $mdpPoolName `
                   --resource-group $resourceGroup `
                   --yes

Write-Host "Deleting Dev Center project $devCenterProjectName..."
az devcenter admin project delete --name $devCenterProjectName `
                                  --resource-group $resourceGroup `
                                  --yes

Write-Host "Deleting Dev Center $devCenterName..."
az devcenter admin devcenter delete --name $devCenterName `
                                    --resource-group $resourceGroup `
                                    --yes