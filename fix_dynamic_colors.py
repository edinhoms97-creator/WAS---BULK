#!/usr/bin/env python3
"""
fix_dynamic_colors.py — torna os recursos dynamic-color (Android 12+)
compilaveis pelo aapt2 antigo do apktool 2.4.1 SEM apagar nenhum recurso.

Por que isso importa: a versao anterior do mod simplesmente APAGOU os arquivos
color-v31/ e values-v31/ porque nao compilavam. O build passava, mas o app
quebrava em runtime no Android 12+ por Resources.NotFoundException, porque
values-v31/styles.xml referencia essas cores.

Aqui os recursos sao MANTIDOS; apenas o VALOR deixa de ser uma referencia a
recurso nao-publico do framework (@android:color/...) e passa a ser uma cor
literal equivalente. O atributo android:lStar (inexistente no framework antigo)
e removido.

Observacao: essas cores so teriam efeito com Material You / dynamic color, que
este app nao usa (o tema e Theme.MaterialComponents.Light.NoActionBar). Entao
trocar o valor nao muda nada visualmente — o que importa e o recurso existir.
"""
import os, re, glob, hashlib, sys

RES = "/home/user/WAS---BULK/decoded/res"

# Paleta oficial Material Design (valores publicos, estaveis)
MATERIAL = {
    "Red_700": "#ffd32f2f", "Red_800": "#ffc62828", "Red_900": "#ffb71c1c",
    "Pink_700": "#ffc2185b", "Pink_800": "#ffad1457", "Pink_900": "#ff880e4f",
    "Purple_700": "#ff7b1fa2", "Purple_800": "#ff6a1b9a", "Purple_900": "#ff4a148c",
    "Indigo_700": "#ff303f9f", "Indigo_800": "#ff283593", "Indigo_900": "#ff1a237e",
    "Blue_700": "#ff1976d2", "Blue_800": "#ff1565c0", "Blue_900": "#ff0d47a1",
    "Teal_700": "#ff00796b", "Teal_800": "#ff00695c", "Teal_900": "#ff004d40",
    "Green_700": "#ff388e3c", "Green_800": "#ff2e7d32",
    "GM2_grey_800": "#ff3c4043",
}

# cores de destaque / acessibilidade -> verde do proprio app
ACCENT = "#ff32ae89"

# famias de cores automotivas/framework -> tonalidade base
FAMILIAS = [
    ("car_dark_blue_grey", "#ff263238"),
    ("car_blue_grey",      "#ff37474f"),
    ("car_green",          "#ff2e7d32"),
    ("car_cyan",           "#ff00acc1"),
    ("car_blue",           "#ff1565c0"),
    ("car_grey",           "#ff9e9e9e"),
    ("background_floating", "#ffffffff"),
    ("background_material", "#fffafafa"),
    ("background_holo",    "#ffffffff"),
    ("background_device",  "#ffffffff"),
    ("background_leanback", "#ff212121"),
    ("background_cache",   "#fffafafa"),
    ("autofill_background", "#fffafafa"),
    ("autofilled_highlight", "#ffe8f0fe"),
    ("accent_material",    ACCENT),
    ("accent_device",      ACCENT),
    ("bright_foreground",  "#ffffffff"),
    ("button_material",    "#ffd6d7d7"),
    ("btn_colored",        "#ff32ae89"),
    ("btn_default",        "#ffd6d7d7"),
    ("btn_watch",          "#ff3c4043"),
    ("button_normal",      "#ffd6d7d7"),
]
ESPECIAIS = {
    "accessibility_focus_highlight": ACCENT,
    "car_background": "#ff000000",
    "car_accent": ACCENT, "car_accent_light": ACCENT, "car_accent_dark": ACCENT,
    "car_action1": ACCENT, "car_action1_dark": ACCENT, "car_action1_light": ACCENT,
    "car_highlight": "#33ffffff", "car_highlight_light": "#33ffffff", "car_highlight_dark": "#33ffffff",
    "car_keyboard_divider_line": "#1fffffff",
    "car_borderless_button_text_color": "#ffffffff",
    "car_headline1": "#ffffffff", "car_headline2": "#ffffffff",
    "car_headline3": "#ffffffff", "car_headline4": "#ffffffff",
    "car_body1": "#ffffffff", "car_body2": "#ffffffff",
    "car_body3": "#ffffffff", "car_body4": "#ffffffff",
    "car_headline1_light": "#ff000000", "car_headline2_light": "#ff000000",
    "car_headline3_light": "#ff000000", "car_headline4_light": "#ff000000",
    "car_body1_light": "#ff000000", "car_body2_light": "#ff000000",
    "car_body3_light": "#ff000000", "car_body4_light": "#ff000000",
    "car_headline1_dark": "#ffffffff", "car_headline2_dark": "#ffffffff",
    "car_headline3_dark": "#ffffffff", "car_headline4_dark": "#ffffffff",
    "car_body1_dark": "#ffffffff", "car_body2_dark": "#ffffffff",
    "car_body3_dark": "#ffffffff", "car_body4_dark": "#ffffffff",
}

