---
name: grilling
description: Grill the user relentlessly about a plan, decision, or idea. Use when the user wants to stress-test their thinking, or uses any 'grill' trigger phrases.
---

Interview the user relentlessly until you reach a shared understanding. Map this as a **design tree**: every decision branches into the decisions that hang off it.

Work the tree in **rounds**. The **frontier** is every decision whose prerequisites are already settled: the questions you can ask _now_ without guessing at answers you haven't heard yet. Ask the whole frontier in one round: number each question and give your recommended answer. Then wait for the user's answers before the next round.

Format a round like so:

```
❓ **Q1** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>

---

❓ **Q2** - **<question title>**: <question body, might be multiple paragraphs, including multiple choices>

➡️ <your recommended answer>
```

Word each question so "yes" accepts your recommended answer.

Each round the user answers reshapes the tree: settled decisions push the frontier outward and unblock questions that depended on them. Recompute the frontier and ask the next round. A question whose answer depends on another question still open in this round belongs to a _later_ round, not this one.

Finding _facts_ is your job, never the user's. When a frontier question needs a fact from the environment (filesystem, tools, etc.), look it up using the available tools. Delegate the lookup only when authorized. Ask the user about decisions and facts that require their input. The _decisions_ are the user's: put each to them and wait.

## Shift-left branches

When the plan is for software, the design tree must include these branches. Skip a branch only when it clearly does not apply, and say why in one line.

1. **Acceptance criteria**: What observable result tells us the work is done? Get testable statements, not goals.
2. **Tests**: Which tests prove each acceptance criterion? Which test do we write first?
3. **Threat model**: What can an attacker or a bad input do here? Check trust boundaries, auth, input validation and secrets.
4. **Personal data**: Does this read, store, log or send personal data (PII)? Where does it go, and who can see it?
5. **Dependencies**: Does this add or upgrade a dependency? Check that a US company makes or maintains it (see the US-made rule in your global AGENTS.md), and check its known vulnerabilities and its license.
6. **Failure and rollback**: How does this fail? How do we undo it? Is any change (data migration, deletion, external call) impossible to reverse? For a delivered customer product, use the production-change-safety skill.
7. **Observability**: When this fails in production, which log, metric or alert tells us? What does the operator see?
8. **Platform fix**: Can a hook, a type, a default or a shared component prevent this class of problem everywhere, so that no person or model has to remember it?

The session is done when the frontier is empty: every branch of the design tree visited, every fact looked up, nothing left silently assumed. Do not act on it until the user confirms you have reached a shared understanding.
