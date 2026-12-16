# Automatic model and tool fallback

The user authorizes switching to another available model or tool when the active
one explicitly reports exhausted tokens, context capacity, usage quota, or a rate
limit that prevents progress. Do not ask for permission for each such switch.
A later user restriction to a particular provider or model takes precedence.

## When and where to switch

1. For a context-window limit, use the tool's supported compaction or a fresh
   session with a concise handoff first. Context exhaustion does not necessarily
   mean that provider quota is exhausted.
2. For model-specific quota exhaustion, try another model only if the tool exposes
   supported model selection and a configured alternative is known to be usable.
   Do not invent model identifiers or assume another model has separate quota.
3. Otherwise use the next installed tool in this order: Codex → Gemini → Cursor
   → Copilot → Claude. Start after the current tool and wrap around once. Skip
   the current tool and tools already exhausted or attempted during this handoff.
4. Check command availability before launching. Use only existing accounts and
   access. Never purchase credits, change billing, sign up, install software, or
   weaken approval, trust, or sandbox settings as part of automatic fallback.
5. Run at most one replacement at a time. Wait for the previous process to exit
   and inspect its partial changes before allowing the replacement to edit.
6. If a candidate requires login or trust approval, record that limitation and
   try the next candidate without bypassing it. If every candidate is unavailable
   or exhausted, report the blockers and leave a resumable handoff.

## Preserve progress

Before a context limit is reached, and at meaningful milestones in longer tasks,
keep a concise handoff in `.github/agents/handoff.local.md`. If a tool has already
stopped, the supervising agent or user must resume from the last saved handoff
and the actual repository state. Never assume unsaved conversation was retained.

Include:

- The user's objective, constraints, and expected outcome.
- Current tool/model, observed limit, and replacements already attempted.
- Completed work, changed files, and relevant existing user changes.
- Checks run and their results, pending work, and exact next steps.
- Active processes or locks that must be resolved before another writer starts.

Do not include credentials, private conversation unrelated to the task, or full
command logs. Pass the handoff and `.github/AI.md` to the replacement. The new
agent must inspect the working tree and continue from actual progress, preserving
uncommitted work. It must not recursively invoke an exhausted predecessor.

Use supported CLI options verified from the installed tool's help. Preserve the
original scope and permission level, including read-only analysis. If execution
or authentication is unavailable, save progress and report the limitation.

## Report the switch

Briefly tell the user which tool/model hit a limit, which replacement is being
used, and whether it actually started. Report final checks and any remaining work.
Do not claim success from a process exit code alone; verify the intended result.

## Runtime boundary

This is a shared instruction policy, not a background process or an editor model
selector. It applies when an agent or supervisor is still running and can launch
another tool. A stopped IDE chat cannot execute its own fallback after the
provider refuses further responses. Unattended recovery in that case requires an
external supervisor; these files alone cannot guarantee it. Replacement tools
must already be installed, authenticated, and permitted to run.
