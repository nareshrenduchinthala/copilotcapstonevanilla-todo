---
name: sdlc-run
description: Start or resume one Confluence-backed user-story execution
agent: SDLC Orchestra
---
Execute the SDLC workflow for the requested story ID and optional target phase. Read the supplied Confluence page title or page ID from the request or ask for it if missing. Create and maintain `user-stories/<STORY-ID>/` using the standard phase folders. Use the matching reusable phase agent and skill. Stop at requirements approval, implementation approval, PR publication approval, and merge approval boundaries.

Natural examples:

- `run userstory-1`
- `run userstory-2 through implementation`

For a story run, create `feature/<STORY-ID>` and eventually publish exactly one PR for that story to `main`.
