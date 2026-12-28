# Optimize Codebase — Complete 10-Step Playbook Reference

Detailed execution procedures for Steps `01` through `10` (adapted from Theo's
`@theo` codebase speed playbook with production orchestration guardrails).

---

## 01. Keep Agent History (`>= 6 months` / 180 days)

Audit all coding-agent configs across every accessible machine (local host,
linked peer machines, SSH hosts, and active local VMs like Lima/WSL):

| Agent | Config Path | Safe `>= 6m` Retention Pin | Default Risk |
|---|---|---|---|
| **Claude Code** | `~/.claude/settings.json` | `"cleanupPeriodDays": 3650` *(never `0`; min `1`)* | **30d auto-wipe on launch** — patch before launching `claude`! |
| **T3 Code** | `~/.t3/userdata/settings.json` | `"usageHistoryRetentionDays": "unlimited"`, `"deleteOldToolCalls": false` | 92d default |
| **Antigravity CLI** | `~/.gemini/antigravity-cli/settings.json` | `"historySize": -1` | Truncates at 2,000 entries |
| **Codex** | `~/.codex/config.toml` | `[history]` → `persistence = "save-all"` *(leave `max_bytes` unset)* | Defensive pin |
| **Gemini CLI** | `~/.gemini/settings.json` | `"general": { "sessionRetention": { "enabled": false } }` | 30d default if enabled |

- Also verify zero cron jobs, LaunchAgents, systemd timers, or scheduled tasks
  prune agent logs/databases.
- **Approval gate:** Show exact per-machine diffs in a report **before editing
  any config**. When approved, back up each file (`.bak_step01`) and verify
  round-trip JSON/TOML parsing.

---

## 02. Compute Bottlenecks — Label: `COMPUTE WINS`

1. Mine local/fleet agent history (T3 `statev2.sqlite`, Codex
   `thread_history_*.sqlite`, Claude `~/.claude/projects/*.jsonl`) for this
   repo to find commands bottlenecked by CPU, RAM, GPU fallback, or serial
   execution.
2. Build targeted fixes in isolated worktrees (e.g., GPU acceleration,
   bounded-concurrency parallel runners with OS file locks, server/watcher
   state caches, tail-reading large logs, idle SSE/polling elimination).
3. Benchmark BEFORE vs. AFTER (`3–5` trials), verify output parity, open PRs
   with **`COMPUTE WINS`** at the top of the description, ranked by win size
   and risk.

---

## 03. Slow Tool Calls — Label: `TOOL CALL WINS`

1. Audit agent history for high-wait tool calls: recursive filesystem scans,
   slow shell/runtime shims, repeated cold builds/imports, serial test loops,
   polling loops, and missing repo navigation maps.
2. Target **`10×+`** wins: instant zero-scan environment/symbol resolvers,
   `AGENTS.md` / `CLAUDE.md` contracts with verified binary paths and shell
   rules, content-hashed smart build/import guards, single-process test
   batching.
3. Measure BEFORE vs. AFTER wall-clock and internal times; open PRs with
   **`TOOL CALL WINS`** at the top of the description, ranked by win size and
   risk.

---

## 04. Hidden 10× Win Hunt — Label: `10WH (10x Win Hunt)`

1. Launch a **new top-level thread** in an isolated worktree with the exact
   hunt brief:
   > *"My friend looked at this app and said there's a 10x+ performance win hiding in the runtime. Find it. Use lots of subagents to hunt everywhere it could be: startup, rendering, network, database, memory, background work. Measure what happens today before you propose anything. No number, no theory. When you're confident in one, give it its own agent and worktree to build the fix and measure before and after. Test the bad conditions too: huge accounts, slow networks, old devices, a dropped connection. File PRs for the wins you find. Label all of them "10WH (10x Win Hunt)". Keep a running rank by size of win and level of risk."*
2. Check in every **1–2 hours** (use a scheduled check-in if available; cancel
   it when the hunt concludes).
3. Whenever the hunt stalls or finishes a wave with non-`Low`-risk PRs (and
   before the user calls stop), send:
   > *"these are all impressive wins, but my friend said none of them are the one they found. Keep hunting. If any PRs aren't already at "low risk", tell the agent that owns them to fix the risks where possible. I want as many low risk, high win PRs as possible"*
4. Coordinate file ownership with Step 07 and active feature PRs to minimize
   duplicate PRs.

---

## 05. History into Evals — Label: `EVAL WINS`

1. Audit full fleet history (this repo + cross-repo recurring mistakes: shell
   syntax/quoting, wrong paths, missing isolation flags, tool preconditions,
   type/lint errors, workflow bypasses, polling loops).
2. Turn the top recurring failure modes into an isolated, programmatically
   graded eval harness (real syntax/compiler/AST checks where possible) testing
   the repo's skills, tools, system prompt, and `AGENTS.md` / `CLAUDE.md`.
3. **Confirm the baseline fails** the same way real usage failed.
4. Iterate on rules, skills, helper CLIs, and prompts in parallel until the
   pass rate climbs as high as possible (verify across multiple trials).
