# Config Templates

Drop-in governance configuration files. Copy these into your repositories and customize.

## Quick Start

1. Copy the files you need into your repository
2. Replace `@org/` team references with your actual org and team names
3. Adjust patterns and values to match your environment
4. Commit and push

## Files

| File | Copy To | Purpose |
|------|---------|---------|
| `CODEOWNERS` | `.github/CODEOWNERS` | Code ownership for review routing |
| `SECURITY.md` | `SECURITY.md` | Vulnerability reporting policy |
| `dependabot.yml` | `.github/dependabot.yml` | Automated dependency updates |
| `repository-ruleset.json` | Import via API or UI | Branch/tag protection rules |

The root-level `.editorconfig`, `.gitignore`, `.gitattributes`, and `.pre-commit-config.yaml` in this repo are also ready-to-copy templates.
