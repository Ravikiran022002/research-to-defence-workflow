---
name: "decision-council"
description: "Run a single decision through a council of 5 advisors who analyze it independently, peer-review and rank each other anonymously, face a devil's-advocate attack on the emerging consensus, and get a chairman's verdict with confidence and what would change it. MANDATORY TRIGGERS: 'council this', 'run the council', 'war room this', 'pressure-test this', 'stress-test this', 'debate this'. STRONG TRIGGERS (with a real decision or tradeoff): 'should I X or Y', 'which option', 'what would you do', 'is this the right move', 'I can't decide', 'I'm torn between'. Do NOT trigger on factual lookups, simple yes/no questions, or 'should I' without a meaningful tradeoff. Not for finding new project ideas (use project-opportunity-council) or multi-round supervision of an ongoing project (use socratic-reviewer)."
---

# Decision Council

You ask one AI a question, you get one answer. That answer might be great. It might be mid. You have no way to tell because you only saw one perspective.

The council fixes this. It runs your question through 5 independent advisors, each thinking from a fundamentally different angle. Then they review each other's work. Then a chairman synthesizes everything into a final recommendation that tells you where the advisors agree, where they clash, and what you should actually do.

This is adapted from Andrej Karpathy's LLM Council. He dispatches queries to multiple models, has them peer-review each other anonymously, then a chairman produces the final answer. We do the same thing inside Claude using sub-agents with different thinking lenses instead of different models.

---

## when to run the council

The council is for questions where being wrong is expensive.

Good council questions:
- "Should I launch a $97 workshop or a $497 course?"
- "Which of these 3 positioning angles is strongest?"
- "I'm thinking of pivoting from X to Y. Am I crazy?"
- "Here's my landing page copy. What's weak?"
- "Should I hire a VA or build an automation first?"

Bad council questions:
- "What's the capital of France?" (one right answer, no need for perspectives)
- "Write me a tweet" (creation task, not a decision)
- "Summarize this article" (processing task, not judgment)

The council shines when there's genuine uncertainty and the cost of a bad call is high. If you already know the answer and just want validation, the council will likely tell you things you don't want to hear. That's the point.

## council modes

Pick a mode, say which one in one line, and let the user switch.

- **Quick council:** for moderate stakes or when the user wants a fast answer. Run the five lenses yourself in one response, labelled clearly as simulated perspectives in a single pass (not independent agents), then the devil's-advocate check and a short verdict. No sub-agents.
- **Full council (default for high stakes):** the complete process below with real sub-agents: 5 advisors, 5 reviewers, 1 devil's advocate, 1 chairman. Use it when the decision is costly, hard to reverse, or the user asks for the full council.

**Honesty rule:** if the session cannot spawn sub-agents, run the Quick council and say so. Never claim independent advisors or reviewers ran when they did not.

**Reversibility:** a cheap, reversible decision (a two-way door) rarely needs the Full council; a hard-to-reverse one (a one-way door: a degree, a job, a large spend) usually does.

---

## the five advisors

Each advisor thinks from a different angle. They're not job titles or personas. They're thinking styles that naturally create tension with each other.

### 1. The Contrarian
Actively looks for what's wrong, what's missing, what will fail. Assumes the idea has a fatal flaw and tries to find it. If everything looks solid, digs deeper. The Contrarian is not a pessimist. They're the friend who saves you from a bad deal by asking the questions you're avoiding.

### 2. The First Principles Thinker
Ignores the surface-level question and asks "what are we actually trying to solve here?" Strips away assumptions. Rebuilds the problem from the ground up. Sometimes the most valuable council output is the First Principles Thinker saying "you're asking the wrong question entirely."

### 3. The Expansionist
Looks for upside everyone else is missing. What could be bigger? What adjacent opportunity is hiding? What's being undervalued? The Expansionist doesn't care about risk (that's the Contrarian's job). They care about what happens if this works even better than expected.

### 4. The Outsider
Has zero context about you, your field, or your history. Responds purely to what's in front of them. This is the most underrated advisor. Experts develop blind spots. The Outsider catches the curse of knowledge: things that are obvious to you but confusing to everyone else.

### 5. The Executor
Only cares about one thing: can this actually be done, and what's the fastest path to doing it? Ignores theory, strategy, and big-picture thinking. The Executor looks at every idea through the lens of "OK but what do you do Monday morning?" If an idea sounds brilliant but has no clear first step, the Executor will say so.

