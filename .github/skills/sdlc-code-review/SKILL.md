---
name: sdlc-code-review
description: Review a code change read-only for actionable correctness and quality risks
---
# Code review checklist

Review the actual diff and relevant callers/tests against `requirements.md`:

- **Correctness:** behavior matches each relevant requirement and acceptance criterion.
- **Security:** no secrets in output; inputs and trust boundaries are handled safely.
- **Error handling:** API failures, missing files, empty repositories, and invalid data have defined behavior.
- **Tests:** happy path and relevant not-found/missing-field/invalid-input cases are covered.
- **Clarity and DRY:** names and logic are understandable; meaningful duplication is identified.
- **Dependency safety:** inspect manifest/lockfile changes and available repository checks; do not claim vulnerability scanning without evidence.

Report only actionable findings with severity, file/line, evidence, impact, and a suggested fix/test. Do not edit files. State limitations.
