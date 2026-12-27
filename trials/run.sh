#!/bin/sh
set -eu

trials="$(cd "$(dirname "$0")" && pwd)"
hemaform="${HEMAFORM:-$trials/../dist/hemaform}"
work="$(mktemp -d)"
longest=60m
trap 'rm -rf "$work"' EXIT

usage() {
    cat >&2 <<'END'
trials/run.sh start TASK DIR    leaves in DIR what an agent gets: ask.md, the guide, hemaform and the files of the task
                                TASK is one of trials, or a folder of examples: of that one, only ask.md and the survey
trials/run.sh grade TASK DIR    says what is missing in DIR/project.hema
trials/run.sh count DIR         says how many times the agent ran hemaform and how many ended wrong
trials/run.sh exam DIR [TASK]...
                                gives each task, or all of trials, to the agent that HEMAFORM_AGENT starts, an hour at most
                                for each, and leaves in DIR its folders, what it said and a table of what is missing.
                                The agent starts in the folder of its task and reads what is asked on its standard input:
                                HEMAFORM_AGENT='my-agent --print' trials/run.sh exam /tmp/exam
trials/run.sh test              grades the answers of trials/done, which have nothing missing
END
    exit 2
}

miss() { echo "missing  $1"; missed=$((missed + 1)); }

amount() {
    if [ "$2" = all ]; then "$hemaform" check "$1" --json; else "$hemaform" check "$1" "$2" --json; fi |
        grep -o "\"material\":\"$3\",\"amount\":[0-9.]*" | awk -F: '{ sum += $3 } END { print sum + 0 }'
}

