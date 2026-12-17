#!/usr/bin/env bash
# Build the modded NFSMW APK: decode base APK -> apply patches -> build -> align -> sign.
# Works in Termux and on GitHub Actions.
#   ./build.sh            reuse work/src if it exists
#   ./build.sh --clean    re-decode the base APK from scratch
set -euo pipefail
cd "$(dirname "$0")"

BASE_APK="${BASE_APK:-$HOME/nfsmw-project/nfsmw-autodownload-v2.apk}"
KS="${KS:-$HOME/.nfsmw/nfsmw.jks}"
KS_ALIAS="${KS_ALIAS:-nfsmw}"
TAG="${TAG:-$(git rev-parse --short HEAD 2>/dev/null || date +%m%d-%H%M)}"
if [ -z "${OUT_DIR:-}" ]; then
  if [ -d /storage/emulated/0 ]; then OUT_DIR=/storage/emulated/0/NFSMW-Project/signed; else OUT_DIR=dist; fi
fi

[ "${1:-}" = "--clean" ] && rm -rf work
mkdir -p work "$OUT_DIR"

if [ ! -d work/src ]; then
  [ -f "$BASE_APK" ] || { echo "Base APK not found: $BASE_APK (set BASE_APK=...)"; exit 1; }
  echo "==> Decoding $BASE_APK"
  apktool d -f "$BASE_APK" -o work/src
fi

echo "==> Applying patches"
cp -rv patches/smali/. work/src/smali/ 2>/dev/null || true
for p in patches/*.patch; do
  [ -e "$p" ] || continue
  echo "  patch: $p"
  patch -p1 -N -d work/src < "$p"
done

echo "==> Building"
apktool b work/src -o work/unsigned.apk

echo "==> Aligning"
rm -f work/aligned.apk
zipalign -f -p 4 work/unsigned.apk work/aligned.apk

if [ ! -f "$KS" ]; then
  if [ -n "${CI:-}" ]; then echo "No keystore at $KS in CI - check the KEYSTORE_B64 secret."; exit 1; fi
  echo "!! No keystore at $KS - generating a new one."
  echo "!! A new key differs from the installed build: uninstall the old app first"
  echo "!! (back up saves with root before you do)."
  mkdir -p "$(dirname "$KS")"
  keytool -genkeypair -keystore "$KS" -alias "$KS_ALIAS" -keyalg RSA -keysize 2048 \
    -validity 10000 -dname "CN=NFSMW Android Build, OU=Testing, O=NFSMW, C=KE"
fi

echo "==> Signing"
PASSARG=()
[ -n "${KS_PASS:-}" ] && PASSARG=(--ks-pass env:KS_PASS)
apksigner sign --ks "$KS" --ks-key-alias "$KS_ALIAS" "${PASSARG[@]}" \
  --out work/signed.apk work/aligned.apk
apksigner verify work/signed.apk

OUT="$OUT_DIR/nfsmw-$TAG.apk"
cp work/signed.apk "$OUT"
echo "==> Done: $OUT"
