# Prompt Optimizer

[![test](https://github.com/sdn0303/prompt-optimizer/actions/workflows/test.yml/badge.svg)](https://github.com/sdn0303/prompt-optimizer/actions/workflows/test.yml)

Turn a rough request into a prompt you can paste into Claude or GPT. Install one plugin in Claude Code or Codex and choose the skill for the **model that will receive the prompt**.

| Target | In Claude Code | In Codex CLI |
|---|---|---|
| GPT, ChatGPT Work, Codex or the OpenAI API | `/prompt-optimizer:gpt` | `$prompt-optimizer:gpt` |
| Claude, including Fable, Mythos, Opus, Sonnet and Haiku | `/prompt-optimizer:cld` | `$prompt-optimizer:cld` |

Choose `cld` for Claude or `gpt` for GPT, regardless of which client you use. Your current assistant writes the prompt. Choosing a skill does not switch the running model or send the draft to the other provider. Both skills answer in your language unless you ask for another. They can also review a draft, diagnose a poor response, write a handoff for a new conversation or refine standing instructions.

**Upgrading from 2.x?** Replace `/prompt-optimizer:prompt-optimizer` with `/prompt-optimizer:cld` for the Claude workflow. The plugin and marketplace still use the name `prompt-optimizer`. The old command has no alias. If you copied a standalone skill in the past, it remains a separate installation. Check your shortcuts before removing it.

The Claude workflow now keeps explicit reporting limits and required checks. A review-only request returns findings alone. When the current Claude model is unknown, the skill uses general Claude guidance. The requested response format takes precedence over suggested sections and lint advice.

## Try it

In Claude Code, prepare a request for Codex.

```text
/prompt-optimizer:gpt Rewrite this for GPT-6.2 Sol. Return only the prompt.
"Check the diff for major regressions in saving files. Don't edit anything."
```

An example result follows.

> Review this diff for major regressions in file saving. For each one, cite the affected lines, the conditions that trigger it and the impact on users. Report only major regressions. Leave all files unchanged.

In Codex, prepare a handoff for Claude.

```text
$prompt-optimizer:cld Write a handoff for Fable 5.2.
We fixed the save button. The unit tests pass. Reopening the file after
restarting the app is still untested. Keep the release on hold.
```

Name a specific target when it matters. For a review without a rewrite, say “findings only”. For a prompt ready to paste, say “return only the prompt”. Check any `{{placeholders}}` before sending it.

## Install

### Ask your agent

Paste this into the agent you want to use.

```text
Install https://github.com/sdn0303/prompt-optimizer for this client.
Use its native plugin installer if available. Otherwise install both
standalone skills without overwriting existing skills. Verify that cld
and gpt are available and show me how to invoke each one.
```

### Claude Code

```text
/plugin install prompt-optimizer --marketplace sdn0303/prompt-optimizer
```

If your version requires adding the marketplace first, use these commands.

```text
/plugin marketplace add sdn0303/prompt-optimizer
/plugin install prompt-optimizer@prompt-optimizer
```

To try an unreleased checkout, run `claude --plugin-dir "$PWD"` from the repository root. Start a fresh session and look for the two commands in the table above.

### Codex

On a Codex CLI with marketplace support, run these commands once the dual-skill version is on the default branch.

```bash
codex plugin marketplace add sdn0303/prompt-optimizer
codex plugin add prompt-optimizer@prompt-optimizer
```

For a local checkout, replace the first command with `codex plugin marketplace add "$PWD"` from the repository root. Open a new session and check `/skills` or type `$` to select a skill. In the desktop app, use the Plugins directory to install from the configured marketplace.

### Optional archive

To build a Claude plugin archive from a clean checkout, include just the Claude manifest and both skills. The extracted archive passes Claude Code validation. Import into the Claude desktop app has not been verified.

```bash
zip -r -X -FS prompt-optimizer.plugin .claude-plugin/plugin.json skills -x "*.DS_Store" "*/.claude/*"
```

### Standalone skills

For clients that support [Agent Skills](https://agentskills.io/specification), use either [skills/cld](skills/cld/) or [skills/gpt](skills/gpt/) independently. Copy the entire chosen directory, including its references and scripts, to the client's skills directory. Check for an existing `cld` or `gpt` directory first. Standalone installs use the short skill name. Install the plugin for the namespaced commands above.

**Compatibility.** We tested the namespaced commands in Claude Code 2.1.332 and Codex CLI 0.177.4. The short name `cld` stands for Claude and avoids the [reserved words in Anthropic’s skill names](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview). Uploads of standalone skills to Claude.ai and the Anthropic API remain unverified.

## What the skills use

The [documentation](docs/README.md) explains the [design principles](docs/design-principles.md), [workflow](docs/workflow.md) and [plugin architecture](docs/architecture.md). The [clarification guide](docs/clarification.md) shows when a working example helps more than another question.

Each directory has its own `SKILL.md`, vendor guidance, source IDs, Bash linter and tests. Read the model guide for the recipient and the sources for the retrieval dates and limits. Model availability varies by account and client.

| Skill | Workflow | Guidance | Primary sources |
|---|---|---|---|
| Claude | [Instructions](skills/cld/SKILL.md) | [Principles](skills/cld/references/principles.md) · [Models and effort](skills/cld/references/models.md) | [Anthropic](skills/cld/references/sources.md) |
| GPT and Codex | [Instructions](skills/gpt/SKILL.md) | [Principles](skills/gpt/references/principles.md) · [Models and effort](skills/gpt/references/models.md) · [Use cases](skills/gpt/references/contexts.md) | [OpenAI](skills/gpt/references/sources.md) |

Claude Code uses [its plugin manifest](.claude-plugin/plugin.json) and [marketplace](.claude-plugin/marketplace.json). Codex uses the [Agent Plugins manifest](plugin.json) and [Codex marketplace](.agents/plugins/marketplace.json). Both discover the same two directories. Each skill's `agents/openai.yaml` supplies its Codex display text.

## Check a prompt locally

The linters and their tests need only Bash 3.2 or later and awk. Keep each `lint_prompt.sh` next to its `lint_prompt.awk`. They check English and Japanese text for common patterns. Review the result against the user's intent separately.

```bash
bash skills/cld/scripts/lint_prompt.sh --model fable-5-2 prompt.txt
bash skills/cld/scripts/lint_prompt.sh --json --model sonnet-5-5 prompt.txt
bash skills/gpt/scripts/lint_prompt.sh --model gpt-6.2-sol prompt.txt
bash skills/gpt/scripts/lint_prompt.sh --handoff --json handoff.txt
```

Both accept `-` for stdin and process input without temporary files. Use `--help` for options. Claude findings can include short excerpts in both text and JSON. Keep that output out of shared logs when checking sensitive prompts. GPT findings use fixed messages.

| Script | What it checks | Exit status |
|---|---|---|
| Claude | Model-specific patterns, including reasoning requests, literal review filters and overemphasis. Use a supported label or `unknown`. | 0 for no errors, 1 for an error finding, 2 for usage or input errors |
| Codex | Private reasoning requests, malformed closing tags, unclosed blocks, unfilled fields and optional handoff checks. The model label is informational. | 0 for nonempty input, including warnings, 1 for empty input, 2 for usage or input errors |

## Development

```bash
bash skills/cld/scripts/test_lint_prompt.sh
bash skills/gpt/scripts/test_lint_prompt.sh
shellcheck skills/*/scripts/*.sh
claude plugin validate . --strict
claude plugin validate .claude-plugin/plugin.json --strict
```

CI checks packaging and runs both test suites and ShellCheck on Ubuntu. For shell script changes, you can also run the two test suites locally on macOS with `/bin/bash` and the system `awk` to check compatibility.

For packaging changes, test each command in both clients using a sample prompt. Check the target, response language, reporting limits and prohibited actions. See [Contributing](CONTRIBUTING.md) for the documentation and review process and [Security](SECURITY.md) for private reporting.

## License

[MIT](LICENSE). This independent project is maintained by sdn0303. Anthropic and OpenAI own their respective product and model names.
