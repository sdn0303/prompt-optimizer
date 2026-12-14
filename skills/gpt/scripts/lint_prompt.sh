#!/usr/bin/env bash
# Advisory checks for GPT prompts. See references/contexts.md and sources.md.
set -euo pipefail

# Keep ASCII case folding stable and malformed UTF-8 out of awk diagnostics.
export LC_ALL=C
script_dir=${BASH_SOURCE[0]%/*}
if [[ $script_dir == "${BASH_SOURCE[0]}" ]]; then script_dir=.; fi

usage() {
    printf '%s\n' 'Usage: lint_prompt.sh [--model NAME] [--json] [--handoff] [FILE|-]'
}

usage_error() {
    usage >&2
    exit 2
}

model=unknown
json=0
handoff=0
file=
while (( $# )); do
    case $1 in
        --help|-h) usage; exit 0 ;;
        --json) json=1 ;;
        --handoff) handoff=1 ;;
        --model)
            (( $# >= 2 )) || usage_error
            model=$2
            shift ;;
        --model=*) model=${1#--model=} ;;
        -?*) usage_error ;;
        *)
            [[ -z $file && -n $1 ]] || usage_error
            file=$1 ;;
    esac
    shift
done

# Only pass simple labels to awk -v, which interprets backslash escapes.
case $model in
    ''|-*|*[!a-zA-Z0-9._-]*) usage_error ;;
esac

# Read paths literally, including filenames that look like awk assignments.
if [[ -n $file && $file != - ]]; then
    if [[ ! -f $file || ! -r $file ]] || ! { exec < "$file"; } 2>/dev/null; then
        printf '%s\n' 'Cannot read file' >&2
        exit 2
    fi
fi

# Reserve 42 for empty input so an awk failure cannot masquerade as exit 1.
awk -v json="$json" -v handoff="$handoff" -v model="$model" \
    -f "$script_dir/lint_prompt.awk" || {
    if (( $? == 42 )); then
        printf '%s\n' 'Empty input' >&2
        exit 1
    fi
    exit 2
}
