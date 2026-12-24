#!/usr/bin/env python3
"""
check_res.py — valida que toda referencia @tipo/nome usada nos XMLs
existe de fato nos recursos definidos. Foi a ausencia dessa checagem
que deixou o APK quebrar em runtime (o apktool NAO valida isso no build).
"""
import os, re, sys, glob

RES = "/home/user/WAS---BULK/decoded/res"

# ---------- coletar todos os recursos DEFINIDOS ----------
definidos = {}          # tipo -> set(nomes)
def add(t, n):
    definidos.setdefault(t, set()).add(n)

DECL = re.compile(r'<(color|string|dimen|bool|integer|style|array|plurals|item)\b[^>]*\bname="([^"]+)"')
ITEMTYPE = re.compile(r'<item\b[^>]*type="(\w+)"[^>]*name="([^"]+)"')
PUB = re.compile(r'<public\b[^>]*type="(\w+)"[^>]*name="([^"]+)"')

for p in glob.glob(RES + "/values*/*.xml"):
    txt = open(p, encoding="utf-8").read()
    for m in DECL.finditer(txt):
        tag, nome = m.group(1), m.group(2)
        if tag == "item": continue
        add("style" if tag == "style" else tag, nome.split(".")[-1] if False else nome)
    for m in ITEMTYPE.finditer(txt):
        add(m.group(1), m.group(2))
    for m in PUB.finditer(txt):
        add(m.group(1), m.group(2))

for d in glob.glob(RES + "/*"):
    if not os.path.isdir(d): continue
    base = os.path.basename(d).split("-")[0]
    if base in ("drawable", "mipmap", "layout", "anim", "animator", "xml", "menu", "color", "raw", "font", "interpolator", "transition"):
        for f in glob.glob(d + "/*"):
            add(base, os.path.basename(f).split(".")[0])

# nomes de style pai tambem contam (heranca implicita: Theme.A.B define Theme.A)
for nome in list(definidos.get("style", [])):
    partes = nome.split(".")
    for i in range(1, len(partes)):
        definidos["style"].add(".".join(partes[:i]))

REF = re.compile(r'@(android:)?(\+)/?(\w+)/([A-Za-z0-9_.]+)')
REF2 = re.compile(r'"@(\w+)/([A-Za-z0-9_.]+)"')

ANDROID_OK = re.compile(r'^(android:)')
falhas = []
total = 0

for p in glob.glob(RES + "/**/*.xml", recursive=True):
    rel = os.path.relpath(p, RES)
    txt = open(p, encoding="utf-8").read()
    refs = set()
    for m in REF.finditer(txt):
        if m.group(1): continue          # @android:... -> do sistema, ok
        if m.group(2): continue          # @+id/x -> esta criando, ok
        refs.add((m.group(3), m.group(4)))
    for m in REF2.finditer(txt):
        refs.add((m.group(1), m.group(2)))
    for tipo, nome in refs:
        if tipo in ("null", "empty"): continue
        total += 1
        if nome not in definidos.get(tipo, set()):
            # estilos podem herdar por ponto
            if tipo == "style":
                partes = nome.split(".")
                if any(".".join(partes[:i]) in definidos.get("style", set()) for i in range(len(partes), 0, -1)):
                    continue
            falhas.append((rel, tipo, nome))

print("=" * 74)
print(" VALIDACAO DE REFERENCIAS DE RECURSO")
print("=" * 74)
print(f"  referencias verificadas: {total}")
print(f"  tipos definidos: { {k: len(v) for k, v in sorted(definidos.items())} }")
print()
if falhas:
    print(f"  >>> {len(falhas)} REFERENCIAS QUEBRADAS <<<")
    vistos = set()
    for rel, tipo, nome in falhas:
        k = (tipo, nome)
        if k in vistos: continue
        vistos.add(k)
        print(f"     {tipo}/{nome}   (usado em {rel})")
    sys.exit(1)
else:
    print("  NENHUMA REFERENCIA QUEBRADA")
    sys.exit(0)
