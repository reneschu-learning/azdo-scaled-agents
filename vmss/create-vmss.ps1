. ../config.ps1
. ./vmss-config.ps1

. ../base-setup.ps1

Write-Host "Creating Service Principal $servicePrincipalName with role 'Contributor' on resource group $resourceGroup..."
az ad sp create-for-rbac --name $servicePrincipalName `
                          --role "Contributor" `
                          --scopes "/subscriptions/$subscriptionId/resourceGroups/$resourceGroup"
$oid = az ad sp list --display-name $servicePrincipalName --query "[].{id:id}" -o tsv
az role assignment create --assignee $oid `
                          --role "Reader" `
                          --scope "/subscriptions/$subscriptionId"

Write-Host "Creating VMSS $vmssName in resource group $resourceGroup..."
az vmss create --name $vmssName `
               --resource-group $resourceGroup `
               --image Ubuntu2204 `
               --vm-sku Standard_D2ads_v7 `
               --storage-sku Premium_LRS `
               --ephemeral-os-disk true `
               --os-disk-caching readonly `
               --authentication-type SSH `
               --generate-ssh-keys `
               --instance-count 2 `
               --disable-overprovision `
               --upgrade-policy-mode manual `
               --single-placement-group false `
               --platform-fault-domain-count 1 `
               --load-balancer '""' `
               --orchestration-mode Uniform

Write-Host "Azure resources created successfully."
Write-Host "Now create the VMSS pool as described at https://learn.microsoft.com/en-us/azure/devops/pipelines/agents/scale-set-agents?view=azure-devops#create-the-scale-set-agent-pool"