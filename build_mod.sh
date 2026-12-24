#!/usr/bin/env bash
# WAS Bulk Mod — rebuild + assinatura do APK clone
# Uso:  ./build_mod.sh
#
# O que ele faz:
#   1) remonta o projeto smali (exceto smali_classes2) com apktool 2.4.1
#   2) re injeta o classes2.dex ORIGINAL (dex do packer np/protect, que nao remonta)
#   3) reempacota com ALINHAMENTO correto e assina de verdade (v1 + v2)
#
# ATENCAO — a versao anterior deste script gerava um APK que o Android RECUSAVA
# instalar ("O app nao foi instalado"). Eram tres defeitos, todos corrigidos:
#
#   a) `zip -r -X` comprimia o resources.arsc. O Android 11+ exige
#      resources.arsc STORED (sem compressao) e alinhado a 4 bytes quando
#      targetSdkVersion >= 30 — este app tem targetSdk 34. -> INSTALL_FAILED_INVALID_APK
#   b) `rm -rf META-INF` apagava META-INF/services/*, que o kotlinx.coroutines
#      carrega via ServiceLoader -> crash ao abrir o app.
#   c) `jarsigner` so produz assinatura v1 (JAR). Faltava o APK Signature
#      Scheme v2, obrigatorio na pratica nos aparelhos atuais.
#
# Quem faz o servico agora e o repack_apk.py (alinhamento + v1 + v2) e o
# verify_apk.py audita o resultado. Nao volte a usar `zip` + `jarsigner` puros.
#
# Requisitos: java (JRE 17+), openssl, python3, apktool_2.4.1.jar em tools/
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
JAVA_HOME="${JAVA_HOME:-$ROOT/tools/jre/jre}"
APKTOOL="$ROOT/tools/apktool-jar/bin/apktool_2.4.1.jar"
ORIG_APK="$ROOT/dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"
OUT="$ROOT/build/WAS-Bulk-Mod-v88.05.apk"
KS="$ROOT/build/sign/wasmod.keystore"
P12="$ROOT/build/sign/wasmod.p12"
CERT="$ROOT/build/sign/cert.pem"
KEY="$ROOT/build/sign/key.pem"
ALIAS="wasbulkmod"
PASS="wasbulkmod"

export JAVA_HOME
JAVA="$JAVA_HOME/bin/java"
KEYTOOL="$JAVA_HOME/bin/keytool"
JARSIGNER="$JAVA_HOME/bin/jarsigner"

echo "==> 1/6 copiando projeto (sem smali_classes2)"
rm -rf "$ROOT/build/src" "$ROOT/build/merge"
mkdir -p "$ROOT/build/sign"
cp -r "$ROOT/decoded" "$ROOT/build/src"
rm -rf "$ROOT/build/src/smali_classes2"

echo "==> 2/6 montando dex + resources (apktool)"
"$JAVA" -jar "$APKTOOL" b "$ROOT/build/src" -o "$ROOT/build/out.apk"

echo "==> 3/6 re injetando classes2.dex original (packer np/protect)"
mkdir -p "$ROOT/build/merge/orig"
( cd "$ROOT/build/merge/orig" && unzip -q -o "$ORIG_APK" classes2.dex )
unzip -q "$ROOT/build/out.apk" -d "$ROOT/build/merge/new"
cp "$ROOT/build/merge/orig/classes2.dex" "$ROOT/build/merge/new/"
rm -rf "$ROOT/build/merge/new/META-INF"      # so aqui; o repack restaura o que interessa
( cd "$ROOT/build/merge/new" && zip -q -r -X "$ROOT/build/unsigned.apk" . )

echo "==> 4/6 preparando keystore + chave em PEM (openssl)"
if [ ! -f "$KS" ]; then
  "$KEYTOOL" -genkeypair -v -keystore "$KS" -alias "$ALIAS" -keyalg RSA -keysize 2048 \
    -validity 10000 -storepass "$PASS" -keypass "$PASS" \
    -dname "CN=WAS Bulk Mod, OU=Mod, O=WAS Bulk Mod, L=Sao Paulo, ST=SP, C=BR" >/dev/null 2>&1
fi
rm -f "$P12" "$CERT" "$KEY"
"$KEYTOOL" -importkeystore -noprompt \
  -srckeystore "$KS" -srcstoretype JKS -srcstorepass "$PASS" -srcalias "$ALIAS" -srckeypass "$PASS" \
  -destkeystore "$P12" -deststoretype PKCS12 -deststorepass "$PASS" -destkeypass "$PASS" >/dev/null 2>&1
openssl pkcs12 -in "$P12" -passin "pass:$PASS" -nocerts -nodes -out "$KEY"  >/dev/null 2>&1
openssl pkcs12 -in "$P12" -passin "pass:$PASS" -clcerts -nokeys  -out "$CERT" >/dev/null 2>&1
openssl x509 -in "$CERT" -outform DER -out "$ROOT/build/sign/cert.der" >/dev/null 2>&1

echo "==> 5/6 alinhando + assinando v1 e v2 (repack_apk.py)"
python3 "$ROOT/repack_apk.py" "$ROOT/build/unsigned.apk" "$ORIG_APK" "$OUT" "$CERT" "$KEY"

echo "==> 6/6 auditando o resultado (verify_apk.py)"
python3 "$ROOT/verify_apk.py" "$OUT"

echo
echo "OK -> $OUT"
"$JARSIGNER" -verify "$OUT" >/dev/null 2>&1 && echo "assinatura v1 verificada (jarsigner -verify OK)"
echo
echo "package name : $(cd "$ROOT" && ./print_info.sh package 2>/dev/null || echo com.bulksender.mod.pro)"
echo "app label    : WAS Bulk Mod"
