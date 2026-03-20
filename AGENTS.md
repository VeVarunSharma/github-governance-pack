# Agent Instructions

This file provides instructions for AI agents (GitHub Copilot agent mode, Codex, and similar tools) operating in this repository.

## Repository Context

This is a governance documentation repository. It contains policies, templates, checklists, and configuration artifacts — not application code. Agents should treat all content as governance-sensitive documentation.

## Permitted Actions

- Read any file in the repository
- Suggest edits to documentation (markdown files)
- Create new documentation files following existing conventions
- Run markdown linting and validation commands
- Search for cross-references and broken links

## Restricted Actions

- Do NOT modify configuration files (.vscode/mcp.json, .vscode/settings.json) without explicit user approval
- Do NOT modify security policy documents (policies/, config-templates/SECURITY.md) without security team review
- Do NOT create or modify GitHub Actions workflows without platform team review
- Do NOT execute commands that modify the git history (force push, rebase on shared branches)

## Content Standards

When creating or editing governance documents:
- Use professional, direct language appropriate for government and enterprise audiences
- Do not use emojis in governance documents
- Reference the GitHub Well-Architected Framework pillars where relevant
- Clearly distinguish between UI-only settings and code-expressible configurations
- Use tables for structured data; prefer tables over prose for checklists and matrices
- Maintain consistent heading hierarchy (H1 for title, H2 for sections, H3 for subsections)

## Cross-Reference Requirements

When adding new artifacts:
1. Update the repo tree in the root README.md
2. Add to the relevant section README.md if one exists
3. Verify all relative links resolve correctly

## Commit Messages

Follow conventional commits format:
```
<type>(<scope>): <description>
```
Types: docs, feat, fix, chore, refactor
Scopes: governance, copilot, mcp, security, checklists, config, docs

## Testing

Before completing any task:
- Verify all modified markdown files are well-formed
- Check that cross-references point to existing files
- Ensure tables are properly formatted
