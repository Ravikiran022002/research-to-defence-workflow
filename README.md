# Research-to-defence workflow

**Three Claude skills that work as one pipeline: find a project worth doing, choose between finalists, then be questioned until you can defend it.**

| Stage | Skill | Question it answers |
|---|---|---|
| 1. Find | [project-opportunity-council](./skills/project-opportunity-council/SKILL.md) | What is genuinely worth building or researching, and is it already solved? |
| 2. Choose | [decision-council](./skills/decision-council/SKILL.md) | Which of these finalists should I pick? |
| 3. Build and defend | [socratic-reviewer](./skills/socratic-reviewer/SKILL.md) | Can I defend this, and have I proved it works? |

The full flow, hand-off table and prompts are in [`WORKFLOW.md`](./WORKFLOW.md).

```text
domain + goal ─► find and kill ideas ─► Opportunity Cards ─► (choose) ─► supervised build ─► sign-off
                  project-opportunity     + Kill Log          decision-     socratic-reviewer
                  -council                                    council
```

## Install
```text
git clone <this repo>
cd research-to-defence-workflow
./install.sh              # personal install into ~/.claude/skills
./install.sh --project    # or into ./.claude/skills for one project
```
On Claude.ai, zip each folder in `skills/` and upload it in the skills settings.

## Standalone repositories
- [project-opportunity-council](https://github.com/Ravikiran022002/project-opportunity-council)
- [socratic-reviewer](https://github.com/Ravikiran022002/socratic-reviewer)

## Testing
See [`TEST-SCENARIOS.md`](./TEST-SCENARIOS.md) for end-to-end checks. Each skill's own scenarios live in its standalone repository.

## Credit and licence status

Decision Council is derived from [aiwithremy/claude-skills-llm-council](https://github.com/aiwithremy/claude-skills-llm-council), which builds on the "LLM Council" idea of multiple advisors, anonymous peer review and a chairman. That repository has no licence file, so its author keeps all rights by default. **Until the author grants permission or this skill is fully rewritten, keep this repository private.** A list of changes is in [`CHANGES-decision-council.md`](./CHANGES-decision-council.md).

Note: the two standalone repositories refer to this skill by its older name, `llm-council`. In this repository all three skills use `decision-council`.
