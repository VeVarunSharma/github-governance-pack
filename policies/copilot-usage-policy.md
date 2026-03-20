# Copilot Usage Policy

**Scope**: All developers with GitHub Copilot access in [Organization Name].

## Rules

1. **Copilot is an assistant, not an author.** You own every line you commit.
2. **All AI-generated code undergoes standard PR review.** No exceptions.
3. **Do not paste sensitive data** (PII, credentials, classified info) into Copilot Chat.
4. **Public code filter is set to Block.** Do not change this.
5. **Content exclusion patterns are enforced.** Do not attempt to circumvent them.

## Data Sensitivity Tiers

| Tier | Copilot Status | Examples |
|------|---------------|----------|
| Public / Low | Fully enabled | Open-source, documentation, demos |
| Internal / Moderate | Enabled with content exclusions | Business apps, internal APIs |
| Restricted / High | Disabled at repo or org level | PII processing, crypto, classified |

## What Data Leaves Your Machine

- File contents open in the IDE (subject to exclusions)
- Copilot Chat prompts
- File paths and language identifiers
- **NOT retained** for model training (Copilot Business/Enterprise)

## Review Cadence

This policy is reviewed [quarterly] by [Security Team]. Copilot audit events are reviewed monthly.

---

*Reference: [GitHub Copilot Trust Center](https://copilot.github.trust.page/) · [Content Exclusion Docs](https://docs.github.com/en/copilot/concepts/context/content-exclusion)*
