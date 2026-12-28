---
name: sdlc-pull-request
description: Prepare complete, evidence-based changelog and pull request content after human approval
---
# Pull request preparation

- Create one feature branch per story as `feature/<STORY-ID>` from `main`.
- Create one PR per story against `main`; do not combine stories in one PR.
- Title the PR with `<STORY-ID>: <lean story title>`.
- Add both the Confluence source-story URL and separate execution-summary page URL, plus the local execution-summary path, to the PR description.
- Add a PR URL to the execution status and separate Confluence execution-summary page only after publication approval, after the PR exists, and after the human supplies its URL. Never add the PR URL to or overwrite the source-story page.

Inspect the final diff, review findings, verification results, and limitations. Prepare a changelog entry and a PR description containing:

1. **Summary** — two or three sentences describing what was built and why.
2. **Changes Made** — bullets for each added/modified file and its reason.
3. **Test Evidence** — actual test output or a CI link; identify skipped checks.
4. **Known Limitations** — unresolved, not-found, and out-of-scope items.
5. **Reviewer Checklist** — actionable tick boxes.

Show the proposed content to the human and wait for explicit approval before publishing. Require `prApproved: true` locally; never alter the human-managed approval file or merge without separate approval.
