#!/bin/sh
set -e
root=$(cd "$(dirname "$0")/.." && pwd)
wgpu=${WGPU:-$HOME/.local/share/hemaform/wgpu-29/gpu.zip}
lane=$root/dist/lane
cd "$root"
[ -d .blood/pkgs ] || blood pkg fetch
mkdir -p "$lane" dist
if ! cat package.lock native/ui.patch | cmp -s - "$lane/stamp"; then
    rm -rf "$lane/pkg" "$lane/stamp"
    sed -n 's/^ *hash: "blake3:\(.*\)"/\1/p; s/^ *path: "\(.*\)"/\1/p' package.lock | while read -r hash && read -r path; do
        mkdir -p "$lane/$path"
        cp -r ".blood/pkgs/$hash/." "$lane/$path/"
    done
    chmod -R u+w "$lane/pkg"
    find "$lane/pkg" -name '*_tests.blood' -exec truncate -s 0 {} +
    unzip -q -o "$wgpu" 'include/*' lib/libwgpu_native.a -d "$lane/pkg/ui"
    patch -s -p1 -d "$lane" < native/ui.patch
    cat package.lock native/ui.patch > "$lane/stamp"
fi
rsync -a --delete model app native "$lane/"
sed -i 's/, source: .Blood\(, allow_ffi: true\).*\]/\1/' "$lane/app/package.blood" "$lane/native/package.blood"
echo 'Workspace { members: ["model", "app", "native", "pkg/**"], toolchain: "0.0.20" }' > "$lane/workspace.blood"
cd "$lane"
blood pkg lock --offline
exec blood build native.main --release -o "$root/dist/hemaform"
