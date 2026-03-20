# Governance Scripts

Automation scripts for auditing and validating GitHub governance using the [`gh` CLI](https://cli.github.com/).

## Prerequisites

- [GitHub CLI (`gh`)](https://cli.github.com/) installed and authenticated
- Appropriate permissions (org admin for org-level scripts)

## Scripts

| Script | Purpose |
|--------|---------|
| `audit-org-settings.sh` | Check organization settings against governance policy |
| `check-repo-compliance.sh` | Find repositories missing required governance files |
| `validate-codeowners.sh` | Validate CODEOWNERS file syntax and team references |
