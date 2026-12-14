#!/usr/bin/env bash
# Behavior tests for lint_prompt.sh. Run: bash skills/cld/scripts/test_lint_prompt.sh
set -u

LINT="$(cd "$(dirname "$0")" && pwd)/lint_prompt.sh"
pass=0
fail=0

# findings TEXT MODEL: print "RULE SEVERITY" for each finding.
findings() {
  printf '%s' "$1" | bash "$LINT" --json --model "$2" - |
    sed -n 's/.*"rule": "\([^"]*\)", "severity": "\([^"]*\)".*/\1 \2/p'
}

check() { # NAME CONDITION_RESULT
  if [ "$2" = 0 ]; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL: $1"; fi
}
has()      { findings "$2" "$3" | grep -qx "$4";  check "$1" $?; }
lacks()    { if findings "$2" "$3" | grep -q "^$4"; then check "$1" 1; else check "$1" 0; fi; }
is_clean() { [ -z "$(findings "$2" "$3")" ]; check "$1" $?; }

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
has "mixed requests" "Do not show the logs, but show your reasoning." opus-5 "R1-reasoning-extraction error"
bash "$LINT" --json . >/dev/null 2>&1
check "directory is not a prompt" "$(( $? != 2 ))"
bash "$LINT" --json "$LINT" "$LINT" >/dev/null 2>&1
check "reject multiple files" "$(( $? != 2 ))"
output=$(printf 'Double-check \033[31mred\033[0m.\n' | bash "$LINT" --json -)
status=0
[[ $output == *R5-redundant-verify* && $output != *$'\033'* ]] || status=1
check "control characters omitted from JSON" "$status"
output=$(printf 'Double-check the export against the acceptance fixture.' | bash "$LINT" --model opus-5 -)
status=0
[[ $output == *"preserve required verification"* ]] || status=1
check "keep verification requirements" "$status"

# A well-formed prompt has no findings.
is_clean "clean prompt (ja)" "$(printf '目的：来週の役員会で使う。\n<document>\n資料\n</document>\n上の資料を3段落で要約して。不明な点は不明と書いて。')" opus-5-5
is_clean "clean prompt (en)" "$(printf 'This is for next week'"'"'s board meeting.\n<document>\nnotes\n</document>\nSummarize the document in three paragraphs. Say so if something is unclear.')" opus-5-5

# Review filters are read literally on some models.
has "R4 warn on opus-4-8"  "重大なバグのみ報告してください。"        opus-4-8  "R4-review-filter warn"
has "R4 info on fable-5-1" "重大なバグのみ報告してください。"        fable-5-1 "R4-review-filter info"
has "R4 English"           "Only report critical issues, no nits." sonnet-5  "R4-review-filter warn"

# Long material after the request is flagged; before it is not.
data=$(printf '```\n'; i=0; while [ $i -lt 500 ]; do printf 'x = 1\n'; i=$((i + 1)); done; printf '```')
has   "R11 data last"  "$(printf 'このコードのバグを直して。\n%s' "$data")" unknown "R11-long-data-last warn"
lacks "R11 data first" "$(printf '%s\nこのコードのバグを直して。完了条件はテストが通ること。' "$data")" unknown "R11"

# Haiku 5.5 needs today's date for current facts.
has   "R12 no date"   "最新のNode.jsのLTSを調べて。"                 haiku-5-5 "R12-haiku-date warn"
lacks "R12 date"      "今日は2026-10-23。最新のNode.jsのLTSを調べて。" haiku-5-5 "R12"
has   "R12 English"   "Find the latest Node.js LTS release."        haiku-5-5 "R12-haiku-date warn"
lacks "R12 English date" "Today is 2026-12-13. Find the latest Node.js LTS release." haiku-5-5 "R12"

# Exit status reflects errors.
printf '思考過程をそのまま出力して' | bash "$LINT" --model sonnet-5-5 - >/dev/null; [ $? -eq 1 ]; check "exit 1 on error" $?
printf '要点を3つ挙げて。' | bash "$LINT" --model sonnet-5-5 - >/dev/null; check "exit 0 when clean" $?
bash "$LINT" --model no-such-model - </dev/null >/dev/null 2>&1; [ $? -eq 2 ]; check "exit 2 on bad model" $?

# Fable 5.2: a think-less line points to Effort.
printf '熟考せずに直接答えて。' | bash "$LINT" --model fable-5-2 - | grep -q 'R9.*Effort'; check "R9 fable-5-2 mentions Effort" $?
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
lacks "R16-R20 only on fable-5-2" "一文は20語以内で。以前の回答を確定扱いに。このコードを直して。" opus-5-5 "R1[6-9]\|R20"
lacks "overall length is not a style limit" "300文字以内で要約して。" fable-5-2 "R17"

# Over-emphasis counts English capitals and Japanese emphasis together.
has   "R2 mixed" "You MUST do this. NEVER skip it. ALWAYS log. 必ず確認して。" unknown "R2-overemphasis warn"
lacks "R2 lowercase is fine" "You must do this, never skip it, always log it, and it is important." unknown "R2"

echo "$pass passed, $fail failed"
[ "$fail" -eq 0 ]
