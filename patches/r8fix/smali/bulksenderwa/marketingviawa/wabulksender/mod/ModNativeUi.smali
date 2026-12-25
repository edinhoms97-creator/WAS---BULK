.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;
.super Ljava/lang/Object;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyDarkMode(Landroid/content/Context;)V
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

.method public static ensureNotificationPermission(Landroid/app/Activity;)V
    .locals 4
    .param p0    # Landroid/app/Activity;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.POST_NOTIFICATIONS"

    aput-object v3, v1, v2

    const/16 v2, 0x1a2b

    invoke-static {p0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    const-string v1, "Solicitada a permissao de notificacoes (necessaria para Pausar/Retomar/Parar na notificacao)."

    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static wire(Landroid/app/Activity;)V
    .locals 3
    .param p0    # Landroid/app/Activity;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const v0, 0x7f0a05e4

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;

    invoke-direct {v2, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    return-void
.end method
