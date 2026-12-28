# User-story executions

Each story execution is isolated under `user-stories/<STORY-ID>/`.

```text
user-stories/<STORY-ID>/
  confluence.md
  execution-status.md
  01-requirements/
  02-architecture/
  03-design-review/
  04-implementation-plan/
  05-implementation/
  06-code-review/
  07-verification/
  08-pull-request/
```

Use `/sdlc-run` with the story ID and, when known, the Confluence page title or page ID. The orchestration agent creates and maintains this structure.

Natural execution prompt:

```text
run userstory-1
```

Each story run creates `feature/<STORY-ID>` and, after approval, one story-specific PR to `main`.

The supplied page in the `copilotcap` Space (`copilotcapstonevanilla-todo`) under `https://epam-team-lkajbv5j.atlassian.net/wiki` remains the story source. Orchestra creates a separate `<STORY-ID> - Execution Summary` page for each execution and updates it after each completed phase. The PR URL is added only after the PR exists and the human supplies the URL.