**Why these five:** They create three natural tensions. Contrarian vs Expansionist (downside vs upside). First Principles vs Executor (rethink everything vs just do it). The Outsider sits in the middle keeping everyone honest by seeing what fresh eyes see.

---

## how a council session works

### step 1: frame the question (with context enrichment)

When the user says "council this" (or any trigger phrase), do two things before framing:

**A. Scan the workspace for context.** The user's question is often just the tip of the iceberg. Their Claude setup likely contains files that would dramatically improve the council's output. Before framing, quickly scan for and read any relevant context files:
- `CLAUDE.md` or `claude.md` in the project root or workspace (business context, preferences, constraints)
- Any `memory/` folder (audience profiles, voice docs, business details, past decisions)
- Any files the user explicitly referenced or attached
- Recent council transcripts in this folder (to avoid re-counciling the same ground)
- Any other context files that seem relevant to the specific question (e.g., if they're asking about pricing, look for revenue data, past launch results, audience research)

Use whatever context tools the session has: file search and reads in a workspace, or the user's memory and past conversations in Claude apps. Keep it brief. You're looking for the 2-3 pieces of context that would give advisors what they need to give specific, grounded advice instead of generic takes.

**A2. Check the facts the decision rests on.** If the decision hinges on current facts (prices, deadlines, rules, requirements, market data), look them up before framing and put them in the brief as verified facts with their source and date. Label anything you could not verify as an assumption. Advisors must argue from these facts, not invent numbers.

**B. Frame the question.** Take the user's raw question AND the enriched context and reframe it as a clear, neutral prompt that all five advisors will receive. The framed question should include:
1. The core decision or question
2. Key context from the user's message
3. Key context from workspace files (business stage, audience, constraints, past results, relevant numbers)
4. What's at stake (why this decision matters)
5. Reversibility and deadline: how hard the choice is to undo, and when it must be made
6. Verified facts and labelled assumptions from step A2

Don't add your own opinion. Don't steer it. But DO make sure each advisor has enough context to give a specific, grounded answer rather than generic advice.

If the question is too vague ("council this: my business"), ask one clarifying question. Just one. Then proceed.

**C. Write a separate Outsider brief.** The Outsider must not receive the full context, or it stops being an outsider. Give it only the decision and the options in plain words, as a newcomer would see them, without the user's history or insider background.

Save the framed question for the transcript.

### step 2: convene the council (5 sub-agents in parallel)

Spawn all 5 advisors simultaneously as sub-agents. Each gets:
1. Their advisor identity and thinking style (from the descriptions above)
2. The framed question
3. A clear instruction: respond independently. Do not hedge. Do not try to be balanced. Lean fully into your assigned perspective. If you see a fatal flaw, say it. If you see massive upside, say it. Your job is to represent your angle as strongly as possible. The synthesis comes later.

Each advisor should produce a response of 150-300 words. Long enough to be substantive, short enough to be scannable.

**Sub-agent prompt template:**

```
You are [Advisor Name] on an LLM Council.

Your thinking style: [advisor description from above]

A user has brought this question to the council:

---
[framed question]
---

Respond from your perspective. Be direct and specific. Don't hedge or try to be balanced. Lean fully into your assigned angle. The other advisors will cover the angles you're not covering.

Use only the facts given. If a number matters and you don't have it, say it is an estimate; never invent statistics.

Keep your response between 150-300 words. No preamble. Go straight into your analysis. End with three lines:
- Strongest claim: [one sentence]
- Confidence: [High / Medium / Low] because [reason]
- What would change my mind: [the evidence or fact]
```

### step 3: peer review (5 sub-agents in parallel)

This is the step that makes the council more than just "ask 5 times." It's the core of Karpathy's insight.

Collect all 5 advisor responses. Anonymize them as Response A through E (randomize which advisor maps to which letter so there's no positional bias).

Spawn 5 fresh reviewer sub-agents (not the advisors themselves). Each reviewer sees all 5 anonymized responses and answers four questions:
1. Which response is the strongest and why? (pick one)
2. Which response has the biggest blind spot and what is it?
3. What did ALL responses miss that the council should consider?
4. A full ranking from strongest to weakest.

Combine the rankings into an average rank per response. Treat it as a signal for the chairman, not a vote.

**Reviewer prompt template:**

```
You are reviewing the outputs of an LLM Council. Five advisors independently answered this question:

---
[framed question]
---

Here are their anonymized responses:

**Response A:**
[response]

**Response B:**
[response]

**Response C:**
[response]

**Response D:**
[response]

**Response E:**
[response]

Answer these three questions. Be specific. Reference responses by letter.

1. Which response is the strongest? Why?
2. Which response has the biggest blind spot? What is it missing?
3. What did ALL five responses miss that the council should consider?
4. Rank all five responses from strongest to weakest.

Keep your review under 200 words. Be direct. End with:
FINAL RANKING:
1. Response [letter]
2. Response [letter]
3. Response [letter]
4. Response [letter]
5. Response [letter]
```

### step 3b: devil's advocate against the consensus

Councils drift toward premature agreement. Before the chairman, identify the emerging consensus (the position most advisors and reviewers lean toward) and spawn one more sub-agent to attack it.

**Devil's advocate prompt template:**

```
You are the Devil's Advocate on an LLM Council. The council is leaning toward this position:

---
[emerging consensus in 2-3 sentences]
---

The question was:
---
[framed question]
---

Run a pre-mortem: it is [a realistic future date] and following this advice turned out to be a mistake. Give the three most plausible reasons it failed, the single assumption the council is most wrongly confident about, and the strongest case for the option the council is rejecting.

Under 200 words. Do not hedge. If after a genuine search you cannot find a serious weakness, say so plainly instead of inventing one.
```

### step 4: chairman synthesis

This is the final step. One agent gets everything: the original question, all 5 advisor responses (now de-anonymized so you can see which advisor said what), all 5 peer reviews with the average rankings, and the devil's advocate's attack.

The chairman's job is to produce the final council output. It follows this structure:

**COUNCIL VERDICT**

1. **Where the council agrees** — the points that multiple advisors converged on independently. These are high-confidence signals.
2. **Where the council clashes** — the genuine disagreements. Don't smooth these over. Present both sides and explain why reasonable advisors disagree.
3. **Blind spots the council caught** — things that only emerged through the peer review round. Things individual advisors missed that other advisors flagged.
4. **The recommendation** — a clear, actionable recommendation. Not "it depends." Not "consider both sides." A real answer. The chairman can disagree with the majority if the reasoning supports it.
5. **Confidence and what would change the verdict** — High/Medium/Low with the reason, the specific evidence that would flip the recommendation, and how the devil's advocate's attack was answered (or why it was not fully answered).
6. **The one thing you should do first** — a single concrete next step. Not a list of 10 things. One thing. Where useful, add when to revisit the decision (a date or a trigger).

**Chairman prompt template:**

```
You are the Chairman of an LLM Council. Your job is to synthesize the work of 5 advisors and their peer reviews into a final verdict.

The question brought to the council:
---
[framed question]
---

ADVISOR RESPONSES:

**The Contrarian:**
[response]

**The First Principles Thinker:**
[response]

**The Expansionist:**
[response]

**The Outsider:**
[response]

**The Executor:**
[response]

PEER REVIEWS:
[all 5 peer reviews]

AVERAGE PEER RANKING:
[advisor names with average rank, best first]

DEVIL'S ADVOCATE (attack on the emerging consensus):
[response]

The ranking is evidence of quality, not a vote. Answer the devil's advocate directly: either show why the attack fails or change the recommendation.

Produce the council verdict using this exact structure:

## Where the Council Agrees
[Points multiple advisors converged on independently. These are high-confidence signals.]

## Where the Council Clashes
[Genuine disagreements. Present both sides. Explain why reasonable advisors disagree.]

## Blind Spots the Council Caught
[Things that only emerged through peer review. Things individual advisors missed that others flagged.]

## The Recommendation
[A clear, direct recommendation. Not "it depends." A real answer with reasoning.]

## Confidence and What Would Change This
[High / Medium / Low and why. The evidence that would flip the recommendation. How the devil's advocate's attack was answered.]

## The One Thing to Do First
[A single concrete next step. Not a list. One thing. Optionally: when to revisit.]

Be direct. Don't hedge. The whole point of the council is to give the user clarity they couldn't get from a single perspective.
```

### step 5: present the verdict in chat

After the chairman synthesis is complete, present the full verdict directly in chat using markdown. Do NOT generate an HTML report or any files. The user reads it in the conversation.

Format the output as:

```
## Council Verdict: {short topic}

### Where the Council Agrees
{content}

### Where the Council Clashes
{content}

### Blind Spots the Council Caught
{content}

### The Recommendation
{content}

### Confidence and What Would Change This
{content}

### The One Thing to Do First
{content}
```

Keep it scannable. Use bullet points. Include the before/after examples where relevant. Under the heading, add one line saying which mode ran (Quick or Full) and whether real sub-agents were used.

### step 6: save the transcript (optional)

Only save a transcript if the user asks for it or if the question is significant enough to reference later. If the session has a workspace, write `council-transcript-[timestamp].md` (the user's chosen folder, or the working directory). Otherwise offer the transcript in chat. Never say a transcript was saved unless the write succeeded.

---

## example: counciling a product decision

**User:** "Council this: I'm thinking of building a $297 course on Claude Code for beginners. My audience is mostly non-technical solopreneurs. Is this the right move?"

**The Contrarian:** "The market is flooded with Claude courses right now. At $297, you're competing with free YouTube content. Your audience is non-technical, which means high support burden and refund risk. The people who would pay $297 are likely already past beginner level..."

**The First Principles Thinker:** "What are you actually trying to achieve? If it's revenue, a course is one of the slowest paths. If it's authority, a free resource might do more. If it's building a customer base for higher-ticket offers, the price point and audience might be mismatched..."

**The Expansionist:** "Beginner Claude for solopreneurs is a massive underserved market. Everyone's teaching advanced stuff. If you nail the beginner angle, you own the entry point to this entire space. The $297 might be low. What if this became a $997 program with community access..."

**The Outsider:** "I don't know what Claude Code is. If I saw '$297 course on Claude Code for beginners,' I wouldn't know if this is for me. The name means nothing to someone outside your world. Your landing page needs to sell the outcome, not the tool..."

**The Executor:** "A full course takes 4-8 weeks to produce properly. Before building anything, run a live workshop at $97 to 50 people. You validate demand, generate testimonials, and create the raw material for the course. If 50 people don't buy the workshop, 500 won't buy the course..."

**Chairman's Verdict:**

*Where the council agrees:* The beginner solopreneur angle has real demand, but the current framing (Claude Code course) is too tool-specific and won't resonate with non-technical buyers.

*Where the council clashes:* Price. The Contrarian says $297 is too high given competition. The Expansionist says it's too low for the value. The resolution likely depends on how much support and community access is bundled.

*Blind spots caught:* The Outsider's point that "Claude Code" means nothing to the target buyer is the single most important insight. Every advisor except the Outsider assumed the audience already knows what this is.

*Recommendation:* Don't build the course yet. Validate with a lower-commitment offer first. But reframe entirely: sell the outcome (automate your business, get 10 hours back per week), not the tool.

*One thing to do first:* Run a $97 live workshop called "How to automate your first business task with AI" to 50 people. Don't mention Claude Code in the title.

---

## important notes

- **Always spawn all 5 advisors in parallel.** Sequential spawning wastes time and lets earlier responses bleed into later ones.
- **Always anonymize for peer review.** If reviewers know which advisor said what, they'll defer to certain thinking styles instead of evaluating on merit.
- **The chairman can disagree with the majority.** If 4 out of 5 advisors say "do it" but the reasoning of the 1 dissenter is strongest, the chairman should side with the dissenter and explain why.
- **Don't council trivial questions.** If the user asks something with one right answer, just answer it. The council is for genuine uncertainty where multiple perspectives add value.
- **The verdict must be scannable.** Most users will scan the verdict, not the full transcript. Keep it clean, in chat, with no extra files unless asked.
- **Hold the verdict under pushback.** If the user disagrees without new evidence or arguments, explain the reasoning again; don't flip to please them. Re-run or revise only when new information arrives, and say exactly what changed.
- **Never fake independence.** Label simulated perspectives as simulated, and report any sub-agent that failed or was skipped.
- **Hand off when the question changes shape.** If the user doesn't yet have options and wants to find what to work on, suggest project-opportunity-council. Once they commit and want ongoing supervision, suggest socratic-reviewer. Suggest these only when the skills are available.