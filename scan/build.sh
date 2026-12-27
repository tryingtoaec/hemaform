#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist
blood build scan.main --release -o dist/hemaform-scan
install -m755 scan/hemaform-inbox dist/
install -m644 scan/process-take.sh scan/take-scale.awk scan/poco-m5s.lens dist/
