#!/usr/bin/env python3
"""
restaura_res.py — Devolve res/ ao estado do APK original e reaplica apenas
as alteracoes MINIMAS e estritamente aditivas que o mod precisa.

Contexto: uma versao anterior do mod mexeu em resources de forma ampla
(substituicao em massa de @android:color/* por literais, remocao da paleta
m3_ref_palette_*, troca do parent do tema para DayNight, e remocao de 33
arquivos color-v31/ e values-v31/ usados pelo Android 12+). Isso fazia o app
travar na tela de splash.

Aqui a estrategia e: PARTIR DO ORIGINAL e somar so o necessario.
"""
import os, re, shutil, sys, filecmp

ORIG = "/tmp/dec_orig/res"
MOD  = "/home/user/WAS---BULK/decoded/res"

def rd(p): return open(p, encoding="utf-8").read()
def wr(p, s): open(p, "w", encoding="utf-8").write(s)

print("=" * 72)
print(" RESTAURACAO DE res/ a partir do APK original")
print("=" * 72)

# ---------------------------------------------------------------- 1) manter
# arquivos do mod que sao legitimos e devem ser preservados
MANTER = {
    "layout/activity_mod_settings.xml",
    "layout/activity_termux_connect.xml",
    "layout/notification_dark_view.xml",
    "layout/notification_light_view.xml",
    "xml/network_security_config.xml",
}
guardados = {}
for rel in MANTER:
    p = os.path.join(MOD, rel)
    if os.path.exists(p):
        guardados[rel] = rd(p)
print(f"[1] guardados {len(guardados)} arquivos legitimos do mod")

# ---------------------------------------------------------------- 2) limpar
# apagar TODO o res/ e copiar o do original
print("[2] substituindo res/ pelo res/ original...")
shutil.rmtree(MOD)
shutil.copytree(ORIG, MOD)

# ---------------------------------------------------------------- 3) devolver
for rel, txt in guardados.items():
    p = os.path.join(MOD, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    wr(p, txt)
print(f"[3] devolvidos {len(guardados)} arquivos do mod")

# ------------------------------------------------- 4) app_name (1 linha)
p = os.path.join(MOD, "values/strings.xml")
s = rd(p)
antes = s
s = s.replace('<string name="app_name">Bulk Sender for Marketing</string>',
              '<string name="app_name">WAS Bulk Mod</string>')
assert s != antes, "app_name nao encontrado!"
wr(p, s)
print("[4] values/strings.xml: app_name -> 'WAS Bulk Mod'")

# ------------------------------------------------- 5) cor nova (aditiva)
p = os.path.join(MOD, "values/colors.xml")
s = rd(p)
assert 'name="modLogBg"' not in s
s = s.replace("</resources>", '    <color name="modLogBg">#ffe8e8e8</color>\n</resources>')
wr(p, s)
print("[5] values/colors.xml: + modLogBg (aditivo, todas as demais cores preservadas)")

# ------------------------------------------------- 6) ids novos (aditivos)
NOVOS_IDS = ["pause", "resume", "progress", "stage"]
p = os.path.join(MOD, "values/ids.xml")
s = rd(p)
add = "".join(f'    <item type="id" name="{i}" />\n' for i in NOVOS_IDS
              if f'name="{i}"' not in s)
s = s.replace("</resources>", add + "</resources>")
wr(p, s)
print(f"[6] values/ids.xml: + {NOVOS_IDS}")

p = os.path.join(MOD, "values/public.xml")
s = rd(p)
# continuar a numeracao de ids a partir do maior id existente desse tipo
maior = max(int(m, 16) for m in re.findall(r'<public type="id" name="[^"]+" id="(0x[0-9a-f]+)"', s))
proximos = [i for i in NOVOS_IDS if not re.search(r'<public type="id" name="%s"' % i, s)]
add = ""
for n in proximos:
    maior += 1
    add += f'    <public type="id" name="{n}" id="0x{maior:08x}" />\n'
s = s.replace("</resources>", add + "</resources>")
wr(p, s)
print(f"[7] values/public.xml: + {proximos} (ids a partir de 0x{maior-len(proximos)+1:08x})")

# ---------------------------------------------------------------- 8) relatorio
print()
print("=" * 72)
print(" DIFERENCAS RESTANTES em relacao ao original")
print("=" * 72)
dif, novos, faltando = [], [], []
for root, dirs, files in os.walk(MOD):
    rel = os.path.relpath(root, MOD)
    for f in files:
        a = os.path.join(ORIG, rel, f); b = os.path.join(root, f)
        r = os.path.join(rel, f)
        if not os.path.exists(a): novos.append(r)
        elif not filecmp.cmp(a, b, shallow=False): dif.append(r)
for root, dirs, files in os.walk(ORIG):
    rel = os.path.relpath(root, ORIG)
    for f in files:
        b = os.path.join(MOD, rel, f)
        if not os.path.exists(b): faltando.append(os.path.join(rel, f))
print(f"  arquivos do ORIGINAL ainda faltando : {len(faltando)}  {faltando}")
print(f"  arquivos ALTERADOS                  : {len(dif)}")
for x in sorted(dif): print("     ~", x)
print(f"  arquivos NOVOS                      : {len(novos)}")
for x in sorted(novos): print("     +", x)
print()
print("OK")
