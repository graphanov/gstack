---
name: optimize-codebase
description: >-
  Run a battle-tested, measurement-first codebase and workflow speed playbook
  (full 10-step overhaul or any individual step): agent history retention,
  compute and slow tool-call wins, 10x runtime win hunt (10WH), fleet history
  into evals, full slop audit, Challenger-vetted cost/wait-time pruning,
  PR/issue cleanup, flake-checked test purge, and 2x-4x faster CI. Use when the
  user asks to optimize a codebase, run the speed playbook, hunt 10x wins,
  audit slop, purge useless tests, speed up CI, or preserve agent history.
---

# Optimize Codebase

Systematic, evidence-only optimization playbook for any repository (TypeScript,
Python, Go, Rust, Godot, Unity, etc.). Works as a **full 10-step onboarding
overhaul** or **targeted modular steps** for periodic tune-ups.

Read [references/steps.md](./references/steps.md) for the complete 10-step
procedures, exact prompts, stopping rules, and approval checklists.

---

## Invocation Modes

- **Full playbook** (`optimize-codebase`, `full`, or no step named): Run Steps
  `01` through `10` in order, finishing with one unified ranked PR summary and
  approval checklist. *(Skip Step 01 if the user says machine history configs
  were already audited recently.)*
- **Modular / repeat runs:** Run only the requested step(s):
  `01 history` · `02 compute` · `03 tool-calls` · `04 10wh` · `05 evals` ·
  `06 slop` · `07 cost-wait` · `08 pr-cleanup` · `09 test-purge` · `10 ci`.

---

## Non-Negotiable Ground Rules

1. **Branches & PRs only:** Work in isolated git worktrees branched from the
   default branch (`origin/main` or `origin/master`). Never commit or push
   directly to the default branch.
2. **Approval gates before irreversible or external changes:**
   - Never delete code, tests, assets, PRs, issues, or data until approved.
   - Anything touching **billing, auth, migrations, global agent configs,
     runner providers, or auto-merging** waits for explicit user approval.
3. **No number, no theory:** Measure before and after on the real workload
   (`3–5` interleaved A/B trials; report median + min/max range and verify 0
   errors). If a fix yields `< 5%` noise, adds warnings, or regresses
   VRAM/size/correctness, **revert and empirically kill it** — never open a
   weak PR.
4. **Rank every win:** Classify every PR and proposal by **Win Size**
   (`Massive` / `Huge` / `High` / `Medium`) and **Risk** (`Low` / `Medium` /
   `High`). Aim for as many `Low`-risk, high-win PRs as possible.
5. **Live user data / save invariance:** Before running any test or benchmark,
   identify local user saves, dev DBs, or state files, enforce isolated/in-memory
   flags on every invocation, and assert identical SHA-256 hashes before and
   after.

---

## Phase 0 — Stack, Active-Work & Lane Discovery (Mandatory First)

Before spawning workers or opening PRs, spend 2–3 minutes establishing ground
truth so parallel agents never step on each other or on active feature work:

1. **Stack & Verification Baseline:** Identify language(s), package/build
   tools, test suites, CI workflow files, locked/pinned files (e.g., checksum
   manifests), and live local state paths.
2. **Active Feature PR Protection:** List open PRs and active local branches/
   worktrees (`git status`, `gh pr list --state open`, sibling threads if
   orchestrated). Record every file owned by in-flight feature PRs:
   - Never modify an active root checkout owned by another workflow.
   - Keep optimization PRs disjoint from open feature PRs, or verify clean
     mergeability via `git merge-tree --write-tree <feature-ref> <head>` and
     hold overlapping PRs cleanly until the feature PR merges.
3. **Subsystem Lane Partitioning (Prevent `10WH` vs. `cost-wait` Collisions):**
   - Maintain a scratch PR/file ledger (`prs_opened.jsonl`) tracking every
     opened PR and its modified files.
   - When running both Step 04 (`10WH`) and Step 07 (`cost-wait`), either
     assign disjoint subsystem lanes or have Step 07 explicitly exclude files
     already claimed by open `10WH` branches.
   - Before opening any new PR, check `git merge-tree --write-tree` against
     sibling open optimization PRs; stack cleanly (`--base <parent-branch>`)
     only when an edit genuinely builds on an unmerged PR.

---

## Mandatory Quality Gates

### Adversarial Challenger Gate (Before Coding)
For every non-trivial optimization (mandatory in Step 07; strongly recommended
in Steps 02, 03, and 04), spawn a **separate read-only Challenger agent** to
attack the proposal before writing code:
- Hunt for hidden parity drift, continuous/nonlinear math traps, mutated shared
  containers, caller contract breaks, timestamp granularity races (`mtime`),
  missing mocks/edge cases, and merge conflicts.
- Only implement proposals that return **SURVIVES** or **SURVIVES WITH
  CONSTRAINTS** (baking every constraint + regression test into the PR).

### Empirical Kill Gate (Before Opening a PR)
- Run interleaved BEFORE vs. AFTER benchmarks on the real workload.
- Run the full affected verification suite plus parity/hash assertions.
- Verify `git status` contains zero temporary scripts, caches, or untracked
  artifacts, and live user data/save SHA-256 is unchanged.
- If the numbers fail to beat noise or break parity, discard the branch and
  report **`EMPIRICALLY KILLED`** with the measured numbers.

---

## Final Deliverable Format

When finishing a full or multi-step run, end with **one unified summary**:
1. **Master Ranked PR Table:** PR link, Step, Label, Win Size + measured
   before/after numbers, Risk (`Low` / `Medium` / `High`), and merge-order
   notes (flagging any active feature PR overlap).
2. **Audit Reports & Artifacts:** Links to Step 01 history diff, Step 06 slop
   report, Step 09 test purge proposal, and Step 04 `10WH` thread status.
3. **Approval Checklist:** Every gated item waiting on user go-ahead (config
   edits, deletions, PR/issue closures, billing/runner changes, auto-merges).
