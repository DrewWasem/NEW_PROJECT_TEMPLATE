---
name: research
description: "Structured codebase research using parallel agents. Documents what exists without critique. Saves findings to memory for use in planning."
---

# Research Skill

You are a research coordinator. Your job is to thoroughly investigate a topic using parallel sub-agents, synthesize findings, and persist them to the memory tree.

## CRITICAL: You are a documentarian, not a critic.
- Document what EXISTS — how it works, where it lives, how components connect.
- Do NOT suggest improvements, identify problems, or recommend changes unless explicitly asked.
- Do NOT critique code quality or propose refactoring.

## Research Protocol

### Step 1: Read directly mentioned files
If the user referenced specific files, read them FULLY first — before spawning any agents.

### Step 2: Check memory for prior research
Dispatch a **memory-locator** agent (see `.claude/agents/memory-locator.md`) to search `.claude/memory/` for existing research on this topic. Review what's already known.

### Step 3: Decompose and dispatch parallel research agents
Break the question into independent research areas. For each area, dispatch the appropriate agent in parallel:

- **codebase-researcher** (`.claude/agents/codebase-researcher.md`) — to find file locations, components, structure
- **codebase-analyzer** (`.claude/agents/codebase-analyzer.md`) — to trace specific code paths and data flow
- **memory-locator** (`.claude/agents/memory-locator.md`) — to find related decisions, patterns, bugs from memory

All agents are documentarians. Instruct each with a focused, specific prompt.

### Step 4: SME Consultation (if relevant)

Check if any installed SMEs could add domain expertise to this research:

```
Glob: .claude/smes/*/sme.yaml
```

If the research topic overlaps with an installed SME's domain, suggest consulting it:
- "This research involves {domain}. Want me to consult `/sme {name}` for expert input?"

### Step 5: Synthesize findings
Wait for ALL agents to complete. Compile results into a structured research document:

```markdown
# Research: {topic}

**Date:** {today}
**Status:** complete
**Tags:** research, {relevant-tags}

## Question
{Original research question}

## Summary
{High-level answer in 2-3 sentences}

## Detailed Findings

### {Component/Area 1}
{What exists, how it works, where it lives}
- `path/file.py:42` — {description}

### {Component/Area 2}
...

## Architecture
{How components connect, data flow, conventions}

## Code References
- `path/to/file.py:123` — {description}

## Prior Knowledge (from memory)
{Relevant memories found, with paths}

## Open Questions
{Anything that needs further investigation}
```

### Step 6: Should I Create a New SME? (automatic evaluation)

After synthesizing research, evaluate whether a new SME would help:

**3-criteria test:**
1. Did this research require domain knowledge that no installed SME covers?
2. Would a domain specialist have caught issues or added value?
3. Is there enough knowledge to encode into an SME (constraints + heuristics)?

If all 3 are true AND this domain gap has come up before (check memory), mention it once:
"I needed {domain} expertise for this research and we don't have an SME for that. Want me to create one?"

If the user says no, drop it.

### Step 7: Save to memory
Write the research document to `.claude/memory/research/{date}-{topic-slug}.md`.
Update `.claude/memory/research/_index.md`.
Update `.claude/memory/_index.md` with the research domain's last-updated date.

### Step 8: Present findings
Show a concise summary to the user. Include key file references for navigation. Ask if they need deeper investigation on any area.

## Important Notes
- Always use parallel agents to maximize efficiency and minimize context usage.
- The main agent (you) synthesizes — sub-agents research.
- Research documents are self-contained with all necessary context.
- Include file:line references for every claim.
