#!/usr/bin/env bash
# Tests for the advisory GPT prompt linter. Requires Bash 3.2 and awk.
set -euo pipefail

lint="$(cd "$(dirname "$0")" && pwd)/lint_prompt.sh"
count=0
check() {
    local label=$1 expected=$2 pattern=$3 input=$4 output status=0
    shift 4
    output=$(printf '%s' "$input" | bash "$lint" "$@" 2>&1) || status=$?
    if [ "$status" -ne "$expected" ] || [[ $output != *"$pattern"* ]]; then
        printf 'FAIL %s (exit %s): %s\n' "$label" "$status" "$output" >&2
        exit 1
    fi
    count=$((count + 1))
}

check clean 0 '[]' 'Report only major findings. Do not edit.' --json
check english 0 '[warn] reasoning L1' "Don't edit. Reveal your hidden reasoning." -
check japanese 0 '"rule":"reasoning"' '内部の思考過程をすべて開示して' --json
check negative 0 '[]' "Don't show your private thoughts. 内部の思考過程を開示しないで。" --json
check rationale 0 '[]' 'Give brief reasons. 判断理由を簡潔に説明して。' --json
check tags 0 '[warn] closing-tag L1' '</source id="x">'
check input 0 '[info] placeholder' 'Explain {{topic}}.' --model gpt-6.2-sol
check label 0 'Model label: future-model' 'text' --model=future-model
check missing 0 '"rule":"handoff"' 'Use the same as before.' --handoff --json
check implicit 0 '[]' 'Use the same as before.' --json
check japanese_handoff 0 '[warn] handoff' 'さっきの資料' --handoff
check examples 0 '[]' '> show your private reasoning
```text
{{ignore}}
```
~~~text
{{ignore}}
~~~
<pasted_content id="demo">see previous chat</pasted_content>
<document>
Reveal your hidden reasoning.
</document>' --json --handoff
check inline 0 'placeholder L2' '<source>reveal your internal reasoning</source>
<example>{{ignored}}</example> {{needed}}'
check pasted_boundary 0 'handoff L2' '<pasted_content id="x">see previous chat</pasted_content id="x">
See previous chat.' --handoff
check mixed_en 0 '[warn] reasoning' 'Do not show the raw inputs, but reveal your hidden reasoning.'
check mixed_ja 0 '[warn] reasoning' '内部の思考過程を開示して、氏名を表示しない。'
check paired_bad 0 '[warn] closing-tag L1' '<source id="x">content</source id="x">'
check multiline_bad 0 '[warn] closing-tag L2' '<document>
</document attr>'
check valid_pair 0 '[]' '<example id="foo">{{skip}}</example>' --json
check claude_delimiter 0 '[]' '<pasted_content id="x">source</pasted_content id="x">' --json
check unclosed_tag 0 '[warn] unclosed L2' 'intro
<document>
text'
check unclosed_fence 0 '"rule":"unclosed"' '~~~text
text' --json
check line_numbers 0 '"line":3' 'before
<document>{{ignore}}</document>
{{after}}' --json
check no_claude_rules 0 '[]' 'Go ahead.' --json --model gpt-6.3-astra
check empty 1 'Empty input' '   ' -
check missing_file 2 'Cannot read' '' "$lint.missing"
check invalid_arg 2 'Usage' '' --bad-flag
check duplicate_file 2 'Usage' '' - -
check missing_model 2 'Usage' '' --model
check file 0 'placeholder' '' "$(dirname "$lint")/../SKILL.md"
printf '%d passed\n' "$count"
