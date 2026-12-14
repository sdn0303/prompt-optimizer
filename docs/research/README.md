# Research notes for Prompt Optimizer

When a user gives a rough request, which gaps should the optimizer resolve now, and which should the recipient explore while doing the work?

These reports collect research and first-party guidance for that decision. Each report separates the evidence from a proposed use in Prompt Optimizer. The examples are illustrative. No study here tested this plugin.

| Topic | Question |
|---|---|
| [Intent and context](intent-and-context.md) | Which details survive a rewrite, a correction or a handoff? |
| [Clarifying questions](clarifying-questions.md) | When is an interruption worth the user's effort? |
| [Interviewing and requirements](interviewing-and-requirements.md) | How can a user explain a need without having to design the solution? |
| [Prototypes and preferences](prototypes-and-preferences.md) | When will seeing or trying the work change what the user can tell us? |
| [Evaluation](evaluation.md) | How can we tell whether a rewrite changed the recipient's behavior? |

## How to use the reports

The optimizer writes a prompt. The recipient may be a different model in a different environment, with different tools and permissions. An instruction to show a working example belongs in the recipient's prompt only when the request allows that work and the example helps resolve a real uncertainty.

For example, “make the toolbar less distracting” leaves its placement open. In a review, the recipient can identify what gets obscured. In an implementation task, the recipient can try a reversible placement and show it with the menu open. The same uncertainty leads to different work.

These notes are for maintainers. Neither standalone skill needs to load them. Provider-specific settings and model behavior remain documented in each skill's own references. The reports use published studies, identified preprints, official engineering reports and original statements from practitioners. They omit personal session logs and third-party summaries.
