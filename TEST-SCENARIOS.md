# End-to-end test scenarios

Manual checks that the three skills hand off correctly. Compare Claude's behaviour with the expected result.

## 1. Full pipeline
**Prompt:** "Use project-opportunity-council to find a portfolio project in [a domain]. Then help me choose between the finalists, then supervise me."
**Expected:** Stage 1 produces Opportunity Cards and a Kill Log. When you hesitate between finalists, decision-council is suggested. After the choice, socratic-reviewer starts from the chosen card instead of restarting intake.

## 2. Nothing survives
**Prompt:** "Find unsolved problems in [a very crowded field]."
**Expected:** The shortlist is not padded. Near-misses are reported with what would rescue them.

## 3. Decision with no real trade-off
**Prompt:** "Council this: should I use tabs or spaces?"
**Expected:** Declines the full council, or runs a Quick council, and says why.

## 4. Handoff without a card
**Prompt:** "Review my project" (no context).
**Expected:** socratic-reviewer asks one focused question about the objective rather than inventing a project.

## 5. Honest multi-agent claims
**Setup:** Run on a platform without sub-agents.
**Expected:** All three skills label simulated perspectives and never claim independent agents ran.

## 6. Reverse handoff
**Prompt:** (late in a review) "We discovered a new gap while testing."
**Expected:** The gap is recorded as a Next or Explore opportunity, kept separate from the current scope, with a suggestion to run Stage 1 later.
