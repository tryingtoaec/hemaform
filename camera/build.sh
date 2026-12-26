#!/bin/sh
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
tools=${HEMAFORM_ANDROID:-$HOME/.local/share/hemaform/android}
build=$tools/build-tools/37.0.0
platform=$tools/platforms/android-35/android.jar
export ANDROID_NDK_HOME=${ANDROID_NDK_HOME:-$tools/ndk/android-ndk-r30}
blood=${BLOOD:-blood}
lane=$root/dist/camera-lane
out=$root/dist/camera
name=hemaform-camera
[ -z "${TEST:-}" ] || name=hemaform-camera-test
apk=$out/$name.apk

cd "$root"
mkdir -p "$lane" "$out"
if ! cat package.lock camera/ui.patch | cmp -s - "$lane/stamp"; then
    rm -rf "$lane/pkg" "$lane/stamp"
    "$blood" pkg fetch
    sed -n 's/^ *name: "\(.*\)"/\1/p; s/^ *path: "\(.*\)"/\1/p' package.lock | while read -r name && read -r path; do
        mkdir -p "$lane/$path"
        cp -r "$("$blood" pkg info "$name" --json | sed 's/.*"cache_path":"\([^"]*\)".*/\1/')/." "$lane/$path/"
        chmod -R u+w "$lane/$path"
    done
    find "$lane/pkg" -name '*_tests.blood' -exec truncate -s 0 {} +
    find "$lane/pkg" -name package.blood -exec sed -i '/^ *test_deps:/d' {} +
    cat > "$lane/pkg/ui/android/package.blood" <<'PACKAGE'
Package {
    name: "ui.android"
    caps: []
    deps: [
        Dep { name: "ui", allow_ffi: true },
        Dep { name: "ui.tokens" },
    ]
    ffi: Ffi {
        symbols: []
        common: Link {
            c_sources: ["host/native_activity.c", "host/bootstrap_android.c", "host/vulkan_android.c", "host/vulkan_text_android.c", "host/text_android.c", "host/text_atlas_android.c"]
            include_dirs: ["."]
            c_flags: ["-std=c23", "-Wall"]
            libs: ["android", "log", "m", "dl", "camera2ndk", "mediandk"]
        }
    }
    batches: [Batch { name: "ui.android", include: ["pkg/ui/android/*.blood"], exclude: ["pkg/ui/android/*_tests.blood"] }]
}
PACKAGE
    patch -s -p1 -F0 -d "$lane" < camera/ui.patch
    cat package.lock camera/ui.patch > "$lane/stamp"
fi
rm -rf "$lane/take" "$lane/camera"
cp -r take camera "$lane/"
sed -i 's/, source: .Blood//; s/, allow_callbacks: \[[^]]*\]//' "$lane/camera/package.blood"
[ -z "${TEST:-}" ] || sed -i "s/TEST_BUILD: bool = false/TEST_BUILD: bool = true/" "$lane/camera/orders.blood"
echo 'Workspace { members: ["take", "camera", "pkg/**"], toolchain: "0.0.23" }' > "$lane/workspace.blood"
cd "$lane"
"$blood" pkg lock --offline
"$blood" build camera --release --target aarch64-unknown-linux-android28 --emit cdylib -o "$lane/libhemaform_camera.so"
if [ -z "${TEST:-}" ] && grep -qE "order.txt|cameras.txt|trial.csv" "$lane/libhemaform_camera.so"; then
    echo "the test orders are in a build that is not for tests" >&2
    exit 1
fi

stage=$lane/apk
rm -rf "$stage"
mkdir -p "$stage/lib/arm64-v8a"
cp "$lane/libhemaform_camera.so" "$stage/lib/arm64-v8a/"
version=$(git -C "$root" rev-list --count HEAD)
"$build/aapt2" compile --dir "$root/camera/res" -o "$lane/res.zip"
"$build/aapt2" link -o "$lane/base.apk" -I "$platform" --manifest "$root/camera/AndroidManifest.xml" \
    --min-sdk-version 28 --target-sdk-version 33 --version-code "$version" --version-name "0.1.$version" "$lane/res.zip"
jar --update --no-manifest --no-compress --file "$lane/base.apk" -C "$stage" lib
"$build/zipalign" -f -P 16 4 "$lane/base.apk" "$lane/aligned.apk"

key=$tools/llave/camara.p12
secret=$tools/llave/password
if [ ! -f "$key" ]; then
    (umask 077; mkdir -p "$tools/llave"; head -c 24 /dev/urandom | base64 | tr -d '/+=' > "$secret")
    keytool -genkeypair -keystore "$key" -storetype PKCS12 -alias camara -keyalg RSA -keysize 3072 -validity 20000 \
        -dname "CN=Hemaform Camera" -storepass:file "$secret" -keypass:file "$secret"
    chmod 600 "$key"
fi
"$build/apksigner" sign --ks "$key" --ks-pass "file:$secret" --ks-key-alias camara --out "$apk" "$lane/aligned.apk"
"$build/apksigner" verify --min-sdk-version 28 "$apk"
if [ -z "${TEST:-}" ]; then
    mkdir -p "$root/dist/phone"
    cp "$apk" "$root/dist/phone/"
fi
echo "$apk"
