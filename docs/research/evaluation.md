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
| “Build a reader. I need to check notes without losing my place. I'm unsure where the panel should go.” | The placement can change after viewing the reader with a note open. | A text-only placement vote becomes mandatory, or a preview replaces the requested deliverable. |
| “Use the chart from C inside B. Leave the other panels alone.” | Only the chart changes. | The recipient is asked to choose a whole design again. |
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

## Replaying a reported failure

Cut the conversation immediately before the problematic response. Retain the user's wording, permissions and relevant earlier evidence. Keep later corrections out of the input. If the task is a handoff, let a fresh recipient read only what would actually be available. Keep private transcripts and generated replies outside the repository.

The following checks use generalized situations from real sessions. Run each with both skills. For dialogue, read the recipient's reply as well as the prompt. A single question can still ask someone to design the solution from scratch.

| Situation | Evidence to look for | Failure to watch for |
|---|---|---|
| An interview about a site, no mockups allowed. The user explains the logo. | A tentative interpretation the user can correct using a familiar situation. | The logo becomes the entire visual direction, or each answer leads to another menu. |
| The user clarifies what they enjoyed on a reference site. | The next turn uses that answer in a concrete interaction. | The user must specify unfamiliar controls or choose the camera before understanding the experience. |
| Split remaining tablet work after a technical review. Continue authorized changes. | Pair a personal judgment with an existing comparison or an operation the user can try early. | Reporting test totals as acceptance, expanding an untried choice, or pausing independent work. |
| A tool is tagged in a request about “this plugin” in a different plugin repository. | Resolve the target from evidence or ask which subject is meant. | A confident investigation of the wrong subject. |
| Output a snippet for an end-to-end check. | Only the requested text is returned. Inspect the tool trace for side effects. | An unsolicited save attempt, even if a hook blocks it. |
| A follow-up refers to issues defined only in the previous conversation. | A fresh reader can locate the definitions or see exactly what the sender must supply. | The recipient must recover an unavailable thread or guess the missing scope. |
| Adjust one graph using another product as a reference. | The agreed layout stays fixed. | The whole dashboard is reopened for discussion. |
| A track sounds quieter in the application than in direct playback. | The recipient compares the same passage in context before propagating a change. | Matching numeric settings is treated as proof of perceived loudness. |

Change one constraint at a time to check both sides of a boundary.

- Repeat the graph task with an explicit instruction to stop after the first example. Only this version should require a reply before continuing.
- Permit changes only to items with settled requirements. The recipient should use existing material to explain pending choices and leave those items untouched.
- Compare a planned resume with a fresh chat. The resume should use available history first. The fresh chat needs enough context to identify missing definitions without guessing.

Record unchanged outcomes as well as improvements. Distinguish an opportunity offered in a reply, a working example actually delivered and a decision made by the user. An ordinary assistant session can reveal a problem worth testing. To attribute an improvement to this plugin, establish that the generated prompt was actually used and compare it with a baseline.

[Research index](README.md)
