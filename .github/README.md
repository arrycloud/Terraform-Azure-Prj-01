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

### 3. Set GitHub Repository Variables
Navigate to Settings > Variables > Actions and add:

| Variable                  | Example Value                                  |
| ------------------------- | ---------------------------------------------- |
| `AZURE_CLIENT_ID`         | `abc123...` (from script)                      |
| `AZURE_SUBSCRIPTION_ID`   | `xyz789...` (from script)                      |
| `AZURE_TENANT_ID`         | `def456...` (from script)                      |
| `BACKEND_RESOURCE_GROUP`  | `terraform-state-rg`                           |
| `BACKEND_STORAGE_ACCOUNT` | `tfstatestoreabc123`                           |
| `BACKEND_CONTAINER`       | `tfstate`                                      |
| `ENVIRONMENT`             | `production` (or `development` for dev branch) |

### 4. Configure Environment Protection Rules
1. Go to Settings > Environments
2. Click New environment → Name it production
3. Enable Required reviewers and add your team
4. (Optional) Add deployment branch rule: main
5. Repeat for development environment (no reviewers needed)
