# Contributing to the GitHub Governance Pack

Thank you for your interest in improving this governance pack. Contributions help make GitHub governance more accessible for government and regulated enterprise customers.

## How to Contribute

1. **Fork** this repository
2. **Create a branch** for your changes (`git checkout -b feature/your-improvement`)
3. **Make your changes** following the guidelines below
4. **Submit a pull request** using the PR template

## Contribution Guidelines

### Scope

Contributions should align with the governance pack's purpose:
- Governance policies, templates, and checklists for GitHub Enterprise
- Copilot and MCP governance artifacts
- Application security guidance
- Well-Architected Framework alignment

### Quality Standards

- Use professional, direct language appropriate for government and enterprise audiences
- No emojis in governance documents
- Include WAF pillar mapping for new artifacts
- Clearly distinguish between UI-only settings and code-expressible configurations
- Reference (do not duplicate) the GitHub Well-Architected Framework

### Commit Messages

Follow [Conventional Commits](https://www.conventionalcommits.org/):

```
<type>(<scope>): <description>

[optional body]

[optional footer(s)]
```

Types: `docs`, `feat`, `fix`, `chore`, `refactor`
Scopes: `governance`, `copilot`, `mcp`, `security`, `checklists`, `config`

Examples:
- `docs(copilot): add content exclusion pattern for HIPAA paths`
- `feat(mcp): add risk classification for database MCP server`
- `fix(checklists): correct audit cadence for compliance review`

### Pull Request Requirements

- Fill out the PR template completely, including the AI Assistance Disclosure section
- Ensure all existing cross-references remain valid
- Update `README.md` if adding new files to the repo structure
- Request review from appropriate CODEOWNERS

## Code of Conduct

All contributors are expected to follow our [Code of Conduct](CODE_OF_CONDUCT.md).

## Questions

If you have questions about contributing, open a discussion or contact the platform team.
