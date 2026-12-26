#!/bin/sh
set -e
root=$(cd "$(dirname "$0")/.." && pwd)
wgpu=${WGPU:-$HOME/.local/share/hemaform/wgpu-29/gpu.zip}
lane=$root/dist/lane
cd "$root"
mkdir -p "$lane" dist
if ! cat package.lock native/ui.patch | cmp -s - "$lane/stamp"; then
    rm -rf "$lane/pkg" "$lane/stamp"
    blood pkg fetch
    sed -n 's/^ *name: "\(.*\)"/\1/p; s/^ *path: "\(.*\)"/\1/p' package.lock | while read -r name && read -r path; do
        mkdir -p "$lane/$path"
        cp -r "$(blood pkg info "$name" --json | sed 's/.*"cache_path":"\([^"]*\)".*/\1/')/." "$lane/$path/"
    done
    chmod -R u+w "$lane/pkg"
    find "$lane/pkg" -name '*_tests.blood' -exec truncate -s 0 {} +
    unzip -q -o "$wgpu" 'include/*' lib/libwgpu_native.a -d "$lane/pkg/ui"
    patch -s -p1 -d "$lane" < native/ui.patch
    cat package.lock native/ui.patch > "$lane/stamp"
fi
rsync -a --delete model app native "$lane/"
sed -i 's/, source: .Blood\(, allow_ffi: true\).*\]/\1/' "$lane/app/package.blood" "$lane/native/package.blood"
echo 'Workspace { members: ["model", "app", "native", "pkg/**"], toolchain: "0.0.23" }' > "$lane/workspace.blood"
cd "$lane"
blood pkg lock --offline
[ "${1:-}" != test ] || exec blood test app
blood build native.main --release -o "$root/dist/hemaform"
install -m755 native/hema-inbox "$root/dist/"
install -m644 native/process-take.sh native/take-scale.awk native/poco-m5s.lens "$root/dist/"
