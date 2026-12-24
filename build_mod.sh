#!/usr/bin/env bash
# WAS Bulk Mod — rebuild + assinatura do APK clone
# Uso:  ./build_mod.sh
#
# O que ele faz:
#   1) remonta o projeto smali (exceto smali_classes2) com apktool 2.4.1
#   2) re injeta o classes2.dex ORIGINAL (dex do packer np/protect, que nao remonta)
#   3) reempacota e assina (v1+v2) com um keystore proprio
#
# Requisitos: java (JRE 17+), apktool_2.4.1.jar na pasta tools/
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
JAVA_HOME="${JAVA_HOME:-$ROOT/tools/jre/jre}"
APKTOOL="$ROOT/tools/apktool-jar/bin/apktool_2.4.1.jar"
ORIG_APK="$ROOT/dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"
OUT="$ROOT/build/WAS-Bulk-Mod-v88.05.apk"
KS="$ROOT/build/sign/wasmod.keystore"
ALIAS="wasbulkmod"
PASS="wasbulkmod"

export JAVA_HOME
JAVA="$JAVA_HOME/bin/java"
KEYTOOL="$JAVA_HOME/bin/keytool"
JARSIGNER="$JAVA_HOME/bin/jarsigner"

echo "==> 1/5 copiando projeto (sem smali_classes2)"
rm -rf "$ROOT/build/src" "$ROOT/build/merge"
mkdir -p "$ROOT/build/sign"
cp -r "$ROOT/decoded" "$ROOT/build/src"
rm -rf "$ROOT/build/src/smali_classes2"

echo "==> 2/5 montando dex + resources (apktool)"
"$JAVA" -jar "$APKTOOL" b "$ROOT/build/src" -o "$ROOT/build/out.apk"

echo "==> 3/5 re injetando classes2.dex original (packer np/protect)"
mkdir -p "$ROOT/build/merge/orig"
( cd "$ROOT/build/merge/orig" && unzip -q -o "$ORIG_APK" classes2.dex )
unzip -q "$ROOT/build/out.apk" -d "$ROOT/build/merge/new"
cp "$ROOT/build/merge/orig/classes2.dex" "$ROOT/build/merge/new/"
rm -rf "$ROOT/build/merge/new/META-INF"

echo "==> 4/5 reempacotando"
( cd "$ROOT/build/merge/new" && zip -q -r -X "$ROOT/build/unsigned.apk" . )

echo "==> 5/5 assinando"
if [ ! -f "$KS" ]; then
  "$KEYTOOL" -genkeypair -v -keystore "$KS" -alias "$ALIAS" -keyalg RSA -keysize 2048 \
    -validity 10000 -storepass "$PASS" -keypass "$PASS" \
    -dname "CN=WAS Bulk Mod, OU=Mod, O=WAS Bulk Mod, L=Sao Paulo, ST=SP, C=BR" >/dev/null 2>&1
fi
cp "$ROOT/build/unsigned.apk" "$OUT"
"$JARSIGNER" -keystore "$KS" -storepass "$PASS" -keypass "$PASS" \
  -sigalg SHA256withRSA -digestalg SHA-256 "$OUT" "$ALIAS" >/dev/null

echo
echo "OK -> $OUT"
"$JARSIGNER" -verify "$OUT" >/dev/null 2>&1 && echo "assinatura verificada (jarsigner -verify OK)"
echo
echo "package name : $(cd "$ROOT" && ./print_info.sh package 2>/dev/null || echo com.bulksender.mod.pro)"
echo "app label    : WAS Bulk Mod"
