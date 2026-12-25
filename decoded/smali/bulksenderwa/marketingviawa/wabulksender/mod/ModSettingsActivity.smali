.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;
.super Landroidx/appcompat/app/AppCompatActivity;

# WAS Bulk Mod — tela de ajustes do mod.
# Modo escuro, ocultar overlay, ordem de envio, rotatividade (6 slots auto-save),
# entrada do Termux e diagnostico com log copiavel.

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;

# instance fields
.field private busy:Z

# direct methods
.method public constructor <init>()V
    .locals 1
    const/4 v0, 0x0
    iput-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->busy:Z
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V
    return-void
.end method

# resolve o id numerico de um recurso "id" pelo nome
.method private rid(Ljava/lang/String;)I
    .locals 4
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"
    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    return v0
.end method

.method private view(Ljava/lang/String;)Landroid/view/View;
    .locals 2
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-direct {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->rid(Ljava/lang/String;)I
    move-result v0
    if-nez v0, :have_id
    const/4 v0, 0x0
    return-object v0
    :have_id
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v0
    return-object v0
.end method

.method private toggle(Ljava/lang/String;ZZ)V
    .locals 2
    .param p1    # nome do id do Switch
    .param p2    # estado atual
    .param p3    # ligar listener?
    invoke-direct {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/CompoundButton;
    if-nez v1, :is_button
    return-void
    :is_button
    check-cast v0, Landroid/widget/CompoundButton;
    invoke-virtual {v0, p2}, Landroid/widget/CompoundButton;->setChecked(Z)V
    if-eqz p3, :done
    invoke-virtual {v0, p0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    :done
    return-void
.end method

.method private setupSlot(Ljava/lang/String;I)V
    .locals 3
    .param p1    # nome do id do EditText
    .param p2    # indice 0..5
    invoke-direct {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/EditText;
    if-nez v1, :is_edit
    return-void
    :is_edit
    check-cast v0, Landroid/widget/EditText;
    invoke-static {p0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSlot(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;
    invoke-direct {v1, p0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;-><init>(Landroid/content/Context;I)V
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    return-void
.end method

.method private refreshLog()V
    .locals 2
    const-string v0, "txtModLog"
    invoke-direct {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->view(Ljava/lang/String;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Landroid/widget/TextView;
    if-nez v1, :is_tv
    return-void
    :is_tv
    check-cast v0, Landroid/widget/TextView;
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->readLog(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public copyText(Ljava/lang/String;)V
    .locals 3
    .param p1    # texto a copiar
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

# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3
    .param p1    # botao
    .param p2    # marcado?
    iget-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->busy:Z
    if-eqz v0, :not_busy
    return-void
    :not_busy
    if-nez p1, :have_btn
    return-void
    :have_btn
    invoke-virtual {p1}, Landroid/view/View;->getId()I
    move-result v0

    const-string v1, "switchDarkMode"
    invoke-direct {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->rid(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :chk_overlay
    invoke-static {p0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setDarkMode(Landroid/content/Context;Z)V
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->applyDarkMode(Landroid/content/Context;)V
    invoke-virtual {p0}, Landroid/app/Activity;->recreate()V
    return-void

    :chk_overlay
    const-string v1, "switchHideOverlay"
    invoke-direct {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->rid(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :chk_order
    invoke-static {p0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setHideOverlay(Landroid/content/Context;Z)V
    return-void

    :chk_order
    const-string v1, "switchSendOrder"
    invoke-direct {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->rid(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :chk_rot
    # ligado = texto antes da imagem (1); desligado = imagem antes (0, padrao)
    if-eqz p2, :order_image_first
    const/4 v1, 0x1
    goto :order_set
    :order_image_first
    const/4 v1, 0x0
    :order_set
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setSendOrder(Landroid/content/Context;I)V
    return-void

    :chk_rot
    const-string v1, "switchRotationEnabled"
    invoke-direct {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->rid(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :chk_rand
    invoke-static {p0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setRotationEnabled(Landroid/content/Context;Z)V
    return-void

    :chk_rand
    const-string v1, "switchRotationRandom"
    invoke-direct {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->rid(Ljava/lang/String;)I
    move-result v1
    if-ne v0, v1, :chk_done
    if-eqz p2, :rot_seq
    const/4 v1, 0x1
    goto :rot_set
    :rot_seq
    const/4 v1, 0x0
    :rot_set
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setRotationMode(Landroid/content/Context;I)V
    :chk_done
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->applyDarkMode(Landroid/content/Context;)V
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->ensureNotificationPermission(Landroid/app/Activity;)V
    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v0
    const-string v1, "activity_mod_settings"
    const-string v2, "layout"
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual {p1, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v1
    if-nez v1, :have_layout
    const-string v1, "Layout activity_mod_settings nao encontrado."
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V
    return-void
    :have_layout
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v0
    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    const/4 v0, 0x1
    iput-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->busy:Z

    # switches
    const-string v0, "switchDarkMode"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isDarkMode(Landroid/content/Context;)Z
    move-result v1
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->toggle(Ljava/lang/String;ZZ)V

    const-string v0, "switchHideOverlay"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isHideOverlay(Landroid/content/Context;)Z
    move-result v1
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->toggle(Ljava/lang/String;ZZ)V

    const-string v0, "switchSendOrder"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSendOrder(Landroid/content/Context;)I
    move-result v1
    const/4 v3, 0x1
    if-ne v1, v3, :order_is_image_first
    const/4 v1, 0x1
    goto :order_show
    :order_is_image_first
    const/4 v1, 0x0
    :order_show
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->toggle(Ljava/lang/String;ZZ)V

    const-string v0, "switchRotationEnabled"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isRotationEnabled(Landroid/content/Context;)Z
    move-result v1
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->toggle(Ljava/lang/String;ZZ)V

    const-string v0, "switchRotationRandom"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getRotationMode(Landroid/content/Context;)I
    move-result v1
    const/4 v3, 0x1
    if-ne v1, v3, :rot_is_seq
    const/4 v1, 0x1
    goto :rot_show
    :rot_is_seq
    const/4 v1, 0x0
    :rot_show
    const/4 v2, 0x1
    invoke-direct {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->toggle(Ljava/lang/String;ZZ)V

    const/4 v0, 0x0
    iput-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->busy:Z

    # 6 slots com auto-save
    const-string v0, "edtSlot1"
    const/4 v1, 0x0
    invoke-direct {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->setupSlot(Ljava/lang/String;I)V
    const-string v0, "edtSlot2"
    const/4 v1, 0x1
    invoke-direct {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->setupSlot(Ljava/lang/String;I)V
    const-string v0, "edtSlot3"
    const/4 v1, 0x2
    invoke-direct {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->setupSlot(Ljava/lang/String;I)V
    const-string v0, "edtSlot4"
    const/4 v1, 0x3
    invoke-direct {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->setupSlot(Ljava/lang/String;I)V
    const-string v0, "edtSlot5"
    const/4 v1, 0x4
    invoke-direct {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->setupSlot(Ljava/lang/String;I)V
    const-string v0, "edtSlot6"
    const/4 v1, 0x5
    invoke-direct {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->setupSlot(Ljava/lang/String;I)V

    invoke-direct {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;->refreshLog()V

    # botoes
    const-string v0, "btnOpenTermux"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$1;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v0, "btnCopyLog"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$2;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$2;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    const-string v0, "btnClearLog"
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$3;
    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$3;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;)V
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->onClick(Landroid/app/Activity;Ljava/lang/String;Landroid/view/View$OnClickListener;)V

    return-void
.end method
