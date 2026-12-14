# When a preference emerges through use

A person may know that a page should feel calm and still have no opinion about the toolbar position until it covers something they need. The next useful input is a view of that situation.

## What the evidence supports

**Making can change the brief.** Schön and Wiggins use an architectural design workshop to describe how designers notice new properties of their work and respond by changing it. The example offers a plausible account of why an early view of a draft can matter. It cannot establish that delegating production to AI causes a loss of judgment. [Kinds of Seeing in Designing, 1992](https://onlinelibrary.wiley.com/doi/10.1111/j.1467-8691.1992.tb00031.x)

**Comparisons can expose problems.** Tohidi et al. compared showing an interface on its own with showing it alongside two functionally equivalent alternatives. People rated the same design more favorably and criticized it less in isolation. Even with alternatives, participants had difficulty suggesting fixes. Identifying the obstruction can be enough feedback for a designer to act. [Getting the Right Design and the Design Right, CHI 2006](https://www.microsoft.com/en-us/research/publication/getting-the-design-right-and-the-right-design-testing-many-is-better-than-one/)

**Early examples can constrain exploration.** In a visual ideation experiment with 60 participants, Wadinambiarachchi et al. found greater fixation on an initial example among people using an image generator. Their sketches also showed lower fluency, variety and originality than the baseline group's. The study involved visual ideation, so it cannot tell us whether every UI task benefits from multiple prototypes. [The Effects of Generative AI on Design Fixation and Divergent Thinking, CHI 2024](https://qiushi-zhou.github.io/PDF/CHI-2024-AI.pdf)

**Local changes can help people stay in control.** Park et al. studied an interface that makes the relationship between design intent and generated UI elements visible. Participants reported greater control and more predictable refinement than with the chat baseline. Perceived control is different from long-term product quality. [Bridging Gulfs in UI Generation through Semantic Guidance, CHI 2026](https://arxiv.org/abs/2601.19171)

## Implication for a recipient prompt

Pick a representation that exposes the uncertain property. If the task is already clear, preserve the user's choice and move on.

| What the user needs to judge | Useful evidence | What it leaves open |
|---|---|---|
| Wording in context | A real paragraph or a screen with the actual message | How long it stays visible |
| Layout and visual balance | The target viewport with representative content | Whether a menu obstructs a frequent action |
| Interaction | A short, repeatable path using the open menu | Behavior on devices outside the preview |
| Competing design directions | The same content and task rendered in meaningfully different ways | Which parts the user might combine or reject |

If a direction is known, one reversible change may be enough. If the direction itself is uncertain, make the alternatives comparable. Keep the content and task stable so the user can tell what caused the difference. Invite feedback about what to keep, what got in the way or what the options missed.

### Example for an authorized implementation

> Keep the document visible while the reader checks a note. Preserve the existing navigation and try a reversible placement for the note panel. Show the narrow-screen view with a long note open early enough to adjust it. Keep the rest of the layout stable when revising the panel.

This leaves room to change the placement without reopening the navigation decision. An early preview need not add a new approval step or replace the requested final delivery.

### Where this approach stops

For a review-only request, use the evidence available and explain what remains unobserved. For a planning request, describe the comparison if it helps the plan. For a recipient that cannot render or run the product, name the gap and use the best available evidence without claiming an interaction took place. Preserve explicit approval requirements and avoid treating expensive or irreversible actions as experiments.

[Next topic: evaluation](evaluation.md) · [Research index](README.md)
