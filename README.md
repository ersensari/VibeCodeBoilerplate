# VibeCodeBoilerplate

A lightweight, file-based workflow for **spec-driven agentic coding**. It lets you
switch between models (cloud Codex, Claude Code, local Ollama models) and sessions
without losing state — the repo itself is the agent's memory.

## How it works

```
specs/*.md      ← WHAT to build (written with a strong cloud model)
TASKS.md        ← work queue with status markers
PROGRESS.md     ← what happened, where to resume
AGENTS.md       ← the agent's rulebook (CLAUDE.md is a symlink to it)
```

Any agent, any model, any session: the first prompt is always
**"Read TASKS.md and continue from where things left off."**

## Quick start (new project)

1. On GitHub, click **Use this template** → create your repo (e.g. `DigitalTwin`).
   Or via CLI:
   ```bash
   gh repo create DigitalTwin --template <your-user>/VibeCodeBoilerplate --private --clone
   cd DigitalTwin
   ```
2. Run `./init.sh` — sets the project name and creates the `CLAUDE.md` symlink.
3. Plan with a strong model (Codex / Claude / web chat):
   ask it to produce `specs/01-setup.md`, `specs/02-core.md`, … using
   `specs/00-template.md` as the format. Commit them.
4. Fill `TASKS.md` — small tasks, each pointing at a spec.
5. Code with any agent:
   ```bash
   ollama launch claude --model qwen3.6    # local, free
   # or: claude                            # cloud Claude Code
   # or: codex                             # cloud Codex
   ```
   First prompt: `Read TASKS.md and continue from where things left off.`

## The division of labour (recommended)

| Work | Where | Why |
|---|---|---|
| Architecture, planning, specs | Cloud (strong model) | Needs frontier reasoning |
| Hard bugs, critical review | Cloud | Worth the tokens |
| Boilerplate, tests, refactors | Local model | Free, unlimited |

Rule of thumb: **first attempt always local; escalate to cloud only if the local
model fails 2–3 times.** When escalating, send only the relevant file + error +
spec section — not the whole repo.

## Tips for people new to agentic coding

- **Never let an agent work on `main`.** Branch first.
- **Small tasks win.** If a task takes an agent more than ~1 hour, split it.
- **Trust the files, not the chat.** If a session gets confused, close it and
  start fresh — TASKS.md/PROGRESS.md carry the state.
- **Review diffs before merging.** The agent commits per task, so `git log` +
  `git diff` tell you exactly what happened.
- Local models need context: if using Ollama, set `num_ctx` to at least 32k
  (64k for Codex/Claude Code) via a Modelfile, or the agent will loop or stall.

## Files in this template

| File | Purpose |
|---|---|
| `AGENTS.md` | Agent rulebook (Codex reads this) |
| `CLAUDE.md` | Symlink to AGENTS.md (Claude Code reads this) — created by init.sh |
| `TASKS.md` | Work queue with `[ ] [~] [x] [!]` markers |
| `PROGRESS.md` | Rolling log (last 10 entries) + RESUME notes |
| `ARCHIVE.md` | Older progress entries |
| `specs/00-template.md` | Spec format with acceptance criteria |
| `init.sh` | One-time setup (deletes itself when done) |
