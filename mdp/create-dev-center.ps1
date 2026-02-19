Write-Host "Activating/updating Azure Dev Center extension..."
az extension add --name devcenter --upgrade

Write-host "Creating Dev Center $devCenterName in $location..."
az devcenter admin devcenter create --name $devCenterName `
                                    --resource-group $resourceGroup `
                                    --location $location
$devCenterId = az devcenter admin devcenter show --name $devCenterName `
                                                 --resource-group $resourceGroup `
                                                 --query id -o tsv

Write-Host "Creating Dev Center project $devCenterProjectName in Dev Center $devCenterName..."
az devcenter admin project create --name $devCenterProjectName `
                                  --resource-group $resourceGroup `
                                  --location $location `
                                  --dev-center-id $devCenterId
$devCenterProjectId = az devcenter admin project show --name $devCenterProjectName `
                                                      --resource-group $resourceGroup `
                                                      --query id -o tsv