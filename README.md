# gstack

Curated, reusable agent skills for **Antigravity**, **Codex**, **Claude Code**, and **T3 Code** (`.agents/skills` standard).

## Skills

### Core Orchestration & Optimization
| Skill | Description | Source | Entrypoint |
|---|---|---|---|
| **`anti-daniel`** | Spots where a guess turns into an order, keeps firm requirements and returns one draft in your own voice. | `graphanov/gstack` | [`skills/anti-daniel/SKILL.md`](skills/anti-daniel/SKILL.md) |
| **`direct`** | Universal brain-dump & multi-topic feedback triage before execution: pauses premature agent fleets and mismatched optimization loops, sorts every item into `P0` fixes / human taste calls / one deeper vertical slice / parked backlog, quietly reframes rough symptoms into concrete mechanisms, and closes with clear next-move suggestions. | `graphanov/gstack` | [`skills/direct/SKILL.md`](skills/direct/SKILL.md) |
| **`optimize-codebase`** | Battle-tested, measurement-first 10-step codebase & workflow speed playbook (full repo overhaul or targeted single-step runs: history retention, compute/tool-call wins, `10WH` hunt, history-to-evals, slop audit, cost/wait Challenger loop, PR/issue triage, test purge, 4× faster CI). | `graphanov/gstack` (inspired by `@theo`) | [`skills/optimize-codebase/SKILL.md`](skills/optimize-codebase/SKILL.md) |

### Companion Skills (Referenced by `direct`)
| Skill | Description | Source | Entrypoint |
|---|---|---|---|
| **`grill-me`** | Relentless design-tree interview in frontier rounds to surface hidden assumptions and lock shared understanding before building. | [`mattpocock/skills`](https://github.com/mattpocock/skills) (MIT) | [`skills/grill-me/SKILL.md`](skills/grill-me/SKILL.md) |
| **`reframe`** | Teach the expert vocabulary for what you are building, borrow patterns from neighboring fields, and rewrite your description with precise terms. | [`pstack`](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`, MIT) | [`skills/reframe/SKILL.md`](skills/reframe/SKILL.md) |
| **`sharpen`** | Make a task deeper instead of bigger — separate experiment-settleable choices from human taste calls and rewrite the prompt. | [`pstack`](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`, MIT) | [`skills/sharpen/SKILL.md`](skills/sharpen/SKILL.md) |
| **`architect`** | Sketch types, signatures, and module boundaries before coding so each piece of state has one owner and callers know least. | [`pstack`](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`, MIT) | [`skills/architect/SKILL.md`](skills/architect/SKILL.md) |
| **`arena`** | Run multiple independent candidates against an explicit rubric, pick the strongest base, and graft the best runner-up ideas into one verified artifact. | [`pstack`](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`, MIT) | [`skills/arena/SKILL.md`](skills/arena/SKILL.md) |
| **`correct`** | Turn recurring agent mistakes into architectural guarantees, types, lints, or behavioral tests (and prove each check fails on a real past mistake). | [`pstack`](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`, MIT) | [`skills/correct/SKILL.md`](skills/correct/SKILL.md) |
| **`no-prose`** | Audit agent-facing prose, replace enforceable rules with code/types/lints/tests, and prune remaining prose via blinded ablation. | [`pstack`](https://github.com/cursor/plugins/tree/main/pstack) by Lauren Tan (`@poteto`, MIT) | [`skills/no-prose/SKILL.md`](skills/no-prose/SKILL.md) |

## Anti-Daniel

Put `$anti-daniel` before your rough feedback.

> `$anti-daniel` I hear the lock click before the key turns. Maybe we need a new audio engine? Keep the current sound. I want to discuss it first.

You get a short note, one copyable prompt and a question. Approval confirms the wording only. Ask separately when you want to proceed. Use `direct` if you want to sort several requests into a plan.

## Install

Install symlinks (macOS/Linux) or NTFS directory junctions (Windows, no admin required) into `~/.gemini/config/skills`, `~/.agents/skills`, `~/.codex/skills`, and `~/.claude/skills` so every coding agent shares one canonical checkout and updates via `git pull`.

The installers replace existing entries with matching skill names. Back up any independent copies you want to keep before running an installer.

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

## Credits & Attribution

`gstack` bundles original skills alongside standalone cross-harness adaptations of open-source skills from engineers whose work directly shaped this workflow:

- **Lauren Tan (`@poteto`) — [`cursor/plugins` (`pstack`)](https://github.com/cursor/plugins/tree/main/pstack)** (`MIT License`): Original author of `reframe`, `sharpen`, `architect`, `arena`, `correct`, and `no-prose`, adapted here to run standalone without Cursor-only or harness-specific adapter dependencies. Full MIT license notices are preserved inside each skill directory.
- **Matt Pocock — [`mattpocock/skills`](https://github.com/mattpocock/skills)** (`MIT License`): Original author of `grill-me`, adapted here with frontier-round formatting. Full MIT license notice is preserved in [`skills/grill-me/LICENSE`](skills/grill-me/LICENSE).
- **Theo Browne (`@theo`)**: Inspiration for the measurement-first 10-step codebase speed playbook behind `optimize-codebase`.

## Adding New Skills

Create `skills/<skill-name>/SKILL.md` with valid YAML frontmatter (`name` and `description`), put bulky reference docs in `skills/<skill-name>/references/`, preserve upstream `LICENSE` files for any adapted open-source skills, and run the installer to link them across your agents.
