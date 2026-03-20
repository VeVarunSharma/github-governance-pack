# Terraform — GitHub Governance as Code

Codify your GitHub organization settings, team structure, and repository rulesets using the [GitHub Terraform Provider](https://registry.terraform.io/providers/integrations/github/latest).

## Why

Many GitHub governance settings are UI-only. Terraform makes them:
- **Version-controlled** — changes are tracked in git
- **Reviewable** — changes go through pull requests
- **Repeatable** — apply consistent settings across orgs
- **Auditable** — drift detection shows unauthorized changes

## Prerequisites

- [Terraform](https://www.terraform.io/) >= 1.5
- GitHub Personal Access Token or GitHub App with admin:org scope
- Organization admin permissions

## Quick Start

```bash
cd terraform/
cp terraform.tfvars.example terraform.tfvars  # Edit with your values
terraform init
terraform plan    # Review changes
terraform apply   # Apply governance settings
```

## Files

| File | Purpose |
|------|---------|
| `main.tf` | Provider configuration |
| `variables.tf` | Configurable inputs |
| `organization.tf` | Org-level settings |
| `teams.tf` | Team structure and membership |
| `rulesets.tf` | Repository rulesets (branch/tag protection) |
| `terraform.tfvars.example` | Example variable values |
