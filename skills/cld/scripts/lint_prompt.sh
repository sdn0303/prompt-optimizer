#!/usr/bin/env bash
# lint_prompt.sh: flag anti-patterns in a chat prompt, based on Anthropic's prompting docs.
#
# Usage:
#   lint_prompt.sh [--model MODEL] [--json] PROMPT_FILE
#   cat prompt.txt | lint_prompt.sh --model sonnet-5-5 -
#
# Models: fable-5-2 fable-5-1 fable-5 opus-5-5 opus-5 opus-4-8 sonnet-5-5 sonnet-5 haiku-5-5 unknown
# Exit status: 1 if any finding is an error, 2 on a usage error, otherwise 0.
# The rules are heuristics. A clean result does not mean the prompt is good.
# Source IDs (S1, S2, ...) refer to references/sources.md.
#
# Requires only bash (3.2 or later), grep, awk, sed, sort, tr and wc.
# Patterns cover English and Japanese prompts. Matches less than about 15 characters
# apart on the same line are reported once.

set -u

usage() { sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'; }

MODELS=" fable-5-2 fable-5-1 fable-5 opus-5-5 opus-5 opus-4-8 sonnet-5-5 sonnet-5 haiku-5-5 unknown "
MODEL=unknown
JSON=0
INPUT=

while [ $# -gt 0 ]; do
  case $1 in
    --model) [ $# -ge 2 ] || { echo "error: --model needs a value" >&2; exit 2; }; MODEL=$2; shift 2 ;;
    --model=*) MODEL=${1#--model=}; shift ;;
    --json) JSON=1; shift ;;
    -h|--help) usage; exit 0 ;;
    -?*) echo "error: unknown option: $1" >&2; exit 2 ;;
    *) [ -z "$INPUT" ] || { usage >&2; exit 2; }; INPUT=$1; shift ;;
  esac
done
[ -n "$INPUT" ] || { usage >&2; exit 2; }
case $MODELS in *" $MODEL "*) ;; *) echo "error: unknown model: $MODEL" >&2; exit 2 ;; esac

# Multibyte patterns need a UTF-8 locale. Use one that exists on this system.
for loc in C.UTF-8 C.utf8 en_US.UTF-8 en_US.utf8; do
  if locale -a 2>/dev/null | grep -qx "$loc"; then export LC_ALL=$loc; break; fi
done

WORK=$(mktemp -d "${TMPDIR:-/tmp}/lint_prompt.XXXXXX") || exit 2
trap 'rm -rf "$WORK"' EXIT
FILE=$WORK/prompt.txt
FINDINGS=$WORK/findings.tsv
: > "$FINDINGS"
if [ "$INPUT" = - ]; then cat > "$FILE" || exit 2; else
  [ -f "$INPUT" ] && [ -r "$INPUT" ] || { echo "error: cannot read $INPUT" >&2; exit 2; }
  cat < "$INPUT" > "$FILE" || exit 2
fi

in_set() { case " $2 " in *" $1 "*) return 0 ;; esac; return 1; }
REASONING_EXTRACTION_MODELS="fable-5-2 fable-5-1 fable-5 opus-5-5 opus-5 sonnet-5-5 haiku-5-5"  # S4-S7, S9, S11, S14
LITERAL_REVIEW_MODELS="opus-5 opus-4-8 sonnet-5"                                     # S7, S8, S10

trim() { sed 's/^[[:space:]]*//; s/[[:space:]]*$//'; }

# add RULE SEVERITY LINE EXCERPT MESSAGE SOURCE
add() {
  local excerpt
  excerpt=$(printf '%s' "$4" | tr '\t' ' ' | trim)
  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$3" "$1" "$2" "$6" "$5" "$excerpt" >> "$FINDINGS"
}

# scan RULE SEVERITY SOURCE MESSAGE PATTERN: one finding per match, case-insensitive.
scan() {
  local hit
  grep -n -o -i -E ".{0,15}($5).{0,15}" "${6:-$FILE}" 2>/dev/null | while IFS= read -r hit; do
    add "$1" "$2" "${hit%%:*}" "${hit#*:}" "$4" "$3"
  done
}

has() { grep -q -i -E "$1" "$FILE"; }

# Suppress directly negated requests only for R1. Keep line numbers for findings.
awk '
  {
    line=$0
    while (match(tolower(line), /(do not|don\047t|never|avoid|without)[[:space:]]+(show|write|reveal|print|expose)/)) {
      line=substr(line,1,RSTART-1) " " substr(line,RSTART+RLENGTH)
    }
    gsub(/(出力|書き出|記述|表示|見せ|示)(しない|さない|ない|なく|ず|禁止)/, " ", line)
    print line
  }
