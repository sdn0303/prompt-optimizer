#!/usr/bin/env bash
# Bash 3.2 and POSIX awk. Keep the prompt on stdin, including for named files.
set -euo pipefail
export LC_ALL=C
script_dir=${BASH_SOURCE[0]%/*}
if [[ $script_dir == "${BASH_SOURCE[0]}" ]]; then script_dir=.; fi

usage() {
    printf '%s\n' 'Usage: lint_prompt.sh [--model MODEL] [--json] FILE|-' \
        'Models: fable-5-2 fable-5-1 fable-5 opus-5-5 opus-5 opus-4-8 sonnet-5-5 sonnet-5 haiku-5-5 unknown' \
        'Exit: 0 without error findings, 1 for an error finding, 2 for invalid usage or input.'
}

usage_error() {
    usage >&2
    exit 2
}

model=unknown
json=0
file=
while (( $# )); do
    case $1 in
        -h|--help) usage; exit 0 ;;
        --json) json=1 ;;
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

case $model in
    fable-5-2|fable-5-1|fable-5|opus-5-5|opus-5|opus-4-8|sonnet-5-5|sonnet-5|haiku-5-5|unknown) ;;
    *) usage_error ;;
esac
[[ -n $file ]] || usage_error
if [[ $file != - ]]; then
    if [[ ! -f $file || ! -r $file ]] || ! { exec < "$file"; } 2>/dev/null; then
        printf '%s\n' 'Cannot read file' >&2
        exit 2
    fi
fi

# Reserve 42 for findings so awk failures never look like prompt diagnostics.
awk -v json="$json" -v model="$model" -f "$script_dir/lint_prompt.awk" || {
    if (( $? == 42 )); then exit 1; fi
    exit 2
}
