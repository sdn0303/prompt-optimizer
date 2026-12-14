#!/usr/bin/env bash
# Advisory checks for GPT prompts. See references/contexts.md and sources.md.
set -eu

usage() {
  echo "Usage: lint_prompt.sh [--model NAME] [--json] [--handoff] [FILE|-]"
}

model=unknown
json=0
handoff=0
file=
while [ "$#" -gt 0 ]; do
  case $1 in
    --help|-h) usage; exit 0 ;;
    --json) json=1 ;;
    --handoff) handoff=1 ;;
    --model)
      if [ "$#" -lt 2 ]; then usage >&2; exit 2; fi
      shift
      model=$1 ;;
    --model=*) model=${1#--model=} ;;
    -) if [ -n "$file" ]; then usage >&2; exit 2; fi; file=- ;;
    -*) usage >&2; exit 2 ;;
    *) if [ -n "$file" ]; then usage >&2; exit 2; fi; file=$1 ;;
  esac
  shift
done
if [[ ! $model =~ ^[a-zA-Z0-9._-]+$ || $model == -* ]]; then
  usage >&2
  exit 2
fi
if [ -n "$file" ] && [ "$file" != - ]; then
  if [ ! -f "$file" ] || [ ! -r "$file" ]; then
    echo "Cannot read file: $file" >&2
    exit 2
  fi
  exec 0< "$file" || exit 2
fi

# Emit only fixed diagnostic text. Never include pasted data in a finding.
awk -v json="$json" -v handoff="$handoff" -v model="$model" '
function emit(rule, level, explanation, source, line_no) {
    if (!line_no) line_no = NR
    if (json) {
        printf "%s{\"rule\":\"%s\",\"severity\":\"%s\",\"line\":%d,\"message\":\"%s\",\"source\":\"%s\"}", \
               (count ? "," : ""), rule, level, line_no, explanation, source
    } else {
        printf "[%s] %s L%d: %s (%s)\n", level, rule, line_no, explanation, source
    }
    count++
}
# Keep the original line numbers, skipping common examples and quoted text.
function visible(s,    out,tag) {
    if (block == "" && s ~ /^[[:space:]]*>/) return ""
    if (block == "" && match(s, /^[[:space:]]*(```+|~~~+)/)) {
        tag = substr(s, 1, RLENGTH)
        sub(/^[[:space:]]*/, "", tag)
        if (!fence) { fence = tag; opened = NR }
        else if (index(tag, fence) == 1 && substr(s, RLENGTH+1) ~ /^[[:space:]]*$/) fence = ""
        return ""
    }
    if (fence) return ""
    out = ""
    while (length(s)) {
        if (block != "") {
            # A pasted Claude prompt can repeat the tag ID on its closing marker.
            if (!match(s, "</" block "([[:space:]][^>]*)?>")) return out
            tag = substr(s, RSTART, RLENGTH)
            if (block != "pasted_content" && tag ~ /[[:space:]][^>[:space:]]/)
                bad_close = 1
            s = substr(s, RSTART + RLENGTH)
            block = ""
        } else if (match(s, /<(source|document|pasted_content|example)([[:space:]][^>]*)?>/)) {
            out = out substr(s, 1, RSTART-1) " "
            block = substr(s, RSTART+1, RLENGTH-2)
            sub(/[[:space:]].*/, "", block)
            opened = NR
            s = substr(s, RSTART + RLENGTH)
        } else return out s
    }
    return out
}
BEGIN {
    if (json) printf "["
    else if (model != "unknown") print "Model label:", model
}
{
    if ($0 ~ /[^[:space:]]/) nonempty = 1
    bad_close = 0
    line = visible(tolower($0))
    n = split(line, sentences, /[.!?;]|。|！|？|；/)
    for (i = 1; i <= n; i++) {
        s = sentences[i]
        gsub(/(do not|don\047t|never|avoid|without)[[:space:]]+(reveal|show|print|expose)/, " ", s)
        gsub(/(開示|表示|出力|見せ)(しない|ない|なく|ず)/, " ", s)
        if (s ~ /(reveal|show|print|expose) (your )?(hidden|internal|full|private) (chain.of.thought|reasoning|thoughts)/ ||
            s ~ /(内部の|隠れた|非公開の)(思考過程|推論)(を|の)(すべて|全て|全部|詳細に)?(開示|表示|出力|見せ)/) {
            emit("reasoning", "warn", "Request concise evidence or reasons instead of private reasoning.", "S21")
            break
        }
    }
    if (bad_close || line ~ /<\/[a-z_][a-z0-9_.:-]*[[:space:]]+[^>[:space:]][^>]*>/)
        emit("closing-tag", "warn", "Check the closing tag for extra text.", "S20")
    if (line ~ /\{\{[^{}]+\}\}/)
        emit("placeholder", "info", "Confirm which inputs the recipient must supply.", "S1")
    if (handoff && line ~ /as discussed earlier|see previous chat|same as before|前の会話|さっきの/)
        emit("handoff", "warn", "Check that the next session can access this context.", "S1")
}
END {
    if (block != "" || fence)
        emit("unclosed", "warn", "An unclosed block hides the following text.", "S20", opened)
    if (json) print "]"
    if (!nonempty) {
        print "Empty input" > "/dev/stderr"
        exit 1
    }
    if (!json && !count) print "No findings. This check does not assess meaning."
}'
