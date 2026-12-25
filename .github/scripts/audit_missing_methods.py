#!/usr/bin/env python3
"""Auditoria estatica: todo invoke-* de classes do app/mod deve resolver para um metodo existente
no dex (seguindo a cadeia de superclasses). Pega o caso R8: metodo removido do APK -> NoSuchMethodError."""
import re, sys, glob, os
root = sys.argv[1]
roots = glob.glob(os.path.join(root, "smali*"))
idx = {}
for d in roots:
    for f in glob.glob(os.path.join(d, "**", "*.smali"), recursive=True):
        t = open(f, encoding="utf-8", errors="ignore").read()
        m = re.search(r"^\.class[^\n]* (L[^;]+;)", t, re.M)
        if not m:
            continue
        sup = re.search(r"^\.super (L[^;]+;)", t, re.M)
        ms = set(re.findall(r"^\.method[^\n]* (\w+)(\([^)]*\)\S+)", t, re.M))
        idx[m.group(1)] = (ms, sup.group(1) if sup else None)

def resolve(cls, name, desc):
    c, n = cls, 0
    while c and c in idx and n < 40:
        if (name, desc) in idx[c][0]:
            return True
        c = idx[c][1]; n += 1
    return cls not in idx  # classe de framework/lib fora do dex: nao auditada aqui

pat = re.compile(r"invoke-(?:static|virtual|direct|interface|super)(?:/range)? \{[^}]*\}, (L[^;]+;)->(\w+)(\([^)]*\)\S+)")
targets = set()
for d in roots:
    for f in glob.glob(os.path.join(d, "bulksenderwa", "marketingviawa", "wabulksender", "**", "*.smali"), recursive=True):
        for m in pat.finditer(open(f, encoding="utf-8", errors="ignore").read()):
            targets.add((m.group(1), m.group(2), m.group(3), os.path.relpath(f, root)))
missing = [t for t in sorted(targets) if t[0] in idx and not resolve(*t[:3])]
print(f"alvos internos checados: {len(targets)} | faltando no dex: {len(missing)}")
for t in missing:
    print("  FALTA", t)
sys.exit(1 if missing else 0)