grade() {
    task="$trials/$1" dir="$2" missed=0
    file="$dir/project.hema"
    if [ ! -f "$file" ]; then echo "missing  project.hema"; return 1; fi
    if ! "$hemaform" check "$file" > "$work/said"; then
        while read -r line; do case "$line" in warning*|line*|mistake*) miss "a file with nothing wrong: $line" ;; esac; done < "$work/said"
        [ "$missed" -gt 0 ] || miss "a file with nothing wrong"
    fi
    graded="$(mktemp -d -p "$work")"
    for made in "$dir"/*; do case "$made" in */guide|*/guide.md|*/hemaform) ;; *) cp -r "$made" "$graded" ;; esac; done
    { cat "$file"; echo; cat "$task/grade.hema"; } > "$graded/project.hema"
    "$hemaform" check "$graded/project.hema" grade > "$work/said" || true
    while read -r line; do case "$line" in warning*|line*) miss "${line#warning  }" ;; esac; done < "$work/said"
    pages="$("$hemaform" export "$file" "$graded" 2>/dev/null)" || miss "sheets that can be drawn"
    ! echo "$pages" | grep -q '^warning' || miss "sheets with nothing wrong: $(echo "$pages" | grep '^warning' | head -n 3)"
    while read -r what a b c d; do
        case "$what" in
            loads)
                "$hemaform" loads "$file" > "$work/said" 2>&1 || miss "members that stand: $(tail -n 1 "$work/said")"
                grep -m 1 ' dead' "$work/said" | grep -q "$a" || miss "a $a load on them" ;;
            writes) cat "$dir"/*.hema | grep -qwE "$a $b" || miss "$a $b in the text" ;;
            prints) grep -aqiE "$a" "$graded/project.dxf" || miss "$a on the sheets" ;;
            pages) n="$(echo "$pages" | grep -c ' x .* mm$' || true)"; [ "$n" -ge "$a" ] || miss "$a sheets, not $n" ;;
            views) n="$(echo "$pages" | grep -c ' lines, ' || true)"; [ "$n" -ge "$a" ] || miss "$a views, not $n" ;;
            takes) n="$(amount "$file" "$a" "$b")"; awk "BEGIN { exit !($n >= $c && $n <= $d) }" || miss "$b of $a between $c and $d, not $n" ;;
            piece) "$hemaform" check "$file" "$a" 2>&1 | grep -qF "$a  $b $c $d" || miss "$a  $b $c $d" ;;
            says) "$hemaform" check "$file" "$a" 2>&1 | grep -qF "$b" || miss "$a that says $b" ;;
        esac
    done < "$task/want"
    echo "$1: $missed missing"
    [ "$missed" -eq 0 ]
}

sit() {
    name="$1" dir="$2/$1" ended=0
    sh "$trials/run.sh" start "$name" "$dir" || return 1
    began="$(date +%s)"
    (cd "$dir" && exec timeout -k 10 "$longest" sh -c "$HEMAFORM_AGENT") < "$dir/ask.md" > "$2/$name.said" 2>&1 &
    sitting=$!
    trap 'kill "$sitting"; exit 130' INT TERM
    wait "$sitting" || ended=$?
    trap - INT TERM
    took=$((($(date +%s) - began + 59) / 60))
    passed=0
    grade "$name" "$dir" > "$2/$name.missing" || passed=1
    ran="$(sh "$trials/run.sh" count "$dir" 2>/dev/null)" || ran="0 runs"
    case "$ended" in 0) ;; 124|137) ran="$ran, stopped after $longest" ;; *) ran="$ran, the agent ended with $ended" ;; esac
    if [ -f "$dir/project.hema" ]; then left="$(tail -n 1 "$2/$name.missing" | cut -d ' ' -f 2-)"; else left="no project.hema"; fi
    echo "$name  $left  $took min  $ran" | tee -a "$2/table"
    return "$passed"
}

case "${1:-}" in
    start)
        [ $# -eq 3 ] || usage
        [ -z "$(ls -A "$3" 2>/dev/null)" ] || { echo "$3 is not empty" >&2; exit 2; }
        from="$trials/$2" given='*'
        [ -d "$from" ] || { from="$2" given='*.xyz'; }
        [ -f "$from/ask.md" ] || usage
        mkdir -p "$3/.program"
        cp -r "$trials/../guide.md" "$trials/../guide" "$3"
        cp -r "$trials/../guide.md" "$trials/../guide" "$trials/../pieces" "$3/.program"
        for program in "$hemaform" "$hemaform"-view; do [ ! -f "$program" ] || cp "$program" "$3/.program"; done
        cat > "$3/hemaform" <<'END'
#!/bin/sh
here="$(cd "$(dirname "$0")" && pwd)"
code=0
"$here/.program/hemaform" "$@" || code=$?
echo "$code $*" >> "$here/.program/runs"
exit "$code"
END
        chmod +x "$3/hemaform"
        cp "$from/ask.md" "$3"
        for file in "$from"/$given; do case "$file" in */grade.hema|*/want) ;; *) [ ! -f "$file" ] || cp "$file" "$3" ;; esac; done ;;
    grade)
        [ $# -eq 3 ] && [ -f "$trials/$2/grade.hema" ] || usage
        grade "$2" "$3" ;;
    count)
        [ $# -eq 2 ] && [ -f "$2/.program/runs" ] || usage
        awk '$1 != 0 { bad++ } END { print NR " runs, " bad + 0 " ended with a mistake or a warning" }' "$2/.program/runs" ;;
    exam)
        [ $# -ge 2 ] && [ -n "${HEMAFORM_AGENT:-}" ] || usage
        [ -x "$hemaform" ] || { echo "there is no $hemaform: build it first" >&2; exit 2; }
        [ -z "$(ls -A "$2" 2>/dev/null)" ] || { echo "$2 is not empty" >&2; exit 2; }
        out="$(realpath -m "$2")" bad=0
        case "$out/" in "$(realpath "$trials/..")"/*) echo "$2 is beside the answers: give a folder outside the repository" >&2; exit 2 ;; esac
        shift 2
        if [ $# -eq 0 ]; then for task in "$trials"/*/grade.hema; do set -- "$@" "$(basename "$(dirname "$task")")"; done; fi
        for name in "$@"; do case "$name" in */*) usage ;; esac; [ -f "$trials/$name/grade.hema" ] || usage; done
        mkdir -p "$out"
        for name in "$@"; do sit "$name" "$out" || bad=1; done
        exit "$bad" ;;
    test)
        bad=0
        for answer in "$trials"/done/*.hema; do
            name="$(basename "$answer" .hema)"
            mkdir -p "$work/$name"
            sh "$trials/run.sh" start "$name" "$work/$name"
            cp "$answer" "$work/$name/project.hema"
            grade "$name" "$work/$name" || bad=1
        done
        export ANSWER="$trials/done/shed.hema"
        HEMAFORM_AGENT='grep -q "timber shed" && ./hemaform help > /dev/null && cp "$ANSWER" project.hema' sh "$trials/run.sh" exam "$work/right" shed || bad=1
        ! HEMAFORM_AGENT='exit 3' sh "$trials/run.sh" exam "$work/wrong" shed slope || bad=1
        ! HEMAFORM_AGENT=true sh "$trials/run.sh" exam "$work/again" shed shed || bad=1
        [ "$(wc -l < "$work/again/table")" -eq 1 ] || bad=1
        grep -q '^slope  no project.hema .* 0 runs, the agent ended with 3$' "$work/wrong/table" || bad=1
        exit "$bad" ;;
    *) usage ;;
esac
