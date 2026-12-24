#!/usr/bin/env python3
"""
diff_apk.py — lista de arquivos alterados: APK original vs. APK final.

Mostra entradas ADICIONADAS, REMOVIDAS e COM CONTEUDO DIFERENTE (por CRC/size),
ignorando apenas os arquivos de assinatura (que mudam por definicao).
Serve de prova anti-falso-positivo junto dos SHA-256.
"""
import sys, zipfile, re

FINAL = sys.argv[1] if len(sys.argv) > 1 else "build/WAS-Bulk-Pro-v88.05.apk"
ORIG  = sys.argv[2] if len(sys.argv) > 2 else "dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"

def is_sig(n):
    if not n.startswith("META-INF/"): return False
    r = n[len("META-INF/"):].upper()
    return (r in ("MANIFEST.MF",) or r.endswith((".SF", ".RSA", ".DSA", ".EC"))
            or r.startswith("SIG-"))

def table(apk):
    d = {}
    with zipfile.ZipFile(apk) as z:
        for i in z.infolist():
            d[i.filename] = (i.CRC, i.file_size)
    return d

def is_dir(n): return n.endswith("/")

o, f = table(ORIG), table(FINAL)
novos   = sorted(n for n in set(f) - set(o) if not is_dir(n))
remov   = sorted(n for n in set(o) - set(f) if not is_dir(n) and not is_sig(n))
sig_fora = sorted(n for n in (set(o) - set(f)) if not is_dir(n) and is_sig(n))
mudou   = sorted(n for n in set(o) & set(f)
                 if o[n] != f[n] and not is_sig(n))
sig_mud = sorted(n for n in set(o) & set(f) if o[n] != f[n] and is_sig(n))
dirs_novos = len([n for n in set(f) - set(o) if is_dir(n)])

print("=" * 76)
print(" DIFF DE ARQUIVOS  (original vs final)")
print("=" * 76)
print(f" original: {len(o)} entradas | final: {len(f)} entradas")
print(f"\n ADICIONADOS ({len(novos)}):")
for n in novos: print("   +", n)
print(f"\n REMOVIDOS ({len(remov)}):")
for n in remov: print("   -", n)
print(f"\n CONTEUDO ALTERADO ({len(mudou)}):")
for n in mudou: print("   ~", n)
print(f"\n (assinaturas, mudam por definicao: {len(sig_mud)} entradas META-INF)")

so_novos = [n for n in novos if not n.startswith(("META-INF/", "res/", "smali"))]
print(f"\n resumo: +{len(novos)} novos | -{len(remov)} removidos | ~{len(mudou)} alterados")
