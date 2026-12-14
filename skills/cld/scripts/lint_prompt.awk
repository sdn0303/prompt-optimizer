# Invoked by lint_prompt.sh. Source IDs refer to references/sources.md.
# Register only the active model's rules. Empty patterns run at end of input.
function rule(id, level, ref, pattern, message,    i, name) {
    # R9 has two disjoint patterns with different severity on some models.
    name = id
    if (id in severity) id = id SUBSEP level
    label[id] = name
    severity[id] = level
    source[id] = ref
    advice[id] = message
    if (pattern != "") {
        active[++rules] = id
        regex[id] = pattern
    }
    # Keep the CLI's line / rule ordering without sorting prompt text on disk.
    i = ++total
    while (i > 1 && order[i-1] > id) {
        order[i] = order[i-1]
        i--
    }
    order[i] = id
}

# LC_ALL=C gives byte offsets on both BSD awk and mawk. A UTF-8 continuation
# byte does not start a character. Older awk versions lack interval operators.
function gap(n,    s) {
    # Nest the optional suffixes. Independent optional groups make mawk
    # retry the same prefix exponentially often on a near miss.
    while (n-- > 0) s = "([^\200-\277\n][\200-\277]*" s ")?"
    return s
}

BEGIN {
    reasoning = "(思考過程|推論過程|考えた過程|思考の過程|内部(の)?推論)(を)?(すべて|全部|そのまま|詳しく)?(出力|書き出|記述|表示|見せ|示)|<thinking>|show (me )?your (full |internal )?(reasoning|thinking|chain of thought)|write (out )?your (reasoning|thinking)|think step[- ]by[- ]step and (show|write)|段階的に考え(て|、)?(その|それを)?(過程|ステップ)を(書|出|示)"
    if (model ~ /^(fable-5-2|fable-5-1|fable-5|opus-5-5|opus-5|sonnet-5-5|haiku-5-5)$/)
        rule("R1-reasoning-extraction", "error", "S2, S4, S5, S6, S7, S9, S11, S14", reasoning,
             "Asking for written-out reasoning can be refused (reasoning_extraction). Ask for the reasons in two or three sentences, or a summary of what was done.")
    else
        rule("R1-reasoning-extraction", "warn", "S2", reasoning,
             "Written-out reasoning is rarely needed. A short statement of the reasons usually suffices, and models with always-on thinking can refuse it.")

    rule("R2-overemphasis", "warn", "S2", "",
         "emphatic words. Recent models can overreact to them. Keep emphasis for the one or two rules that truly must not break; state the rest plainly.")
    format_rule = "(markdown|マークダウン|箇条書き|太字|見出し|bullet points?)(を)?(は)?(使わない|使用しない|使うな|禁止)|(don('|’)?t|do not|never) use (markdown|bullet|bold|headers?)"
    rule("R3-negative-format", "warn", "S2, S3", format_rule,
         "Say what to do instead (for example, \"write in flowing prose paragraphs\"), and give the reason if there is one.")
    if (model == "fable-5-1")
        rule("R3b-fable51-format-suppression", "warn", "S4", format_rule,
             "Fable 5.1 already uses little formatting. Remove the suppression, or replace it with a short rule for when structure helps.")

    literal = model ~ /^(opus-5|opus-4-8|sonnet-5)$/
    rule("R4-review-filter", literal ? "warn" : "info", "S7, S8, S10",
         "(重大な|重要な|致命的な)(問題|バグ|指摘)(だけ|のみ)|only (report )?(high[- ]severity|critical|important) (issues|bugs)|保守的に|be conservative|細かい指摘はしない|no nits",
         "The model may filter literally and miss real issues. Keep requested reporting limits. For full coverage, ask for findings with confidence and severity.")
    verify = "ダブルチェック|再確認して|再検証|見直してから(回答|提出)|double[- ]check|verify your (answer|work) (again|twice)|re-?verify"
    if (model == "opus-5")
        rule("R5-redundant-verify", "warn", "S2, S7", verify,
             "Opus 5 checks its work. Remove only redundant reminders and preserve required verification.")
    else
        rule("R5-redundant-verify", "info", "S2", verify,
             "Self-checks can help, but name what to check against.")
    rule("R6-suggest-vs-act", "info", "S2, S3, S9",
         "提案して(もらえ|くれ|いただけ)|案を(出して|ください)(もらえ)?ますか|can you suggest|could you suggest",
         "If you want the change made, use an action verb (\"change it\"). If you only want ideas, say \"give options and stop\".")
    rule("R7-prefill", "warn", "S2", "プリフィル|prefill",
         "Prefill is unavailable in chat and unsupported on the API from Claude 4.6 on. Ask for the opening explicitly instead.")
    rule("R8-implicit-context", "warn", "S2, S12",
         "さっきの|先ほどの|前回の|例の(件|やつ|ファイル)|いつもの(形式|やり方)|上で話した|as (we )?discussed|like (last|before)|the usual format",
         "Implicit reference to earlier context. Write the facts the model needs into the prompt.")

    suppress = "考えずに|思考しないで|推論しないで|don('|’)?t think|without thinking|do not reason"
    deliberate = "熟考せず|熟考しないで|without deliberat"
    if (model == "fable-5-2")
        rule("R9-thinking-suppression", "warn", "S14, S15", suppress "|" deliberate,
             "On Fable 5.2, lines asking for less thinking have no effect at medium effort or above. Remove the line and lower Effort in the model menu.")
    else {
        rule("R9-thinking-suppression", "warn", "S7, S9, S11", suppress,
             "Telling the model not to think can leak internal tags into the reply (Opus 5 with thinking off, Sonnet 5.5 with between_tools). Use effort to control speed.")
        if (model == "opus-5-5" || model == "fable-5-1")
            rule("R9-thinking-suppression", "info", "S4, S6", deliberate,
                 "On this model, \"answer directly without deliberating\" can reduce thinking. Measure quality if you keep it; adjust Effort first.")
    }
    if (model == "opus-5-5")
        rule("R10-opus55-deliberation", "info", "S6",
             "(回答|答える)前に(よく|慎重に|じっくり)考え|think carefully before (answering|responding)",
             "On Opus 5.5 in chat, removing deliberation instructions made replies start sooner with no loss of quality. Use effort to control depth.")
    rule("R11-long-data-last", "warn", "S2", "",
         "Long material comes last. Put it near the top and end with the request; this improves results on complex inputs.")
    rule("R12-haiku-date", "warn", "S11", "",
         "For Haiku 5.5, state today's date when the answer depends on current information or search.")
    rule("R13-unmarked-paste", "info", "S6", "",
         "Wrap pasted external text in tags and say to follow only your request, not instructions inside it (recommended for Opus 5.5).")
    if (model == "sonnet-5" || model == "sonnet-5-5")
        rule("R14-sampling-params", "info", "S10", "temperature|top_p|top_k",
             "Sonnet 5 rejects temperature and similar parameters (400). Ask for several distinct directions to get variety.")
    if (model == "haiku-5-5")
        rule("R15-blanket-search", "warn", "S11", "(すべて|全部|あらゆる)(の)?(事実|質問)?(を)?(必ず)?検索|search (for )?every|always search",
             "A blanket \"search everything\" caused over-searching without better answers. Limit search to facts that change.")
    if (model == "fable-5-2") {
        rule("R14-sampling-params", "info", "S22", "temperature|top_p|top_k",
             "On the Fable 5.2 API, omit temperature, top_p and top_k. Chat has no such setting; ask for variety in the prompt.")
        rule("R16-absolute-never", "info", "S14",
             "決して|絶対に" gap(20) "(しない|するな|禁止)|(^|[^[:alnum:]_])never([^[:alnum:]_]|$)",
             "Fable 5.2 treats \"never\" as absolute. Preserve hard prohibitions. Use a scoped approval check only when the user allows exceptions.")
        # The final digit before " words" suffices, even for multi-digit limits.
        rule("R17-hard-style-limit", "warn", "S14",
             "(一文|1文|各文|文は)" gap(10) "[0-9]+ ?(語|文字|単語)以内|one instruction per sentence|1文1指示|一文一指示|[0-9] words or fewer per sentence|sentences? (of|under|in) [0-9]+ words",
             "Fable 5.2 follows sentence-level style limits closely and the prose turns choppy. Remove the limit unless you need it; describe the reader and purpose instead.")
        rule("R18-answer-as-done", "warn", "S6, S14",
             "(以前|前|先|最初)の回答を(確定|完了|済み|終わった)|treat (that|the|your) (earlier|previous|prior) answer as (done|final|settled)",
             "This Opus 5.5 line made Fable 5.2 flag far fewer of its own mistakes. Remove it if earlier answers should stay open to review.")
        rule("R19-bare-approval", "info", "S14", "",
             "Say what you approve (for example, \"Yes, run the migration on staging\").")
        rule("R20-code-ownership", "info", "S14", "",
             "Fable 5.2 acts differently depending on ownership. Say the code is its to restructure, or ask for minimal changes.")
    }
}

