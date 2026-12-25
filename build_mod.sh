#!/usr/bin/env bash
# =============================================================================
# WAS Bulk Pro — clone paralelo do Bulk Sender for Marketing v88.05
# Rebuild + alinhamento + assinatura propria (v1 + v2) a partir de decoded/.
#
# Pipeline:
#   1) copia decoded/ (sem smali_classes2) para build/src
#   2) apktool 2.4.1 remonta dex + resources -> build/out.apk
#   3) re injeta classes2.dex ORIGINAL (dex do packer np/protect, que nao
#      precisa ser reescrito: nenhuma classe do mod mora la)
#   4) gera chave propria (openssl) se nao existir — assinatura NOVA,
#      que NAO herda dados do app original
#   5) repack_apk.py: resources.arsc STORED + alinhamento 4/4096 +
#      restaura META-INF/services/* do original + assina v1 (JAR) e v2
#   6) verify_apk.py audita o resultado
#
# Requisitos: python3, openssl, java (tools/jdk), apktool (tools/apktool-jar)
# =============================================================================
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

JAVA_HOME="${JAVA_HOME:-$ROOT/tools/jdk/jdk4py/java-runtime}"
APKTOOL="$ROOT/tools/apktool-jar/bin/apktool_2.4.1.jar"
ORIG_APK="$ROOT/dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"
OUT="$ROOT/build/WAS-Bulk-Pro-v88.05.apk"
SIGN="$ROOT/build/sign"
CERT="$SIGN/cert.pem"
KEY="$SIGN/key.pem"

export JAVA_HOME
JAVA="$JAVA_HOME/bin/java"

[ -x "$JAVA" ] || { echo "ERRO: java nao encontrado em $JAVA"; exit 1; }
[ -f "$APKTOOL" ] || { echo "ERRO: apktool nao encontrado em $APKTOOL"; exit 1; }
[ -f "$ORIG_APK" ] || { echo "ERRO: APK original nao encontrado em $ORIG_APK"; exit 1; }

mkdir -p "$SIGN"

echo "==> 0/6 correcoes idempotentes de resources (apktool 2.4.1)"
python3 "$ROOT/fix_res_build.py"

echo "==> 1/6 preparando projeto (sem smali_classes2)"
rm -rf "$ROOT/build/src" "$ROOT/build/merge"
cp -r "$ROOT/decoded" "$ROOT/build/src"
rm -rf "$ROOT/build/src/smali_classes2"

echo "==> 2/6 montando dex + resources (apktool 2.4.1)"
"$JAVA" -Xmx2g -jar "$APKTOOL" b "$ROOT/build/src" -o "$ROOT/build/out.apk"

echo "==> 3/6 re injetando classes2.dex original (packer np/protect)"
mkdir -p "$ROOT/build/merge/orig" "$ROOT/build/merge/new"
( cd "$ROOT/build/merge/orig" && unzip -q -o "$ORIG_APK" classes2.dex )
unzip -q -o "$ROOT/build/out.apk" -d "$ROOT/build/merge/new"
cp "$ROOT/build/merge/orig/classes2.dex" "$ROOT/build/merge/new/"
rm -f "$ROOT/build/merge/new/"*.apk 2>/dev/null || true
( cd "$ROOT/build/merge/new" && rm -rf META-INF && zip -q -r -X "$ROOT/build/unsigned.apk" . )

echo "==> 4/6 chave propria (openssl) — assinatura nova do clone"
if [ ! -f "$CERT" ] || [ ! -f "$KEY" ]; then
  openssl req -x509 -newkey rsa:2048 -sha256 -days 10000 -nodes \
    -keyout "$KEY" -out "$CERT" \
    -subj "/CN=WAS Bulk Pro/O=WAS Bulk Pro/L=Sao Paulo/ST=SP/C=BR" 2>/dev/null
  openssl pkcs12 -export -inkey "$KEY" -in "$CERT" \
    -out "$SIGN/wasbulkpro.p12" -passout pass:wasbulkpro 2>/dev/null || true
fi

echo "==> 5/6 alinhando + assinando v1 e v2 (repack_apk.py)"
python3 "$ROOT/repack_apk.py" "$ROOT/build/unsigned.apk" "$ORIG_APK" "$OUT" "$CERT" "$KEY"

echo "==> 6/6 auditando o resultado (verify_apk.py)"
python3 "$ROOT/verify_apk.py" "$OUT"

echo
echo "OK -> $OUT"
echo "tamanho : $(stat -c %s "$OUT") bytes"
echo "sha256  : $(sha256sum "$OUT" | cut -d' ' -f1)"
echo "package : $(./print_info.sh package)"
echo "label   : $(./print_info.sh label)"
