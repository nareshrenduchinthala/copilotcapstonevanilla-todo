---
name: sdlc-run
description: Start or resume one Confluence-backed user-story execution
agent: SDLC Orchestra
---
Execute the SDLC workflow for the requested story ID and optional target phase. Read the supplied Confluence page title or page ID from the request or ask for it if missing. Treat it as the story source and create a separate Confluence page titled `<STORY-ID> - Execution Summary` when the execution starts. Create and maintain `user-stories/<STORY-ID>/` using the standard phase folders. Use the matching reusable phase agent and skill. Update the execution-summary page after each completed phase when Confluence is available. Stop at requirements approval, implementation approval, PR publication approval, and merge approval boundaries. Add a PR URL to the local status and execution-summary page only after the PR exists and the human supplies its URL.

Natural examples:

- `run userstory-1`
- `run userstory-2 through implementation`

For a story run, create `feature/<STORY-ID>` and eventually publish exactly one PR for that story to `main`.
