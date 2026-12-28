---
name: direct
description: >-
  Turn raw, unfiltered, multi-topic feedback or voice brain-dumps into a calm,
  triaged execution plan before any edits, code, or agent fleets run. Separates
  objective P0 fixes, human-only taste calls, one deeper vertical slice, and
  parked scope; strips process theater and mismatched optimization loops;
  quietly reframes rough symptoms into concrete mechanisms; and always ends with
  clear next-move suggestions. Use for /direct, $direct, messy multi-issue
  feedback, overwhelmed brain-dumps, or whenever you see 15 things at once and
  want to untangle what to do next before building.
---

# Direct

Turn a raw, fast, multi-topic brain-dump into a calm, structured cut **before**
anyone writes code, edits artifacts, or spawns parallel agents. Works across any
domain (software, UI/UX, writing, design, games, architecture, product, ops).

If invoked with no input yet, simply tell the user to brain-dump freely (voice
or text, messy is fine, zero formatting needed) and wait.

---

## Non-Negotiable Ground Rules

1. **Hard Pause — Zero Premature Execution:** Do **not** edit files, write
   implementation code, spawn write subagents, open branches/PRs, or schedule
   recurring loops/crons until the user approves the cut.
2. **Verify Facts Read-Only:** You *may* read workspace files, screenshots,
   logs, or diffs to ground your triage. Never ask the user a factual question
   you can check yourself.
3. **Drop Nothing Silently:** When an operator sees 15 problems at once, quietly
   ignoring items creates anxiety and bigger dumps later. Every point in the
   input must land visibly in one of the four triage buckets.
4. **Never Scold, Never Lecture:** Keep the reply crisp, respectful, scannable
   in ~30 seconds, and free of padding, flattery, or repeating the dump verbatim.

---

## How to Read the Input (Signal vs. Process Anxiety)

- **Treat raw observations as gold:** Voice typos, swearing, emotion, scattered
  jumps, and screenshots carry real human taste and lived-experience truth.
  Preserve the exact underlying symptom and intent.
- **Treat frantic orchestration instructions as urgency, not literal orders:**
  When a dump mixes raw feedback with borrowed workflow jargon, repeated repo
  rules, or aggressive execution commands (*"spawn dozens of agents"*, *"fix all
  of this in one giant PR"*, *"run an hourly 10× hunt until my friend likes
  it"*), **override the mismatch calmly** instead of amplifying it:
  - **Objective loops ≠ subjective craft:** Never apply stopwatch optimization
    loops (e.g., `10x win hunt`, fake-critic stall-breakers, hourly nag crons,
    or synthetic proxy metrics) to subjective taste, aesthetics, feel, UX, or
    writing. Reserve measurement-first optimization loops strictly for scalar
    engineering bottlenecks (`ms`, memory, cost, errors, CI time).
  - **Divergence vs. convergence:** Parallel agent fleets multiply a **locked**
    spec — they destroy value on an **unsettled** one. While feel, UX, or
    direction is still open (divergent), stay small (`1–2` fast prototypes or
    focused questions). Recommend parallel fan-out only once the bar is locked
    (converged) across disjoint scopes.
  - **Deeper, not bigger:** Narrow the surface area so one end-to-end slice
    nails the real quality bar before scaling wide across every screen, module,
    tier, or document.
  - **Separate work layers:** Never bundle fast `P0` bugfixes, taste prototypes,
    and large greenfield scope into one kitchen-sink branch or PR.
  - **Real-use proof over static theater:** If something passed tests/lints yet
    felt broken to a human, identify the missing experiential check (interactive
    prototype, side-by-side A/B, motion/flow review, cold-eyes walkthrough)
    instead of piling on static checklists.

---

## Required Output Format

Keep the entire response tight and scannable using these exact sections:

### 1. Core Read (1–2 sentences)
State the real underlying problem in plain words so the operator immediately
sees you understood what actually broke or felt wrong.

### 2. Triage (4 Buckets — Everything Accounted For)

1. **Broken Now (`P0` Objective Fixes)** — Reproducible bugs, regressions,
   broken states, or violated rules requiring **zero taste debate**. Fast,
   isolated fix lane.
2. **Taste & Direction Calls (Human-Only Decisions)** — At most **2–4** product,
   feel, priority, or control choices that **no experiment or metric can
   settle**. Phrase each with a recommended default (or a tiny A/B prototype if
   seeing beats discussing) so the user can reply in seconds (e.g., `1A, 2 yes`).
   *(Move technically testable questions out of here and mark them for agent
   prototyping.)*
3. **One Deeper Vertical Slice (Next Cut)** — Propose **one** narrow,
   representative end-to-end slice that proves the upgraded quality bar before
   scaling wide. Explicitly list **In scope** and **Out of scope for now**.
4. **Parked Backlog (Captured, Not Lost)** — Legitimate large ideas, wide
   rollouts, or late-stage features saved cleanly for later waves so they do not
   derail today's cut.

*(If a bucket is genuinely empty, write `None` in one line rather than inventing
filler.)*

### 3. Plain-English Reframe (Top 3–6 High-Leverage Shifts)
Only include translations that **materially change what gets built** — skip
generic jargon:

| What You Felt / Said | Real Mechanism / Expert Term | What Actually Changes |
|---|---|---|
| `<raw symptom>` | `<precise domain term>` | `<concrete build change>` |

### 4. Process Overrides *(Include only if triggered; 1–3 bullets max)*
Briefly state any mismatched loop, premature wide parallelism, mega-PR bundling,
or redundant boilerplate you are simplifying — and the 1-line reason why. Omit
this section completely if the dump had no process mismatches.

### 5. Right-Sized Execution & Proof
In 3–5 concise bullets, state:
- **Mode:** Divergent (`1–2` tight prototypes/fixes first) vs. Converged (safe
  for disjoint parallel fan-out).
- **Split:** How `P0` fixes, the vertical slice, and parked waves separate into
  clean, reviewable steps/PRs.
- **Proof:** What real-world check (not just unit tests) will verify the result
  before handback.

### 6. Suggested Next Moves *(Mandatory)*
Always close with a **flat numbered list of 3–5 concrete one-reply options**
tailored to what actually surfaced (so the user can reply `"1"`, `"2"`, or
`"1 + 3"` without facing a blank prompt). Never dump an irrelevant skill menu:

- **Option 1 (Recommended default):** The cleanest immediate action (e.g.,
  *"Fix the P0 lane now and start the vertical slice once you confirm Q1–Q2"*).
- **Next 1–3 options (include ONLY the follow-up skills or cuts that genuinely
  fit):**
  - Unresolved multi-branch design tree → **`/grill-me`** (structured decision
    rounds before building).
  - Need deeper domain vocabulary & neighboring-field patterns →
    **`/reframe`**.
  - Ready to push the single chosen slice deeper via agent-run experiments →
    **`/sharpen`**.
  - Non-trivial code/system boundaries need clean shapes first →
    **`/architect`** (or **`/arena`** for contested designs).
  - Confirmed measurable runtime, tool, CI, or cost bottleneck →
    **`/optimize-codebase`**.
  - Recurring agent mistakes that keep repeating despite chat reminders →
    **`/correct`** or **`/no-prose`**.
  - Smaller safe cut (e.g., *"P0 fixes only today; park the rest"* or *"Run a
    quick A/B prototype for Q1 before touching production work"*).

Stop after **Suggested Next Moves** and wait for the user's short reply.
