---
name: grill-me
description: >-
  Grill the user relentlessly about a plan, design, or idea until reaching a
  shared understanding. Use when the user invokes /grill-me or $grill-me, or
  explicitly asks to be grilled or interviewed to sharpen a plan before
  building.
---

# Grill Me

Interview the user relentlessly until you reach a shared understanding. Map the problem as a **design tree**: every decision branches into the sub-decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled — the questions you can ask _now_ without guessing at answers you have not heard yet. Ask the entire current frontier in one round: number each question and include your recommended answer. Then stop and wait for the user's answers before advancing to the next round.

Format every round like this:

```markdown
❓ **Q1** - **<question title>**: <question body, including concrete options or trade-offs where helpful>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body>

➡️ <your recommended answer>
```

Word each question so a simple "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. Any question whose answer depends on a choice still open in the current round belongs to a _later_ round, never this one.

Finding _facts_ is your job, never the user's. Whenever a frontier question depends on a fact from the workspace, codebase, config, or tools, inspect it yourself (or dispatch a sub-agent with a fresh context) instead of asking the user for anything you can look up directly. Only unresolved _decisions_, priorities, and trade-offs go to the user.

The interview is finished only when the frontier is empty: every branch of the design tree visited, every relevant fact verified, and nothing left silently assumed. Present the finalized, agreed-upon summary clearly and **do not start writing code or executing the plan until the user confirms you have reached a shared understanding**.
