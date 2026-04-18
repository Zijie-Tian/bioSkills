# Repository Guidelines

## Project Structure & Module Organization
This repository is a catalog of bioinformatics skills. Top-level domain folders (for example `single-cell/`, `variant-calling/`, `phylogenetics/`) contain skill directories with a consistent layout:
- `SKILL.md` — agent-facing instructions
- `usage-guide.md` — human-facing reference
- `examples/` — runnable Python/R examples

Installer entry points live at the repo root, with shared logic in `install-common.sh`.

## Build, Test, and Development Commands
There is no central build step. Use the installer scripts and example files:
- `./install-claude.sh`, `./install-codex.sh`, `./install-gemini.sh`, `./install-hermes.sh`, `./install-openclaw.sh` — install globally
- `./install-*.sh --project /path/to/project` — install into a project skills directory
- `./install-*.sh --categories "single-cell,variant-calling"` — install only selected categories
- `./install-*.sh --skills "bio-single-cell-clustering"` — install one named skill
- `./install-*.sh --list` — list installable skills
- `./install-*.sh --validate` — validate required skill files across the repo
- `./install-openclaw.sh --tool-type-metadata` — add OpenClaw dependency metadata
- `./install-openclaw.sh --dry-run` or `./install-hermes.sh --dry-run` — preview changes without copying files
- `bash -n install-*.sh` — shell syntax check for installer changes

Run `examples/` scripts and verify APIs against official docs.

## Installation Targets
Match the installer to the destination format:
- Claude Code → `~/.claude/skills/`
- Codex CLI → `~/.agents/skills/`
- Gemini CLI → `~/.gemini/skills/`
- Hermes Agent → `~/.hermes/skills/bioinformatics/`
- OpenClaw → workspace `skills/` or ClawHub

Codex and Gemini convert `examples/` to `scripts/` and `usage-guide.md` to `references/`. Hermes copies support files into `references/`. OpenClaw keeps the original structure and can inject dependency metadata.

## Coding Style & Naming Conventions
Use simple, portable Bash and reuse `install-common.sh`. Keep skill directories lowercase and hyphenated. Skill front matter must include `name`, `description`, `tool_type`, and `primary_tool`; use the installed-name pattern `bio-<category>-<skill>`.

## Testing Guidelines
This repo relies on evidence-driven verification rather than a unified test framework:
- run `--validate`
- dry-run the relevant installer
- execute or manually verify changed example scripts
- document tool/API versions when behavior is version-sensitive

## Commit & Pull Request Guidelines
Use intent-first commit messages. Lore-style trailers are encouraged: `Constraint:`, `Rejected:`, `Confidence:`, `Tested:`.

Pull requests should:
- start the title with `[bioSkills]`
- explain scientific value in **What and why**
- include **Evidence** (logs, output, screenshots)
- list **APIs verified** with official documentation links
- disclose AI assistance when used

## Security & Configuration Tips
Treat `.omx/` as local runtime state and do not commit it. Never add unverifiable APIs or guessed CLI flags; incorrect scientific guidance is worse than missing guidance.
