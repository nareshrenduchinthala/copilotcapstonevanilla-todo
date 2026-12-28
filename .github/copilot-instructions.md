# Agentic SDLC workflow

- Follow the eight phases in `README.md` and use the corresponding phase prompt and custom agent.
- Use the SDLC Orchestra agent for a user-story execution unless a human explicitly selects one phase agent.
- Run one user story at a time. Create `user-stories/<STORY-ID>/` and preserve the per-phase evidence under `01-requirements/`, `02-architecture/`, `03-design-review/`, `04-implementation-plan/`, `05-implementation/`, `06-code-review/`, `07-verification/`, and `08-pull-request/`.
- Reuse the `sdlc-*` skills instead of duplicating phase behavior in agents or prompts.
- Use Confluence only for the configured Space `copilotcap` ("copilotcapstonevanilla-todo"). The story page or page ID supplied for an execution is the source of truth. Do not update Confluence when the required integration is unavailable; report the blocker and leave the local overview current.
- Use the workspace-local Atlassian MCP server for Confluence OAuth and page operations. Never place API tokens or credentials in `.github/`, source files, prompts, or commits.
- Update the local execution overview and, when integration is available, the Confluence execution summary after each phase. Add a PR link only after PR publication is approved and the PR exists.
- Treat the supplied user story and user answers as the source of truth. Ask clarifying questions for ambiguity; do not silently invent requirements, constraints, or technology choices.
- Keep each phase's deliverable current, trace decisions to requirements, and record assumptions, risks, unresolved questions, and out-of-scope items explicitly.
- Do not begin production-code edits until the human has explicitly approved implementation in chat and `.github/sdlc-approvals.json` has `implementationApproved: true`. Do not alter or create that file; only the human may do so.
- Do not publish or merge a PR until the human has explicitly approved publication in chat and the local approval file has `prApproved: true`. Do not merge without separate explicit human authorization.
- Never claim an approval, test, review, commit, or PR action occurred unless it actually did. Report blockers and test failures plainly.
- Keep reviews read-only. Do not expand the approved scope to address unrelated issues.
