#!/bin/sh
set -eu
cd "$(dirname "$0")"
packages="clang-19 lld-19 curl git unzip rsync patch libvulkan1 mesa-vulkan-drivers libwayland-dev libxkbcommon-dev
    libxcb1-dev libxcb-randr0-dev libfreetype-dev libharfbuzz-dev libfontconfig-dev"
blood=$(sed -n 's/.*toolchain: "\(.*\)".*/\1/p' workspace.blood)
wgpu=$HOME/.local/share/hemaform/wgpu-29/gpu.zip
wgpu_sum=95a4d90c071005a98d03eab348beaa6b07e16eb00d1dcdb9f8348f75eb97ec5a
export PATH="$HOME/.blood/bin:/usr/lib/llvm-19/bin:$PATH" CC=clang-19

if ! dpkg -s $packages >/dev/null 2>&1; then
    root=
    [ "$(id -u)" = 0 ] || root=sudo
    $root apt-get update
    $root env DEBIAN_FRONTEND=noninteractive apt-get install -y $packages
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
if [ ! -x "$HOME/.blood/toolchains/v$blood/blood" ]; then
    git clone -q -c advice.detachedHead=false --depth 1 --branch "v$blood" https://github.com/anomalyco/blood "$work/blood"
    sh "$work/blood/tools/install/install.sh" --version "$blood"
fi
mkdir -p "$HOME/.local/bin"
[ -e "$HOME/.local/bin/blood" ] || ln -s "$HOME/.blood/bin/blood" "$HOME/.local/bin/blood"
if ! echo "$wgpu_sum  $wgpu" | sha256sum -c --status 2>/dev/null; then
    curl -fsSL --retry 3 -o "$work/gpu.zip" https://github.com/gfx-rs/wgpu-native/releases/download/v29.0.1.1/wgpu-linux-x86_64-release.zip
    echo "$wgpu_sum  $work/gpu.zip" | sha256sum -c --quiet
    mkdir -p "$(dirname "$wgpu")"
    mv "$work/gpu.zip" "$wgpu"
fi

mkdir -p dist
blood pkg fetch
WGPU=$wgpu native/build.sh &
blood build cli.main --release -o dist/hemaform
wait $!

cat > dist/ready.hema <<'END'
hema 1
material timber = #b5834a
piece shed() {
    for x in 0..4001 step 2000 {
        for y in 0..3001 step 3000 { add box(x - 50, y - 50, 0, 100, 100, 2400) in timber }
    }
    add across([(-300, 2400), (4300, 2400), (2000, 3400)], -300, 3300) in timber
}
shed@ready()
END
dist/hemaform check dist/ready.hema
dist/hemaform view dist/ready.hema --picture dist/ready.png --keys 3
echo "ready: look at $PWD/dist/ready.png"
