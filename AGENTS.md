# Skill Routing

Use this table to choose skills for each coding task.
Skills live in `~/.agents/skills/<name>/SKILL.md`.

## Rules

1. Before you start a coding task, match it to a row in the routing table.
2. If a row matches, read that skill's `SKILL.md` with the read tool.
   Then follow it.
3. Read the file even if the skill is not in your available skills list.
   Some skills are hidden from automatic selection, but you can still load them.
4. If a skill says "call the Skill tool" for another skill, read
   `~/.agents/skills/<other-skill>/SKILL.md` instead.
5. Before you use a skill, write one line: "Using `<skill>` because `<reason>`."
6. Before an interview skill (`grilling`, `grill-with-docs`), ask the user
   one yes/no question first. Interviews are long.
7. If the skill directory does not exist, tell the user it is not installed.
   Then continue without the skill.
8. If the user runs `/skill:<name>`, use that skill. It overrides this table.
9. If the user says "no skill" or "just do it", do not use a skill.
10. Do not use a skill for simple questions, small edits, or explanations.

## Use more than one skill

Skills are of two types:

- **Process skills** control the conversation: `grilling`, `grill-with-docs`,
  `to-spec`, `writing-plans`, `tdd`, `code-review`.
- **Reference skills** give rules only: `domain-modeling`,
  `python-testing-patterns`, `tdd/tests.md`, `tdd/mocking.md`.

Follow these rules:

1. **Chain process skills.** Run only one process skill at a time.
   When it is done, start the next one in the chain.
2. **Stack reference skills.** Load them together with the current process
   skill. Apply their rules at the same time.
3. If the user names more than one skill, use all of them.
   Run the process skills in the order the user gives.
   If the user gives no order, use the pipeline order:
   requirements → spec → plan → implement → test → review.
4. Before each new process skill in a chain, tell the user which skill
   comes next. Wait for "yes" before you start it.
5. Carry the output forward. For example, `writing-plans` uses the decisions,
   ADRs, and `GLOSSARY.md` from `grill-with-docs` as its spec.

## Repo setup check

Before `to-spec` or `code-review`, check that `docs/agents/issue-tracker.md`
exists in the repo. If it does not exist, tell the user to run
`/skill:setup-matt-pocock-skills` first (about 5 min). Do not run it yourself.

## Routing table

<!-- markdownlint-disable MD013 -->

| # | The user does or says | Skills | Then |
| --- | --- | --- | --- |
| 1 | Gives requirements from a PM, BA, ticket, or email and wants to refine, clarify, or find gaps ("refine these", "poke holes", "what am I missing", "grill me") | `grill-with-docs` | Offer `to-spec` when the interview ends. If the user says "no docs", use `grilling` only. |
| 2 | Attaches a diagram image, or mentions UML, Freeflow, a sketch, or a class/sequence diagram, and wants code | `writing-plans` | Treat the image as the spec. Read every box and arrow. If the diagram has gaps, offer to chain `grill-with-docs` first. |
| 3 | Asks to implement or build something directly, with no request for a plan or tests first | No skill | Implement it. If the task has many steps across several files, ask whether to use `writing-plans` first. |
| 4 | Wants to chat or discuss requirements, design, or approach before code ("let's talk through", "here's what I need", "help me think about") | `grill-with-docs` | If there is more than one way to build it, give 2–3 approaches with trade-offs and a recommendation. When the chat ends, offer `to-spec`. |
| 5 | Wants the chat or the discussion turned into a spec, PRD, or ticket ("write it up", "make a spec", "turn this into an issue") | `to-spec` | Run the repo setup check first. Then offer `writing-plans`. |
| 6 | Has a spec or clear requirements for a multi-step task and wants a plan before code ("plan this", "break this down") | `writing-plans` | Implement after the user approves the plan. |
| 7 | Wants test-first development ("TDD", "red-green-refactor", "tests first") | `tdd` | For Python, stack `python-testing-patterns`. Then offer `code-review`. |
| 8 | Wants unit tests for Python code that already exists ("add tests", "write pytest tests", "increase coverage") | `python-testing-patterns` | Stack `tdd/tests.md` and `tdd/mocking.md`. |
| 9 | Wants unit tests for code that already exists, in a language other than Python | No skill | Follow `tdd/tests.md` and `tdd/mocking.md`. |
| 10 | Wants a review of a branch, PR, commit range, or work in progress ("review", "check my changes", "review since main") | `code-review` | Run the repo setup check first. |
| 11 | Talks about domain terms, the glossary, or ADRs, with no interview | `domain-modeling` | None. |
| 12 | Asks about Rex tabs, panes, sessions, or terminal output | `rex` | None. |
| 13 | Any task that creates, edits, installs, updates, or removes a skill, or changes Pi config in `~/.pi/agent` | `sync-my-skills` | Run it at the end of the task. This applies even when another skill was used. |

## Common chains

| Flow | Chain |
| --- | --- |
| Requirements → code | `grill-with-docs` → `to-spec` → `writing-plans` → implement → `code-review` |
| Requirements → plan (no ticket) | `grill-with-docs` → `writing-plans` → implement → `code-review` |
| Diagram → code | `grill-with-docs` (diagram gaps only) → `writing-plans` → implement → `code-review` |
| Test-first Python | `tdd` + `python-testing-patterns` → `code-review` |

<!-- markdownlint-enable MD013 -->
