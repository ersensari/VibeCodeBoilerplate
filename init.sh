#!/usr/bin/env bash
# One-time project initialisation. Run from the repo root after creating
# a new repo from this template:   ./init.sh
set -euo pipefail

read -rp "Project name (e.g. DigitalTwin): " PROJECT_NAME
if [[ -z "$PROJECT_NAME" ]]; then
  echo "Project name is required." >&2
  exit 1
fi

# Replace placeholder in all markdown files
for f in AGENTS.md TASKS.md PROGRESS.md ARCHIVE.md README.md; do
  [[ -f "$f" ]] && sed -i.bak "s/{{PROJECT_NAME}}/$PROJECT_NAME/g" "$f" && rm -f "$f.bak"
done

# CLAUDE.md is a symlink to AGENTS.md so Claude Code and Codex share one rulebook
if [[ ! -e CLAUDE.md ]]; then
  ln -s AGENTS.md CLAUDE.md
  echo "Created CLAUDE.md -> AGENTS.md symlink"
fi

# Remove template-only files
rm -f init.sh

echo ""
echo "✅ $PROJECT_NAME initialised."
echo "Next steps:"
echo "  1. Write your first spec:  cp specs/00-template.md specs/01-setup.md"
echo "  2. Fill in TASKS.md"
echo "  3. Start an agent:  ollama launch claude   (or codex / claude)"
echo "     First prompt:  'Read TASKS.md and continue from where things left off.'"
