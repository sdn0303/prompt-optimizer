# Examples by context

Use the relevant example as a starting point. The examples below are original applications of the guidance in [sources.md](sources.md). Keep only the conditions the user supplied.

## Chat, Work and Codex

| Task | Prompt |
|---|---|
| Edit text in Chat | Make this easier to read in Japanese. Preserve the meaning. `{{text}}` |
| Check a changing fact | Check the current official documentation for `{{feature}}` in `{{environment}}`. Cite the section and date. Identify any conditions you could not verify. |
| Draft a message in Work | Use `{{meeting notes}}` to draft a short email to our partner. Include the agreed actions, omit internal comments and leave it unsent. |
| Review a change in Codex | Report only major regressions introduced between `{{base}}` and `{{head}}`. Give the location, trigger and impact. Leave all files unchanged. |
| Implement and verify | Match `{{screen}}` to `{{mockup}}`. Preserve the save action. Check the layout and reopen a saved item. Identify any state you could not observe. |

For authorized interactive work, make the first useful state easy to try while work continues. Give the user a way to reproduce the moment, such as a local preview and a specific drag gesture. Compare later feedback against the same state. Keep requested device checks. OpenAI's Astra walkthrough illustrates this feedback loop. (S1, S7, S8, S41)

When the user sends feedback mid-task, distinguish a correction to apply now from a separate request to queue. State what changes and what stays fixed. Check the current client's controls before suggesting a shortcut. (S1, S28)

## Handoffs, long tasks and delegation

Keep only the lines that affect the next decision. (S1, S5, S6)

```text
Continue {{task}} through {{requested outcome}}.
Use {{accessible source, version and section}}.
Preserve {{decision}} and keep {{operation}} on hold.
We completed {{work}} and verified {{result}} on {{revision and environment}}.
We ruled out {{approach}} because {{reason}}. {{blocker}} remains.
Start with {{next action}} and report {{evidence}} and any unresolved issues.
```

- **Restart.** “Compare the current branch with the revision tested yesterday, `{{commit}}`. Resume at the unrun tests and report the results. Publication remains on hold.”
- **Long work.** Include a measurable stopping point and decisions reserved for the user. In supported Codex chats, `/persistent` toggles Persistent mode and `/goal` can start it. Elsewhere `/goal` may start Goal mode. Drafting a goal does not start either mode. (S6, S28)
- **Delegation.** State the write boundary, accessible inputs, required checks and return channel. A read-only investigator can return findings in the conversation. (S5)
- **Standing instructions.** Put recurring rules in the narrowest applicable scope. Keep a one-time PR filter in the current request. If a handoff requires a specific skill, name it explicitly. Codex CLI 0.176.0 began omitting descriptions from the initial skill list by default. (S17–S19)

## API prompts

Check the roles, inputs, available tools and expected output before changing a prompt. For migrations, verify the target endpoint against [models.md](models.md) and compare representative requests.

- **Responses API.** Starting with GPT-6.2, place reusable guidance in a developer message at the beginning of `input`. Top-level `instructions` follow `input` and apply to the current turn. When chaining with `previous_response_id`, resend any turn-specific instructions that still apply. (S8, S20, S24)
- **Continuity.** Preserve previous messages and tool calls. Append corrections in the appropriate role. Editing earlier messages can drop later reasoning items. For supported mid-conversation changes to effort or output schema, append a `configuration_update` item and keep the original request setting stable. Use compaction for model context and a readable summary for handoffs. (S24, S25)
- **Agents API beta.** When asked for an automated outcome check, give the evaluator observable criteria and any reference images separately from the work instructions. The application sets the outcome and iteration limit. Keep user acceptance and permission to publish separate. (S29, S43)
- **Prompt Objects.** The `/v1/prompts` endpoint and reusable Prompt Objects closed on 2026-11-30. For older integrations, rebuild the messages in application code and compare roles, variables, settings and outputs. The local skill is independent of that API. (S26)

## Live API prompts

For GPT-Live-1.2, put speaking behavior in `session.instructions`. Keep the three policy headings below and adapt the rules to the caller. If delegation is prohibited, say so under that heading. Keep tool procedures and confirmation checks in the backend. Stopping speech leaves backend work running. Configure video over WebRTC and adjust pause sensitivity with `session.speech_eagerness` outside the prompt. (S29, S34, S35)

Example for a read-only screen comparison with a build lookup service (S35)

```text
Compare the two previews as I switch tabs. When both have been visible,
tell me which labels were cut off. Say if you could not read a label.
Backchannel policy: Stay quiet while I switch tabs.
Interruption policy: Stop talking if I interrupt and listen until I finish.
Delegation policy: Look up a build number only if I ask. Make no changes.
```
