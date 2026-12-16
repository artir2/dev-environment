# AI workspace hub

Open [Common.code-workspace](../Common.code-workspace) from the Environment repository root in VS Code or Cursor.
Use **Terminal → Run Task → AI: Check tools** to check installed CLIs, or
**AI: Open codex / gemini / cursor / copilot / claude** to start a tool in this
repository. Install shared tools and extensions from this repository with
`bash setup.sh agents`, `bash setup.sh editor`, or `bash setup.sh rojo`.
Sign in to each CLI separately.

Shared procedures: [AI.md](AI.md).
Shared project plans: [plans/](../plans/README.md).

| Tool | Procedure folder | Native entry point |
| --- | --- | --- |
| Codex | [agents/codex](agents/codex/README.md) | `/AGENTS.md` |
| Gemini | [agents/gemini](agents/gemini/README.md) | `/GEMINI.md` |
| Cursor | [agents/cursor](agents/cursor/README.md) | `/.cursor/rules/workspace.mdc` |
| Copilot | [agents/copilot](agents/copilot/README.md) | `copilot-instructions.md` |
| Claude Code | [agents/claude](agents/claude/README.md) | `/CLAUDE.md` |

The root and `.cursor` entry files only direct tools to this hub. Keep new AI
procedures here. Agent definitions remain directly under `agents/` for editor
discovery; tool-specific supporting documents live in their named subfolders.
Authentication and personal tool state stay in each tool's user-level directory.

Add another tool by creating `agents/<tool>/README.md`, documenting its native
entry point, and adding a launch task to `../Common.code-workspace`.

Automatic fallback is authorized for token, context, quota, and rate limits. See
[the fallback procedure](procedures/model-fallback.md) for the tool order and
progress handoff. This is agent guidance; switching requires a running agent or
supervisor with access to another authenticated tool. Local handoff state is
excluded from Git.

Roblox Studio: [sync setup and agent workflow](procedures/roblox-sync.md).
