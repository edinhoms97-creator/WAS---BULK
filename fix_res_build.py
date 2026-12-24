#!/usr/bin/env python3
"""
fix_res_build.py — correcoes IDEMPOTENTES de resources para o apktool 2.4.1.

Roda como passo 0 do build_mod.sh. Duas correcoes, ambas seguras e repetiveis:

  1) values-hdpi/styles.xml: remove itens <item> duplicados dentro do mesmo
     <style> (o aapt2 recusa "Resource entry ... already has bag item").

  2) cores dynamic-color (Android 12+): em color-v31/, values-v31/ e
     values-v34/, troca @android:color/* (nao-publico no framework antigo
     embutido no apktool 2.4.1) por literais equivalentes e remove o atributo
     android:lStar (inexistente no framework 1). OS ARQUIVOS SAO MANTIDOS —
     apaga-los faz o app travar na splash com Resources.NotFoundException no
     Android 12+ (foram 156 recursos m3_ref_palette_* / m3_dynamic_*).
     O app nao usa dynamic color de verdade (tema MaterialComponents.Light),
     entao o valor literal nao muda nada visualmente.

Idempotente: rodar de novo nao altera nada (nao ha mais duplicatas nem
referencias @android:color nos alvos).
"""
import glob, hashlib, os, re, sys

RES = os.path.join(os.path.dirname(os.path.abspath(__file__)), "decoded", "res")

# ----------------------------------------------------------------- 1) dedup
p = os.path.join(RES, "values-hdpi", "styles.xml")
if os.path.exists(p):
    s = open(p, encoding="utf-8").read()
    visto, out = set(), []
    n_antes = sum(1 for l in s.splitlines() if re.search(r'<item name="', l))
    for line in s.splitlines(keepends=True):
        m = re.search(r'<item name="([^"]+)">', line)
        if m:
            if m.group(1) in visto:
                continue
            visto.add(m.group(1))
        out.append(line)
    novo = "".join(out)
    n_depois = sum(1 for l in novo.splitlines() if re.search(r'<item name="', l))
    if novo != s:
        open(p, "w", encoding="utf-8").write(novo)
    print(f"[fix_res] values-hdpi/styles.xml: {n_antes} -> {n_depois} itens de estilo")
else:
    print("[fix_res] values-hdpi/styles.xml ausente (ok)")

# --------------------------------------------------- 2) dynamic colors v31+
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
ACCENT = "#ff32ae89"
FAMILIAS = [
    ("car_dark_blue_grey", "#ff263238"), ("car_blue_grey", "#ff37474f"),
    ("car_green", "#ff2e7d32"), ("car_cyan", "#ff00acc1"),
    ("car_blue", "#ff1565c0"), ("car_grey", "#ff9e9e9e"),
    ("background_floating", "#ffffffff"), ("background_material", "#fffafafa"),
    ("background_holo", "#ffffffff"), ("background_device", "#ffffffff"),
    ("background_leanback", "#ff212121"), ("background_cache", "#fffafafa"),
    ("autofill_background", "#fffafafa"), ("autofilled_highlight", "#ffe8f0fe"),
    ("accent_material", ACCENT), ("accent_device", ACCENT),
    ("bright_foreground", "#ffffffff"), ("button_material", "#ffd6d7d7"),
    ("btn_colored", ACCENT), ("btn_default", "#ffd6d7d7"),
    ("btn_watch", "#ff3c4043"), ("button_normal", "#ffd6d7d7"),
]
ESPECIAIS = {
    "accessibility_focus_highlight": ACCENT, "car_background": "#ff000000",
    "car_accent": ACCENT, "car_accent_light": ACCENT, "car_accent_dark": ACCENT,
    "car_action1": ACCENT, "car_action1_dark": ACCENT, "car_action1_light": ACCENT,
    "car_highlight": "#33ffffff", "car_highlight_light": "#33ffffff",
    "car_highlight_dark": "#33ffffff", "car_keyboard_divider_line": "#1fffffff",
    "car_borderless_button_text_color": "#ffffffff",
}
def _rgb(c): return int(c[3:5], 16), int(c[5:7], 16), int(c[7:9], 16)
def _hex(r, g, b):
    cl = lambda v: max(0, min(255, int(v)))
    return "#ff%02x%02x%02x" % (cl(r), cl(g), cl(b))
def clarear(c, f):
    r, g, b = _rgb(c); return _hex(r + (255 - r) * f, g + (255 - g) * f, b + (255 - b) * f)
def escurecer(c, f):
    r, g, b = _rgb(c); return _hex(r * (1 - f), g * (1 - f), b * (1 - f))
def cor_para(nome):
    if nome in MATERIAL: return MATERIAL[nome]
    if nome in ESPECIAIS: return ESPECIAIS[nome]
    for pref, cor in FAMILIAS:
        if nome.startswith(pref):
            base = cor
            if nome.endswith(("_50", "_100", "_200", "_300")):
                base = clarear(cor, 0.35)
            elif nome.endswith(("_600", "_700", "_800", "_900", "_1000")) or "_dark" in nome:
                base = escurecer(cor, 0.25)
            elif "_light" in nome:
                base = clarear(cor, 0.30)
            return base
    return "#ff808080"

alvos = (glob.glob(os.path.join(RES, "color-v31", "*.xml"))
         + glob.glob(os.path.join(RES, "values-v31", "*.xml"))
         + glob.glob(os.path.join(RES, "values-v34", "*.xml")))
subs = lstar = arqs = 0
for p in sorted(alvos):
    s = open(p, encoding="utf-8").read()
    orig = s
    s, n = re.subn(r'\s*android:lStar="[^"]*"', "", s); lstar += n
    s, n = re.subn(r'@android:color/([A-Za-z0-9_]+)', lambda m: cor_para(m.group(1)), s)
    subs += n
    if s != orig:
        open(p, "w", encoding="utf-8").write(s)
        arqs += 1
restos = sum(1 for p in alvos
             if re.search(r'@android:color/', open(p, encoding="utf-8").read()))
print(f"[fix_res] dynamic-colors: {arqs} arquivos, {subs} refs @android:color convertidas, "
      f"{lstar} lStar removidos, {restos} restantes")
if restos:
    sys.exit(1)
print("[fix_res] OK (idempotente)")
