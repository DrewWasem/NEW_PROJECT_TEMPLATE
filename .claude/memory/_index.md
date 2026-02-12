# Memory Index

## Structure

This memory tree stores persistent project knowledge across Claude Code sessions.

| Directory | Purpose |
|-----------|---------|
| `decisions/` | Architecture and technology decisions |
| `patterns/` | Reusable code patterns and techniques |
| `bugs/` | Known issues, root causes, and fixes |
| `context/` | Project-specific domain knowledge |
| `preferences/` | User coding style and conventions |
| `sessions/` | Auto-generated session summaries |

## Usage

Memory entries are created via:
- `/remember` — Two-pass extraction with deduplication
- `/recall [topic]` — Search existing memories
- Automatic session summaries before context compaction

## Format

Each memory entry follows this structure:

```markdown
# [Title]
**Created:** YYYY-MM-DD | **Last Updated:** YYYY-MM-DD
**Confidence:** high | medium | low
**Tags:** [comma-separated]

## Summary
[1-3 sentences]

## Details
[Full content]

## Related
[Links to related files or memories]
```

## Rules

1. **Deduplicate** — Update existing entries rather than creating duplicates
2. **Never delete** — Mark as `**Status:** archived` instead
3. **Keep indexes current** — Every write updates relevant `_index.md` files
4. **Verify writes** — Confirm files were actually created/updated
5. **No secrets** — Never store credentials or API keys
6. **Reference, don't copy** — Point to file paths instead of duplicating code
| research/ | Codebase research documents (from /research) | — |
| plans/ | Implementation plans (from /create-plan) | — |
