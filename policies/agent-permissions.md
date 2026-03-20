# AI Agent Permissions Policy

**Scope**: GitHub Copilot agent mode, Codex, and similar autonomous AI tools in [Organization Name].

## Key Difference

| | Code Completion | Agent Mode |
|---|---|---|
| Autonomy | Suggests code; you accept/reject | Plans and executes multi-step tasks |
| Actions | Suggestions only | Read files, run commands, create commits |
| Risk | Low — you review each suggestion | Medium–High — you review outcomes |

## Permission Tiers

| Tier | Operations | Governance |
|------|-----------|------------|
| **Safe** | Read files, search code, explain, lint, run tests | Auto-approve |
| **Supervised** | Edit files, create files, install deps, build, commit | Review diff before accepting |
| **Restricted** | Run shell commands, access APIs, modify CI/CD, push branches | Explicit approval per action |
| **Prohibited** | Force push, delete branches, modify permissions, access secrets, deploy to production | Never allow |

## Rules

1. **Review all agent-generated changes** in the diff view before accepting
2. **Agent output is untrusted input** — test it like any external contribution
3. **Restrict shell access** — approve each command individually
4. **No credential access** — agents must never see tokens or secrets directly
5. **File scope matters** — agents on security-sensitive paths require extra scrutiny

## Combined Risk: Agents + MCP

When an agent uses MCP servers, apply the **higher** risk tier of the two. An agent calling a high-risk MCP tool is a high-risk operation regardless of the agent tier.

---

*Reference: [AGENTS.md](../AGENTS.md) · [MCP Server Policy](mcp-server-policy.md)*
