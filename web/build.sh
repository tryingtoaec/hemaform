#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist/page
blood build web --release --opt z --target wasm32-unknown-unknown --emit cdylib -o dist/hemaform.wasm
gzip -9nc dist/hemaform.wasm | tail -c +11 | head -c -8 > dist/page/hemaform.wasm.deflate
cp web/page/index.html web/page/boot.js dist/page/
