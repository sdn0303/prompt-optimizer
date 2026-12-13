# Security policy

## Reporting a vulnerability

Please do not report security problems in public issues or pull requests.

Report them privately through GitHub: open the repository's **Security** tab and choose **Report a vulnerability**. Include what you found, how to reproduce it, and what an attacker could do with it.

If the report is confirmed, the fix is released first and the details are disclosed afterwards, with credit to you unless you prefer otherwise.

## Scope

This project is a Claude plugin: Markdown instructions and a bash prompt linter. Relevant reports include, for example:

- the linter executing, reading or writing anything other than the prompt file and its own temporary directory;
- instructions in the skill that would lead Claude to follow text injected through pasted content;
- anything in the repository's CI configuration that exposes credentials or lets a pull request run with write access.

Problems in Claude itself or in Anthropic's products should go to Anthropic: https://www.anthropic.com/responsible-disclosure-policy
