#!/usr/bin/env bash
# Imprime informacoes do APK gerado. Uso: ./print_info.sh [package|label]
ROOT="$(cd "$(dirname "$0")" && pwd)"
export JAVA_HOME="${JAVA_HOME:-$ROOT/tools/jdk/jdk4py/java-runtime}"
APKTOOL="$ROOT/tools/apktool-jar/bin/apktool_2.4.1.jar"
APK="$ROOT/build/WAS-Bulk-Pro-v88.05.apk"
T=$(mktemp -d)
"$JAVA_HOME/bin/java" -jar "$APKTOOL" d -f -s -o "$T" "$APK" >/dev/null 2>&1
case "${1:-all}" in
  package) grep -o 'package="[^"]*"' "$T/AndroidManifest.xml" | head -1 | sed 's/package="//;s/"//' ;;
  label)   grep -o 'name="app_name">[^<]*' "$T/res/values/strings.xml" | sed 's/.*>//' ;;
  all)
    echo "package : $(grep -o 'package="[^"]*"' "$T/AndroidManifest.xml" | head -1 | sed 's/package="//;s/"//')"
    echo "label   : $(grep -o 'name="app_name">[^<]*' "$T/res/values/strings.xml" | sed 's/.*>//')"
    grep -o 'android:authorities="[^"]*"' "$T/AndroidManifest.xml" | sed 's/.*="//;s/"//' | sed 's/^/authority: /'
    ;;
esac
rm -rf "$T"
