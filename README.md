# simple-vanilla-todo

A dependency-free to-do application built with HTML, CSS, and JavaScript.

Open `index.html` in a browser to run it locally. It persists tasks in localStorage and supports add, complete, execute, duplicate detection, and remove operations.

## Agentic SDLC workflow

The repository includes a reusable, phase-based workflow under `.github/`:

- `.github/agents/`: phase and orchestration agents
- `.github/prompts/`: slash prompts that start a workflow phase
- `.github/instructions/`: repository and task instructions
- `.github/hooks/`: approval and execution safeguards
- `.github/skills/`: reusable phase procedures

## SDLC Orchestra

Use the `SDLC Orchestra` agent or `/sdlc-run` prompt for a user-story execution. Orchestra reads the supplied Confluence story page and creates a separate `<STORY-ID> - Execution Summary` page for tracking; the source story page remains unchanged. Orchestra:

1. creates the story folder structure;
2. routes work to the reusable phase agent and skill;
3. validates prerequisites and human approvals;
4. tracks phase evidence locally;
5. updates the separate Confluence execution-summary page after each phase when integration is available. The PR link is added only after the PR exists and the human supplies its URL.

## User-story output structure

Every story execution uses:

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

See [user-stories/README.md](./user-stories/README.md) for the execution layout and [user-stories/_template/execution-status.md](./user-stories/_template/execution-status.md) for status tracking.

## Confluence source

- Base URL: `https://epam-team-lkajbv5j.atlassian.net/wiki`
- Space key: `copilotcap`
- Space name: `copilotcapstonevanilla-todo`
- Story discovery: page title or page ID supplied for the execution

The supplied story page is the source of truth; each story execution has its own separate Confluence execution-summary page. When a Confluence integration is not available, the workflow records a synchronization blocker and maintains the overview locally. A PR link is added to the execution summary only after the human approves PR publication, the PR exists, and the human supplies its URL.

## Approval boundaries

The repository approval hook enforces separate human approval for:

- production implementation;
- PR or remote publication;
- merge actions.

The approval state remains human-managed and local. Agents must not create or change it.

## Eight-phase workflow

1. `/requirements` - requirements elicitation
2. `/architecture` - architecture design
3. `/design-review` - independent architecture review
4. `/implementation-plan` - dependency-ordered plan
5. `/implement` - approved implementation
6. `/code-review` - read-only code review
7. `/verify` - test and documentation verification
8. `/pull-request` - PR description and changelog preparation