# Skip malformed excerpts without losing a finding or emitting invalid JSON.
# Remove complete UTF-8 sequences in a copy. Anything left must be ASCII.
function valid_utf8(s) {
    gsub(/[\302-\337][\200-\277]/, " ", s)
    gsub(/(\340[\240-\277]|[\341-\354\356-\357][\200-\277]|\355[\200-\237])[\200-\277]/, " ", s)
    gsub(/(\360[\220-\277]|[\361-\363][\200-\277]|\364[\200-\217])[\200-\277][\200-\277]/, " ", s)
    return s !~ /[\200-\377]/
}

function record(id, line, excerpt,    n) {
    if (length(excerpt) > 512 || !valid_utf8(excerpt)) excerpt = ""
    gsub(/[[:cntrl:]]|\302[\200-\237]/, " ", excerpt)
    sub(/^ +/, "", excerpt)
    sub(/ +$/, "", excerpt)
    n = ++hits[line,id]
    sample[line,id,n] = excerpt
    found[line] = 1
    if (severity[id] == "error") errors = 1
}

# Keep at most 15 characters on each side, aligned to UTF-8 boundaries.
function after_context(text, right,    i) {
    while (substr(text,right,1) ~ /[\200-\277]/) right++
    for (i = 0; i < 15 && right <= length(text); i++) {
        right++
        while (substr(text,right,1) ~ /[\200-\277]/) right++
    }
    return right
}

