---
applyTo: "**/*.tf,**/*.bicep,**/*.tfvars,**/infrastructure/**,**/*.yml"
---

# Infrastructure Code Instructions

This file provides additional Copilot instructions for infrastructure-as-code.

## Requirements

- All resources must include appropriate tags: environment, owner, cost-center, governance-tier
- Use managed identities over service principal secrets where available
- Enable diagnostic logging and monitoring on all provisioned resources
- Network security groups must follow deny-by-default, allow-by-exception
- Storage accounts must enforce HTTPS-only and disable public blob access by default
- Databases must enforce encryption at rest and in transit
- Use private endpoints over public endpoints where available

## Terraform-Specific

- Always specify required_providers with version constraints
- Use remote backend for state (never local in shared environments)
- Never store secrets in .tfvars files — use environment variables or a secrets manager
- Use data sources to reference existing resources rather than hardcoding IDs
- Tag all resources with a "managed-by = terraform" label

## Bicep-Specific

- Use modules for reusable resource definitions
- Parameterize environment-specific values (never hardcode)
- Use secure() decorator for sensitive parameters
- Apply resource locks on production resources
