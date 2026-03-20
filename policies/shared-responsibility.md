# Shared Responsibility Model

What GitHub manages vs. what your organization manages.

| Area | GitHub | You | Config Surface |
|------|--------|-----|----------------|
| **Platform infrastructure** | Hosts, secures, patches GHEC | N/A (GHES: you manage infra) | — |
| **Identity & SSO** | Provides SAML/SCIM integration | Configures IdP, enforces MFA | UI |
| **Access control** | Provides roles, teams, orgs | Assigns roles, reviews access quarterly | UI + API |
| **Rulesets & branch protection** | Provides ruleset engine | Creates, configures, maintains rules | UI + API + Terraform |
| **Code scanning (CodeQL)** | Provides engine + default queries | Enables, configures, triages alerts | UI + YAML |
| **Secret scanning** | Provides detection engine | Enables push protection, adds custom patterns | UI + API |
| **Dependabot** | Provides engine + vuln database | Configures ecosystems, reviews PRs | YAML in repo |
| **Audit logging** | Generates events, provides streaming | Configures destination, monitors, retains | UI + API |
| **Copilot data handling** | Processes in-memory, no training on Enterprise data | Defines usage policy, content exclusions | UI (org settings) |
| **Copilot code quality** | Provides AI suggestions | Reviews all AI code, enforces PR standards | Process |
| **MCP servers** | Does not host or manage | Provisions, secures, governs, monitors | Code (mcp.json) |
| **Compliance** | Provides certifications (SOC2, ISO 27001) | Maps controls to regulations, maintains evidence | Process |

---

*Reference: [GitHub Trust Center](https://github.com/trust-center) · [GitHub Well-Architected Framework](https://wellarchitected.github.com/)*
