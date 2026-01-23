## CI/CD Pipeline Setup

### 1. Prerequisites
- Azure subscription with Owner access
- GitHub repository with admin rights
- Azure CLI installed

### 2. Configure OIDC Authentication
```bash
# Login to Azure
az login

# Run OIDC setup script
chmod +x .github/workflows/oidc-setup.sh
./.github/workflows/oidc-setup.sh
3. Set GitHub Repository Variables
Navigate to Settings > Variables > Actions and add:
Table
Copy
Variable	Example Value
AZURE_CLIENT_ID	abc123... (from script)
AZURE_SUBSCRIPTION_ID	xyz789... (from script)
AZURE_TENANT_ID	def456... (from script)
BACKEND_RESOURCE_GROUP	terraform-state-rg
BACKEND_STORAGE_ACCOUNT	tfstatestoreabc123
BACKEND_CONTAINER	tfstate
ENVIRONMENT	production (or development for dev branch)
4. Configure Environment Protection Rules
Go to Settings > Environments
Click New environment → Name it production
Enable Required reviewers and add your team
(Optional) Add deployment branch rule: main
Repeat for development environment (no reviewers needed)
5. Create Backend Storage Account
bash
Copy
# Run once to create state storage
az group create --name terraform-state-rg --location EastUS2
az storage account create \
  --resource-group terraform-state-rg \
  --name tfstatestore<unique> \
  --sku Standard_LRS \
  --encryption-services blob
az storage container create \
  --name tfstate \
  --account-name tfstatestore<unique>
6. Test the Pipeline
Create a feature branch: git checkout -b feature/test
Make a Terraform change (e.g., update tag)
Push and create PR: git push origin feature/test
GitHub Actions will automatically run plan and comment results
After approval, merge to main → apply runs with manual approval
Security Best Practices
No long-lived secrets: OIDC tokens expire after 1 hour
Least privilege: Service Principal has Contributor only on target subscription
State encryption: Azure Storage encryption-at-rest enabled
Approval gates: Production environment requires manual review
Plan artifacts: Stored for 7 days for audit trail
Copy

### Key Features

| Feature | Implementation |
|---------|----------------|
| **OIDC Authentication** | No secrets stored in GitHub; uses federated identity |
| **Environment Separation** | `dev.tfvars` and `prod.tfvars` with distinct state files |
| **PR Plan Comments** | Automated plan output posted to pull requests |
| **Approval Gates** | GitHub Environments with required reviewers |
| **Format & Validation** | Fails fast on code quality issues |
| **Plan Persistence** | Plan file uploaded as artifact for apply job |
| **Backend Config** | Dynamic backend config via variables (not hardcoded) |

The pipeline is now **enterprise-ready**, **security-compliant**, and **employer-reviewable**—demonstrating modern IaC automation best practices.
