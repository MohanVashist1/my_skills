# Skills Cheat Sheet

Invoke in Pi with `/skill:<name>`. In Claude Code, use `/<name>`.
✅ = installed. Pi routes to these automatically (see `AGENTS.md`).
Source = GitHub repo (`https://github.com/<source>`).

## Once per repo

<!-- markdownlint-disable MD013 -->

| Case | Skill | Source |
| --- | --- | --- |
| Before the first use of `to-spec` or `code-review` | ✅ `setup-matt-pocock-skills` | `mattpocock/skills` |

## My workflow

| Case | Skill | Source | Notes |
| --- | --- | --- | --- |
| Refine requirements from a PM or BA | ✅ `grill-with-docs` | `mattpocock/skills` | Hard questions in rounds. Writes ADRs and a glossary as it goes. |
| Refine requirements, no docs | ✅ `grilling` | `mattpocock/skills` | Same interview, no ADRs or glossary. |
| I have a UML diagram (Freeflow) | ✅ `writing-plans` | `obra/superpowers` | Attach the diagram image. It writes a step-by-step plan before code. |
| Implement directly | ✅ `tdd` (optional) | `mattpocock/skills` | No skill needed. Use `tdd` if you want tests first. |
| Chat with the agent and feed it requirements | ✅ `grill-with-docs` | `mattpocock/skills` | Replaces `brainstorming`. Ask it for 2–3 approaches if you want options. |
| Turn the chat into a spec | ✅ `to-spec` | `mattpocock/skills` | Run at the end of the chat. Saves the spec to the issue tracker. |
| Spec is ready, need a plan | ✅ `writing-plans` | `obra/superpowers` | Use after `to-spec` or `grill-with-docs`. |
| Code review | ✅ `code-review` | `mattpocock/skills` | Example: `/skill:code-review since main`. Checks standards and spec. |
| Unit tests for new code | ✅ `tdd` | `mattpocock/skills` | Test first: red, then green. |
| Domain terms, glossary, or ADRs | ✅ `domain-modeling` | `mattpocock/skills` | Used by `grill-with-docs`. You can also call it alone. |
| Unit tests for existing Python code | ✅ `python-testing-patterns` | `wshobson/agents` | pytest, fixtures, mocking, parametrize. |

## Other cases

| Case | Skill | Source |
| --- | --- | --- |
| Control Rex tabs, panes, and terminals | ✅ `rex` | Local (Rex app), not from skills.sh |
| Back up skills and Pi config to this folder | ✅ `sync-my-skills` | Local (custom, made for me) |

<!-- markdownlint-enable MD013 -->

## Typical flows

1. **Diagram:** draw the diagram → `grill-with-docs` (gaps only) → `writing-plans`
   → implement → `code-review`.
2. **Chat:** `grill-with-docs` → `to-spec` → `writing-plans` → implement
   → `code-review`.
3. **Direct:** `tdd` → `code-review`.
4. **Python tests for existing code:** `python-testing-patterns` → `code-review`.

## Use more than one skill

- **Chain** process skills, one at a time. Example:
  `/skill:grill-with-docs then writing-plans`.
- **Stack** reference skills with a process skill. Example:
  `/skill:tdd and also use python-testing-patterns`.
- Pi asks before it starts the next skill in a chain.
  See `AGENTS.md` for the full rules.

## Maintenance

```sh
npx skills ls -g        # list installed skills
npx skills update -g    # update installed skills
```
