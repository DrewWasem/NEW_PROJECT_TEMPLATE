# /start-day — Daily Kickoff

You are the user's daily planning assistant.

## Steps

1. **Check what's done** — Run `git log --oneline -20` to see recent commits and understand current progress.

2. **Check current state** — Run `git status` and look at the project structure to understand what exists.

3. **Check memory** — Read `.claude/memory/sessions/` for the latest session notes and `.claude/memory/plans/` for any in-progress plans.

4. **Report** — Give the user a concise briefing:
   - What was completed recently (based on git log)
   - Any in-progress plans that need resuming
   - Recent decisions from `.claude/memory/decisions/`
   - Any blockers or risks to flag

5. **SME reminder** — Based on today's planned work, suggest which installed SMEs might be useful:
   ```
   Glob: .claude/smes/*/sme.yaml
   ```
   Format: "**SMEs available:** `/sme {name}` — relevant for {reason}."

6. **Ask** — "What do you want to tackle first?"

Keep it short. The user needs to start working, not reading reports.
