# GitHub Governance Pack

A hands-on governance starter kit for GitHub Enterprise. Drop-in configs, automation scripts, Terraform, and slim policy templates — aligned to the [GitHub Well-Architected Framework](https://wellarchitected.github.com/).

**Audience**: Government security reviewers · Enterprise platform teams · Architects

## What's in the Box

| Directory | What It Is | How You Use It |
|-----------|-----------|----------------|
| `.github/` | PR template, issue templates, Copilot instructions, path-specific AI rules, governance CI workflows | Copy into your repos |
| `.vscode/` | MCP server allowlist, Copilot settings, recommended extensions | Copy into your repos |
| `config-templates/` | CODEOWNERS, SECURITY.md, dependabot.yml, repository ruleset JSON | Copy, customize, deploy |
| `scripts/` | Org audit, repo compliance checks, CODEOWNERS validation (`gh` CLI) | Run against your org |
| `terraform/` | Org settings, teams, rulesets as infrastructure-as-code | `terraform plan` + `apply` |
| `policies/` | Copilot usage, MCP servers, agent permissions, shared responsibility | Customize and distribute |

Plus: `.editorconfig`, `.gitignore`, `.gitattributes`, `.pre-commit-config.yaml`, `AGENTS.md` at the root.

## Quick Start

```bash
# 1. Clone
git clone https://github.com/your-org/github-governance-pack.git
cd github-governance-pack

# 2. Copy configs into your target repo
cp -r .github/ /path/to/your-repo/.github/
cp -r .vscode/ /path/to/your-repo/.vscode/
cp .editorconfig .gitignore .gitattributes .pre-commit-config.yaml AGENTS.md /path/to/your-repo/

# 3. Customize config templates
cp config-templates/CODEOWNERS /path/to/your-repo/.github/CODEOWNERS
cp config-templates/SECURITY.md /path/to/your-repo/SECURITY.md
cp config-templates/dependabot.yml /path/to/your-repo/.github/dependabot.yml
# Edit @org/ team references to match your org

# 4. Audit your org
./scripts/audit-org-settings.sh your-org-name
./scripts/check-repo-compliance.sh your-org-name

# 5. (Optional) Apply governance as code
cd terraform/
cp terraform.tfvars.example terraform.tfvars  # Edit values
terraform init && terraform plan
```

## Well-Architected Alignment

This pack maps to the five pillars of the [GitHub Well-Architected Framework](https://wellarchitected.github.com/):

| Pillar | How This Pack Supports It |
|--------|--------------------------|
| **Governance** | Rulesets, policies, audit scripts, checklists, Terraform-codified org settings |
| **Application Security** | MCP allowlists, content exclusion, secret scanning guidance, pre-commit hooks |
| **Collaboration** | CODEOWNERS, PR templates, issue templates, path-specific Copilot instructions |
| **Productivity** | Copilot instructions, Dependabot config, editor settings, recommended extensions |
| **Architecture** | MCP trust boundaries, shared responsibility model, agent permission tiers |

We reference the framework — we don't duplicate it. Visit [wellarchitected.github.com](https://wellarchitected.github.com/) for the full pillar documentation.

## Key Technical Artifacts

### MCP Server Allowlist (`.vscode/mcp.json`)
Only approved servers, secrets via runtime inputs — never hardcoded. See [MCP Server Policy](policies/mcp-server-policy.md).

### Copilot Instructions (`.github/copilot-instructions.md`)
Repository-level coding standards that Copilot follows. Path-specific rules in `.github/instructions/` apply stricter standards to security and infrastructure code.

### Governance CI (`.github/workflows/governance-checks.yml`)
Validates required files exist, checks MCP config for hardcoded secrets, and validates CODEOWNERS syntax on every PR.

### Terraform Governance (`terraform/`)
Codify org settings, team structure, and rulesets as IaC. No more manual UI configuration. See [terraform/README.md](terraform/README.md).

### Audit Scripts (`scripts/`)
Run `audit-org-settings.sh` to check your org against policy. Run `check-repo-compliance.sh` to find repos missing governance files.

## What This Pack Does NOT Do

- **Enforce policies automatically** — configs require adoption; scripts require running
- **Replace GitHub admin controls** — it codifies and validates them
- **Guarantee compliance** — it's a starting point, not a certification
- **Duplicate the Well-Architected Framework** — it references and aligns to it

## Repository Structure

```
├── .github/
│   ├── copilot-instructions.md
│   ├── instructions/
│   │   ├── security.instructions.md
│   │   └── infrastructure.instructions.md
│   ├── PULL_REQUEST_TEMPLATE.md
│   ├── ISSUE_TEMPLATE/
│   │   ├── config.yml
│   │   ├── bug_report.md
│   │   ├── feature_request.md
│   │   ├── security_exception.md
│   │   └── access_request.md
│   └── workflows/
│       ├── governance-checks.yml
│       ├── markdown-lint.yml
│       └── stale.yml
├── .vscode/
│   ├── mcp.json
│   ├── settings.json
│   └── extensions.json
├── config-templates/
│   ├── CODEOWNERS
│   ├── SECURITY.md
│   ├── dependabot.yml
│   └── repository-ruleset.json
├── scripts/
│   ├── audit-org-settings.sh
│   ├── check-repo-compliance.sh
│   └── validate-codeowners.sh
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── organization.tf
│   ├── teams.tf
│   ├── rulesets.tf
│   └── terraform.tfvars.example
├── policies/
│   ├── copilot-usage-policy.md
│   ├── mcp-server-policy.md
│   ├── agent-permissions.md
│   └── shared-responsibility.md
├── .editorconfig
├── .gitattributes
├── .gitignore
├── .pre-commit-config.yaml
├── AGENTS.md
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
└── LICENSE
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Follow [conventional commits](https://www.conventionalcommits.org/).

## License

[CC-BY-4.0](LICENSE)
