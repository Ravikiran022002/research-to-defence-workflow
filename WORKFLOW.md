# The workflow, start to finish

Three skills, one pipeline. Each stage ends with a short file or note the next stage reads, so nothing has to be re-explained.

```mermaid
flowchart TD
    A[Your domain and goal] --> B[1. project-opportunity-council<br/>find, test and kill ideas]
    B --> C{Survivors?}
    C -- none --> B2[Report near-misses<br/>widen or change domain] --> B
    C -- 3 to 5 --> D[Opportunity Cards<br/>+ Kill Log + sources]
    D --> E{Torn between finalists?}
    E -- yes --> F[2. decision-council<br/>five advisors, peer review,<br/>devil's advocate, verdict]
    E -- no --> G
    F --> G[Chosen project + confidence<br/>+ what would change the verdict]
    G --> H[3. socratic-reviewer<br/>multi-round supervision]
    H --> I{Milestone met<br/>with evidence?}
    I -- no --> H
    I -- yes --> J[Sign-off + future opportunities]
    J -. new gap found .-> B
```

## Stage 1: find what is worth doing (project-opportunity-council)
**You say:** the domain, the goal (portfolio, thesis, PhD, product), your constraints and how deep to go (Quick, Standard, Deep).
**It does:** researches real problems, generates ideas in batches of five, and tries to kill each one with seven checks (already solved, no evidenced problem, infeasible, no way to evaluate, cosmetic difference, ethical or legal block, wrong fit for the goal). Survivors need at least three independent sources across two source types. It never pads the shortlist.
**You get:** an Opportunity Card per survivor, a Kill Log, a source list with dates, and a freshness check showing the gap is still open.

## Stage 2: choose between finalists (decision-council)
Skip this if one finalist clearly wins. Otherwise paste the finalist cards and your priorities.
**It does:** five advisors answer independently, five reviewers rank them anonymously, a devil's advocate attacks the emerging consensus, and a chairman gives a verdict.
**You get:** a recommendation, a confidence level, what would change it, and the one thing to do first.

## Stage 3: build it with a demanding supervisor (socratic-reviewer)
Give it the chosen Opportunity Card (and the council verdict). It adopts the card as the project brief and continues from its open issues.
**It does:** asks one focused question at a time, makes you bring evidence, tracks open issues, runs a pre-mortem, checks you can explain each fix in your own words, and signs off only against agreed criteria.
**You get:** a Project State Snapshot after each session, so you can resume later, and a sign-off report with limitations and future opportunities.

## The handoffs
| From | To | What is passed |
|---|---|---|
| Stage 1 | Stage 2 | Opportunity Cards, Kill Log, your ranking priorities |
| Stage 1 or 2 | Stage 3 | The chosen Opportunity Card, open risks, verdict and confidence |
| Stage 3 | Stage 1 | New gaps found during the project, recorded as Next or Explore opportunities |

## Suggested prompts
1. `Use project-opportunity-council. Domain: [..]. Goal: [..]. Constraints: [..]. Depth: Standard.`
2. `Run decision-council on these finalists: [paste cards]. My priorities: [..].`
3. `Act as a strict supervisor with socratic-reviewer. Here is my Opportunity Card: [paste]. Strict intensity.`

## A note on honesty
Each skill says when it is simulating several perspectives in one pass rather than running independent agents. Real sub-agents depend on your platform. Treat every verdict as input to your own decision.