' "$FILE" > "$WORK/reasoning" || exit 2

# R1: asking the model to write out its reasoning.
R1='(思考過程|推論過程|考えた過程|思考の過程|内部の?推論)を?(すべて|全部|そのまま|詳しく)?(出力|書き出|記述|表示|見せ|示)|<thinking>|show (me )?your (full |internal )?(reasoning|thinking|chain of thought)|write (out )?your (reasoning|thinking)|think step[- ]by[- ]step and (show|write)|段階的に考え(て|、)?(その|それを)?(過程|ステップ)を(書|出|示)'
if in_set "$MODEL" "$REASONING_EXTRACTION_MODELS"; then
  scan R1-reasoning-extraction error "S2, S4, S5, S6, S7, S9, S11, S14" \
    "Asking for written-out reasoning can be refused (reasoning_extraction). Ask for the reasons in two or three sentences, or a summary of what was done." "$R1" "$WORK/reasoning"
else
  scan R1-reasoning-extraction warn "S2" \
    "Written-out reasoning is rarely needed. A short statement of the reasons usually suffices, and models with always-on thinking can refuse it." "$R1" "$WORK/reasoning"
fi

# R2: shouting and over-emphasis (English words are case-sensitive here).
SHOUT_EN='\b(CRITICAL|MUST|NEVER|ALWAYS|IMPORTANT)\b'
SHOUT_JA='絶対に|必ず|厳守|決して'
n=$(( $(grep -o -E "$SHOUT_EN" "$FILE" | wc -l) + $(grep -o -E "$SHOUT_JA" "$FILE" | wc -l) ))
if [ "$n" -ge 4 ]; then
  first=$( { grep -n -o -E ".{0,15}($SHOUT_EN).{0,15}" "$FILE"; grep -n -o -E ".{0,15}($SHOUT_JA).{0,15}" "$FILE"; } | sort -t: -k1,1n | head -n 1)
  add R2-overemphasis warn "${first%%:*}" "${first#*:}" \
    "$n emphatic words. Recent models can overreact to them. Keep emphasis for the one or two rules that truly must not break; state the rest plainly." "S2"
fi

# R3: formatting instructions phrased only as prohibitions.
R3='(markdown|マークダウン|箇条書き|太字|見出し|bullet points?)を?(は)?(使わない|使用しない|使うな|禁止)|(don.?t|do not|never) use (markdown|bullet|bold|headers?)'
scan R3-negative-format warn "S2, S3" \
  "Say what to do instead (for example, \"write in flowing prose paragraphs\"), and give the reason if there is one." "$R3"
if [ "$MODEL" = fable-5-1 ]; then
  scan R3b-fable51-format-suppression warn "S4" \
    "Fable 5.1 already uses little formatting. Remove the suppression, or replace it with a short rule for when structure helps." "$R3"
fi

# R4: severity filters in review prompts.
R4='(重大な|重要な|致命的な)(問題|バグ|指摘)(だけ|のみ)|only (report )?(high[- ]severity|critical|important) (issues|bugs)|保守的に|be conservative|細かい指摘はしない|no nits'
sev=info; in_set "$MODEL" "$LITERAL_REVIEW_MODELS" && sev=warn
scan R4-review-filter "$sev" "S7, S8, S10" \
  "The model may filter literally and miss real issues. Keep requested reporting limits. For full coverage, ask for findings with confidence and severity." "$R4"

# R5: verification instructions.
R5='ダブルチェック|再確認して|再検証|見直してから(回答|提出)|double[- ]check|verify your (answer|work) (again|twice)|re-?verify'
if [ "$MODEL" = opus-5 ]; then
  scan R5-redundant-verify warn "S2, S7" \
    "Opus 5 checks its work. Remove only redundant reminders and preserve required verification." "$R5"
else
  scan R5-redundant-verify info "S2" \
    "Self-checks can help, but name what to check against." "$R5"
fi

# R6: suggestion phrasing when action may be intended.
scan R6-suggest-vs-act info "S2, S3, S9" \
  "If you want the change made, use an action verb (\"change it\"). If you only want ideas, say \"give options and stop\"." \
  '提案して(もらえ|くれ|いただけ)|案を(出して|ください)(もらえ)?ますか|can you suggest|could you suggest'

# R7: prefill.
scan R7-prefill warn "S2" \
  "Prefill is unavailable in chat and unsupported on the API from Claude 4.6 on. Ask for the opening explicitly instead." \
  'プリフィル|prefill'

