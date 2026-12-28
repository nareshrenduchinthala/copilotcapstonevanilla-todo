---
name: sdlc-orchestration
description: Coordinate one story execution through reusable SDLC phase skills
---
# SDLC orchestration

## Story setup

- Require a stable story ID and Confluence page title or page ID.
- Treat the supplied Confluence page as the immutable story source. Create a separate Confluence execution-summary page for each story, titled `<STORY-ID> - Execution Summary`; never put execution tracking on or replace the source story page.
- Create the execution-summary page when the story execution starts, record its title, ID, and URL locally, and update it after each completed phase when Confluence is available. If synchronization fails, keep the local status current and record the blocker.
- Keep user stories lean: exactly one acceptance criterion and no more than two requirements total.
- Split broad behavior into separate stories rather than adding scenarios to one acceptance criterion.
- Keep each requirements artifact limited to two functional or non-functional requirements.
- Configure Confluence against Space key `copilotcap` under `https://epam-team-lkajbv5j.atlassian.net/wiki`.
- Create this structure:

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

## Phase routing

| Phase | Agent | Reusable skill |
|---|---|---|
| Requirements | SDLC Requirements | `sdlc-requirements` |
| Architecture | SDLC Architect | `sdlc-architecture` |
| Design review | SDLC Design Reviewer | `sdlc-design-review` |
| Implementation plan | SDLC Implementation Planner | `sdlc-planning` |
| Implementation | SDLC Implementer | `sdlc-implementation` |
| Code review | SDLC Code Reviewer | `sdlc-code-review` |
| Verification | SDLC Verifier | `sdlc-verification` |
| Pull request | SDLC Pull Request Author | `sdlc-pull-request` |

## Handoff rules

- Requirements require the source story, human answers to material questions, and explicit human approval of the final requirements artifact before architecture begins.
- Architecture requires approved requirements.
- Design review requires architecture.
- Implementation planning requires requirements, architecture, and design-review decisions.
- Implementation requires implementation approval and the checked approval file.
- Code review and verification require the implementation and plan.
- PR preparation requires code review and verification evidence.
- PR publication and merge require separate human approval.
- Every story uses one branch named `feature/<STORY-ID>` and one PR to `main`.

## Agent failures, feedback, and rework

- Orchestra hands each phase to the named phase agent in the routing table and passes the approved upstream artifacts, human decisions, and acceptance criterion. The phase agent returns its deliverable and evidence to Orchestra; Orchestra validates prerequisites and records the result before routing onward.
- If an agent fails or is unavailable, preserve its last verified artifact, mark the phase `Blocked` in `execution-status.md`, and record the error and missing work. Retry the same phase agent at most once for a clearly transient failure. If it fails again or the issue is not safely recoverable, stop and ask the human; never skip the phase or silently substitute another agent.
- Compare proposed feedback and changes against the Confluence story, approved requirements, and recorded human decisions. If feedback conflicts with those sources or is ambiguous, pause and ask the human which source of truth to follow; do not silently accept or discard it.
- If the human does not approve a deliverable, mark that phase `Needs changes`, record the requested changes and open questions, and return it to its original phase owner. The owner revises only that phase's artifact and evidence, then presents it again for human approval. Do not advance to dependent phases until approval is explicit.
- Route implementation findings from code review or verification back to the implementation phase owner. After rework, rerun the affected review and verification checks; retain the earlier findings and record how each was addressed. Reopen upstream artifacts only when the change affects them, and repeat their dependent reviews as needed.
- Treat human feedback as input, not automatic approval. A changed artifact must be checked against the acceptance criterion and its upstream approved artifacts. Record the feedback, disposition, resulting revision, and validation evidence in the phase artifact or `execution-status.md`; never claim success without that evidence.

## Execution status

Update `execution-status.md` after each phase with the source story page and separate execution-summary page titles, IDs, and URLs; current phase; status; artifact paths; blockers; approval state; and PR link. Never record completion until the phase output is actually validated. Add the PR URL to the local status and execution-summary page only after the PR exists and the human has supplied its URL. If Confluence integration is unavailable, state that the local overview is authoritative until synchronized.
