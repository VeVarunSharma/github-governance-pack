# Copilot Instructions

These instructions apply to all GitHub Copilot interactions in this repository.

## Code Standards

- Follow the project's existing coding conventions and style guides
- Prefer readability and maintainability over cleverness
- Use meaningful, descriptive variable and function names
- Add comments only when the code's intent is not obvious from the code itself
- Keep functions focused and small — prefer single-responsibility

## Security Requirements

- Never include secrets, API keys, passwords, or tokens in code
- Never include personally identifiable information (PII) in code or comments
- Use parameterized queries for all database access — never concatenate user input into SQL
- Validate and sanitize all user input at system boundaries
- Use established cryptographic libraries — do not implement custom cryptography
- Follow the principle of least privilege for all access patterns
- Set secure defaults for cookies: httpOnly, secure, sameSite=strict
- Always use HTTPS for external API calls

## Error Handling

- Use structured error handling (try/catch, Result types) — do not silently swallow errors
- Log errors with sufficient context for debugging but without leaking sensitive data
- Return meaningful error messages to callers — do not expose stack traces or internal details

## Testing

- Write unit tests for all new functions and methods
- Cover edge cases: null/undefined inputs, empty collections, boundary values
- Tests must be deterministic — no reliance on external services, timing, or ordering
- Aim for meaningful coverage, not just line coverage

## Dependencies

- Prefer well-maintained, widely-used libraries over custom implementations
- Verify dependency licenses are compatible before adding
- Pin dependency versions in lock files
- Do not add dependencies without checking for known vulnerabilities

## Documentation

- Update relevant documentation when changing functionality
- Include docstrings or JSDoc comments for all public APIs
- Keep README files current with setup and usage instructions

## Governance

- All generated code is subject to human review before merging
- Flag any suggestions involving authentication, authorization, or data handling for security review
- Do not generate code that bypasses or weakens existing security controls
- Follow conventional commit message format when suggesting commit messages
