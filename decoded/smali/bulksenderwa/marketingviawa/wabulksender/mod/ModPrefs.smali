.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;
.super Ljava/lang/Object;

# WAS Bulk Mod — acesso centralizado ao SharedPreferences "was_mod_prefs".
# Independente do EasyPrefs (que aqui so suporta boolean/int) e do package name.

# direct methods
.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "was_mod_prefs"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    return-object v0
.end method

.method public static getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static getInt(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static putInt(Landroid/content/Context;Ljava/lang/String;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public static getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object p0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

# ---- Configuracoes do mod ----

.method public static isDarkMode(Landroid/content/Context;)Z
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    # WAS Bulk Mod: MODO ESCURO DESATIVADO nesta versao.
    # O requisito de tema escuro exigia trocar o parent de Theme.WhatsAppBulkSender
    # para DayNight, o que ativava values-night/ e foi a causa do travamento na
    # splash. O tema voltou a ser Theme.MaterialComponents.Light.NoActionBar,
    # igual ao APK original. Enquanto isso for verdade, este metodo DEVE
    # retornar false: forcar night mode com um tema Light fixo e uma combinacao
    # nao testada e nao vale o risco. Reimplementar com calma, depois.
    const/4 v0, 0x0
    return v0
.end method

.method public static setDarkMode(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_dark_mode"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method public static isHideOverlay(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_hide_overlay"
    const/4 v1, 0x1
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static setHideOverlay(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_hide_overlay"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

# Ordem de envio: 0 = imagem -> texto (padrao), 1 = texto -> imagem
.method public static getSendOrder(Landroid/content/Context;)I
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_send_order"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static setSendOrder(Landroid/content/Context;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_send_order"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    return-void
.end method

.method public static isTermuxMode(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_termux_mode"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static setTermuxMode(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_termux_mode"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

# ---- Estado do worker Termux ----
.method public static getTermuxPaired(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_termux_paired"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static setTermuxPaired(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_termux_paired"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method public static isPaused(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_paused"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static setPaused(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_paused"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

# ---- Checkpoint por etapa (retomada sem duplicar imagem) ----

.method public static cpSetImageSent(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_image_sent"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method public static cpIsImageSent(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_image_sent"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static cpSetTextSent(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_text_sent"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method public static cpIsTextSent(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_text_sent"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static cpSetIndex(Landroid/content/Context;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_index"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    return-void
.end method

.method public static cpGetIndex(Landroid/content/Context;)I
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_index"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static cpSetLastSlot(Landroid/content/Context;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_last_slot"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    return-void
.end method

.method public static cpGetLastSlot(Landroid/content/Context;)I
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_last_slot"
    const/4 v1, -0x1
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static cpSetTotal(Landroid/content/Context;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_total"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    return-void
.end method

.method public static cpGetTotal(Landroid/content/Context;)I
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_total"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

# Limpa o checkpoint do contato atual (chamado quando o contato termina).
.method public static cpClearContact(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "cp_image_sent"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    const-string v0, "cp_text_sent"
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

# ---- Rotatividade: 6 slots de mensagem (M1..M6) com auto-save ----
# Modo: 0 = sequencial, 1 = aleatorio sem repetir seguido.

.method public static getRotationMode(Landroid/content/Context;)I
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_rotation_mode"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getInt(Landroid/content/Context;Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static setRotationMode(Landroid/content/Context;I)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_rotation_mode"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putInt(Landroid/content/Context;Ljava/lang/String;I)V
    return-void
.end method

.method public static isRotationEnabled(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_rotation_enabled"
    const/4 v1, 0x0
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getBoolean(Landroid/content/Context;Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method public static setRotationEnabled(Landroid/content/Context;Z)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_rotation_enabled"
    invoke-static {p0, v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putBoolean(Landroid/content/Context;Ljava/lang/String;Z)V
    return-void
.end method

.method public static getSlot(Landroid/content/Context;I)Ljava/lang/String;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "mod_slot_"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, ""
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static setSlot(Landroid/content/Context;ILjava/lang/String;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .param p2    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "mod_slot_"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

# Escolhe o proximo slot (0..5) respeitando o modo e ignorando slots vazios.
# Retorna -1 se nenhum slot tiver texto.
# modo 0 = sequencial (1 -> 2 -> ... -> 6, com wrap), 1 = aleatorio sem repetir seguido.
.method public static pickSlot(Landroid/content/Context;)I
    .locals 8
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    # v0=modo v1=lastSlot v2=lista de slots nao-vazios v3=i v4.. temporarios
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getRotationMode(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetLastSlot(Landroid/content/Context;)I
    move-result v1

    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0x0
    :loop_collect
    const/16 v4, 0x6
    if-ge v3, v4, :after_collect
    invoke-static {p0, v3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSlot(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :next_collect
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :next_collect
    add-int/lit8 v3, v3, 0x1
    goto :loop_collect
    :after_collect
    invoke-interface {v2}, Ljava/util/List;->size()I
    move-result v3
    if-gtz v3, :have_slots
    const/4 v0, -0x1
    return v0
    :have_slots
    if-eqz v0, :seq_mode
    # ---- modo aleatorio, evitando repetir o ultimo ----
    const/4 v4, 0x1
    if-gt v3, v4, :rand_pick
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetLastSlot(Landroid/content/Context;I)V
    return v1
    :rand_pick
    new-instance v4, Ljava/util/Random;
    invoke-direct {v4}, Ljava/util/Random;-><init>()V
    invoke-virtual {v4, v3}, Ljava/util/Random;->nextInt(I)I
    move-result v4
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    move-result v4
    if-ne v4, v1, :rand_ok
    add-int/lit8 v4, v4, 0x1
    if-ge v4, v3, :rand_wrap
    goto :rand_take
    :rand_wrap
    const/4 v4, 0x0
    :rand_take
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Integer;
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I
    move-result v4
    :rand_ok
    invoke-static {p0, v4}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetLastSlot(Landroid/content/Context;I)V
    return v4
    :seq_mode
    # ---- modo sequencial: comeca em lastSlot+1 e da a volta, pulando vazios ----
    if-gez v1, :seq_start_ok
    const/4 v1, -0x1
    :seq_start_ok
    const/4 v3, 0x0
    :seq_loop
    const/16 v4, 0x6
    if-ge v3, v4, :seq_fallback
    add-int/lit8 v4, v1, 0x1
    add-int/2addr v4, v3
    const/16 v5, 0x6
    rem-int/2addr v4, v5
    if-gez v4, :seq_pos
    add-int/lit8 v4, v4, 0x6
    :seq_pos
    invoke-static {p0, v4}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSlot(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v5
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :seq_next
    invoke-static {p0, v4}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetLastSlot(Landroid/content/Context;I)V
    return v4
    :seq_next
    add-int/lit8 v3, v3, 0x1
    goto :seq_loop
    :seq_fallback
    const/4 v0, -0x1
    return v0
.end method
