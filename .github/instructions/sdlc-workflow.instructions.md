---
applyTo: "**"
---

# SDLC workflow instructions

- Execute a user story through the phase sequence unless the human requests a single phase.
- Keep all per-story evidence under `user-stories/<STORY-ID>/<phase>/`.
- Agents own phase decisions; prompts start phases; skills contain reusable phase procedures.
- Orchestra must validate the story ID, Confluence source, phase prerequisites, approval state, and handoff artifacts before starting work.
- Route each phase to its named agent; on agent failure, rejection, or requested changes, follow the orchestration skill's stop, escalation, and same-owner rework rules. Never skip a blocked or unapproved phase.
- Treat human feedback as non-approval unless explicitly approved. Resolve conflicts with the story or approved requirements by asking the human; trace revisions to acceptance criteria and rerun affected reviews and verification.
- Human approval is required before implementation, PR publication, and merge. Approval files may only be created or changed by the human.
- Confluence configuration:
  - Base URL: `https://epam-team-lkajbv5j.atlassian.net/wiki`
  - Space key: `copilotcap`
  - Space name: `copilotcapstonevanilla-todo`
  - Story discovery: page title or page ID supplied for the execution
  - MCP server: workspace-local `atlassian` HTTP server using Atlassian OAuth
- Add PR links to the local and Confluence execution summaries only after the human approves PR publication and the PR exists.
