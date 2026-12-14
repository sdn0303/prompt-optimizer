# Evaluating a prompt rewrite

A rewrite can preserve the user's requirements yet fail to change what an assistant does. Evaluate the text first, then the behavior of a recipient actually given that text.

## Evidence for the evaluation design

- [Huang et al., Large Language Models Cannot Self-Correct Reasoning Yet, ICLR 2024](https://arxiv.org/abs/2310.01798) found that unaided self-correction sometimes degraded reasoning performance in the tested models. Give a reviewer something to check against, such as a known output, an original constraint or an observable state.
- [Agrawal et al., GEPA, ICLR 2026](https://arxiv.org/abs/2507.19457v2) used execution trajectories, feedback and comparisons between prompt candidates to guide revisions. Across six tasks the authors reported a 6% average advantage over GRPO. That comparison concerns their optimization method. It gives no expected gain for a hand-edited skill.
- [Anthropic's guide to agent evaluations](https://www.anthropic.com/research/demystifying-evals-for-ai-agents) distinguishes a record of what the agent did from the resulting state of the environment. It also describes repeated trials and the risk of rejecting valid alternative solutions with brittle graders.
- [OpenAI's harness engineering report](https://openai.com/index/harness-engineering/) describes making application behavior and diagnostic information accessible to the agent. A prompt asking for evidence only helps if the recipient can obtain it.
- Simon Willison describes two complementary checks in practice. [Observe a test fail before the fix](https://x.com/simonw/status/2025992745299652906) to establish that it detects the problem. [Try the software through its normal interface](https://x.com/simonw/status/2029962824731275718) to find problems the tests may miss. Choose checks that can reveal a plausible failure in the requested work.

## A proposed comparison

The following are synthetic cases for maintainers. They illustrate the hypothesis and its failure conditions. They are separate from the plugin's lint tests.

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

An ordinary assistant session can reveal a problem worth testing. To attribute an improvement to this plugin, establish that the generated prompt was actually used and compare it with a baseline. No such downstream comparison is reported here.

[Research index](README.md)
