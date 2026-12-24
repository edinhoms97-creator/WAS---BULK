.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;
.super Ljava/lang/Object;

# WAS Bulk Pro — pontos de entrada da UI NATIVA do mod.
#
# Sem Mod Menu, sem botao flutuante e sem overlay: o entry point e um
# Button de verdade (R.id.btn_was_bulk) declarado no XML de activity_main.xml
# e activity_setting.xml, dentro do fluxo normal do app. Este classe apenas
# liga (wire) o clique desse botao a tela de ajustes nativa do mod.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Garante o modo escuro persistido. Chamar em BaseApplication e no onCreate
# das activities do mod.
.method public static applyDarkMode(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :light
    const/4 v0, 0x2
    goto :set
    :light
    const/4 v0, 0x1
    :set
    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V
    return-void
.end method

# Liga o botao nativo R.id.btn_was_bulk (injetado no layout XML da activity)
# a tela de ajustes do mod. Idempotente e null-safe: se o botao nao existir
# nesta activity, simplesmente nao faz nada (nunca crasha a splash/onCreate).
.method public static wire(Landroid/app/Activity;)V
    .locals 3
    .param p0    # activity
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const v0, 0x7f0a05e4
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done
    const-string v2, "was_bulk_btn_wired"
    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    if-eqz v2, :already
    const-string v2, "was_bulk_btn_wired"
    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V
    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;
    invoke-direct {v2, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :already
    :done
    return-void
.end method

# Pede a permissao POST_NOTIFICATIONS em runtime (Android 13+/API 33).
# Sem ela a notificacao de progresso (Pausar/Retomar/Parar) nao aparece.
.method public static ensureNotificationPermission(Landroid/app/Activity;)V
    .locals 4
    .param p0    # activity
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x21
    if-lt v0, v1, :done
    const-string v0, "android.permission.POST_NOTIFICATIONS"
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-nez v1, :need_permission
    return-void
    :need_permission
    const/4 v1, 0x1
    new-array v1, v1, [Ljava/lang/String;
    const/4 v2, 0x0
    const-string v3, "android.permission.POST_NOTIFICATIONS"
    aput-object v3, v1, v2
    const/16 v2, 0x1a2b
    invoke-static {p0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V
    const-string v1, "Solicitada a permissao de notificacoes (necessaria para Pausar/Retomar/Parar na notificacao)."
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :done
    return-void
.end method
