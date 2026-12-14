#!/usr/bin/env bash
# Behavior tests for the advisory GPT prompt linter. Requires Bash 3.2 and awk.
set -euo pipefail

script_dir=${BASH_SOURCE[0]%/*}
if [[ $script_dir == "${BASH_SOURCE[0]}" ]]; then script_dir=.; fi
lint=$script_dir/lint_prompt.sh
count=0

# Check the full response, including unexpected diagnostics, without logging it.
check() {
    local label=$1 expected=$2 response=$3 input=$4 output status=0
    shift 4
    output=$(printf '%s' "$input" | bash "$lint" "$@" 2>&1) || status=$?
    if [[ $status != "$expected" ]]; then
        printf 'FAIL %s (expected exit %s, got %s)\n' "$label" "$expected" "$status" >&2
        exit 1
    fi
    if [[ $output != "$response" ]]; then
        printf 'FAIL %s (unexpected output)\n' "$label" >&2
        exit 1
    fi
    count=$((count + 1))
}

usage='Usage: lint_prompt.sh [--model NAME] [--json] [--handoff] [FILE|-]'
clean='No findings. This check does not assess meaning.'
reasoning='[warn] reasoning L1: Request concise evidence or reasons instead of private reasoning. (S21)'
closing='Check the closing tag for extra text. (S20)'
placeholder='Confirm which inputs the recipient must supply. (S1)'
handoff='Check that the next session can access this context. (S1)'
json_reasoning='{"rule":"reasoning","severity":"warn","line":1,"message":"Request concise evidence or reasons instead of private reasoning.","source":"S21"}'
json_handoff='{"rule":"handoff","severity":"warn","line":1,"message":"Check that the next session can access this context.","source":"S1"}'
json_unclosed='{"rule":"unclosed","severity":"warn","line":1,"message":"An unclosed block hides the following text.","source":"S20"}'
json_placeholder='{"rule":"placeholder","severity":"info","line":3,"message":"Confirm which inputs the recipient must supply.","source":"S1"}'

check clean 0 '[]' 'Report only major findings. Do not edit.' --json
check english 0 "$reasoning" "Don't edit. Reveal your hidden reasoning." -
check japanese 0 "[$json_reasoning]" '内部の思考過程をすべて開示して' --json
check negative 0 '[]' "Don't show your private thoughts. 内部の思考過程を開示しないで。" --json
check smart_quote 0 '[]' "Don’t show your private thoughts." --json
check rationale 0 '[]' 'Give brief reasons. 判断理由を簡潔に説明して。' --json
check tags 0 "[warn] closing-tag L1: $closing" '</source id="x">'
check input 0 "Model label: gpt-6.2-sol
[info] placeholder L1: $placeholder" 'Explain {{topic}}.' --model gpt-6.2-sol
check label 0 "Model label: future-model
$clean" 'text' --model=future-model
check missing 0 "[$json_handoff]" 'Use the same as before.' --handoff --json
check implicit 0 '[]' 'Use the same as before.' --json
check japanese_handoff 0 "[warn] handoff L1: $handoff" 'さっきの資料' --handoff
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
check inline 0 "[info] placeholder L2: $placeholder" '<source>reveal your internal reasoning</source>
<example>{{ignored}}</example> {{needed}}'
check pasted_boundary 0 "[warn] handoff L2: $handoff" '<pasted_content id="x">see previous chat</pasted_content id="x">
See previous chat.' --handoff
check mixed_en 0 "$reasoning" 'Do not show the raw inputs, but reveal your hidden reasoning.'
check mixed_ja 0 "$reasoning" '内部の思考過程を開示して、氏名を表示しない。'
check paired_bad 0 "[warn] closing-tag L1: $closing" '<source id="x">content</source id="x">'
check multiline_bad 0 "[warn] closing-tag L2: $closing" '<document>
</document attr>'
check valid_pair 0 '[]' '<example id="foo">{{skip}}</example>' --json
check claude_delimiter 0 '[]' '<pasted_content id="x">source</pasted_content id="x">' --json
check unclosed_tag 0 '[warn] unclosed L2: An unclosed block hides the following text. (S20)' 'intro
<document>
text'
check unclosed_fence 0 "[$json_unclosed]" '~~~text
text' --json
check line_numbers 0 "[$json_placeholder]" 'before
<document>{{ignore}}</document>
{{after}}' --json
check no_claude_rules 0 '[]' 'Go ahead.' --json --model gpt-6.3-astra

# Include controls and malformed bytes. Neither the prompt nor an excerpt belongs in output.
check malformed_input 0 '[]' $'private\377text\033[31m' --json
check multi_json 0 "[$json_handoff,$json_placeholder]" \
    $'SEE PREVIOUS CHAT\r\n\r\n{{private\033[31m}}' --handoff --json --model=future-model

check empty 1 'Empty input' '   ' -
check empty_json 1 $'[]\nEmpty input' '' --json
check help 0 "$usage" '' --help
check missing_file 2 'Cannot read file' '' "$lint.missing"
check directory 2 'Cannot read file' '' "$script_dir"
check invalid_arg 2 "$usage" '' --bad-flag
check duplicate_file 2 "$usage" '' - -
check blank_path 2 "$usage" 'text' ''
check missing_model 2 "$usage" '' --model
check empty_model 2 "$usage" '' --model=
check flag_as_model 2 "$usage" '' --model --json
check escaped_model 2 "$usage" '' '--model=bad\nlabel'
check control_model 2 "$usage" '' --model $'bad\033[31m'

# Compare the real skill file with stdin without pinning its paragraph numbers.
skill=$script_dir/../SKILL.md
from_stdin=$(bash "$lint" --json - < "$skill")
if [[ $from_stdin != *'"rule":"placeholder"'* ]]; then
    printf '%s\n' 'FAIL skill placeholder' >&2
    exit 1
fi
check file 0 "$from_stdin" 'unused stdin' --json "$skill"

printf '%d passed\n' "$count"
