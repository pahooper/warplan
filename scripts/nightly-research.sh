#!/usr/bin/env bash
# Warplan nightly component research + QC
# Phase 1: Research agent updates prices, availability, reviews, benchmarks
# Phase 2: QC agent independently verifies and fixes any errors
# Runs via crontab — no interactive input
set -euo pipefail

export HOME="/home/pnod"
export PATH="$HOME/.local/share/mise/shims:$HOME/.local/share/mise/installs/bun/1.3.10/bin:$HOME/.local/bin:$PATH"

PROJECT="$HOME/dev/projects/warplan"
LOG="$PROJECT/scripts/research.log"
SKILL_DIR="$HOME/.claude/skills/WarplanResearch/Workflows"

# Timeout for each claude -p agent (20 minutes max per phase)
AGENT_TIMEOUT=1200

{
  echo "=== Warplan Research: $(date -Iseconds) ==="

  cd "$PROJECT"

  # Ensure clean working tree before starting
  if ! git diff --quiet; then
    echo "ERROR: Dirty working tree — attempting auto-recovery"
    # Stash uncommitted changes from a previous failed run
    git stash push -m "nightly-auto-stash-$(date +%Y%m%d)" 2>&1
    echo "Stashed dirty changes. Proceeding with clean tree."
  fi

  # Pull latest to avoid conflicts
  git pull --rebase origin svelte 2>&1 || true

  # ── Snapshot: Save pre-update backup ──────────────────────────
  SNAP_DIR="$PROJECT/scripts/snapshots"
  mkdir -p "$SNAP_DIR"
  cp src/lib/data/components.ts "$SNAP_DIR/components-$(date +%Y-%m-%d).ts"
  # Keep last 30 days of snapshots
  find "$SNAP_DIR" -name "components-*.ts" -mtime +30 -delete 2>/dev/null || true

  # Unset to allow running from within another Claude session
  unset CLAUDECODE 2>/dev/null || true

  # ── Phase 1: Research Agent ──────────────────────────────────
  echo ""
  echo ">>> Phase 1: Research Agent starting..."
  RESEARCH_WORKFLOW=$(cat "$SKILL_DIR/NightlyUpdate.md")

  RESEARCH_PROMPT="You are running the warplan nightly component research workflow. Follow these instructions exactly:

$RESEARCH_WORKFLOW

Execute all steps now. This is an autonomous run — do not ask questions, make your best judgment on all decisions. If unsure about a price, keep the existing value.

IMPORTANT: Do NOT commit or push yet. Stop after Step 4 (Verify). The QC agent will handle commit/push after validation."

  # Run with timeout — if agent hangs, kill it and proceed
  if timeout "$AGENT_TIMEOUT" bash -c 'printf "%s" "$1" | claude -p \
    --permission-mode bypassPermissions \
    --allowedTools "Edit,Read,Write,Bash,Grep,Glob,WebSearch,WebFetch" \
    2>&1' _ "$RESEARCH_PROMPT"; then
    echo ">>> Phase 1 complete: $(date -Iseconds)"
  else
    EXIT_CODE=$?
    if [ "$EXIT_CODE" -eq 124 ]; then
      echo ">>> Phase 1 TIMED OUT after ${AGENT_TIMEOUT}s: $(date -Iseconds)"
    else
      echo ">>> Phase 1 FAILED (exit $EXIT_CODE): $(date -Iseconds)"
    fi
    # Continue to check if partial changes are usable
  fi

  # Check if research agent made any changes
  if git diff --quiet src/lib/data/components.ts; then
    echo ">>> No changes from research agent — skipping QC"
    echo "=== Complete (no changes): $(date -Iseconds) ==="
    echo ""
    exit 0
  fi

  # ── Phase 2: QC Agent ────────────────────────────────────────
  echo ""
  echo ">>> Phase 2: QC Agent starting..."
  QC_WORKFLOW=$(cat "$SKILL_DIR/QualityCheck.md")
  TODAY=$(date +%Y-%m-%d)

  QC_PROMPT="You are the QC agent for the warplan nightly component research pipeline. The research agent just edited components.ts. Your job is to independently verify every change and fix anything that's wrong.

$QC_WORKFLOW

Execute all steps now. This is an autonomous run — do not ask questions. After QC is complete:

1. If you made fixes, run \`bun run check\` to confirm TypeScript passes
2. Stage and commit ALL changes (research + your fixes):
   \`\`\`
   git add src/lib/data/components.ts
   git commit -m 'data: nightly component update — $TODAY

   Updated: [list categories with changes]
   QC: [list any corrections made, or \"all verified\"]
   Sources: [key sources checked]

   Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>'
   \`\`\`
3. Push: \`git push origin svelte\`
4. Output your QC report"

  if timeout "$AGENT_TIMEOUT" bash -c 'printf "%s" "$1" | claude -p \
    --permission-mode bypassPermissions \
    --allowedTools "Edit,Read,Write,Bash,Grep,Glob,WebSearch,WebFetch" \
    2>&1' _ "$QC_PROMPT"; then
    echo ">>> Phase 2 complete: $(date -Iseconds)"
  else
    EXIT_CODE=$?
    if [ "$EXIT_CODE" -eq 124 ]; then
      echo ">>> Phase 2 TIMED OUT after ${AGENT_TIMEOUT}s: $(date -Iseconds)"
    else
      echo ">>> Phase 2 FAILED (exit $EXIT_CODE): $(date -Iseconds)"
    fi

    # Fallback: if QC agent died, commit and push whatever research produced
    echo ">>> Fallback: committing research without QC verification"
    if bun run check 2>&1; then
      git add src/lib/data/components.ts
      git commit -m "data: nightly component update — $TODAY (no QC)

Research agent completed, QC agent failed.
TypeScript check passed — data is structurally valid.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>" 2>&1
      git push origin svelte 2>&1
      echo ">>> Fallback commit+push complete: $(date -Iseconds)"
    else
      echo ">>> ERROR: TypeScript check failed — reverting research changes"
      git checkout -- src/lib/data/components.ts
      echo ">>> Reverted to pre-research state: $(date -Iseconds)"
    fi
  fi

  echo "=== Complete: $(date -Iseconds) ==="
  echo ""
} >> "$LOG" 2>&1
