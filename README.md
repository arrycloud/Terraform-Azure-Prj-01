# Enterprise Terraform Azure Infrastructure

## Architecture
- Resource Group per environment
- Hub-and-spoke VNet with fine-grained subnets
- NSG with least-privilege SSH ingress
- Ubuntu 22.04 VM with Standard SKU public IP
- Remote state in Azure Storage with versioning & locking
- Modular layout for reusability across projects

## Security Highlights
- No secrets in code; SSH key injected via file path (CI runner)
- NSG restricts SSH to approved CIDRs per environment
- Resource-level tagging for cost & compliance
- State blob is private & requires storage keys

## Local Deployment
1. az login  # (or use SP env-vars)
2. cp backend.hcl.example backend.hcl && edit values
3. terraform init -backend-config=backend.hcl
4. terraform plan -var-file=environments/dev.tfvars
5. terraform apply -var-file=environments/dev.tfvars

## CI/CD (GitHub Actions / Azure DevOps)
- Set ARM_* service-principal secrets
- Store backend.hcl securely as pipeline variable
- Steps: fmt ‑check, validate, plan (approval), apply

## Extending
- Add Key Vault module & store SSH public key as secret
- Swap VM module for Azure App Service module (included stub)
- Add Azure Storage Account module (stub provided)
- Enable diagnostic settings & Azure Policy for governance
