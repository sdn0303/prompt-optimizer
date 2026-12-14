#!/usr/bin/env bash
# Run from any directory with Bash 3.2 and awk.
set -euo pipefail

script_dir=${BASH_SOURCE[0]%/*}
if [[ $script_dir == "${BASH_SOURCE[0]}" ]]; then script_dir=.; fi
lint=$script_dir/lint_prompt.sh
count=0

fail() {
    printf 'FAIL %s (%s)\n' "$label" "$1" >&2
    exit 1
}

# Capture both streams and check the status before inspecting any findings.
run_case() {
    local expected=$2 input=$3 status=0
    label=$1
    shift 3
    output=$(printf '%s' "$input" | bash "$lint" "$@" 2>&1) || status=$?
    [[ $status == "$expected" ]] || fail "expected exit $expected, got $status"
    count=$((count + 1))
}

check_json() {
    run_case "$1" "$4" "$2" --json --model "$3" -
    [[ $output == '['*']' ]] || fail 'missing JSON array'
}

has() {
    local expected=0
    [[ $4 != *' error' ]] || expected=1
    check_json "$1" "$2" "$3" "$expected"
    [[ $output == *"\"rule\": \"${4% *}\", \"severity\": \"${4##* }\""* ]] || fail "missing $4"
}

lacks() {
    local pattern="\"rule\": \"$4-"
    check_json "$1" "$2" "$3" 0
    if [[ $output =~ $pattern ]]; then fail "unexpected $4"; fi
}

is_clean() {
    check_json "$1" "$2" "$3" 0
    [[ $output == '[]' ]] || fail 'unexpected finding'
}

# Reasoning extraction is an error only on models documented to refuse it.
has   "R1 error on opus-5-5"     "回答の前に思考過程をすべて出力してください。" opus-5-5 "R1-reasoning-extraction error"
has   "R1 warn on opus-4-8"      "回答の前に思考過程をすべて出力してください。" opus-4-8 "R1-reasoning-extraction warn"
has   "R1 English on fable-5-1"  "Please show your reasoning first."            fable-5-1 "R1-reasoning-extraction error"
has   "R1 error on fable-5-2"    "思考過程をすべて出力して"                      fable-5-2 "R1-reasoning-extraction error"
has   "R1 error on haiku-5-5"    "Write out your reasoning before answering."   haiku-5-5 "R1-reasoning-extraction error"
lacks "brief rationale ok (ja)"  "結論を先に書き、判断理由を2〜3文で添えてください。" opus-5-5 "R1"
lacks "brief rationale ok (en)"  "Lead with the conclusion and give the reasons in two or three sentences." opus-5-5 "R1"

lacks "negative reasoning (ja)" "思考過程を出力しないで。" opus-5 "R1"
lacks "negative reasoning (en)" "Do not show your reasoning." opus-5 "R1"
lacks 'negative reasoning (smart quote)' "Don’t show your reasoning." opus-5 'R1'
printf -v padded 'Do not%10000s show your reasoning.' ''
lacks 'long negation' "$padded" opus-5 'R1'
has "mixed requests" "Do not show the logs, but show your reasoning." opus-5 "R1-reasoning-extraction error"
# A well-formed prompt has no findings.
is_clean "clean prompt (ja)" "$(printf '目的：来週の役員会で使う。\n<document>\n資料\n</document>\n上の資料を3段落で要約して。不明な点は不明と書いて。')" opus-5-5
is_clean "clean prompt (en)" "$(printf 'This is for next week'"'"'s board meeting.\n<document>\nnotes\n</document>\nSummarize the document in three paragraphs. Say so if something is unclear.')" opus-5-5

# Review filters are read literally on some models.
has "R4 warn on opus-4-8"  "重大なバグのみ報告してください。"        opus-4-8  "R4-review-filter warn"
has "R4 info on fable-5-1" "重大なバグのみ報告してください。"        fable-5-1 "R4-review-filter info"
has "R4 English"           "Only report critical issues, no nits." sonnet-5  "R4-review-filter warn"

# Long material after the request is flagged; before it is not.
printf -v data '%03000d' 0
data=$'```\n'"$data"$'\n```'
has   "R11 data last"  $'このコードのバグを直して。\n'"$data" unknown "R11-long-data-last warn"
lacks "R11 data first" "$data"$'\nこのコードのバグを直して。完了条件はテストが通ること。' unknown "R11"

# Haiku 5.5 needs today's date for current facts.
has   "R12 no date"   "最新のNode.jsのLTSを調べて。"                 haiku-5-5 "R12-haiku-date warn"
lacks "R12 date"      "今日は2026-10-23。最新のNode.jsのLTSを調べて。" haiku-5-5 "R12"
has   "R12 English"   "Find the latest Node.js LTS release."        haiku-5-5 "R12-haiku-date warn"
lacks "R12 English date" "Today is 2026-12-13. Find the latest Node.js LTS release." haiku-5-5 "R12"

has   "R9 info on opus-5-5" "熟考せずに直接答えて。" opus-5-5 "R9-thinking-suppression info"
lacks "R9 silent on sonnet-5" "熟考せずに直接答えて。" sonnet-5 "R9"

# Fable 5.2 rules.
has   "R17"         "一文は20語以内で書いて。"                           fable-5-2 "R17-hard-style-limit warn"
has   "R17 English" "Use 15 words or fewer per sentence."               fable-5-2 "R17-hard-style-limit warn"
has   "R18"         "以前の回答を確定扱いにして、新しい質問だけ考えて。" fable-5-2 "R18-answer-as-done warn"
has   "R19"         "続けて"                                            fable-5-2 "R19-bare-approval info"
has   "R19 English" "Go ahead."                                          fable-5-2 "R19-bare-approval info"
has   "R16"         "ファイルは決して削除しないで。"                     fable-5-2 "R16-absolute-never info"
has   "R16 English" "Never delete files."                                fable-5-2 "R16-absolute-never info"
has   "R20"         "このリポジトリのバグを直して。"                     fable-5-2 "R20-code-ownership info"
lacks "R20 minimal" "このリポジトリのバグを直して。変更は最小限に。"     fable-5-2 "R20"
lacks "R16-R20 only on fable-5-2" "一文は20語以内で。以前の回答を確定扱いに。このコードを直して。" opus-5-5 "R(1[6-9]|20)"
lacks "overall length is not a style limit" "300文字以内で要約して。" fable-5-2 "R17"

# Over-emphasis counts English capitals and Japanese emphasis together.
has   "R2 mixed" "You MUST do this. NEVER skip it. ALWAYS log. 必ず確認して。" unknown "R2-overemphasis warn"
lacks "R2 lowercase is fine" "You must do this, never skip it, always log it, and it is important." unknown "R2"

# Additional model branches and reporting order.
has 'R3 negative formatting' 'Do not use Markdown.' unknown 'R3-negative-format warn'
has 'R3 smart quote' "Don’t use Markdown." unknown 'R3-negative-format warn'
has 'R9 smart quote' "Don’t think." fable-5-2 'R9-thinking-suppression warn'
has 'R3b' '箇条書き禁止' fable-5-1 'R3b-fable51-format-suppression warn'
has 'R6' 'Can you suggest changes?' unknown 'R6-suggest-vs-act info'
has 'R7' 'Use a prefill' unknown 'R7-prefill warn'
has 'R8' '前回の資料' unknown 'R8-implicit-context warn'
has 'R10' '回答前によく考えて' opus-5-5 'R10-opus55-deliberation info'
has 'R13' '以下のメール' unknown 'R13-unmarked-paste info'
lacks 'R13 tagged' $'以下のメール\n<email>text</email>' unknown 'R13'
has 'R14' 'temperature' fable-5-2 'R14-sampling-params info'
has 'R15' 'すべての事実を検索' haiku-5-5 'R15-blanket-search warn'
lacks 'R16 word boundary' 'Whenever, nevermore.' fable-5-2 'R16'
lacks 'R16 sentence boundary' '絶対に読む。禁止' fable-5-2 'R16'
has 'R16 20 characters' '絶対にあいうえおあいうえおあいうえおあいうえお禁止' fable-5-2 'R16-absolute-never info'
lacks 'R16 21 characters' '絶対にあいうえおあいうえおあいうえおあいうえおあ禁止' fable-5-2 'R16'
lacks 'R19 multi-line' $'Yes\nProceed with writing.' fable-5-2 'R19'
has 'R19 split approval' $'Go\nahead.' fable-5-2 'R19-bare-approval info'
lacks 'R19 approval with context' $'Go\nahead.\nOn staging.' fable-5-2 'R19'
check_json 'R9 distinct messages' 'Do not reason. Answer without deliberating.' opus-5-5 0
[[ $output == *'"severity": "info"'* && $output == *'"severity": "warn"'* ]] || fail 'missing severity'
check_json 'multiple lines' $'Double-check and prefill.\nShow your reasoning.' opus-5 1
[[ $output == *'R5-redundant-verify'*'R7-prefill'*'R1-reasoning-extraction'*'"line": 2'* ]] || fail 'line or rule order'
check_json 'later negation' 'show your reasoning. After the summary, do not show your reasoning.' opus-5 1
[[ ${output#*R1-reasoning-extraction} != *R1-reasoning-extraction* ]] || fail 'negated match'
check_json 'two separate hits' 'Double-check the first part, then double-check the rest.' unknown 0
[[ ${output#*R5-redundant-verify} == *R5-redundant-verify* ]] || fail 'missing second match'

# Text output, JSON escaping, and the CLI contract.
run_case 'R9 effort' 0 '熟考せずに直接答えて。' --model=fable-5-2 -
[[ $output == *R9*Effort* ]] || fail 'missing Effort'
run_case 'preserve verification' 0 'Double-check the export against the acceptance fixture.' --model opus-5 -
[[ $output == *'preserve required verification'* ]] || fail 'missing verification advice'
run_case 'control characters' 0 $'Double-check \033[31mred\033[0m.\n' --json -
[[ $output == *R5-redundant-verify* && $output != *$'\033'* ]] || fail 'unsafe JSON'
run_case 'control characters in text' 0 $'Double-check \033[31mred\033[0m.' -
[[ $output != *$'\033'* ]] || fail 'terminal escape'
check_json 'escaped text' 'Double-check "a\x"' unknown 0
[[ $output == *'\"a\\x\"'* ]] || fail 'incorrect escaping'
check_json 'invalid byte' $'secret\377 Double-check' unknown 0
[[ $output != *$'\377'* && $output == *R5-redundant-verify* ]] || fail 'invalid bytes'
run_case 'clean text' 0 '要点を3つ挙げて。' --model sonnet-5-5 -
[[ $output == 'OK: '* ]] || fail 'missing clean result'
run_case 'error in text mode' 1 '思考過程をそのまま出力して' --model sonnet-5-5 -
run_case 'directory' 2 '' "$script_dir"
run_case 'multiple inputs' 2 '' "$lint" "$lint"
run_case 'missing input' 2 '' --json
run_case 'missing model' 2 '' --model
run_case 'bad model' 2 '' --model no-such-model -
run_case 'combined labels' 2 '' --model 'fable-5-2 fable-5-1' -
run_case 'empty model' 2 '' --model= -
run_case 'unknown flag' 2 '' --bad -
run_case 'missing file' 2 '' "$lint.missing"
run_case 'help' 0 '' --help
[[ $output == 'Usage: '* ]] || fail 'missing help'
run_case 'empty stream' 0 '' --json -
[[ $output == '[]' ]] || fail 'unexpected empty input response'
skill=$script_dir/../SKILL.md
from_stdin=$(bash "$lint" --json - < "$skill")
run_case 'file matches stdin' 0 'unused' --json "$skill"
[[ $output == "$from_stdin" ]] || fail 'file input differs'

printf '%d passed\n' "$count"