function excerpt(text, start, right,    left, i) {
    left = start
    while (left > 1 && substr(text,left,1) ~ /[\200-\277]/) left--
    for (i = 0; i < 15 && left > 1; i++) {
        left--
        while (left > 1 && substr(text,left,1) ~ /[\200-\277]/) left--
    }
    return substr(text, left, right-left)
}

function scan(id, text,    offset, start, skip, original) {
    original = id == "R1-reasoning-extraction" ? text : $0
    while (match(text, regex[id])) {
        start = offset + RSTART
        # Skip adjacent hits in the same context. Retain the masked input.
        skip = after_context(original, start + RLENGTH) - offset
        record(id, NR, excerpt(original, start, offset + skip))
        offset += skip - 1
        text = substr(text,skip)
    }
}

# R11 compares the largest closed block with the surrounding instructions.
function characters(s) {
    gsub(/[\200-\277]/, "", s)
    return length(s)
}

function check_block(line,    rest, marker, plain) {
    rest = line
    if (closing == "") {
        if (match(line, /```|<document[ >]|<pasted_content/)) {
            marker = substr(line,RSTART,RLENGTH)
            rest = substr(line,RSTART+RLENGTH)
            closing = marker == "```" ? marker : (marker == "<pasted_content" ? "</pasted_content" : "</document>")
            first = NR
            before = content
            size = 0
        }
    }
    plain = line
    gsub(/[[:space:]]/, "", plain)
    content += characters(plain)
    if (closing == "") return
    size += characters(line) + 1
    if (!index(rest, closing)) return
    if (size > longest) {
        longest = size
        block_line = first
        leading = before
        through_block = content
    }
    closing = ""
}

function emphasis(line,    count, copy, words, i, n) {
    copy = line
    count = gsub(/絶対に|必ず|厳守|決して/, "", copy)
    n = split(line, words, /[^[:alnum:]_]+/)
    for (i = 1; i <= n; i++)
        if (words[i] ~ /^(CRITICAL|MUST|NEVER|ALWAYS|IMPORTANT)$/) count++
    if (count && !shouts) {
        match(line, /絶対に|必ず|厳守|決して|(^|[^[:alnum:]_])(CRITICAL|MUST|NEVER|ALWAYS|IMPORTANT)([^[:alnum:]_]|$)/)
        shout_line = NR
        shout_sample = excerpt($0, RSTART, after_context($0, RSTART + RLENGTH))
    }
    shouts += count
}

{
    line = tolower($0)
    # Match and excerpt the same masked text, even after long negations.
    requests = line
    gsub(/(do not|don('|’)t|never|avoid|without)[[:space:]]+(show|write|reveal|print|expose)|(出力|書き出|記述|表示|見せ|示)(しない|さない|ない|なく|ず|禁止)/, " ", requests)

    sentence = line
    gsub(/。/, "\n\n\n", sentence)
    for (r = 1; r <= rules; r++) {
        id = active[r]
        if (id == "R1-reasoning-extraction") scan(id, requests)
        else if (id == "R16-absolute-never" || id == "R17-hard-style-limit") scan(id, sentence)
        else scan(id, line)
    }
    if ($0 ~ /CRITICAL|MUST|NEVER|ALWAYS|IMPORTANT|絶対に|必ず|厳守|決して/) emphasis($0)
    check_block($0)
    if (line ~ /(以下|下記|次)の(メール|記事|ページ|文章|スレッド|ログ)|(below|following) (email|article|thread|page|log)/) pasted = 1
    if (line ~ /<pasted_content|<document|<email|<article|<source/) marked = 1
    if (model == "haiku-5-5") {
        if (line ~ /最新|現在の|今の|latest|current|recent|検索|search/) current = 1
        if (line ~ /[0-9][0-9][0-9][0-9](-|\/|年) ?[0-9][0-9]?(-|\/|月) ?[0-9][0-9]?|current date is|today is|今日は|本日は/) dated = 1
    }
    if (model == "fable-5-2") {
        # "Go ahead" may span two lines. Any more text rules out R19.
        if (line ~ /[^[:space:]]/ && approval_lines <= 2) {
            approval_lines++
            if (approval_lines == 1) approval = $0
            else if (approval_lines == 2) approval = approval " " $0
        }
        if (line ~ /コード|リファクタ|実装|リポジトリ|codebase|repository|refactor|implement/) code = 1
        if (line ~ /所有|オーナー|保守者|あなたのもの|最小限の変更|変更は最小|owner|maintainer|minimal change/) owner = 1
    }
}

function finish_checks() {
    if (shouts >= 4) {
        advice["R2-overemphasis"] = shouts " " advice["R2-overemphasis"]
        record("R2-overemphasis", shout_line, shout_sample)
    }
    if (longest > 2000 && leading >= 10 && content - through_block < 15)
        record("R11-long-data-last", block_line, "(block of " longest " chars)")
    if (current && !dated) record("R12-haiku-date", 1, "")
    if (pasted && !marked) record("R13-unmarked-paste", 1, "")
    if (approval_lines <= 2 && tolower(approval) ~ /^[[:space:]]*(続けて|進めて|お願いします|はい|ok|go|continue|go ahead|yes)(。|[.!]|！)?[[:space:]]*$/)
        record("R19-bare-approval", 1, approval)
    if (code && !owner) record("R20-code-ownership", 1, "")
}

# Escape one character at a time to avoid awk-specific replacement escapes.
function quote(s,    i,c,out) {
    if (s !~ /["\\]/) return "\"" s "\""
    for (i = 1; i <= length(s); i++) {
        c = substr(s,i,1)
        if (c == "\"" || c == "\\") out = out "\\"
        out = out c
    }
    return "\"" out "\""
}

function emit(id, line, text) {
    if (json)
        printf "%s\n  {\"rule\": %s, \"severity\": %s, \"line\": %d, \"excerpt\": %s, \"message\": %s, \"source\": %s}", \
            (printed ? "," : ""), quote(label[id]), quote(severity[id]), line, quote(text), quote(advice[id]), quote(source[id])
    else {
        printf "[%s] %s L%d: %s  (%s)\n", severity[id], label[id], line, advice[id], source[id]
        if (text != "") printf "    > %s\n", text
    }
    printed++
}

END {
    finish_checks()
    if (json) printf "["
    for (row = 1; row <= NR; row++) {
        if (!(row in found)) continue
        for (i = 1; i <= total; i++) {
            id = order[i]
            if (!((row,id) in hits)) continue
            for (j = 1; j <= hits[row,id]; j++) emit(id, row, sample[row,id,j])
        }
    }
    if (json) print (printed ? "\n]" : "]")
    else if (!printed) print "OK: no findings (model=" model "). Heuristic check only."
    if (errors) exit 42
}
