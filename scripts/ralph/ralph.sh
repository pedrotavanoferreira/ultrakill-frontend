#!/usr/bin/env bash
# =============================================================================
# ralph.sh — Autonomous AI Agent Loop for ULTRAKILL Fan Site
# =============================================================================
#
# Usage:
#   ./scripts/ralph/ralph.sh [--tool claude|amp] [max_iterations]
#
# Examples:
#   ./scripts/ralph/ralph.sh                     # Claude Code, 10 iterations
#   ./scripts/ralph/ralph.sh --tool claude 5     # Claude Code, 5 iterations
#   ./scripts/ralph/ralph.sh --tool amp          # Amp, 10 iterations
#   ./scripts/ralph/ralph.sh 3                   # Claude Code, 3 iterations
#
# Prerequisites:
#   - Claude Code: npm install -g @anthropic-ai/claude-code
#   - OR Amp CLI:  https://ampcode.com
#   - jq:          brew install jq  /  apt install jq
#   - git repository initialized
#
# Based on the Ralph pattern by Geoffrey Huntley and snarktank/ralph.
# =============================================================================

set -e

# ── Argument parsing ──────────────────────────────────────────────────────────
TOOL="claude"   # Default to Claude Code for this project
MAX_ITERATIONS=10

while [[ $# -gt 0 ]]; do
  case $1 in
    --tool)
      TOOL="$2"
      shift 2
      ;;
    --tool=*)
      TOOL="${1#*=}"
      shift
      ;;
    *)
      if [[ "$1" =~ ^[0-9]+$ ]]; then
        MAX_ITERATIONS="$1"
      fi
      shift
      ;;
  esac
done

if [[ "$TOOL" != "amp" && "$TOOL" != "claude" ]]; then
  echo "❌  Error: Invalid tool '$TOOL'. Must be 'amp' or 'claude'."
  exit 1
fi

# ── Path resolution ───────────────────────────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"

PRD_FILE="$PROJECT_ROOT/prd.json"
PROGRESS_FILE="$PROJECT_ROOT/progress.txt"
CLAUDE_MD="$SCRIPT_DIR/CLAUDE.md"
ARCHIVE_DIR="$PROJECT_ROOT/archive"
LAST_BRANCH_FILE="$SCRIPT_DIR/.last-branch"

# ── Dependency checks ─────────────────────────────────────────────────────────
if ! command -v jq &> /dev/null; then
  echo "❌  jq is required but not installed."
  echo "    macOS:  brew install jq"
  echo "    Ubuntu: sudo apt install jq"
  exit 1
fi

if [[ "$TOOL" == "claude" ]] && ! command -v claude &> /dev/null; then
  echo "❌  Claude Code CLI not found."
  echo "    Install: npm install -g @anthropic-ai/claude-code"
  exit 1
fi

if [[ "$TOOL" == "amp" ]] && ! command -v amp &> /dev/null; then
  echo "❌  Amp CLI not found."
  echo "    Install: https://ampcode.com"
  exit 1
fi

if [[ ! -f "$PRD_FILE" ]]; then
  echo "❌  prd.json not found at $PRD_FILE"
  exit 1
fi

if [[ ! -f "$CLAUDE_MD" ]]; then
  echo "❌  CLAUDE.md not found at $CLAUDE_MD"
  exit 1
fi

# ── Archive previous run if branch changed ────────────────────────────────────
CURRENT_BRANCH=$(jq -r '.branchName // "main"' "$PRD_FILE")

if [[ -f "$LAST_BRANCH_FILE" ]]; then
  LAST_BRANCH=$(cat "$LAST_BRANCH_FILE")
  if [[ "$LAST_BRANCH" != "$CURRENT_BRANCH" ]]; then
    TIMESTAMP=$(date +%Y-%m-%d)
    ARCHIVE_PATH="$ARCHIVE_DIR/$TIMESTAMP-$LAST_BRANCH"
    echo "📦  Archiving previous run ($LAST_BRANCH) → archive/$TIMESTAMP-$LAST_BRANCH"
    mkdir -p "$ARCHIVE_PATH"
    [[ -f "$PROGRESS_FILE" ]] && cp "$PROGRESS_FILE" "$ARCHIVE_PATH/progress.txt"
    cp "$PRD_FILE" "$ARCHIVE_PATH/prd.json"
    > "$PROGRESS_FILE"   # Reset progress for new feature
  fi
fi

echo "$CURRENT_BRANCH" > "$LAST_BRANCH_FILE"

