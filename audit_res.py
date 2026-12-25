#!/usr/bin/env python3
"""
audit_res.py — audita os recursos COMPILADOS de um APK contra o APK original.

Foi exatamente essa checagem que faltava: o build do apktool passa mesmo com
recursos faltando, e o erro so aparece em runtime como
Resources.NotFoundException (tela de splash travada).
"""
import re, subprocess, sys, os, glob, shutil, tempfile

APK_FINAL = sys.argv[1] if len(sys.argv) > 1 else "build/WAS-Bulk-Pro-v88.05.apk"
APK_ORIG  = "dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"
JAVA = "./tools/jdk/jdk4py/java-runtime/bin/java"
APKTOOL = "./tools/apktool-jar/bin/apktool_2.4.1.jar"

def decodifica(apk, dest):
    if os.path.exists(dest): shutil.rmtree(dest)
    subprocess.run([JAVA, "-jar", APKTOOL, "d", "-f", "-s", "-o", dest, apk],
                   capture_output=True)
    return dest

def recursos(resdir):
    """tipo -> set de nomes definidos, varrendo todos os values* e dirs"""
    d = {}
    def add(t, n): d.setdefault(t, set()).add(n)
    DECL = re.compile(r'<(color|string|dimen|bool|integer|style|array|plurals)\b[^>]*\bname="([^"]+)"')
    ITEM = re.compile(r'<item\b[^>]*type="(\w+)"[^>]*name="([^"]+)"')
    for p in glob.glob(resdir + "/values*/*.xml") + glob.glob(resdir + "/color*/*.xml"):
        try: txt = open(p, encoding="utf-8").read()
        except Exception: continue
        for m in DECL.finditer(txt): add(m.group(1), m.group(2))
        for m in ITEM.finditer(txt): add(m.group(1), m.group(2))
    for p in glob.glob(resdir + "/*"):
        if not os.path.isdir(p): continue
        base = os.path.basename(p).split("-")[0]
        if base in ("drawable", "mipmap", "layout", "xml", "anim", "menu", "raw"):
            for f in glob.glob(p + "/*"):
                add(base, os.path.basename(f).split(".")[0])
    return d

print("=" * 76)
print(" AUDITORIA DE RECURSOS COMPILADOS  (APK final vs APK original)")
print("=" * 76)
tmp = tempfile.mkdtemp()
d_final = decodifica(APK_FINAL, tmp + "/final")
d_orig  = decodifica(APK_ORIG,  tmp + "/orig")
rf = recursos(d_final + "/res")
ro = recursos(d_orig + "/res")

print(f"\n{'tipo':<14}{'original':>10}{'final':>9}{'faltando':>11}{'novos':>8}")
print("-" * 76)
gravíssimo = []
for t in sorted(set(ro) | set(rf)):
    o = ro.get(t, set()); f = rf.get(t, set())
    falt = o - f
    novos = f - o
    marca = ""
    if falt:
        marca = "  <<< RECURSOS DO ORIGINAL AUSENTES"
        gravíssimo += [(t, n) for n in falt]
    print(f"{t:<14}{len(o):>10}{len(f):>9}{len(falt):>11}{len(novos):>8}{marca}")

print()
if gravíssimo:
    print(f">>> {len(gravíssimo)} RECURSOS DO ORIGINAL FALTANDO NO APK FINAL <<<")
    for t, n in gravíssimo[:40]:
        print(f"    {t}/{n}")
else:
    print("NENHUM recurso do original ausente no APK final")

# ---------------- recursos criticos que causavam o crash ----------------
print()
print("-" * 76)
print(" RECURSOS CRITICOS DO ANDROID 12+ (color-v31 / values-v31)")
print("-" * 76)
criticos = [n for n in ro.get("color", set()) if n.startswith("m3_ref_palette")]
fc = rf.get("color", set())
faltam = [c for c in criticos if c not in fc]
print(f"  m3_ref_palette_* no original: {len(criticos)} | no final: {len([c for c in criticos if c in fc])} | faltando: {len(faltam)}")
if faltam:
    print("  >>> FALTANDO:", faltam[:20])
else:
    print("  TODOS PRESENTES ✔  (era exatamente isso que causava o travamento)")

print()
print("-" * 76)
print(" TEMAS / heranca")
print("-" * 76)
for rot, dd in [("ORIGINAL", d_orig), ("FINAL", d_final)]:
    st = dd + "/res/values/styles.xml"
    s = open(st, encoding="utf-8").read()
    m = re.search(r'<style name="Theme\.WhatsAppBulkSender" parent="([^"]+)"', s)
    print(f"  {rot:<9} Theme.WhatsAppBulkSender parent = {m.group(1) if m else 'NAO ACHADO'}")
    sn = dd + "/res/values-night/styles.xml"
    if os.path.exists(sn):
        t = open(sn, encoding="utf-8").read()
        n = len(re.findall(r"<style\b", t))
        circ = re.findall(r'<style name="([^"]+)" parent="@style/\1"', t)
        print(f"  {rot:<9} values-night/styles.xml: {n} estilos | parent circular: {circ if circ else 'nenhum'}")

print()
print("-" * 76)
print(" IDs HARDCODED NO ModNotify/ModNativeUi vs resources.arsc COMPILADO")
print("-" * 76)
pub = open(d_final + "/res/values/public.xml", encoding="utf-8").read()
porid = {int(m.group(3), 16): (m.group(1), m.group(2))
         for m in re.finditer(r'<public type="(\w+)" name="([^"]+)" id="(0x[0-9a-f]+)"', pub)}
scripts = ["./decoded/smali/bulksenderwa/marketingviawa/wabulksender/mod/ModNotify.smali",
           "./decoded/smali/bulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi.smali"]
hard = sorted({int(x, 16) for s in scripts
               for x in re.findall(r'const [vp]\d+, (0x7f[0-9a-f]{6})', open(s).read())})
alvos = {"notification_light_view", "notification_dark_view", "progress", "stage",
         "pause", "resume", "stop", "ic_whatsapp_notification_icon",
         "btn_was_bulk"}
ok_ids = True
for h in hard:
    v = porid.get(h)
    bom = bool(v and v[1] in alvos)
    ok_ids &= bom
    print(f"  0x{h:08x} -> {v if v else 'NAO REGISTRADO'}   {'OK' if bom else '### CONFERIR ###'}")

print()
print("-" * 76)
print(" PACKAGE / LABEL")
print("-" * 76)
mf = open(d_final + "/AndroidManifest.xml", encoding="utf-8").read()
print("  package :", re.search(r'package="([^"]+)"', mf).group(1))
st = open(d_final + "/res/values/strings.xml", encoding="utf-8").read()
m = re.search(r'<string name="app_name">([^<]*)</string>', st)
print("  app_name:", m.group(1) if m else "?")

print()
print("=" * 76)
problemas = len(gravíssimo) + len(faltam) + (0 if ok_ids else 1)
print(" RESULTADO:", "AUDITORIA LIMPA" if problemas == 0 else f"{problemas} PROBLEMAS")
print("=" * 76)
sys.exit(0 if problemas == 0 else 1)
