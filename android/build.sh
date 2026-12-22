#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SDK="${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}"
: "${SDK:?Android SDK required}"
TOOLS="$SDK/build-tools/35.0.0"
PLAT="$SDK/platforms/android-35/android.jar"
test -f "$PLAT" && test -x "$TOOLS/aapt2"
mkdir -p out/classes out/dex
"$TOOLS/aapt2" compile --dir android/res -o out/resources.zip
"$TOOLS/aapt2" link -I "$PLAT" --manifest android/AndroidManifest.xml -A web --java out --auto-add-overlay -o out/base.apk out/resources.zip
javac -encoding UTF-8 -source 8 -target 8 -bootclasspath "$PLAT" -d out/classes $(find android/src out -name '*.java')
"$TOOLS/d8" --lib "$PLAT" --min-api 23 --output out/dex $(find out/classes -name '*.class')
cp out/base.apk out/unsigned.apk
(cd out/dex && zip -q ../unsigned.apk classes.dex)
"$TOOLS/zipalign" -p -f 4 out/unsigned.apk out/aligned.apk
# Debug signature only. A production release requires the owner's persistent private key.
key="${HOME_ROCKET_DEBUG_KEY:-$PWD/out/debug.keystore}"
if [[ ! -f "$key" ]]; then keytool -genkeypair -keystore "$key" -storepass android -keypass android -alias androiddebugkey -keyalg RSA -keysize 2048 -validity 3650 -dname "CN=Home Rocket Debug,O=Development,C=GB" >/dev/null; fi
"$TOOLS/apksigner" sign --ks "$key" --ks-pass pass:android --key-pass pass:android --out out/Home-Rocket-0.1.0-debug.apk out/aligned.apk
"$TOOLS/apksigner" verify --verbose out/Home-Rocket-0.1.0-debug.apk
sha256sum out/Home-Rocket-0.1.0-debug.apk
