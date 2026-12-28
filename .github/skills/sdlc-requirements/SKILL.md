---
name: sdlc-requirements
description: Elicit and document testable requirements from a user story or source document
---
# Requirements elicitation

1. Read the story/source document and extract actors, goals, behavior, constraints, and acceptance signals.
2. Keep the output lean: exactly one acceptance criterion and no more than two requirements total.
3. Prefer one functional requirement and one non-functional requirement. Do not split the same scenario across multiple acceptance criteria.
4. Ask the human only about ambiguities that affect scope or the single acceptance criterion.
5. Write `requirements.md` with a story summary, at most two requirements, and exactly one acceptance criterion.
6. Keep each requirement testable and traceable to the story or a human answer. Mark unresolved items explicitly; do not make them up.
7. Present the draft for human approval before any commit.
