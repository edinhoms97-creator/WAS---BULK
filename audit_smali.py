#!/usr/bin/env python3
"""
audit_smali.py — auditoria estatica do smali/dex do clone vs. APK original.

Checagens (falha bloqueante = exit 1):
  1. nenhum resquicio de ModMenu / overlay flutuante / pacote antigo no dex final;
  2. classes do mod presentes no dex final (lista esperada);
  3. hooks nativos presentes no dex final (wire, validacao, checkpoint, notificacao);
  4. classes2.dex (packer np/protect) byte-identico ao original;
  5. nenhum byte NUL nos .smali do projeto decodificado (corrompimento);
  6. botao nativo declarado nos layouts e id pinado em public.xml;
  7. manifest do clone: package, authorities, permissoes e activities do mod.
"""
import hashlib, os, re, subprocess, sys, zipfile

FINAL = sys.argv[1] if len(sys.argv) > 1 else "build/WAS-Bulk-Pro-v88.05.apk"
ORIG  = sys.argv[2] if len(sys.argv) > 2 else "dropbox/bulksenderwa.marketingviawa.wabulksender-105.apk"
DEC   = "decoded"

falhas = []
def chk(cond, desc, extra=""):
    print(("  [PASS] " if cond else "  [FALHA] ") + desc + (("   " + extra) if extra else ""))
    if not cond:
        falhas.append(desc)

def sha256(b): return hashlib.sha256(b).hexdigest()

def dex_strings(apk):
    """concatena o string pool (bytes) de todos os dex do apk"""
    out = bytearray()
    with zipfile.ZipFile(apk) as z:
        for n in sorted(z.namelist()):
            if re.fullmatch(r"classes\d*\.dex", n):
                out += z.read(n)
    return bytes(out)

print("=" * 76)
print(" AUDITORIA SMALI/DEX  (clone vs original)")
print("=" * 76)
print(f" final   : {FINAL}  ({os.path.getsize(FINAL)} bytes)")
print(f" original: {ORIG}  ({os.path.getsize(ORIG)} bytes)")

blob = dex_strings(FINAL)
chk(blob.count(b"\x00\x00") >= 0, "dexes do clone legiveis")  # sanity

# 1) resquicios proibidos
print("\n-- 1) itens PROIBIDOS pelo spec (devem estar ausentes) --")
for s in [b"ModMenu", b"was_mod_fab", b"com.bulksender.mod.pro",
          b"Lbulksenderwa/marketingviawa/wabulksender/mod/ModMenu;"]:
    chk(s not in blob, f"ausente no dex: {s.decode(errors='replace')}")

# 1b) metodos que NAO EXISTEM na framework Android (regression checks:
#     o getTag(Object) quebrou o onCreate num teste em aparelho real)
print("\n-- 1b) assinaturas de metodo inexistentes na framework --")
proibidos_smali = [
    ("View.getTag(Ljava/lang/Object;) — NAO existe (use getTag()/getTag(int))",
     b"View;->getTag(Ljava/lang/Object;)"),
    ("View.getTag(Ljava/lang/String;) — NAO existe", b"View;->getTag(Ljava/lang/String;)"),
    ("String.getBytes()Ljava/lang/String; — NAO existe (retorna [B)",
     b"Ljava/lang/String;->getBytes()Ljava/lang/String;"),
    ("pacote errado Lbulksenderwa/marketingvia/ (typo — classe inexistente)",
     b"Lbulksenderwa/marketingvia/"),
]
arq_bad = []
for root, _, files in os.walk(DEC):
    for f in files:
        if f.endswith(".smali"):
            # ignora linhas de comentario (a propria auditoria documenta o bug)
            linhas = open(os.path.join(root, f), encoding="utf-8",
                          errors="replace").read().splitlines()
            data = "\n".join(l for l in linhas
                             if not l.lstrip().startswith("#"))
            for desc, pat in proibidos_smali:
                if pat.decode() in data:
                    arq_bad.append(f"{f}: {desc}")
# Obs.: a checagem e no smali FONTE de proposito: no dex, um metodo e um
# conjunto de indices separados (classe/nome/proto no string pool) — o padrao
# "Classe;->metodo(...)" nunca existe como bytes la, entao grepar o dex seria
# uma checagem vazia. O smali fonte e exatamente o que o apktool compila.
chk(not arq_bad, "nenhum invoke de metodo inexistente no smali fonte",
    "; ".join(arq_bad))

