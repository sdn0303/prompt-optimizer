# Prompt Optimizer

[![Packaging checks](https://github.com/sdn0303/prompt-optimizer/actions/workflows/test.yml/badge.svg)](https://github.com/sdn0303/prompt-optimizer/actions/workflows/test.yml)

Turn a rough request into a prompt you can paste into Claude or GPT. Install one plugin in Claude Code or Codex and choose the skill for the **model that will receive the prompt**.

| Target | In Claude Code | In Codex CLI |
|---|---|---|
| GPT, ChatGPT Work, Codex or the OpenAI API | `/prompt-optimizer:gpt` | `$prompt-optimizer:gpt` |
| Claude, including Fable, Mythos, Opus, Sonnet and Haiku | `/prompt-optimizer:cld` | `$prompt-optimizer:cld` |

Choose `cld` for Claude or `gpt` for GPT, regardless of which client you use. Your current assistant writes the prompt. Choosing a skill does not switch the running model or send the draft to the other provider. Both skills answer in your language unless you ask for another. They can also review a draft, diagnose a poor response, write a handoff for a new conversation or refine standing instructions.

**Upgrading from 2.x?** Replace `/prompt-optimizer:prompt-optimizer` with `/prompt-optimizer:cld` for the Claude workflow. The plugin and marketplace still use the name `prompt-optimizer`. The old command has no alias. If you copied a standalone skill in the past, it remains a separate installation. Check your shortcuts before removing it.

Before returning a rewrite, the assistant compares it with your request. For example, “review only” keeps edits out of scope, and “tests passed” leaves device checks unverified unless you supplied that evidence. Asking for findings only returns a review without a rewrite.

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

For example, name Claude Opus 5.6 or Sonnet 5.6 when migrating an existing prompt. For GPT, specify whether the task involves a recording for GPT-6.3 Astra or a live conversation with GPT-Live-1.2. The skills keep product and API settings separate from the text to paste.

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

On a Codex CLI with marketplace support, run these commands.

```bash
codex plugin marketplace add sdn0303/prompt-optimizer
codex plugin add prompt-optimizer@prompt-optimizer
```

For a local checkout, replace the first command with `codex plugin marketplace add "$PWD"` from the repository root. Open a new session and check `/skills` or type `$` to select a skill. In the desktop app, use the Plugins directory to install from the configured marketplace.

### Optional archive

To build a Claude plugin archive from a clean checkout, include the Claude manifest, both skills, README and license. The extracted archive passes Claude Code validation. Import into the Claude desktop app has not been verified.

```bash
zip -r -X -FS prompt-optimizer.plugin .claude-plugin/plugin.json skills README.md LICENSE -x "*.DS_Store" "*/.claude/*"
```

### Standalone skills

For clients that support [Agent Skills](https://agentskills.io/specification), copy the entire [cld](skills/cld/) or [gpt](skills/gpt/) directory into the client’s skills directory. Each works independently with its own references. Check for an existing copy first. Standalone installs use the short skill name. Install the plugin for the namespaced commands above.

**Compatibility.** We tested the namespaced commands in Claude Code 2.1.332 and Codex CLI 0.177.4. The short name `cld` stands for Claude and avoids the [reserved words in Anthropic’s skill names](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview). Uploads of standalone skills to Claude.ai and the Anthropic API remain unverified.

## What the skills use

The [documentation](docs/README.md) explains the [design principles](docs/design-principles.md), [workflow](docs/workflow.md) and [plugin architecture](docs/architecture.md). The [clarification guide](docs/clarification.md) shows when a working example helps more than another question.

The plugin consists of Markdown instructions and references, JSON manifests and YAML interface metadata. Your assistant checks the draft in the same conversation. This requires no shell, separate model call or language-specific rules. Model availability varies by account and client.

| Skill | Workflow | Guidance | Primary sources |
|---|---|---|---|
| Claude | [Instructions](skills/cld/SKILL.md) | [Principles](skills/cld/references/principles.md) · [Models and effort](skills/cld/references/models.md) | [Anthropic](skills/cld/references/sources.md) |
| GPT and Codex | [Instructions](skills/gpt/SKILL.md) | [Principles](skills/gpt/references/principles.md) · [Models and effort](skills/gpt/references/models.md) · [Use cases](skills/gpt/references/contexts.md) | [OpenAI](skills/gpt/references/sources.md) |

Claude Code uses [its plugin manifest](.claude-plugin/plugin.json) and [marketplace](.claude-plugin/marketplace.json). Codex uses the [Agent Plugins manifest](plugin.json) and [Codex marketplace](.agents/plugins/marketplace.json). Both discover the same two directories. Each skill's `agents/openai.yaml` supplies its Codex display text.

## Development

CI checks the manifests, marketplace paths, skill names, invocation examples and required reference files on Ubuntu. To validate a checkout in Claude Code, run

```bash
claude plugin validate . --strict
claude plugin validate .claude-plugin/plugin.json --strict
```

For changes to prompt behavior, use the [evaluation guide](docs/research/evaluation.md) to compare outputs on the same requests. Include a case where the rewrite must preserve a restriction and one where the recipient should continue independently.

For packaging changes, test each command in both clients using a sample prompt. Check the target, response language, reporting limits and prohibited actions. See [Contributing](CONTRIBUTING.md) for the documentation and review process and [Security](SECURITY.md) for private reporting.

## License

[MIT](LICENSE). This independent project is maintained by sdn0303. Anthropic and OpenAI own their respective product and model names.
