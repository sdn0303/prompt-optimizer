# When a question earns the interruption

A useful question lets the user change a consequential decision while the answer can still affect the work. A sequence of individually simple questions can still ask the user to design the entire solution.

## What people can tell us

Paul Slovic's [The Construction of Preference](https://scholarsbank.uoregon.edu/items/8bfbe1ef-a008-470a-a730-625bfc00c192) reviews preference reversals across ways of eliciting a judgment. A person may form a preference during the comparison. The wording and options can influence the answer.

[Chernev, Böckenholt and Goodman](https://www.sciencedirect.com/science/article/pii/S1057740814000916) synthesized 99 observations involving 7,202 participants. The effect of a larger choice set depended on the complexity of the alternatives, the difficulty of the decision, uncertainty about preferences and the decision goal. This consumer research cannot tell us a universal number of choices for a chat interface.

[Pew Research Center's questionnaire guidance](https://www.pewresearch.org/writing-survey-questions/) illustrates how offering response categories changes which answers people give. This matters when an assistant controls both the alternatives and the recommendation. If a team is still discovering what matters, let the user describe the situation before presenting a menu.

## Evidence from language model interactions

| Study | Finding | Limit on transfer |
|---|---|---|
| [Li et al., Eliciting Human Preferences with Language Models, ICLR 2025](https://proceedings.iclr.cc/paper_files/paper/2025/hash/c9867d5a22653ce98b02595061e40f12-Abstract-Conference.html) | In preregistered experiments, interactive elicitation improved content recommendations and email validation relative to the tested alternatives. It performed similarly on moral reasoning. Participants described lower effort and discovering considerations they had missed. | The three tasks did not include implementing a product. Use a concrete example to probe a meaningful ambiguity, without assuming open questions always win. |
| [Dong et al., Value of Information, ACL 2026](https://aclanthology.org/2026.acl-long.1987/) | The authors weighed the expected benefit of asking against interruption cost across four domains. The method matched or exceeded the strongest tuned baselines in their experiments. | A benchmark utility score cannot tell us what a particular interruption costs a developer. |
| [Zhang et al., Ask Less, Ask Better, preprint](https://arxiv.org/abs/2610.24411) | With eight models in four customer-service domains, question limits reduced attention cost but also lost some task reward. For conversations with equal question counts, human judgments of relative effort agreed with the proposed measure 75% of the time. | Simulated tasks and a learned measure of burden cannot establish an ideal question budget for creative work. |
| [Zheng et al., Is That Clear?, preprint](https://arxiv.org/abs/2611.01087) | In a controlled study with 180 participants across six everyday decisions, questions improved satisfaction and perceived understanding. Participants also spent less time checking responses and accepted more erroneous ones unchanged. | A positive response during clarification is weak evidence that the final output respects every constraint. |

## Implication for the optimizer

Ask what would change if the answer were different. Then consider who can resolve the gap and when.

| Missing information | Example | Appropriate response |
|---|---|---|
| Already available | A requirement stated before a later correction | Keep it if the correction leaves it in force. |
| Available only to the recipient | How the existing app handles a blank field | Have the recipient inspect the behavior if the task allows it. |
| A required input the sender can supply later | The base revision for a reusable review prompt | Leave a specific placeholder. |
| A consequential fact only the user knows | Whether drafts need to appear on another device | Ask about the expected behavior before fixing the design. |
| A preference that depends on experience | Whether the toolbar obscures the page | If authorized, try a reversible default and show the actual state. |
| Permission | Whether a draft can be sent | Preserve the boundary. An unanswered question grants no permission. |

When the user asks for an interview or a comparison, honor it. For a real choice, explain what changes, what can wait and what would be hard to undo. Distinguish the user's selection from any extra assumptions bundled into the proposed option. A clearly stated decision still stands even if it came from a text menu.

[Next topic: interviewing and requirements](interviewing-and-requirements.md) · [Research index](README.md)