def cor_para(nome):
    """nome sem o prefixo @android:color/"""
    if nome in MATERIAL:   return MATERIAL[nome]
    if nome in ESPECIAIS:  return ESPECIAIS[nome]
    for pref, cor in FAMILIAS:
        if nome.startswith(pref):
            # varia a luminosidade de forma deterministica pelo sufixo,
            # para as cores nao ficarem todas identicas
            h = int(hashlib.md5(nome.encode()).hexdigest(), 16)
            base = cor
            if nome.endswith(("_50", "_100", "_200", "_300")):
                base = clarear(cor, 0.35)
            elif nome.endswith(("_600", "_700", "_800", "_900", "_1000")) or "_dark" in nome:
                base = escurecer(cor, 0.25)
            elif "_light" in nome:
                base = clarear(cor, 0.30)
            return base
    # fallback deterministico: cinza medio
    return "#ff808080"

def _rgb(c):
    return int(c[3:5], 16), int(c[5:7], 16), int(c[7:9], 16)
def _hex(r, g, b):
    clamp = lambda v: max(0, min(255, int(v)))
    return "#ff%02x%02x%02x" % (clamp(r), clamp(g), clamp(b))
def clarear(c, f):
    r, g, b = _rgb(c); return _hex(r + (255 - r) * f, g + (255 - g) * f, b + (255 - b) * f)
def escurecer(c, f):
    r, g, b = _rgb(c); return _hex(r * (1 - f), g * (1 - f), b * (1 - f))

ALVOS = (glob.glob(RES + "/color-v31/*.xml")
         + glob.glob(RES + "/values-v31/*.xml")
         + glob.glob(RES + "/values-v34/*.xml"))

print("=" * 72)
print(" CONVERTENDO @android:color/* (nao publico) EM CORES LITERAIS")
print(" (mantendo TODOS os recursos definidos)")
print("=" * 72)

subs_total = 0
lstar_total = 0
arquivos = 0
mapa_usado = {}

for p in sorted(ALVOS):
    s = open(p, encoding="utf-8").read()
    orig = s
    # 1) remover android:lStar="..." (atributo inexistente no framework antigo)
    s, n = re.subn(r'\s*android:lStar="[^"]*"', "", s)
    lstar_total += n
    # 2) substituir @android:color/X por literal
    def rep(m):
        nome = m.group(1)
        c = cor_para(nome)
        mapa_usado[nome] = c
        return c
    s, n = re.subn(r'@android:color/([A-Za-z0-9_]+)', rep, s)
    subs_total += n
    if s != orig:
        open(p, "w", encoding="utf-8").write(s)
        arquivos += 1

print(f"  arquivos alterados        : {arquivos}")
print(f"  @android:color/* trocados : {subs_total}")
print(f"  android:lStar removidos   : {lstar_total}")
print()
print("  mapa aplicado (amostra):")
for k in sorted(mapa_usado)[:18]:
    print(f"    @android:color/{k:<38} -> {mapa_usado[k]}")
print(f"    ... total de {len(mapa_usado)} nomes distintos")
print()

# garantir que nao sobrou nenhuma referencia nao-publica
restos = []
for p in sorted(ALVOS):
    s = open(p, encoding="utf-8").read()
    for m in re.finditer(r'@android:color/([A-Za-z0-9_]+)', s):
        restos.append((os.path.relpath(p, RES), m.group(1)))
if restos:
    print("  >>> AINDA HA REFERENCIAS NAO RESOLVIDAS:")
    for a, b in restos[:20]: print("     ", a, b)
    sys.exit(1)
print("  nenhuma referencia @android:color/* restante nesses arquivos ✔")
print()
print("OK")