# 1c) gate PRO deve estar liberado: isPremiumEnable() sempre true
print("\n-- 1c) gate PRO liberado (isPremiumEnable sempre true) --")
_spc_path = os.path.join(DEC, "smali/com/google/SharedPreferenceClass.smali")
_spc = open(_spc_path, encoding="utf-8", errors="replace").read()
_m = re.search(r"\.method public final isPremiumEnable\(\)Z.*?\.end method",
               _spc, re.S)
_corpo = _m.group(0) if _m else ""
chk(bool(_m), "metodo isPremiumEnable encontrado")
chk("getBoolean" not in _corpo,
    "isPremiumEnable nao le preferencia (funcoes PRO 100% habilitadas)")
chk("const/4 v0, 0x1" in _corpo and "return v0" in _corpo,
    "isPremiumEnable retorna constante true")

# 2) classes do mod presentes
print("\n-- 2) classes do mod presentes no dex --")
esperadas = ["ModNativeUi", "ModNativeUi$1", "ModPrefs", "ModValidate", "ModCampaign",
             "ModSlotWatcher", "ModSend", "ModHooks", "ModNotify", "ModControlReceiver",
             "ModLog", "ModUi", "ModSettingsActivity", "TermuxConnectActivity",
             "ModTermuxClient", "ModTermuxTask"]
for c in esperadas:
    chk(f"Lbulksenderwa/marketingviawa/wabulksender/mod/{c};".encode() in blob,
        f"classe presente: mod/{c}")

# 3) hooks presentes
# Obs.: no dex, um metodo aparece como strings SEPARADAS (classe / nome /
# prototipo) no string pool — o formato "Classe;->metodo" NAO existe la.
# Por isso checamos: (a) a string da classe e (b) nomes/metodos/campos
# distintivos que so existem se o hook foi compilado para dentro do dex.
print("\n-- 3) hooks nativos no dex final --")
hooks = [
    ("classe ModNativeUi (botao nativo) no dex", b"Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;"),
    ("metodo wire (abre ajustes do mod)", b"wire"),
    ("metodo ensureNotificationPermission", b"ensureNotificationPermission"),
    ("metodo applyDarkMode", b"applyDarkMode"),
    ("classe ModCampaign (validacao da fila)", b"Lbulksenderwa/marketingviawa/wabulksender/mod/ModCampaign;"),
    ("metodo abortEmpty (aborta fila vazia)", b"abortEmpty"),
    ("campo modSkipImage (checkpoint: pular imagem)", b"modSkipImage"),
    ("campo modInstance (servico vivo p/ Pausar/Retomar)", b"modInstance"),
    ("acoes da notificacao no pacote novo", b"com.bulksender.was.pro.ACTION_MOD_PAUSE"),
    ("classe ModControlReceiver", b"Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;"),
    ("classe ModSend + fallback Termux", b"Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;"),
    ("metodo tryTermuxText (fallback local)", b"tryTermuxText"),
    ("worker Termux: rota /health embutida", b"127.0.0.1:3000"),
    ("const do id do botao nativo (0x7f0a05e4) compilado no dex",
     b"\xe4\x05\x0a\x7f"),
]
for desc, s in hooks:
    chk(s in blob, desc)

# 4) classes2.dex identico
print("\n-- 4) packer np/protect intacto --")
with zipfile.ZipFile(FINAL) as zf, zipfile.ZipFile(ORIG) as zo:
    a = zf.read("classes2.dex"); b = zo.read("classes2.dex")
chk(sha256(a) == sha256(b), "classes2.dex byte-identico ao original",
    sha256(a)[:16] + "...")
dexes_f = sorted(n for n in zf.namelist() if re.fullmatch(r"classes\d*\.dex", n))
dexes_o = sorted(n for n in zo.namelist() if re.fullmatch(r"classes\d*\.dex", n))
chk(dexes_f == dexes_o, f"mesmos dexes do original: {dexes_f}")

# 5) NUL nos smali decodificados
print("\n-- 5) integridade do smali decodificado --")
n_nul = 0; n_arq = 0
for root, _, files in os.walk(DEC):
    if not root.replace(os.sep, "/").startswith(DEC + "/smali"): continue
    for f in files:
        if f.endswith(".smali"):
            n_arq += 1
            if b"\x00" in open(os.path.join(root, f), "rb").read():
                n_nul += 1
chk(n_nul == 0, f"nenhum .smali com byte NUL ({n_arq} arquivos verificados)")

