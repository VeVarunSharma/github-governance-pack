# MCP Server Governance Policy

**Scope**: All MCP servers used with GitHub Copilot or AI tools in [Organization Name].

## Principle

Only pre-approved MCP servers may be used. If it's not in `.vscode/mcp.json`, it's not approved.

## Risk Tiers

| Tier | Operations | Approval | Examples |
|------|-----------|----------|----------|
| **Low** | Read-only, scoped | Auto-approve + logging | List issues, search code, read files |
| **Medium** | Write, create, scoped external | User confirms each call | Create issue, write file, send message |
| **High** | Destructive, PII, broad access | Second-party approval | Delete resources, access PII, run shell |
| **Critical** | Irreversible, production, cross-system | Security team sign-off | Deploy, modify security config |

## Approval Process

1. Submit request (server name, source, tools exposed, data access scope)
2. Security team reviews source code, permissions, network behavior
3. Classify each tool by risk tier
4. Record approval below and add to `.vscode/mcp.json`
5. Re-review quarterly or on major version change

## Approved Servers

| Server | Source | Risk Tier | Approved | Next Review |
|--------|--------|-----------|----------|-------------|
| `github-mcp-server` | `ghcr.io/github/github-mcp-server` | Medium | YYYY-MM-DD | YYYY-MM-DD |
| *(add servers here)* | | | | |

## Configuration Rules

- Secrets via `inputs` only — never hardcoded in `mcp.json`
- Use fine-grained tokens with minimum scopes
- Remote servers must use TLS
- All tool invocations must be logged

---

*Reference: [MCP Specification](https://modelcontextprotocol.io/) · [VS Code MCP Docs](https://code.visualstudio.com/docs/copilot/customization/mcp-servers)*
