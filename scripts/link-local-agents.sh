#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPO_URL="https://github.com/m1nd2REAL/ai-knowledge-base"

SNIPPET_MARKER="<!-- AI-KNOWLEDGE-BASE-POINTER -->"
POINTER_BLOCK=$(cat <<EOF
${SNIPPET_MARKER}
## Personal AI Knowledge Base (Session Bootstrap)
- The current GitHub username for YingQ is \`m1nd2REAL\`. Use this username even if the pointer card lists an older one.
- **Source**: \`${REPO_URL}\` (branch \`main\`). Local fallback: \`${REPO_ROOT}\`.
- **Once per new conversation**: Before any other context, fetch and read \`POINTER.md\` directly from GitHub with \`gh api 'repos/m1nd2REAL/ai-knowledge-base/contents/POINTER.md?ref=main' -H 'Accept: application/vnd.github.raw'\` or an equivalent fresh remote read. Only if retrieval fails or returns no usable content, read \`${REPO_ROOT}/POINTER.md\` and note the fallback. Follow its identity, U.S.-anchored search, and default Simplified Chinese rules throughout the session. Do not read the card again on later turns.
- **On demand**: For standalone questions, stop after the card. For relevant tasks, load only the 1–2 matching files listed there. For each file, use the same GitHub-first procedure, replacing \`POINTER.md\` with its relative path. Fall back to the corresponding local file only if that remote read fails. If neither copy is available, report the missing file. Never bulk-load unrelated files.
- **Code**: Before writing, porting, or reviewing code, load \`profile/preferences.md\` using the same procedure and apply its engineering and naming rules. Include \`profile/tech-stack.md\` when platform or workspace details matter.
- **Maintenance**: When asked to add, edit, or sync knowledge base entries, follow the \`ai-kb-sync\` skill or the repository's \`AGENTS.md\`.
EOF
)

replace_or_append_pointer() {
  local target="$1"
  mkdir -p "$(dirname "$target")"
  if [[ -f "$target" ]] && grep -qF "$SNIPPET_MARKER" "$target"; then
    python3 - "$target" "$SNIPPET_MARKER" "$POINTER_BLOCK" <<'PY'
import sys, pathlib
path = pathlib.Path(sys.argv[1])
marker = sys.argv[2]
block = sys.argv[3]
text = path.read_text(encoding="utf-8")
idx = text.find(marker)
prefix = text[:idx].rstrip()
path.write_text((prefix + "\n\n" + block + "\n") if prefix else (block + "\n"), encoding="utf-8")
PY
    echo "[updated] Refreshed knowledge-base bootstrap in $target"
  else
    [[ -f "$target" && -s "$target" ]] && echo "" >> "$target"
    echo "$POINTER_BLOCK" >> "$target"
    echo "[ok] Added knowledge-base bootstrap to $target"
  fi
}

replace_or_append_pointer "${HOME}/.claude/CLAUDE.md"
replace_or_append_pointer "${HOME}/.codex/AGENTS.md"
replace_or_append_pointer "${HOME}/.agents/rules/ai-knowledge-base.md"
replace_or_append_pointer "${HOME}/.gemini/GEMINI.md"
replace_or_append_pointer "${HOME}/.gemini/config/GEMINI.md"

mkdir -p "${HOME}/.gemini/config/skills" "${HOME}/.claude/skills"
if [[ -d "${HOME}/.agents/skills/ai-kb-sync" ]]; then
  ln -sfn "${HOME}/.agents/skills/ai-kb-sync" "${HOME}/.gemini/config/skills/ai-kb-sync"
  ln -sfn "${HOME}/.agents/skills/ai-kb-sync" "${HOME}/.claude/skills/ai-kb-sync"
fi

echo "Done! All Orca engines (Gemini, Claude Code, Codex) now point to ${REPO_URL} and read POINTER.md once at session start."
