.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;
.super Ljava/lang/Object;

# WAS Bulk Mod — utilitarios de UI compartilhados pelas telas do mod.
# Resolve ids por nome (os ids novos nao tem constante R compilada) e evita NPE.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# resolve id numerico de "tipo/nome" no pacote do app; 0 se nao existir
.method public static resid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p1    # nome
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # tipo ("id", "layout", ...)
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, p1, p2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

# findViewById por nome; devolve null se nao existir
.method public static find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 2
    .param p1    # nome do id
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "id"
    invoke-static {p0, p1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->resid(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    if-nez v0, :have_id
    const/4 v0, 0x0
    return-object v0
    :have_id
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

# liga um OnClickListener ao view com esse id (no-op se nao existir)
.method public static onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V
    .locals 2
    .param p1    # nome do id
    .param p2    # listener
    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    if-nez v0, :have_view
    return-void
    :have_view
    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

# define texto de um TextView pelo nome do id (no-op se nao existir)
.method public static setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1    # nome do id
    .param p2    # texto
    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/TextView;
    if-nez v1, :is_tv
    return-void
    :is_tv
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

# le o texto de um EditText pelo nome do id; "" se nao existir
.method public static getText(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p1    # nome do id
    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/TextView;
    if-nez v1, :is_tv
    const-string v0, ""
    return-object v0
    :is_tv
    check-cast v0, Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    if-nez v0, :have_txt
    const-string v0, ""
    return-object v0
    :have_txt
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# liga um OnCheckedChangeListener a um Switch pelo nome do id
.method public static setSwitch(Landroid/app/Activity;Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .locals 2
    .param p1    # nome do id
    .param p2    # marcado
    .param p3    # listener (pode ser null)
    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->find(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/CompoundButton;
    if-nez v1, :is_btn
    return-void
    :is_btn
    check-cast v0, Landroid/widget/CompoundButton;
    invoke-virtual {v0, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V
    if-eqz p3, :done
    invoke-virtual {v0, p3}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :done
    return-void
.end method

# copia texto para a area de transferencia
.method public static copy(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3
    .param p1    # texto
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    const-string v0, "clipboard"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/ClipboardManager;
    new-instance v1, Landroid/content/ClipData;
    const-string v2, "was_bulk_mod"
    invoke-direct {v1, v2, p1}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)V
    if-eqz v0, :no_cm
    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V
    :no_cm
    return-void
.end method

# toast curto com mensagem clara
.method public static toast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p1    # mensagem
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    const/4 v0, 0x0
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    return-void
.end method
