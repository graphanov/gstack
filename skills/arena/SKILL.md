---
name: arena
description: "Spawn N parallel candidates at the same task, pick a base, graft the strongest parts of the losers into it. Use for /arena, 'arena this', 'throw it in the arena', or when one attempt at a non-trivial artifact would lock in the wrong shape."
---

# Arena

Spawn multiple independent candidates against the same contract, compare them against an explicit rubric, pick the strongest base, and graft the best ideas from the runners-up into one coherent result.

Track progress across the six phases (Frame, Fan out, Cross-judge, Pick, Graft, Verify) before launching anything.

## Phase A: Frame

Every candidate gets the same prompt, so the prompt is the contract.

1. State the artifact each candidate is producing.
2. Derive the rubric: 3–6 concrete, gradeable criteria for what success looks like on *this* task. It is the picker's tool in Phase D. Candidates only see the task.
3. Pick 2–3 strong runners (preferring distinct models/vendors when your harness supports cross-model delegation; otherwise run distinct architectural directions in parallel subagents or isolated drafts).
4. Give each candidate its own isolated output location (a separate git worktree where possible, or an isolated scratch directory) so candidates never collide on shared state.

## Phase B: Fan out

Launch all N candidates in parallel, each with the identical task, shared grounding path(s), its own isolated output path, and instructions to produce the artifact plus a short rationale naming the alternatives it considered and rejected.

If a candidate produces no output, proceed with N-1 and note the dropout. (If your current harness does not support subagent delegation, draft at least two materially different candidates sequentially in separate scratch locations.)

## Phase C: Cross-judge

After all Phase B candidates complete, spawn one read-only judge (preferring a different model vendor from the coordinator when available, or skip and note it if unavailable). While you read in Phase D, the judge scores each candidate by path label on every rubric criterion and recommends a base.

## Phase D: Pick a base

Read every candidate end to end before picking. Score each against the rubric criterion by criterion, not on holistic feel, and compare with the cross-judge when Phase C ran one. Agreement on the base confirms the pick. Disagreement means one of you is biased or the rubric was ambiguous — read both rationales before deciding.

Pick the base a future maintainer can extend most easily without breaking invariants. When two feel tied, prefer the cleaner boundary or smaller API.

## Phase E: Graft

Walk each losing candidate once more for what is worth porting into the base — usually one or two things per candidate, not most of it. Fold each graft in by hand from first principles so the result stays coherent under one mental model. Do not paste mechanically.

If the candidates converge on one shape, that is strong agreement: note it and ship the consensus shape without grafting. If they wildly diverge, Phase A was under-specified — reframe and re-run rather than averaging the divergence.

## Phase F: Verify

Verify the synthesized artifact by running real checks/tests against the requirements. If verification finds a problem the arena missed, either Phase A was wrong (reframe and re-run) or a candidate caught it and you missed the graft (return to Phase E). Do not paper over it.

## Outputs

Deliver one synthesized artifact, alongside a short synthesis note naming the base and why, the cross-judge's verdict (or that Phase C skipped it), each graft with its source candidate, what was rejected and why, any convergence or dropouts, and the verification result.