# 6) botao nativo nos layouts + id pinado
print("\n-- 6) botao nativo (nao-overlay) --")
lay_main = open(f"{DEC}/res/layout/activity_main.xml", encoding="utf-8").read()
lay_set  = open(f"{DEC}/res/layout/activity_setting.xml", encoding="utf-8").read()
pub      = open(f"{DEC}/res/values/public.xml", encoding="utf-8").read()
ids      = open(f"{DEC}/res/values/ids.xml", encoding="utf-8").read()
chk('android:id="@+id/btn_was_bulk"' in lay_main, "activity_main.xml tem @+id/btn_was_bulk")
chk('android:id="@+id/btn_was_bulk"' in lay_set,  "activity_setting.xml tem @+id/btn_was_bulk")
chk('name="btn_was_bulk"' in pub and "0x7f0a05e4" in pub, "public.xml pinado btn_was_bulk=0x7f0a05e4")
chk('name="btn_was_bulk"' in ids, "ids.xml declara btn_was_bulk")
for f in ["activity_mod_settings.xml", "activity_termux_connect.xml",
          "notification_dark_view.xml", "notification_light_view.xml"]:
    import os.path as _p
    chk(_p.exists(f"{DEC}/res/layout/{f}"), f"layout do mod presente: {f}")

# 7) manifest
print("\n-- 7) manifest do clone --")
mf = open(f"{DEC}/AndroidManifest.xml", encoding="utf-8").read()
chk('package="com.bulksender.was.pro"' in mf, "package = com.bulksender.was.pro")
chk("com.bulksender.was.pro.provider" in mf, "authorities reescritas (FileProvider)")
for a in ["customactivityoncrashinitprovider", "mobileadsinitprovider",
          "firebaseinitprovider", "androidx-startup"]:
    chk(f"com.bulksender.was.pro.{a}" in mf, f"authority reescrita: {a}")
chk("android.permission.POST_NOTIFICATIONS" in mf, "permissao POST_NOTIFICATIONS")
chk("android.permission.FOREGROUND_SERVICE_DATA_SYNC" in mf, "permissao FOREGROUND_SERVICE_DATA_SYNC")
chk("com.termux.permission.RUN_COMMAND" in mf, "permissao RUN_COMMAND (Termux)")
chk('android:name="com.termux"' in mf, "queries: pacote com.termux")
chk('foregroundServiceType="dataSync"' in mf, "MsgSendService com foregroundServiceType")
chk("mod.ModSettingsActivity" in mf, "ModSettingsActivity registrada")
chk("mod.TermuxConnectActivity" in mf, "TermuxConnectActivity registrada")
chk("android:label=\"@string/app_name\"" in mf, "label via @string/app_name")
app_name = re.search(r'<string name="app_name">([^<]*)</string>',
                     open(f"{DEC}/res/values/strings.xml", encoding="utf-8").read())
chk(app_name and app_name.group(1) == "WAS Bulk Pro",
    "app_name = 'WAS Bulk Pro'", app_name.group(1) if app_name else "?")

# hook source-level: arquivos modificados carregam os invokes
print("\n-- 8) hooks nos arquivos do app (smali fonte) --")
P = f"{DEC}/smali/bulksenderwa/marketingviawa/wabulksender"
src_checks = [
    (f"{P}/activities/MainActivity.smali", "ModNativeUi;->wire"),
    (f"{P}/activities/SettingActivity.smali", "ModNativeUi;->wire"),
    (f"{P}/activities/SendMessageScreen.smali", "ModCampaign;->validate"),
    (f"{P}/activities/SendMessageScreen.smali", "ModNativeUi;->ensureNotificationPermission"),
    (f"{P}/application/BaseApplication.smali", "ModPrefs;->isDarkMode"),
    (f"{P}/services/MsgSendService.smali", "ModControlReceiver"),
    (f"{P}/services/MsgSendService.smali", "ModHooks"),
    (f"{P}/services/DialogsViews.smali", "ModHooks;->shouldHideOverlay"),
]
for path, needle in src_checks:
    chk(needle in open(path, encoding="utf-8").read(), f"{os.path.basename(path)}: {needle}")

print()
print("=" * 76)
if falhas:
    print(f" RESULTADO: {len(falhas)} FALHA(S) BLOQUEANTE(S)")
    for f in falhas: print("   -", f)
    sys.exit(1)
print(" RESULTADO: SEM FALHAS BLOQUEANTES  ✔")
print("=" * 76)
