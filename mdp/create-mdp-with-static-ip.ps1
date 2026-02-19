. ../config.ps1
. ./mdp-config.ps1

. ../base-setup.ps1

. ./create-dev-center.ps1

Write-Host "Installing/upgrading MDP extension..."
az extension add --name mdp --upgrade

Write-Host "Creating MDP for organization $organizationName..."
az mdp pool create --name $mdpPoolName `
                   --resource-group $resourceGroup `
                   --location $location `
                   --devcenter-project-id $devCenterProjectId `
                   --maximum-concurrency 2 `
                   --agent-profile agent-profile.json `
                   --fabric-profile fabric-profile-static-ip.json `
                   --organization-profile organization-profile.json

Write-Host "MDP $mdpPoolName created successfully."