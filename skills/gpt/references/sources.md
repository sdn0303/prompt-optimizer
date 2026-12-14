# OpenAI sources

These IDs belong to the GPT skill (`gpt`). The Claude skill (`cld`) has a separate source list. The table identifies the relevant sections of each source. Example prompts and diagnostic checks in this skill are editorial applications of the guidance.

| ID | Official source | Use it for |
|---|---|---|
| S1 | [Prompting](https://learn.chatgpt.com/docs/prompting) | Goal, evidence, format and scope in Chat, Work and Codex. |
| S2 | [Models](https://learn.chatgpt.com/docs/models) | Product controls, use cases and older Codex threads. |
| S3 | [Choosing a model in ChatGPT](https://help.openai.com/en/articles/20001354-choosing-a-model-in-chatgpt) | Chat names, plans, Work and rollout differences. |
| S4 | [Model selection](https://developers.openai.com/api/docs/guides/model-selection) | Examples by task, model and reasoning effort. |
| S5 | [Subagents](https://learn.chatgpt.com/docs/agent-configuration/subagents) | Delegation, defaults and inherited permissions. |
| S6 | [Long-running work](https://learn.chatgpt.com/docs/long-running-work) | Persistent and Goal modes, limits and steering. |
| S7 | [Using GPT-6.3](https://developers.openai.com/api/docs/guides/latest-model?model=gpt-6.3-astra) | Migration, independent judgment, completion, writing and motion. |
| S8 | [Using GPT-6.2](https://developers.openai.com/api/docs/guides/latest-model?model=gpt-6.2-astra) | Family guidance, Astra-specific behavior and API changes. |
| S9 | [Using GPT-6](https://developers.openai.com/api/docs/guides/latest-model?model=gpt-6-astra) | Earlier GPT-6 family and Astra observations. |
| S10 | [GPT-6.3 Astra](https://developers.openai.com/api/docs/models/gpt-6.3-astra) | Fixed effort, Fast mode, audio and video tools. |
| S11 | [GPT-6.2 Sol](https://developers.openai.com/api/docs/models/gpt-6.2-sol) | Inputs, tools and unsupported effort. |
| S12 | [GPT-6.1 Terra](https://developers.openai.com/api/docs/models/gpt-6.1-terra) | Visual tasks, effort and tools. |
| S13 | [GPT-6 Luna](https://developers.openai.com/api/docs/models/gpt-6-luna) | Extraction at scale and endpoint limits. |
| S14 | [GPT-6.1 Sol](https://developers.openai.com/api/docs/models/gpt-6.1-sol) | Earlier Sol tasks and effort. |
| S15 | [Reasoning models](https://developers.openai.com/api/docs/guides/reasoning) | Parameter names, effort values and incompatible settings. |
| S16 | [Persistent reasoning](https://developers.openai.com/api/docs/guides/persistent-reasoning) | Responses API deadline and clock tool. |
| S17 | [Build skills](https://learn.chatgpt.com/docs/build-skills) | Discovery, descriptions and progressive disclosure. |
| S18 | [Rethinking skills and prompts for GPT-6 Astra](https://developers.openai.com/blog/rethinking-skills-and-prompts-for-gpt-6-astra) | When to remove steps from older prompts. |
| S19 | [Custom Code Review rules for Codex](https://developers.openai.com/blog/custom-code-review-rules-for-codex) | Testing a rule with a violation, a safe example and unrelated changes. |
| S20 | [Prompt engineering](https://developers.openai.com/api/docs/guides/prompt-engineering) | Message roles, sections, examples and XML boundaries. |
| S21 | [Reasoning best practices](https://developers.openai.com/api/docs/guides/reasoning-best-practices) | Direct instructions and brief explanations. |
| S22 | [Guardrails and human review](https://developers.openai.com/api/docs/guides/agents/guardrails-approvals) | Untrusted data, tool inputs and approval boundaries. |
| S23 | [Hooks](https://learn.chatgpt.com/docs/hooks) | PostToolUse behavior and limits. |
| S24 | [Keep the prefix unchanged](https://developers.openai.com/api/docs/guides/keep-prefix-unchanged) | Instruction placement, history and prefix matching. |
| S25 | [Compaction](https://developers.openai.com/api/docs/guides/compaction) | Continuing a conversation after compaction. |
| S26 | [Migrate from prompt objects](https://developers.openai.com/api/docs/guides/prompting/migrate-from-prompt-object) | Retiring Prompt Objects and managing prompts in code. |
| S27 | [GPT-6.2 Astra and Sol System Card](https://deploymentsafety.openai.com/gpt-6-2-astra-sol/internal-deployment-of-gpt-6.2-astra-and-gpt-6.2-sol) | Missing Requirements and Broken Search Tool evaluations. |
| S28 | [ChatGPT & Codex changelog](https://learn.chatgpt.com/docs/changelog) | Bundled model catalog in CLI 0.177.3. |
| S29 | [API changelog](https://developers.openai.com/api/docs/changelog) | GPT-6.3 and persistent reasoning beta. |
| S30 | [Introducing GPT-6.3 Astra](https://openai.com/index/introducing-gpt-6-3-astra/) | Launch context and example workloads. |

## When sources appear to disagree

| Question | How to resolve it |
|---|---|
| Which model is the default? | A workload recommendation, a particular CLI release's bundled catalog and an account's current selection can differ. Keep explicit choices and check the picker. (S2–S4, S28) |
| Does Chat use the same labels as Work? | Chat's 6.2 is a conversational Sol variant. Selecting 6 Pro in Chat does not select 6.3 Astra in Work. (S3) |
| What effort should Luna use? | Low is one extraction example. High is the starting suggestion for an explicitly selected Luna subagent. Medium is the API default. (S4, S5, S13) |
| Does a subagent inherit effort? | Distinguish an inherited selection, an explicit model without effort and a custom agent file. (S5) |
| Does a goal set an API deadline? | Client modes and API time budgets have different controls. Check the current client before assuming what `/goal` starts. (S6, S16) |
| Can Astra use Ultrafast? | GPT-6.3 Astra supports Fast and drops Ultrafast. Older articles may describe another version. (S7, S10) |
| Should detailed rules be removed? | Keep essential constraints and remove redundant steps individually. Check each change on a representative task. (S1, S7–S9, S18) |
| Which guide applies to Terra? | Check the actual heading of a versioned guide. Use the individual model page for capability claims. (S9, S12) |

## Retrieval history

- 2026-12-13 JST. Reviewed the relevant sections of S1–S30 for product, API and prompting guidance. No comparative performance tests were run.
- 2026-12-14 JST. Rechecked the model picker, selection examples and Astra migration guidance in S2, S4 and S7 while packaging the English edition.

For current availability, check the target account and product documentation. Use individual model pages and migration guides for API parameters, and changelogs for effective dates. Mark unsupported claims as unverified. Keep the requested target and improve the general wording when a source cannot be checked.
