---
applyTo: "**/security/**,**/*.pem,**/*.key,**/auth/**,**/crypto/**,**/credentials/**"
---

# Security-Sensitive Code Instructions

This file provides additional Copilot instructions for security-sensitive paths.
These instructions supplement (do not replace) the repository-level instructions.

## Heightened Requirements

- All code in these paths undergoes mandatory security team review via CODEOWNERS
- Do not suggest placeholder or stub implementations for security functions
- Every authentication and authorization decision must be logged
- All cryptographic operations must use vetted, audited libraries (e.g., libsodium, OpenSSL)
- Never suggest disabling TLS verification, certificate validation, or security headers
- Input validation must be defense-in-depth: validate at every trust boundary, not just the entry point
- Secrets must be loaded from environment variables or a secrets manager — never from files in the repo

## Prohibited Patterns

- No hardcoded credentials, tokens, or connection strings
- No use of MD5 or SHA-1 for security purposes (use SHA-256+ or bcrypt/argon2 for passwords)
- No eval(), exec(), or dynamic code execution with user-supplied input
- No use of `dangerouslySetInnerHTML` or equivalent without sanitization
- No disabling of CORS, CSP, or other security headers
- No wildcard permissions in IAM policies or RBAC roles

## Preferred Patterns

- Use constant-time comparison for secrets and tokens
- Use prepared statements or parameterized queries exclusively
- Implement rate limiting on authentication endpoints
- Use structured logging with correlation IDs for audit trails
- Apply the principle of least privilege in all access control suggestions
