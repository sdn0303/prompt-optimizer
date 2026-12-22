# Recovering intent from a long or changing request

The main risk in condensing a conversation is changing the status of an idea. A user can mention an option, try it, reject part of it and still want the original outcome.

## What the evidence supports

**Where a fact appears can matter.** Liu et al. varied the position of relevant information in multi-document question answering and key-value retrieval. Several models performed better when the information appeared near an edge of the input. The experiment concerns retrieval. It gives no reason to grant a later remark more authority than an earlier constraint. [Lost in the Middle, TACL 2024](https://aclanthology.org/2024.tacl-1.9/)

**Early guesses can persist.** Laban et al. split instructions across turns in over 200,000 simulated conversations covering six generation tasks. They report an average performance drop of 39% under the tested conditions. Premature answers and reliance on earlier assumptions contributed to unreliable results. The study does not estimate the cost of a real user changing their mind after a prototype. [LLMs Get Lost in Multi-Turn Conversation](https://arxiv.org/abs/2505.06120)

**Standing instructions have mixed effects.** Two studies of repository guidance answer different questions.

| Study | Comparison and findings | Limit |
|---|---|---|
| [Gloaguen et al., Evaluating AGENTS.md, revision 3](https://arxiv.org/html/2602.11988v3) | Across two coding benchmarks, adding context files produced no significant overall improvement in resolution rates. Inference costs rose by over 20% on average. Developer-committed files performed better than generated ones. | More exploration and testing can cost more. The benchmark cannot determine which constraints an owner must retain. |
| [Lulla et al., On the Impact of AGENTS.md, revision 2](https://arxiv.org/html/2601.20404v2) | On tasks derived from 124 pull requests across 10 repositories, the Codex setup with guidance had 28.64% lower median runtime and used 16.58% fewer output tokens. | The authors checked for obvious failures but did not comprehensively evaluate functional equivalence. |

Runtime, inference cost and correctness can move independently. Neither result establishes a universal instruction length.

## How practitioners use context

- [OpenAI's Codex engineering report](https://openai.com/index/harness-engineering/) describes a team replacing a large instruction file with a short guide to maintained project documents. This is one team's experience. A standalone recipient still needs access to anything the prompt references.
- [Anthropic's context engineering guide](https://www.anthropic.com/research/effective-context-engineering-for-ai-agents) recommends clear directions that leave room for judgment, a few representative examples and retrieving details when they matter.
- [Andrej Karpathy](https://x.com/karpathy/status/1937902205765607626) includes examples, tools, state and history among the inputs to select for the next action. [Boris Cherny](https://x.com/bcherny/status/2107565388250874193) emphasizes the goal, effort and verification. These are practitioner judgments. A requested depth of work does not specify a product's reasoning setting.

## What to keep from a broad project review

The [original project review prompt by Gabriel](https://x.com/gabriel1/status/2130749150522114306) invites the recipient to question earlier design choices, look for simpler ways to achieve the goal and verify a small working example before expanding it. The [author's follow-up](https://x.com/gabriel1/status/2131028820337569838) warns that the prompt also encourages visual changes. Together they illustrate how a useful review technique can change the scope of a maintenance request.

For an open design problem, consider whether an existing feature would remove the need for a proposed subsystem. For a behavior-preserving rewrite, identify what has to stay the same before considering removal. A target reduction in lines, branches or words says little about what the next maintainer must understand. The author's numerical targets are personal heuristics.

## Implication for a rewrite

Preserve the user's objective, concrete reasons, explicit constraints and what counts as completion. Resolve contradictions against the original decisions where available. Distinguish suggestions from commitments and apply a correction only to the part it changes. Keep the requested scope even when a simpler approach looks promising.

> **Request** — “Maybe sort by title. The real problem is that some January events appear before December events from the previous year. Actually, skip the title idea. Keep the date format. Just review it.”
>
> **Rewrite** — “Review why events appear out of order across a year boundary. Identify the conditions that trigger the problem and explain how to preserve the existing date format. Leave the code unchanged.”

The discarded technique can matter in a handoff if someone might repeat an expensive failed experiment. Here the user only floated it, so it adds nothing to the review.

[Next topic: clarifying questions](clarifying-questions.md) · [Research index](README.md)
