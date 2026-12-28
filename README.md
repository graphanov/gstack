# gstack

Reusable agent skills for **Antigravity**, **Codex**, **Claude Code**, and **T3 Code** (`.agents/skills` standard).

## Skills

| Skill | Description | Entrypoint |
|---|---|---|
| **`direct`** | Universal brain-dump & multi-topic feedback triage before execution: pauses premature agent fleets and mismatched optimization loops, sorts every item into `P0` fixes / human taste calls / one deeper vertical slice / parked backlog, quietly reframes rough symptoms into concrete mechanisms, and closes with clear next-move suggestions. | [`skills/direct/SKILL.md`](skills/direct/SKILL.md) |
| **`optimize-codebase`** | Battle-tested, measurement-first 10-step codebase & workflow speed playbook (full repo overhaul or targeted single-step runs: history retention, compute/tool-call wins, `10WH` hunt, history-to-evals, slop audit, cost/wait Challenger loop, PR/issue triage, test purge, 4× faster CI). | [`skills/optimize-codebase/SKILL.md`](skills/optimize-codebase/SKILL.md) |

## Install

Install symlinks (macOS/Linux) or NTFS directory junctions (Windows, no admin required) into `~/.gemini/config/skills`, `~/.agents/skills`, `~/.codex/skills`, and `~/.claude/skills` so every coding agent shares one canonical checkout and updates via `git pull`.

### macOS / Linux

```bash
git clone https://github.com/graphanov/gstack.git ~/.gstack
bash ~/.gstack/install.sh
```

### Windows (PowerShell 5.1+)

```powershell
git clone https://github.com/graphanov/gstack.git "$HOME\.gstack"
& "$HOME\.gstack\install.ps1"
```

### Update

```bash
git -C ~/.gstack pull --ff-only
```

Re-run `install.sh` / `install.ps1` whenever new skills are added to `skills/`.

## Adding New Skills

Create `skills/<skill-name>/SKILL.md` with valid YAML frontmatter (`name` and `description`), put bulky reference docs in `skills/<skill-name>/references/`, and run the installer to link it across your agents.
