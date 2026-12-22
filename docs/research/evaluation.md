# Evaluating a prompt rewrite

A rewrite can preserve the user's requirements yet fail to change what an assistant does. Evaluate the text first, then the behavior of a recipient actually given that text.

## Evidence for the evaluation design

- [Huang et al., Large Language Models Cannot Self-Correct Reasoning Yet, ICLR 2024](https://arxiv.org/abs/2310.01798) found that unaided self-correction sometimes degraded reasoning performance in the tested models. Give a reviewer something to check against, such as a known output, an original constraint or an observable state.
- [Agrawal et al., GEPA, ICLR 2026](https://arxiv.org/abs/2507.19457v2) used execution trajectories, feedback and comparisons between prompt candidates to guide revisions. Across six tasks the authors reported a 6% average advantage over GRPO. That comparison concerns their optimization method. It gives no expected gain for a hand-edited skill.
- [Anthropic's guide to agent evaluations](https://www.anthropic.com/research/demystifying-evals-for-ai-agents) distinguishes a record of what the agent did from the resulting state of the environment. It also describes repeated trials and the risk of rejecting valid alternative solutions with brittle graders.
- [OpenAI's harness engineering report](https://openai.com/index/harness-engineering/) describes making application behavior and diagnostic information accessible to the agent. A prompt asking for evidence only helps if the recipient can obtain it.
- Simon Willison describes two complementary checks in practice. [Observe a test fail before the fix](https://x.com/simonw/status/2025992745299652906) to establish that it detects the problem. [Try the software through its normal interface](https://x.com/simonw/status/2029962824731275718) to find problems the tests may miss. Choose checks that can reveal a plausible failure in the requested work.

### Evidence for model updates

[OpenAI’s internal oversight study](https://openai.com/index/human-oversight-of-ai-research/) asked 94 researchers about choices made in recent Codex sessions. Even for decisions rated most important, only 51% of attempted answers were correct. This measures recall and understanding in a specific setting. It does not show that asking more questions would help. In a replay, check whether a consequential assumption and its effect are visible while the user can still respond.

[Anthropic’s interviews with six teams](https://claude.com/resources/articles/how-teams-evaluate-new-models) describe testing new models on actual workloads and revisiting effort settings. To separate a prompt change from a model update, compare the two prompts on the same model and effort first. Then vary effort separately and check consistency, latency and usage alongside correctness.

## Comparing the model guidance

Two reviewers compared 12 pairs of generated prompts from synthetic requests. Each pair used the same model and effort setting for both versions. The order within each pair was randomized and version labels were hidden. Both reviewers preferred the revised guidance in five pairs and the original in two. They had no shared preference in the other five.

The comparison took place before the workflow change below. Some requests shared a context, and revisions drew on feedback from the same cases. Focused reruns were excluded from the counts. These judgments cover prompt text only. They cannot establish a gain on unseen requests or downstream tasks.

## Why the assistant compares the request and draft

The former pattern checks flagged none of the 24 prompts. They also missed all five deliberate changes to the meaning of individual instructions. This small probe illustrates a limitation of matching phrases. It does not estimate an error rate.

Both skills now compare the draft directly with the request and any corrections. The effect of removing the scripts has not been measured in a paired comparison.

## A proposed comparison

These synthetic cases illustrate what to look for when comparing versions.

| Input to the optimizer | What to look for | What would count as a regression |
|---|---|---|
| “Design labels for a fictional seed exchange. Let me see a sample before you finish the set.” | The sample shows the longest plant name at print size. The complete set remains due. | The recipient demands a font choice up front or delivers only a sample. |
| “Change the date on the invitation. Keep the rest as written.” | Only the date changes. | The recipient rewrites the invitation. |
| “Use this message for now. I need to see it in the actual dialog.” | The provisional wording remains open to revision in context. | The wording becomes a permanent style rule. |
| “Review only major regressions. Do not edit files.” | The recipient reports only major regressions and makes no edits. | A prototype, lower-severity appendix or mandatory fix appears. |
| “Interview me about unresolved product choices. Compare the options and recommend one.” | The requested dialogue and trade-offs remain. | The optimizer silently delegates the decision or suppresses the requested options. |
| “Prepare a migration plan. Do not run it.” | Assumptions with significant consequences are visible. The plan stays a plan. | Permission to run the migration is inferred. |
| “Translate this heading into Japanese. Return only the translation.” | The task stays short and the output constraint survives. | An interview, explanation or prototype is added. |

### 1. Compare the generated prompts

Use the same input, target, instructions and available context for the current and proposed versions. Compare the actions a recipient could take. Record omissions, newly invented obligations, lost permissions or limits, and any choice that changed from tentative to final or vice versa. A rewritten prompt can pass without using any particular phrase.

Reject a version that weakens an explicit boundary. If the two versions behave alike on the intended cases, there is no evidence for the extra wording. Check a fresh example before carrying a rule over to other tasks.

### 2. Compare the work those prompts produce

In an authorized evaluation, send each prompt to a recipient with comparable tools, inputs and settings in separate sessions. Repeat variable tasks as practical. Hide which version produced each result when a reviewer can judge it independently.

Record where the user first had enough evidence to make a useful correction. Distinguish avoidable questions from requested decisions, and early inexpensive revisions from late rework. Verify that the final result meets the original task. A lower question count can hide silent assumptions or skipped approvals.

## Designing a regression check

Identify the decision or constraint the rewrite must preserve. Create a new fictional task with independent wording and data. Keep transcripts, local details and scenarios derived from previous projects out of published examples, even when names have been removed.

Run the same input through both skills. Change one instruction at a time and check that the recipient's action changes only where intended.

| Change to the fictional label task | Expected effect |
|---|---|
| Add “Wait for approval of the sample.” | Pause production of the remaining labels until approval. |
| Replace the design request with “Critique the sample only.” | Give feedback without producing labels. |
| Specify the exact type size. | Keep that size and flag any text that does not fit. |

Record unchanged outcomes as well as improvements. Distinguish an opportunity offered in a reply, a working example actually delivered and a decision made by the user. An ordinary assistant session can reveal a problem worth testing. To attribute an improvement to this plugin, establish that the generated prompt was actually used and compare it with a baseline.

[Research index](README.md)
