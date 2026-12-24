.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModMenu;
.super Ljava/lang/Object;

# WAS Bulk Mod — ponto de entrada da UI do mod.
# Injeta um botao flutuante "MOD" (e aplica o modo escuro) no topo de qualquer Activity.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Garante um modo de acordo com a preferencia persistida. Chamar em BaseApplication e em onCreate.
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

# Adiciona um botao flutuante "MOD" no canto inferior direito da Activity informada.
# Idempotente: se ja existe, nao adiciona de novo.
.method public static attach(Landroid/app/Activity;)V
    .locals 8
    .param p0    # Landroid/app/Activity;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "was_mod_fab"
    const v1, 0x1020002
    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :done
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;
    move-result-object v2
    if-nez v2, :already

    # v1 ja e o ViewGroup raiz da activity

    # o botao
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v3, "MOD"
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v3, 0x11
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V
    const/high16 v3, 0x41600000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    const v3, -0x1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const v3, -0x1000000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V
    const/16 v3, 0x10
    const/16 v4, 0x8
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -0x2
    const/4 v5, -0x2
    invoke-direct {v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    const/16 v4, 0x55
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I
    const/16 v4, 0x10
    const/16 v5, 0x30
    invoke-virtual {v3, v4, v5, v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-static {p0, v2, v3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModMenu;->addToRoot(Landroid/app/Activity;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/mod/ModMenu$1;
    invoke-direct {v3, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModMenu$1;-><init>(Landroid/app/Activity;)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :already
    :done
    return-void
.end method

# Adiciona a view ao primeiro ViewGroup utilizavel do layout da activity.
.method private static addToRoot(Landroid/app/Activity;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 3
    const v0, 0x1020002
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/view/ViewGroup;
    if-eqz v1, :done
    check-cast v0, Landroid/view/ViewGroup;
    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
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
