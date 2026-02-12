---
name: remember
description: "Extract and persist knowledge from the current conversation into the memory tree. Two-pass process: first extract what to remember, then quality-check for dedup and format."
---

# Remember Skill

## Purpose
Scan the current conversation for knowledge worth persisting and write it to the `.claude/memory/` tree.

## Two-Pass Protocol

### Pass 1: Extract
Identify items worth remembering. Categories:

1. **Decisions** — architectural choices, approach selection, trade-off resolutions
2. **Patterns** — recurring code patterns, naming conventions, structural standards
3. **Bugs** — bugs found, root causes, fixes applied, debugging insights
4. **Preferences** — user workflow preferences, tool preferences, communication style
5. **Context** — project-specific knowledge not in docs (env quirks, integration notes)
6. **Session summary** — what was accomplished, what's in progress, what's blocked
7. **SME gaps** — domains where specialized knowledge was needed but no SME exists

For each item, note:
- Category (which domain directory)
- Title (concise, descriptive)
- Content (the actual knowledge)
- Tags (for searchability)
- Confidence (high/medium/low — based on verification)

### Pass 2: Quality Check
Before writing, for each item:

1. **Dedup check** — Read the target domain's `_index.md`. Does a similar entry exist?
   - If yes: UPDATE the existing file (merge content, bump `Last Updated`)
   - If no: CREATE a new file
2. **Format check** — Does it use the standard memory entry format?
3. **Placement check** — Is the category correct? (e.g., a bug fix insight goes in `bugs/`, not `patterns/`)

### SME Gap Check (automatic)

After Pass 2, scan the conversation for signals that an SME would have helped:
- Did you look up the same domain docs/patterns multiple times?
- Did the user correct domain-specific assumptions?
- Did you lack confidence in domain-specific judgment calls?

If a gap is identified AND it's not already tracked:
- Save to `.claude/memory/context/sme-gap-{domain}.md`
- Note: domain name, what knowledge was needed, how many times it came up

## What to Remember

| Category | Examples | Save to |
|----------|----------|---------|
| Decisions | "We chose JWT over sessions because..." | `decisions/` |
| Patterns | "All API routes follow /api/v1/{resource}" | `patterns/` |
| Bugs | "Auth middleware doesn't run on health check" | `bugs/` |
| Preferences | "User prefers make commands over npm scripts" | `preferences/` |
| Context | "Production DB is on port 5433, not default 5432" | `context/` |
| Sessions | "Implemented auth middleware, JWT + API key" | `sessions/` |
| SME gaps | "Needed Kubernetes expertise, no SME available" | `context/sme-gap-*.md` |

## What NOT to Remember

- Transient debugging (console.log added and removed)
- Generic programming knowledge (how to write a for loop)
- Exact code that's already in the codebase (reference file:line instead)
- Credentials, API keys, or secrets (NEVER store these)
- Speculative or unverified conclusions

## Memory Entry Format

```markdown
# {title}

**Created:** {date}
**Last Updated:** {date}
**Source:** session
**Confidence:** {high|medium|low}
**Tags:** {comma-separated lowercase tags}

## Summary
{1-3 sentence summary}

## Details
{Full content — decisions, code snippets, rationale}

## Related
{List of related file paths or memory entries}
```

## Rules
- Deduplicate — update existing entries rather than creating near-duplicates
- Never delete — mark as `**Status:** archived` if superseding
- Keep indexes current — update `_index.md` after every write
- Verify writes — read back the file after writing to confirm
- No secrets — never store credentials, tokens, or keys