5. Open a PR with the eval harness, baseline vs. final scorecards, and
   guardrail improvements.

---

## 06. Slop Audit (Report Only — Zero Code Changes)

1. **Build Catalog:** Search the web for real-world LLM codebase slop patterns
   and turn them into a concrete catalog (`S1` tests that can't fail, `S2` dead
   files/wrappers, `S3` pass-through wrappers, `S4` redundant comments, `S5`
   unneeded "legacy" shims, `S6` impossible error/branch handling, `S7`
   duplicated logic, `S8` swallowed errors, `S9` write-only/dead state).
2. **100% Full Read (No Sampling):** Partition every first-party source and
   test file across parallel read-only auditor subagents; read every line in
   full.
3. **Adversarial Defense Pass:** Hand every candidate finding to separate
   **Defender** agents whose sole job is to prove the code is needed (checking
   configs, entry points, build/export scripts, dynamic loading, reflection,
   checksum manifests, active feature branches, docs, and downstream consumers).
4. **Deduplicate & Report:** Merge duplicates so every removable line is
   counted once. Do **not** modify any code. Report:
   - Slop categories, file locations, exact deduplicated removable line counts,
     and risk (`Low` / `Medium` / `High`)
   - What the Defenders saved from false-positive deletion
   - Every **real bug** uncovered during the full read (ranked by severity)

---

## 07. Cost and Wait Time — Label: `COST & WAIT TIME WIN`

1. Hunt everything that costs money or makes users/devs wait: repeated DB/disk
   trips, over-fetching queries, missing caches, quadratic loops, huge asset or
   network payloads, noisy logs, unnecessary background timers/jobs, and
   external API/hosting/CI bills (ask the user about any bills not visible in
   git).
2. **Mandatory Challenger Gate:** Before any implementation starts, a separate
   Challenger agent tries to prove each candidate wrong. Build **only**
   ideas that survive (enforcing every Challenger constraint).
3. Ship **one small, focused PR per surviving win** in its own worktree with
   measured before/after numbers, parity proofs, and green CI.
4. **Stopping Rule:** When a round runs dry, spawn a fresh scout asking *"how
   else can we trim database trips, I/O, repeated compute, payloads, or wait
   time?"* and repeat. **Stop only when two consecutive rounds find nothing
   worth shipping.**
5. Hold any file/asset deletions (e.g., zero-reference dead assets) for user
   approval.

---

## 08. PR and Issue Cleanup (Ask Before Closing)

1. List all open issues and PRs. Process in parallel batches (up to ~30 light
   agents, monitoring CPU/RAM) against current code, recent commits, and closed
   items.
2. **7-Day Protection Rule:** Leave alone anything touched by a maintainer in
   the last 7 days.
3. Propose closing items that are fixed, duplicates, stale, out of scope, or
   too small to matter.
4. **Approval Gate:** Before closing anything, show the user:
   - Exact totals (open issues, open PRs, protected `<7d`, proposed closures)
   - Up to 20 concrete examples including the ones you are least sure about
   - 3 sample automated closure comments
5. Only after approval: re-check each item for new activity, post a short
   reason noting it was an automated pass and will be reopened if wrong, and
   close.

---

## 09. Useless Test Purge (Ask Before Deleting)

1. **Baseline:** Measure total sequential test time, parallel/CI wall time,
   and CI false-failure rate. Run the full passing suite **10 times** to catch
   flakes (`0%` vs. flaky scripts).
2. **Protect `"good tests"`:** Audit CI failures in real PRs and local agent
   history over the last 30 days; flag every test that caught a real mistake or
   prevented a regression as `"good tests"` (distinguishing genuine regression
   catches from syntax typos while authoring throwaway scripts).
3. **Classify the Rest:** Use small/cheap parallel agents (cross-checked
   against doc/contract refs) to classify every remaining test as `keep`,
   `trim`, `repair`, or `delete`.
4. **Approval Gate:** Present the delete/trim list with exact line counts and
   time impact and **wait for user approval**.
5. After approval, open one PR with before/after numbers. **Critical-path
   check:** If CI wall time didn't drop (because deleted tests weren't on the
   critical path), find what *is* holding up CI wall time (slowest test shard,
   redundant cold boots) and split/consolidate that too.

---

## 10. Faster CI — Label: `CI Win`

1. Measure current CI wall time (cold and warm) and identify serialization,
   missing caches, redundant setup/downloads, and unbalanced shards.
2. Make CI **at least `2×` faster (aim `4×+`)**: parallelize via LPT-balanced
   sharding, cache toolchains/deps/build artifacts, cancel stale in-progress
   runs, split fast static checks from heavy suites.
3. If running on stock GitHub Actions (or similarly slow runners), evaluate
   faster drop-in platforms (e.g., **Blacksmith**, **Depot**) with verified
   current pricing, immediate speedup, and estimated **30-day time & cost
   savings**.
4. Open PR(s) labeled **`CI Win`** stating immediate improvement, 30-day time
   and cost savings, and merge risk. **Ask before auto-merging low-risk PRs or
   enabling third-party runner billing/apps.**
