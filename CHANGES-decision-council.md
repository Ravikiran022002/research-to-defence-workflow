# Changes from the original llm-council skill

Original skill: https://github.com/aiwithremy/claude-skills-llm-council by aiwithremy.
The original repository has no licence file, so its author keeps all rights by default.
Use this modified copy privately, or offer the changes to the author as a pull request.

Changes made on 2026-12-10:
- Council modes: Quick council (single-pass, clearly labelled as simulated) and Full council (real sub-agents).
- Honesty rule: never claim independent advisors ran when they did not.
- Reversibility guidance: one-way doors get the Full council.
- Step 1: fact check of the key claims before convening.
- Separate, context-free brief for the Outsider.
- Each advisor ends with its strongest claim, its confidence, and what would change its mind.
- Reviewers give an explicit FINAL RANKING.
- New step 3b: devil's advocate pre-mortem against the emerging consensus.
- The chairman adds a "Confidence and What Would Change This" section.
- Corrected the note about the HTML report.
- The chairman holds the verdict under pushback without new evidence.
- Handoffs to project-opportunity-council and socratic-reviewer.
