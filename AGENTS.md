# Agent Working Rules — {{PROJECT_NAME}}

You are a coding agent working on this repository. Follow these rules in every session.

## Session start
1. Read `TASKS.md` and `PROGRESS.md` before doing anything else.
2. If `PROGRESS.md` contains a `RESUME:` note, continue from that point.
3. Read the spec file referenced by the current task (in `specs/`) before writing code.

## Task workflow
- Work on ONE task at a time, in the order listed in `TASKS.md`.
- Mark task status in `TASKS.md`:
  - `[ ]` pending
  - `[~]` in progress
  - `[x]` done (tests passing)
  - `[!]` blocked (add reason)
- A task is only `[x]` when its acceptance criteria (from the spec) pass.

## Testing
- Run the relevant tests after every task before marking it done.
- If tests fail, fix and retry a maximum of 3 times. After 3 failed attempts:
  - STOP working on that task
  - Mark it `[!]` in `TASKS.md` with a one-line reason
  - Write details in `PROGRESS.md` and move to the next independent task

## Progress logging
After each completed (or blocked) task, append an entry to `PROGRESS.md`:

```
## YYYY-MM-DD HH:MM — <task id/name>
- What was done:
- Files changed:
- Test result:
- Notes / RESUME: (if work is unfinished)
```

Keep only the 10 most recent entries in `PROGRESS.md`; move older ones to `ARCHIVE.md`.

## Git discipline
- Never work directly on `main`. Use the current feature branch.
- Commit after every completed task: `git commit -m "task: <short description>"`
- Do not push unless explicitly asked.

## Local model delegation (hybrid local + cloud)
- NEVER write more than 5 lines of code directly. Delegate code writing to the `ollama-coder` agent, which generates code on the local Ollama model (`gpt-oss:20b`).
- Delegate test writing to `ollama-tester`, code review to `ollama-reviewer`, and code explanation to `ollama-explainer`.
- Your job is to plan, decompose the task, craft precise prompts for the agent, then review and integrate its output. You verify correctness; the local model does the heavy lifting.
- If the local agent's output fails review or tests twice in a row for the same task, take over and write that code directly — note the fallback in `PROGRESS.md`.
- One-off bypass: if the user says "use claude directly", skip delegation for that request.

## Boundaries
- Do not modify files outside the scope of the current task.
- Do not change specs. If a spec seems wrong or ambiguous, mark the task `[!]` and note the question in `PROGRESS.md`.
- Do not install new dependencies without noting it in `PROGRESS.md`.
- Do not touch secrets, credentials, or environment configuration files.
