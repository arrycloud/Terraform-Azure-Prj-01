#!/bin/bash
# Setup Azure OIDC for GitHub Actions
# Based on: https://thomasthornton.cloud/2025/05/15/deploy-terraform-to-azure-with-oidc-and-github-actions/

set -e

# UPDATE THESE VALUES
APP_DISPLAY_NAME="github-actions-terraform"
GITHUB_REPO="your-org/terraform-azure"  # format: owner/repo
ENVIRONMENT="production"

echo "Creating Azure AD Application and Service Principal..."
APP=$(az ad app create --display-name "$APP_DISPLAY_NAME" --query appId -o tsv)
SP=$(az ad sp create --id $APP --query id -o tsv)

echo "Waiting for propagation..."
sleep 15

echo "Creating federated credentials for GitHub..."
cat > params.json <<EOF
{
  "name": "github-main-branch",
  "issuer": "https://token.actions.githubusercontent.com",
  "subject": "repo:$GITHUB_REPO:environment:$ENVIRONMENT",
  "description": "GitHub Actions main branch deployments",
  "audiences": ["api://AzureADTokenExchange"]
}
EOF

az ad app federated-credential create --id $APP --parameters @params.json
rm params.json

echo "Assigning Contributor role to subscription..."
SUB_ID=$(az account show --query id -o tsv)
az role assignment create \
  --role "Contributor" \
  --subscription "$SUB_ID" \
  --assignee-object-id "$SP" \
  --assignee-principal-type "ServicePrincipal"

echo ""
echo "=== GitHub Repository Variables to Add ==="
echo "AZURE_CLIENT_ID: $APP"
echo "AZURE_SUBSCRIPTION_ID: $SUB_ID"
echo "AZURE_TENANT_ID: $(az account show --query tenantId -o tsv)"
echo "BACKEND_RESOURCE_GROUP: terraform-state-rg"
echo "BACKEND_STORAGE_ACCOUNT: yourtfstatestore"
echo "BACKEND_CONTAINER: tfstate"
echo "ENVIRONMENT: production"
echo ""
echo "Add these under Settings > Variables > Actions in your GitHub repo"
