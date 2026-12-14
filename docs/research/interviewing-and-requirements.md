# Helping someone describe a need

Users often have direct evidence about their work and limited reason to know which implementation would improve it. Pick a question that draws on what the person has seen, done or needs to decide.

## What transfers from other fields

| Field and original source | Practice | Possible use in a prompt |
|---|---|---|
| Product strategy · [Christensen Institute, Jobs to Be Done](https://www.christenseninstitute.org/theory/jobs-to-be-done/) | Identify the progress a person seeks in a particular situation. | “What decision will you make with this report?” The answer may determine the comparison and level of detail. |
| User research · [GOV.UK, Contextual research and observation](https://www.gov.uk/service-manual/user-research/contextual-research-and-observation) | Observe the task in its usual setting and ask about moments whose meaning is unclear. | “What were you trying to do when you left this screen?” If the interaction was never observed, ask for a recent example. |
| Cognitive task analysis · [Klein, Calderwood and MacGregor, Critical Decision Method](https://ieeexplore.ieee.org/document/31053) | Reconstruct an incident to uncover cues that an experienced person uses without routinely explaining them. | “What was the first sign that the result looked wrong?” A specific cue can become a useful check. |
| Requirements engineering · [Carnegie Mellon SEI, Quality Attribute Workshop](https://www.sei.cmu.edu/library/quality-attribute-workshop-collection/) | Refine broad qualities into scenarios that expose competing assumptions. | “You lose connectivity while editing, close the app and reopen it. What do you expect to find?” This gives the engineer a recovery requirement to investigate. |
| Conversation · [SAMHSA, TIP 35, chapter 3](https://library.samhsa.gov/sites/default/files/tip-35-pep19-02-01-003.pdf#page=69) | Reflect a possible interpretation in words the speaker can correct. | “It sounds like the interruption is losing your place when you return.” Use this only if that distinction changes the task. |

These methods come from different disciplines. They suggest ways to phrase an exchange. They have not been tested together as an LLM interview protocol. In particular, borrowing a conversational technique gives an assistant no basis for inferring emotions or hidden motives.

## Worked example

> **User** — “Maybe give me a dashboard. Every Friday I copy a few numbers into a spreadsheet and still have to open each order.”

“Which widgets do you want?” would commit the user to a dashboard before we know why they open orders. A more useful question is “What did you need to check in the last order you opened?”

If the answer is “whether a late shipment had already been refunded,” the recipient can investigate whether the existing report already contains both dates. If the answer is “I needed the customer address for the courier,” a different workflow follows. Neither answer is safe to invent.

If the user has already decided to build a dashboard, keep that decision. The same question can still help determine what the dashboard should show.

## When to move on

One useful answer may settle several apparent gaps. Reconsider what is still unknown after each answer. A follow-up should change the next action, protect a constraint or uncover a consequential conflict. For a novel product with no past incident, use a short scenario or a concrete example. For a perceptual judgment, switch to a suitable representation of the work.

[Next topic: prototypes and preferences](prototypes-and-preferences.md) · [Research index](README.md)