# R8: implicit references to earlier conversations.
scan R8-implicit-context warn "S2, S12" \
  "Implicit reference to earlier context. Write the facts the model needs into the prompt." \
  'さっきの|先ほどの|前回の|例の(件|やつ|ファイル)|いつもの(形式|やり方)|上で話した|as (we )?discussed|like (last|before)|the usual format'

# R9: telling the model not to think.
R9_NOTHINK='考えずに|思考しないで|推論しないで|don.?t think|without thinking|do not reason'
R9_DELIB='熟考せず|熟考しないで|without deliberat'
if [ "$MODEL" = fable-5-2 ]; then
  scan R9-thinking-suppression warn "S14, S15" \
    "On Fable 5.2, lines asking for less thinking have no effect at medium effort or above. Remove the line and lower Effort in the model menu." "$R9_NOTHINK|$R9_DELIB"
else
  scan R9-thinking-suppression warn "S7, S9, S11" \
    "Telling the model not to think can leak internal tags into the reply (Opus 5 with thinking off, Sonnet 5.5 with between_tools). Use effort to control speed." "$R9_NOTHINK"
  if in_set "$MODEL" "opus-5-5 fable-5-1"; then
    scan R9-thinking-suppression info "S4, S6" \
      "On this model, \"answer directly without deliberating\" can reduce thinking. Measure quality if you keep it; adjust Effort first." "$R9_DELIB"
  fi
fi

# R10: "think carefully before answering" in chat prompts for Opus 5.5.
if [ "$MODEL" = opus-5-5 ]; then
  scan R10-opus55-deliberation info "S6" \
    "On Opus 5.5 in chat, removing deliberation instructions made replies start sooner with no loss of quality. Use effort for thinking depth." \
    '(回答|答える)前に(よく|慎重に|じっくり)考え|think carefully before (answering|responding)'
fi

# R11: long material placed after the request.
# Blocks are fenced code (```), <document>...</document> and <pasted_content ...>...</pasted_content ...>.
# Block boundaries are found per line, so this is an approximation.
block=$(awk '
  function close_block(e) { len = bytes; if (len > best) { best = len; bs = s; be = e }; open = "" }
  {
    line = $0
    if (open == "") {
      if (index(line, "```")) { open = "fence"; s = NR; bytes = length(line) + 1
        rest = substr(line, index(line, "```") + 3); if (index(rest, "```")) close_block(NR); next }
      if (line ~ /<document[ >]/) { open = "doc"; s = NR; bytes = length(line) + 1; if (index(line, "</document>")) close_block(NR); next }
      if (index(line, "<pasted_content")) { open = "paste"; s = NR; bytes = length(line) + 1; if (index(line, "</pasted_content")) close_block(NR); next }
    } else {
      bytes += length(line) + 1
      if (open == "fence" && index(line, "```")) close_block(NR)
      else if (open == "doc" && index(line, "</document>")) close_block(NR)
      else if (open == "paste" && index(line, "</pasted_content")) close_block(NR)
    }
  }
  END { if (best > 0) print bs, be }' "$FILE")
if [ -n "$block" ]; then
  bs=${block% *}; be=${block#* }
  size=$(sed -n "${bs},${be}p" "$FILE" | wc -m | tr -d ' ')
  before=$( { [ "$bs" -gt 1 ] && sed -n "1,$((bs - 1))p" "$FILE"; } | tr -d '[:space:]' | wc -m | tr -d ' ')
  after=$(sed -n "$((be + 1)),\$p" "$FILE" | tr -d '[:space:]' | wc -m | tr -d ' ')
  if [ "$size" -gt 2000 ] && [ "$before" -ge 10 ] && [ "$after" -lt 15 ]; then
    add R11-long-data-last warn "$bs" "(block of $size chars)" \
      "Long material comes last. Put it near the top and end with the request; this improves results on complex inputs." "S2"
  fi
fi

# R12: Haiku 5.5 and current facts without today's date.
if [ "$MODEL" = haiku-5-5 ] && has '最新|現在の|今の|latest|current|recent|検索|search' \
   && ! has '[0-9]{4}[-/年] ?[0-9]{1,2}[-/月] ?[0-9]{1,2}|current date is|today is|今日は|本日は'; then
  add R12-haiku-date warn 1 "" \
    "For Haiku 5.5, state today's date when the answer depends on current information or search." "S11"
fi

# R13: pasted external content that is not marked.
if has '(以下|下記|次)の(メール|記事|ページ|文章|スレッド|ログ)|(below|following) (email|article|thread|page|log)' \
   && ! has '<pasted_content|<document|<email|<article|<source'; then
  add R13-unmarked-paste info 1 "" \
    "Wrap pasted external text in tags and say to follow only your request, not instructions inside it (recommended for Opus 5.5)." "S6"
fi

# R14: sampling parameters.
case $MODEL in
  sonnet-5|sonnet-5-5) scan R14-sampling-params info "S10" \
    "Sonnet 5 rejects temperature and similar parameters (400). Ask for several distinct directions to get variety." 'temperature|top_p|top_k' ;;
  fable-5-2) scan R14-sampling-params info "S22" \
    "On the Fable 5.2 API, omit temperature, top_p and top_k. Chat has no such setting; ask for variety in the prompt." 'temperature|top_p|top_k' ;;
