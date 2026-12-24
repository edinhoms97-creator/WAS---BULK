#!/usr/bin/env python3
"""
audit_native.py — auditoria das bibliotecas nativas (.so) do clone vs. original.

O clone nao deve alterar NENHUM codigo nativo: qualquer diff aqui seria
bloqueante. Compara nome + SHA-256 de cada lib/arm64-v8a|x86|... dos dois APKs.
"""
import hashlib, os, re, sys, zipfile

FINAL = sys.argv[1] if len(sys.argv) > 1 else "build/WAS-Bulk-Pro-v88.05.apk"
ORIG  = sys.argv[2] if len(sys.argv) > 2 else "dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"

def libs(apk):
    d = {}
    with zipfile.ZipFile(apk) as z:
        for n in z.namelist():
            if n.startswith("lib/") and n.endswith(".so"):
                d[n] = hashlib.sha256(z.read(n)).hexdigest()
    return d

print("=" * 76)
print(" AUDITORIA NATIVA  (.so: clone vs original)")
print("=" * 76)
a, b = libs(FINAL), libs(ORIG)
print(f" libs no original: {len(b)} | libs no clone: {len(a)}")

falhas = []
if set(a) != set(b):
    so = sorted(set(a) - set(b)); falt = sorted(set(b) - set(a))
    if so:   falhas.append(f"libs NOVAS no clone: {so}")
    if falt: falhas.append(f"libs FALTANDO no clone: {falt}")

dif = [n for n in sorted(set(a) & set(b)) if a[n] != b[n]]
if dif:
    falhas.append(f"libs MODIFICADAS: {dif}")

if falhas:
    for f in falhas: print("  [FALHA] " + f)
    print(" RESULTADO: FALHA BLOQUEANTE")
    sys.exit(1)

print(f"  [PASS] {len(a)} bibliotecas identicas byte a byte (SHA-256)")
for n in sorted(a)[:6]:
    print(f"         {n}  {a[n][:16]}...")
if len(a) > 6: print(f"         ... e mais {len(a)-6}")
print(" RESULTADO: SEM FALHAS BLOQUEANTES  ✔")
