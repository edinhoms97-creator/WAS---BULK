#!/usr/bin/env python3
"""
Substitui chamadas do mod a APIs de bibliotecas (AppCompat / NotificationCompat /
NotificationManagerCompat) que o R8 removeu do APK original, por equivalentes do
framework Android (não encolhido pelo R8).

Uso: fix_r8_stripped_apis.py <raiz_decodificada>   (ex.: decoded)
Idempotente: cada passo só roda se a chamada antiga ainda existir.
Cada substituição tem contagem esperada (assert); se o texto mudar, falha alto.
"""
import re
import sys
import pathlib

ROOT = pathlib.Path(sys.argv[1])
S = ROOT / "smali" / "bulksenderwa" / "marketingviawa" / "wabulksender"
MODNOTIFY = "Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;"

APPLY_DARK_MODE = """.method public static applyDarkMode(Landroid/content/Context;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    # Modo escuro por aplicativo via framework: UiModeManager.setApplicationNightMode (API 31+).
    # AppCompatDelegate.setDefaultNightMode NAO existe no APK (R8 removeu no shrink).
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :light
    const/4 v0, 0x2
    goto :set
    :light
    const/4 v0, 0x1
    :set
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 0x1f
    if-lt v1, v2, :done
    const-string v1, "uimode"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/UiModeManager;
    if-eqz v1, :done
    invoke-virtual {v1, v0}, Landroid/app/UiModeManager;->setApplicationNightMode(I)V
    :done
    return-void
.end method
"""

HELPERS = """
# Builder do framework. Canal so existe em API 26+ (minSdk do app = 24).
.method public static newBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;
    .locals 2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1a
    if-lt v0, v1, :old
    new-instance v0, Landroid/app/Notification$Builder;
    invoke-direct {v0, p0, p1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    return-object v0
    :old
    new-instance v0, Landroid/app/Notification$Builder;
    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V
    return-object v0
.end method

# NotificationManager do framework (substitui NotificationManagerCompat.from).
.method public static manager(Landroid/content/Context;)Landroid/app/NotificationManager;
    .locals 1
    const-string v0, "notification"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    return-object v0
.end method
"""


def read(path):
    return path.read_text(encoding="utf-8")


def write(path, text):
    path.write_text(text, encoding="utf-8")


def replace_exact(path, pairs):
    """pairs: (padrao, novo, n). n=int -> contagem exata; n=None -> todas (>=1); regex=('re', padrao)."""
    t = read(path)
    for old, new, n in pairs:
        if isinstance(old, tuple):  # ('re', padrao) -> tolerante a linhas em branco do apktool
            pat = re.compile(old[1])
            c = len(pat.findall(t))
            assert c == n, f"{path.name}: regex esperado {n}x, achei {c}x: {old[1][:80]!r}"
            t = pat.sub(lambda _m: new, t)
            continue
        c = t.count(old)
        if n is None:
            assert c >= 1, f"{path.name}: nao encontrado: {old[:80]!r}"
        else:
            assert c == n, f"{path.name}: esperado {n}x, achei {c}x: {old[:80]!r}"
        t = t.replace(old, new)
    write(path, t)
    print("ok", path.name)


def step_base_application():
    f = S / "application" / "BaseApplication.smali"
    if "AppCompatDelegate;->setDefaultNightMode" not in read(f):
        print("skip BaseApplication (ja aplicado)")
        return
    replace_exact(f, [
        ("    const/4 v3, 0x2\n\n"
         "    invoke-static {v3}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V\n",
         "    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;"
         "->applyDarkMode(Landroid/content/Context;)V\n", 1),
    ])


def step_native_ui():
    f = S / "mod" / "ModNativeUi.smali"
    t = read(f)
    if "AppCompatDelegate" not in t:
        print("skip ModNativeUi (ja aplicado)")
        return
    m = re.search(r"\.method public static applyDarkMode\(Landroid/content/Context;\)V\n.*?\.end method\n",
                  t, re.S)
    assert m, "applyDarkMode nao encontrado em ModNativeUi"
    write(f, t[:m.start()] + APPLY_DARK_MODE + t[m.end():])
    print("ok ModNativeUi")


def step_mod_notify():
    f = S / "mod" / "ModNotify.smali"
    if "NotificationCompat$Builder" not in read(f) and "NotificationManagerCompat" not in read(f):
        print("skip ModNotify (ja aplicado)")
        return
    replace_exact(f, [
        (("re", r"new-instance v0, Landroidx/core/app/NotificationCompat\$Builder;\s*"
               r"invoke-direct \{v0, p0, p1\}, Landroidx/core/app/NotificationCompat\$Builder;"
               r"-><init>\(Landroid/content/Context;Ljava/lang/String;\)V"),
         "    invoke-static {p0, p1}, " + MODNOTIFY + "->newBuilder(Landroid/content/Context;"
         "Ljava/lang/String;)Landroid/app/Notification$Builder;\n"
         "    move-result-object v0", 1),
        ("Landroidx/core/app/NotificationCompat$Builder;", "Landroid/app/Notification$Builder;", None),
        ("Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)"
         "Landroidx/core/app/NotificationManagerCompat;",
         MODNOTIFY + "->manager(Landroid/content/Context;)Landroid/app/NotificationManager;", 1),
        ("Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V",
         "Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V", 1),
    ])
    write(f, read(f).rstrip("\n") + "\n" + HELPERS)
    print("ok ModNotify helpers")


def step_mod_hooks():
    f = S / "mod" / "ModHooks.smali"
    if "NotificationManagerCompat" not in read(f):
        print("skip ModHooks (ja aplicado)")
        return
    replace_exact(f, [
        ("Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)"
         "Landroidx/core/app/NotificationManagerCompat;",
         MODNOTIFY + "->manager(Landroid/content/Context;)Landroid/app/NotificationManager;", 2),
        ("Landroidx/core/app/NotificationManagerCompat;->cancel(I)V",
         "Landroid/app/NotificationManager;->cancel(I)V", 2),
    ])


if __name__ == "__main__":
    step_base_application()
    step_native_ui()
    step_mod_notify()
    step_mod_hooks()
    print("DONE")