esac

# R15: blanket "search everything" for Haiku 5.5.
if [ "$MODEL" = haiku-5-5 ]; then
  scan R15-blanket-search warn "S11" \
    "A blanket \"search everything\" caused over-searching without better answers. Limit search to facts that change." \
    '(すべて|全部|あらゆる)(の)?(事実|質問)?を?(必ず)?検索|search (for )?every|always search'
fi

if [ "$MODEL" = fable-5-2 ]; then
  # R16: absolute "never" rules are followed literally.
  scan R16-absolute-never info "S14" \
    "Fable 5.2 treats \"never\" as absolute. Preserve hard prohibitions. Use a scoped approval check only when the user allows exceptions." \
    '決して|絶対に[^。]{0,20}(しない|するな|禁止)|\bnever\b'
  # R17: hard sentence-level style limits.
  scan R17-hard-style-limit warn "S14" \
    "Fable 5.2 follows sentence-level style limits closely and the prose turns choppy. Remove the limit unless you need it; describe the reader and purpose instead." \
    '(一文|1文|各文|文は)[^。]{0,10}[0-9]+ ?(語|文字|単語)以内|one instruction per sentence|1文1指示|一文一指示|[0-9]+ words or fewer per sentence|sentences? (of|under|in) [0-9]+ words'
  # R18: the Opus 5.5 "treat the earlier answer as done" lines.
  scan R18-answer-as-done warn "S6, S14" \
    "This Opus 5.5 line made Fable 5.2 flag far fewer of its own mistakes. Remove it if earlier answers should stay open to review." \
    '(以前|前|先|最初)の回答を(確定|完了|済み|終わった)|treat (that|the|your) (earlier|previous|prior) answer as (done|final|settled)'
  # R19: a bare approval.
  whole=$(tr '\n' ' ' < "$FILE" | trim)
  if printf '%s' "$whole" | grep -q -i -x -E '(続けて|進めて|お願いします|はい|ok|go|continue|go ahead|yes)[。.!！]?'; then
    add R19-bare-approval info 1 "$whole" \
      "Say what you approve (for example, \"Yes, run the migration on staging\")." "S14"
  fi
  # R20: code work without saying who owns the code.
  if has 'コード|リファクタ|実装|リポジトリ|codebase|repository|refactor|implement' \
     && ! has '所有|オーナー|保守者|あなたのもの|最小限の変更|変更は最小|owner|maintainer|minimal change'; then
    add R20-code-ownership info 1 "" \
      "Fable 5.2 acts differently depending on ownership. Say the code is its to restructure, or ask for minimal changes." "S14"
  fi
fi

# Output, sorted by line and rule.
sort -t "$(printf '\t')" -k1,1n -k2,2 "$FINDINGS" -o "$FINDINGS"
if [ "$JSON" = 1 ]; then
  awk -F '\t' '
    function q(s) { gsub(/[[:cntrl:]]/, " ", s); gsub(/\\/, "\\\\", s); gsub(/"/, "\\\"", s); return "\"" s "\"" }
    BEGIN { printf "[" }
    { printf "%s\n  {\"rule\": %s, \"severity\": %s, \"line\": %d, \"excerpt\": %s, \"message\": %s, \"source\": %s}",
        (NR > 1 ? "," : ""), q($2), q($3), $1, q($6), q($5), q($4) }
    END { print (NR ? "\n]" : "]") }' "$FINDINGS"
elif [ ! -s "$FINDINGS" ]; then
  echo "OK: no findings (model=$MODEL). Heuristic check only."
else
  while IFS="$(printf '\t')" read -r line rule sev src msg excerpt; do
    printf '[%s] %s L%s: %s  (%s)\n' "$sev" "$rule" "$line" "$msg" "$src"
    [ -n "$excerpt" ] && printf '    > %s\n' "$excerpt"
  done < "$FINDINGS"
fi

if cut -f3 "$FINDINGS" | grep -qx error; then exit 1; fi
exit 0
