#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist/phone
blood build phone --release --opt z --target wasm32-unknown-unknown --emit cdylib -o dist/phone/phone.wasm
cp phone/index.html web/page/boot.js dist/phone/
