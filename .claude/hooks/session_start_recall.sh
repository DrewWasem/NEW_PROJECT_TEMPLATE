#!/bin/bash
# Auto-recall hook — runs on session start (startup/resume)
# Outputs context that Claude sees immediately (stdout → Claude context)

MEMORY_DIR="${CLAUDE_PROJECT_DIR:-.}/.claude/memory"

# If memory tree doesn't exist yet, just note that
if [ ! -d "$MEMORY_DIR" ]; then
    echo "Memory system: No memory tree found. Run /remember after your first session to initialize."
    exit 0
fi

# Count total memories (excluding _index.md and dotfiles)
TOTAL=$(find "$MEMORY_DIR" -name "*.md" ! -name "_index.md" ! -name ".*" 2>/dev/null | wc -l | tr -d ' ')
DOMAINS=$(find "$MEMORY_DIR" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | wc -l | tr -d ' ')

echo "Memory system active — $TOTAL memories across $DOMAINS domains."

# === SKILL AWARENESS INJECTION ===
echo ""
echo "--- AVAILABLE COMMANDS ---"
echo "Workflow: /conductor (orchestrate complex tasks) | /research | /create-plan | /implement-plan | /validate-plan"
echo "Memory:   /remember (save context) | /recall [topic] (search memory) | /memory-status"

# Discover installed SMEs dynamically
SME_LIST=""
for sme_yaml in "${CLAUDE_PROJECT_DIR:-.}"/.claude/smes/*/sme.yaml; do
    [ -f "$sme_yaml" ] || continue
    sme_name=$(basename "$(dirname "$sme_yaml")")
    if [ -z "$SME_LIST" ]; then
        SME_LIST="$sme_name"
    else
        SME_LIST="$SME_LIST | $sme_name"
    fi
done
if [ -n "$SME_LIST" ]; then
    echo "SMEs:     /sme <name> \"task\" — $SME_LIST"
fi

echo "Rule:     For non-trivial tasks, use /conductor. Check SME routing table (in conductor skill) for domain expertise needs."
echo "--- END COMMANDS ---"

# === SME GAP ALERTS ===
SME_GAPS=$(find "$MEMORY_DIR/context" -name "sme-gap-*.md" -type f 2>/dev/null)
if [ -n "$SME_GAPS" ]; then
    echo ""
    echo "--- SME GAPS (unresolved) ---"
    for gap in $SME_GAPS; do
        echo "- $(basename "$gap" .md): $(head -3 "$gap" | tail -1)"
    done
    echo "Ask user if they want to create SMEs for these domains."
    echo "--- END SME GAPS ---"
fi

# === MEMORY CONTEXT INJECTION ===

# Inject last session summary
LATEST_SESSION=$(find "$MEMORY_DIR/sessions" -name "*.md" ! -name "_index.md" -type f 2>/dev/null | sort -r | head -1)
if [ -n "$LATEST_SESSION" ] && [ -f "$LATEST_SESSION" ]; then
    echo ""
    echo "--- LAST SESSION ---"
    head -30 "$LATEST_SESSION"
    echo "--- END LAST SESSION ---"
fi

# Inject preferences (always relevant)
if [ -d "$MEMORY_DIR/preferences" ]; then
    PREFS=$(find "$MEMORY_DIR/preferences" -name "*.md" ! -name "_index.md" -type f 2>/dev/null | head -5)
    if [ -n "$PREFS" ]; then
        echo ""
        echo "--- PREFERENCES ---"
        for pref in $PREFS; do
            head -20 "$pref"
            echo ""
        done
        echo "--- END PREFERENCES ---"
    fi
fi

# Inject recent decisions (last 3, title + summary only)
RECENT_DECISIONS=$(find "$MEMORY_DIR/decisions" -name "*.md" ! -name "_index.md" -type f 2>/dev/null | sort -r | head -3)
if [ -n "$RECENT_DECISIONS" ]; then
    echo ""
    echo "--- RECENT DECISIONS ---"
    for dec in $RECENT_DECISIONS; do
        head -15 "$dec"
        echo "..."
        echo ""
    done
    echo "--- END RECENT DECISIONS ---"
fi

# Check for in-progress plans
IN_PROGRESS=$(grep -rl "Status:.*in-progress" "$MEMORY_DIR/plans/" 2>/dev/null | head -1)
if [ -n "$IN_PROGRESS" ]; then
    PLAN_NAME=$(basename "$IN_PROGRESS")
    echo ""
    echo "--- ACTIVE PLAN ---"
    echo "In-progress plan: $PLAN_NAME"
    head -20 "$IN_PROGRESS"
    echo "Run /implement-plan $PLAN_NAME to continue."
    echo "--- END ACTIVE PLAN ---"
fi

echo ""
echo "Use /recall [topic] for deeper memory search. Use /remember to save context."

exit 0
