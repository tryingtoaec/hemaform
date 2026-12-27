#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
[[ $# == 3 ]] || { echo "Usage: $0 TAKE OUT LENS" >&2; exit 2; }
take=$1 out=$2 lens=$3
detail=${HEMAFORM_DETAIL:-1200}
bin=$(dirname "$(realpath "$0")")
scan=$bin/hemaform-scan
core=$bin/hemaform
gate=$bin/take-scale.awk
walk=$out
metres=$out/metres
cloud=$out/cloud.ply
ground=$out/ground.land
result=$out/${out##*/}.hema
at=1

say() {
    local line="$at/4 · $1"
    printf '%s\n' "$line" > "$out/.step.new"
    mv -f "$out/.step.new" "$out/step"
    printf '%s\n' "$line"
}

fail() {
    trap - EXIT
    say "$1"
    exit 1
}

reason() {
    local code=$1 said=$2 name=$3
    case $said in
        *'needs ffmpeg'*) echo 'Install ffmpeg and ffprobe, then retry' ;;
        *'cannot load '* | *'graphics library'* | *'graphics card'*) echo 'Graphics card is not available; check the driver' ;;
        *'there is no video'* | *'ffmpeg cannot decode'* | *'ffmpeg cannot read'*) echo 'Video cannot be read; upload it again' ;;
        *'ffmpeg cannot write'* | *'cannot go on with'* | *'cannot write'* | *'No space left'*) echo "File error: check disk space and $name.log" ;;
        *'is not the lens'*) echo 'Lens does not match the size of this video' ;;
        *'cannot read '*.csv* | *'sensors.csv in'* | *'has no frames'*) echo 'Sensor files are incomplete; upload them again' ;;
        *'no sensor samples'* | *'recording of this video'*) echo 'Sensors do not match this video' ;;
        *parallax* | *'fewer than'* | *'cannot give this model a scale'*) echo 'Not enough travel; film walking, not turning' ;;
        *'do not fit together'* | *'shares enough points'*) echo 'Views do not fit together; film more slowly' ;;
        *'no ground'* | *'three points'* | *'all on one line'*) echo 'No ground found; aim the phone at the ground' ;;
        *) if ((code == 137)); then echo 'Stopped by the system; it may lack memory'; else echo "Failed; see $name.log"; fi ;;
    esac
}

run() {
    local name=$1 log=$out/$1.log from=0 code=0
    shift
    [[ ! -f $log ]] || from=$(stat -c %s "$log")
    printf '\n%s\n' "$(date -Is)" >> "$log"
    "$@" < /dev/null >> "$log" 2>&1 || code=$?
    ((code != 130 && code != 143)) || { trap - EXIT; exit "$code"; }
    ((code == 0)) || fail "$(reason "$code" "$(tail -c "+$((from + 1))" "$log")" "$name")"
}

seal() {
    { printf '%s\n' "$key"; find "$@" -type f -size +0c -printf '%p %s %T@\n' | sort; } | sha256sum
}

stage() {
    local name=$1 mark=$out/$1.done count=$2 made now
    shift 2
    made=("${@:1:count}")
    shift "$count"
    key=$(printf '%s\n%s\n' "$key" "$name" | sha256sum)
    if [[ -f $mark ]] && now=$(seal "${made[@]}" 2> /dev/null) && [[ $now == "$(< "$mark")" ]]; then
        key=$now
        return
    fi
    rm -f "$mark"
    run "$name" "$@"
    now=$(seal "${made[@]}") || fail "Output is incomplete; see $name.log"
    printf '%s\n' "$now" > "$mark.new"
    mv -f "$mark.new" "$mark"
    key=$now
}

[[ $take == /* && $out == /* && $lens == /* && -d $out ]] || { echo "$0: absolute paths and an existing OUT are needed" >&2; exit 2; }
trap 'code=$?; ((code == 0)) || fail "Unexpected error; see the service log"' EXIT
trap 'trap - EXIT; exit 143' TERM
trap 'trap - EXIT; exit 130' INT

if [[ -e $result || -L $result ]]; then
    at=4
    [[ -s $cloud && -s $ground && -s $result ]] || fail 'Cloud or ground is missing; project was kept'
    say 'Project ready'
    exit 0
fi

say 'Camera poses'
[[ -x $scan && -x $core ]] || fail 'Hemaform tools are missing; install them again'
[[ -r $lens ]] || fail 'Lens file is missing'
[[ $detail =~ ^[0-9]{3,4}$ ]] && ((10#$detail >= 320 && 10#$detail <= 2048)) || fail 'HEMAFORM_DETAIL must be from 320 to 2048'
inputs=()
for name in video.mp4 video.csv clocks.csv frames.csv sensors.csv; do
    [[ -f $take/$name && -r $take/$name ]] || fail "Upload is missing $name"
    inputs+=("$take/$name")
done
[[ ! -f $take/location.csv ]] || inputs+=("$take/location.csv")
key=$({ sha256sum < "$scan"; sha256sum < "$lens"; stat -L -c '%d %i %s %y' "${inputs[@]}"; } | sha256sum)

stage poses 3 "$walk/frames" "$walk/models/0" "$walk/motion.txt" \
    "$scan" poses "$take/video.mp4" "$walk" "$lens" "$take"

at=2
say 'Scale'
stage metres 1 "$metres" \
    "$scan" metres "$walk/models/0" "$walk/frames" "$metres" "$take"
scale=$(awk -f "$gate" "$metres/metres.txt") || fail "${scale:-Scale cannot be checked; see metres.log}"
printf '%s\n' "$scale"

at=3
say 'Dense cloud'
rm -f "$cloud".[0-9]*.{rough,origins,new,frames}
key+=$detail
stage cloud 1 "$cloud" \
    "$scan" cloud "$metres" "$walk/frames" "$cloud" "$detail" "$take"

at=4
say 'Ground and project'
stage ground 1 "$ground" \
    "$scan" land "$cloud" "$ground"

draft=$out/.result.hema
rm -f "$draft"
run project "$core" land "$ground" "$cloud" "$draft"
run project "$core" parts "$draft"
mv -n "$draft" "$result"
[[ ! -e $draft ]] || fail 'Another project exists; nothing was replaced'
if [[ -n ${HEMAFORM_COVERAGE:-} && -s $take/location.csv ]]; then
    "$scan" coverage "$ground" "$metres" "$take" "$HEMAFORM_COVERAGE" > "$out/coverage.log" 2>&1 ||
        printf '%s\n' 'Phone map unchanged; see coverage.log' >&2
fi
say "Ready · $scale"
