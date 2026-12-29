#!/bin/sh
set -eu
cd "$(dirname "$0")"
./setup.sh
export PATH="$HOME/.blood/bin:/usr/lib/llvm-19/bin:$PATH" CC=clang-19
scan/build.sh
phone/build.sh
version=$(dist/hemaform version)
name=hemaform-$version-linux-x86_64
rm -rf "dist/$name" "dist/$name.tar.gz" dist/SHA256SUMS
mkdir -p "dist/$name/licenses"
cp -r dist/hemaform dist/hemaform-view dist/hemaform-scan dist/hemaform-inbox dist/process-take.sh dist/take-scale.awk \
    dist/poco-m5s.lens dist/phone dist/page guide.md guide pieces LICENSE "dist/$name/"
for folder in examples/*; do
    one=${folder##*/}
    [ -f "$folder/$one.hema" ] || [ -f "$folder/project.hema" ] || continue
    mkdir -p "dist/$name/examples/$one"
    find "examples/$one" -maxdepth 1 \( -name '*.hema' -o -name '*.xyz' -o -name '*.land' -o -name '*.jpg' \) -exec cp -L {} "dist/$name/examples/$one/" \;
done
cp app/sans.license "dist/$name/licenses/sans"
blood=$HOME/.blood/toolchains/v$(sed -n 's/.*toolchain: "\(.*\)".*/\1/p' workspace.blood)
cp "$blood/LICENSE" "$blood/THIRD-PARTY-NOTICES.md" "$blood/UNICODE-LICENSE.txt" "dist/$name/licenses/"
tar -C dist --owner=0 --group=0 -czf "dist/$name.tar.gz" "$name"
(cd dist && sha256sum "$name.tar.gz" > SHA256SUMS)
echo "ready: dist/$name.tar.gz and dist/SHA256SUMS"
