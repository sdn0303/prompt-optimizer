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

For interactive design work, name the first screen and state to preview. Keep any requested device or interaction checks in the final acceptance criteria. (S1, S7, S8)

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
- **Long work.** Include a measurable stopping point and decisions reserved for the user. On supported clients `/goal` can start Persistent mode. Other environments offer Goal mode. Drafting a goal does not start either mode. (S6)
- **Delegation.** State the write boundary, accessible inputs, required checks and return channel. A read-only investigator can return findings in the conversation. (S5)
- **Standing instructions.** Put recurring rules in the narrowest applicable scope. Keep a one-time PR filter in the current request. (S17–S19)

## API prompts

Check the roles, inputs, available tools and expected output before changing a prompt. For migrations, verify the target endpoint against [models.md](models.md) and compare representative requests.

- **Responses API.** Starting with GPT-6.2, place reusable guidance in a developer message at the beginning of `input`. Top-level `instructions` follow `input` and apply to the current turn. When chaining with `previous_response_id`, resend any turn-specific instructions that still apply. (S8, S20, S24)
- **Continuity.** Preserve previous messages and tool calls when reasoning continuity matters. Append corrections using the appropriate role. Editing the prefix or making certain model changes can drop prior reasoning items. Use compaction for model context and a readable summary for handoffs. (S24, S25)
- **Prompt Objects.** The `/v1/prompts` endpoint and reusable Prompt Objects closed on 2026-11-30. For older integrations, rebuild the messages in application code and compare roles, variables, settings and outputs. The local skill is independent of that API. (S26)

## Optional lint

From this skill's directory, check the prompt body without its outer copy-and-paste fence.

```bash
bash scripts/lint_prompt.sh --handoff handoff.txt
bash scripts/lint_prompt.sh --json --model gpt-6.2-sol prompt.txt
```

Pass `-` or omit the filename to read stdin. The model label is informational. The handoff option checks for references to missing conversations. The script skips common fenced blocks, quoted lines and tagged examples. An unclosed block triggers a warning at its opening line. Review skipped text manually. Negation and nested markup can cause both missed and spurious findings. Warnings and placeholders are advisory. Exit 1 means empty input and 2 means a usage or input error.
