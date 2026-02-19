. ../config.ps1
. ./mdp-config.ps1

. ../base-setup.ps1

. ./create-dev-center.ps1

. ./create-network.ps1

Write-Host "Installing/upgrading MDP extension..."
az extension add --name mdp --upgrade

Write-Host "Creating MDP for organization $organizationName..."
$fabricTemplate = Get-Content -Raw -Path ./fabric-profile-vnet.json
$fabricProfile = $fabricTemplate -replace "{subscriptionId}", $subscriptionId -replace "{resourceGroup}", $resourceGroup -replace "{vNetName}", $vNetName -replace "{subnetName}", $mdpSubnetName
$fabricProfile | Out-File -FilePath ./fabric-profile-with-vnet.json -Force

az mdp pool create --name $mdpPoolName `
                   --resource-group $resourceGroup `
                   --location $location `
                   --devcenter-project-id $devCenterProjectId `
                   --maximum-concurrency 2 `
                   --agent-profile agent-profile.json `
                   --fabric-profile ./fabric-profile-with-vnet.json `
                   --organization-profile organization-profile.json

Remove-Item -Path ./fabric-profile-with-vnet.json

Write-Host "MDP $mdpPoolName created successfully."
Write-Host "See https://learn.microsoft.com/en-us/azure/devops/managed-devops-pools/configure-networking?view=azure-devops&tabs=azure-cli#restrict-outbound-connectivity for more information on how to restrict outbound connectivity for MDP pools."