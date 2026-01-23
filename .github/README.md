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