# ── Git branch setup ──────────────────────────────────────────────────────────
if git -C "$PROJECT_ROOT" rev-parse --is-inside-work-tree &>/dev/null; then
  EXISTING=$(git -C "$PROJECT_ROOT" branch --list "$CURRENT_BRANCH")
  if [[ -z "$EXISTING" ]]; then
    echo "🌿  Creating branch: $CURRENT_BRANCH"
    git -C "$PROJECT_ROOT" checkout -b "$CURRENT_BRANCH" 2>/dev/null || true
  else
    ACTIVE=$(git -C "$PROJECT_ROOT" branch --show-current)
    if [[ "$ACTIVE" != "$CURRENT_BRANCH" ]]; then
      echo "🌿  Switching to branch: $CURRENT_BRANCH"
      git -C "$PROJECT_ROOT" checkout "$CURRENT_BRANCH" 2>/dev/null || true
    fi
  fi
fi

# ── Helper: check if all stories pass ────────────────────────────────────────
check_all_pass() {
  REMAINING=$(jq '[.userStories[] | select(.passes == false)] | length' "$PRD_FILE")
  [[ "$REMAINING" -eq 0 ]]
}

# ── Pre-flight summary ────────────────────────────────────────────────────────
TOTAL=$(jq '.userStories | length' "$PRD_FILE")
DONE=$(jq '[.userStories[] | select(.passes == true)] | length' "$PRD_FILE")
TODO=$(jq '[.userStories[] | select(.passes == false)] | length' "$PRD_FILE")

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║              RALPH LOOP — ULTRAKILL FAN SITE                 ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
echo "  🔧  Tool:       $TOOL"
echo "  🌿  Branch:     $CURRENT_BRANCH"
echo "  🔄  Max iter:   $MAX_ITERATIONS"
echo "  📋  Stories:    $DONE/$TOTAL complete ($TODO remaining)"
echo ""

if check_all_pass; then
  echo "✅  All stories already pass. Nothing to do."
  echo "    <promise>COMPLETE</promise>"
  exit 0
fi

# ── Main loop ─────────────────────────────────────────────────────────────────
for (( i=1; i<=MAX_ITERATIONS; i++ )); do

  echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

  # Get next story
  NEXT_STORY=$(jq -r '
    .userStories
    | map(select(.passes == false))
    | sort_by(.priority)
    | first
    | "[\(.id)] \(.title) (priority \(.priority))"
  ' "$PRD_FILE")

  DONE=$(jq '[.userStories[] | select(.passes == true)] | length' "$PRD_FILE")
  TODO=$(jq '[.userStories[] | select(.passes == false)] | length' "$PRD_FILE")

  echo "  🔁  Iteration $i / $MAX_ITERATIONS"
  echo "  📋  Progress:  $DONE/$TOTAL stories done, $TODO remaining"
  echo "  🎯  Next:      $NEXT_STORY"
  echo ""

  # Run the AI agent
  if [[ "$TOOL" == "claude" ]]; then
    OUTPUT=$(claude \
      --dangerously-skip-permissions \
      --print \
      < "$CLAUDE_MD" 2>&1 | tee /dev/stderr) || true
  else
    OUTPUT=$(cat "$CLAUDE_MD" | amp --dangerously-allow-all 2>&1 | tee /dev/stderr) || true
  fi

  # Commit if git is available and there are changes
  if git -C "$PROJECT_ROOT" rev-parse --is-inside-work-tree &>/dev/null; then
    if ! git -C "$PROJECT_ROOT" diff --quiet || ! git -C "$PROJECT_ROOT" diff --cached --quiet; then
      STORY_ID=$(jq -r '
        .userStories
        | map(select(.passes == false))
        | sort_by(.priority)
        | first
        | .id
      ' "$PRD_FILE" 2>/dev/null || echo "unknown")

      git -C "$PROJECT_ROOT" add -A
      git -C "$PROJECT_ROOT" commit \
        -m "ralph(iter-$i): complete story $STORY_ID" \
        --no-verify 2>/dev/null || true
      echo "  💾  Committed changes for iteration $i"
    fi
  fi

  # Check completion via prd.json (reliable — no string parsing)
  if check_all_pass; then
    echo ""
    echo "╔══════════════════════════════════════════════════════════════╗"
    echo "║                   ALL STORIES COMPLETE                      ║"
    echo "╚══════════════════════════════════════════════════════════════╝"
    echo ""
    echo "  ✅  Completed in $i / $MAX_ITERATIONS iterations"
    echo "  🌿  Branch: $CURRENT_BRANCH"
    echo ""
    echo "  <promise>COMPLETE</promise>"
    echo ""
    exit 0
  fi

done

# ── Max iterations reached ────────────────────────────────────────────────────
DONE=$(jq '[.userStories[] | select(.passes == true)] | length' "$PRD_FILE")
TODO=$(jq '[.userStories[] | select(.passes == false)] | length' "$PRD_FILE")

echo ""
echo "⚠️   Max iterations ($MAX_ITERATIONS) reached."
echo "    Progress: $DONE/$TOTAL stories done, $TODO remaining."
echo ""
echo "    To continue, run:"
echo "    ./scripts/ralph/ralph.sh --tool $TOOL $MAX_ITERATIONS"
echo ""

exit 0
