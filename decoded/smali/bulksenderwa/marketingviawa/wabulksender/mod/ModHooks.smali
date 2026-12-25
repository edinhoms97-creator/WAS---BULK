.class public Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;
.super Ljava/lang/Object;

# WAS Bulk Mod — hooks de checkpoint/pausa/progresso injetados no fluxo de envio.
#
# Regras:
#  - onImageStart: marca inicio da etapa de imagem do contato atual.
#      Se imageSent==true e textSent==false (retomada), NAO reenvia imagem -> sinaliza via
#      MsgSendService.modSkipImage para o chamador pular a imagem e ir direto ao texto.
#  - onTextStart:  marca inicio da etapa de texto do contato atual.
#  - markImageSent / markTextSent: persistem o checkpoint de forma atomica (commit()).
#  - onContactDone: contato concluido (ambas as etapas exigidas) -> limpa checkpoint.
#  - blockIfPaused: bloqueia a thread de envio enquanto pausado.
#  - startCampaign: zera checkpoint e publica a notificacao de progresso.

.method public static onImageStart(Landroid/content/Context;)V
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    # indice atual (mesma chave usada pelo app)
    const-string v0, "currentIndex"
    invoke-static {v0}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetIndex(Landroid/content/Context;)I
    move-result v1
    if-ne v0, v1, :new_contact
    # mesmo contato: preserva o que ja foi enviado (retomada)
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpIsImageSent(Landroid/content/Context;)Z
    move-result v1
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpIsTextSent(Landroid/content/Context;)Z
    move-result v2
    goto :have_state
    :new_contact
    const/4 v1, 0x0
    const/4 v2, 0x0
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetImageSent(Landroid/content/Context;Z)V
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTextSent(Landroid/content/Context;Z)V
    :have_state
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetIndex(Landroid/content/Context;I)V
    # regra obrigatoria: se a imagem ja foi enviada e o texto nao, NAO reenviar a imagem
    const/4 v3, 0x0
    if-eqz v1, :no_skip
    if-nez v2, :no_skip
    const/4 v3, 0x1
    :no_skip
    sput-boolean v3, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->blockIfPaused(Landroid/content/Context;)V
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    return-void
.end method

.method public static onTextStart(Landroid/content/Context;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "currentIndex"
    invoke-static {v0}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetIndex(Landroid/content/Context;)I
    move-result v1
    if-ne v0, v1, :new_contact
    goto :same_contact
    :new_contact
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetIndex(Landroid/content/Context;I)V
    :same_contact
    const/4 v2, 0x0
    sput-boolean v2, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->blockIfPaused(Landroid/content/Context;)V
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    return-void
.end method

.method public static markImageSent(Landroid/content/Context;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetImageSent(Landroid/content/Context;Z)V
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    return-void
.end method

.method public static markTextSent(Landroid/content/Context;)V
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const/4 v0, 0x1
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTextSent(Landroid/content/Context;Z)V
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    return-void
.end method

# Contato concluido: limpa o checkpoint por etapa.
.method public static onContactDone(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "currentIndex"
    invoke-static {v0}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetIndex(Landroid/content/Context;I)V
    const/4 v1, 0x0
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetImageSent(Landroid/content/Context;Z)V
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTextSent(Landroid/content/Context;Z)V
    sput-boolean v1, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    return-void
.end method

# Empurra o estado atual para a notificacao persistente (X/Y + etapa).
.method public static pushNotify(Landroid/content/Context;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetIndex(Landroid/content/Context;)I
    move-result v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetTotal(Landroid/content/Context;)I
    move-result v1
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isPaused(Landroid/content/Context;)Z
    move-result v2
    invoke-static {p0, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->update(Landroid/content/Context;IZZ)V
    return-void
.end method

# Bloqueia a thread de envio enquanto estiver pausado (teto de seguranca: 1h).
.method public static blockIfPaused(Landroid/content/Context;)V
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const/4 v1, 0x0
    :loop
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isPaused(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :done
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    const-wide/16 v4, 0x12c
    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    add-int/lit8 v1, v1, 0x1
    const/16 v0, 0x1c20
    if-ge v1, v0, :done
    goto :loop
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    goto :done
    :done
    return-void
.end method

# Inicia a notificacao de progresso de uma campanha.
.method public static startCampaign(Landroid/content/Context;I)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const/4 v0, 0x0
    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTotal(Landroid/content/Context;I)V
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetIndex(Landroid/content/Context;I)V
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetImageSent(Landroid/content/Context;Z)V
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTextSent(Landroid/content/Context;Z)V
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setPaused(Landroid/content/Context;Z)V
    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V
    return-void
.end method

# Esconde o overlay flutuante quando a opcao "ocultar overlay" esta ligada.
# Chamado no lugar de DialogsViews.show* (ver patch em WhatsappAccessibilityService).
.method public static shouldHideOverlay(Landroid/content/Context;)Z
    .locals 1
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isHideOverlay(Landroid/content/Context;)Z
    move-result v0
    return v0
.end method

# Decide a ordem de envio. 0 = imagem -> texto (PADRAO), 1 = texto -> imagem.
.method public static isImageFirst(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSendOrder(Landroid/content/Context;)I
    move-result v0
    const/4 v1, 0x1
    if-ne v0, v1, :image_first
    const/4 v0, 0x0
    return v0
    :image_first
    const/4 v0, 0x1
    return v0
.end method

# Regra obrigatoria de retomada: se imageSent == true e textSent == false para o
# contato atual, NAO reenviar a imagem — ir direto ao texto.
.method public static mustSkipImage(Landroid/content/Context;)Z
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpIsImageSent(Landroid/content/Context;)Z
    move-result v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpIsTextSent(Landroid/content/Context;)Z
    move-result v1
    const/4 v2, 0x0
    if-eqz v0, :no_skip
    if-nez v1, :no_skip
    const/4 v2, 0x1
    :no_skip
    return v2
.end method

# Servico destruido: cancela a notificacao e limpa o estado de pausa/checkpoint.
.method public static onServiceDestroyed(Landroid/content/Context;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const/4 v0, 0x0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setPaused(Landroid/content/Context;Z)V
    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpClearContact(Landroid/content/Context;)V
    :try_start_0
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v1
    sget v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    goto :done
    :catch_0
    move-exception v1
    :done
    const-string v1, "Servico de envio encerrado (notificacao removida, checkpoint limpo)."
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

# Aplica a ordem de envio escolhida antes de disparar o TEXTO.
#   imagem -> texto (padrao): IsCaptionWithImage = true  (imagem sai com o texto como legenda)
#   texto  -> imagem:         IsCaptionWithImage = false (texto primeiro; a imagem e disparada
#                              em seguida via ACTION_SEND_FILE pela acessibilidade)
.method public static applyOrderForText(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "IsCaptionWithImage"
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->isImageFirst(Landroid/content/Context;)Z
    move-result v1
    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V
    return-void
.end method

# Garante que o total de contatos esteja registrado para a notificacao (inclusive em retomadas).
.method public static syncTotal(Landroid/content/Context;)V
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;
    move-result-object v0
    const-string v1, "campNormalBundle"
    invoke-virtual {v0, v1}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    instance-of v1, v0, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;
    if-nez v1, :have_msg
    return-void
    :have_msg
    check-cast v0, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;
    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;
    move-result-object v0
    if-nez v0, :have_list
    return-void
    :have_list
    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v0
    if-gtz v0, :have_size
    return-void
    :have_size
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetTotal(Landroid/content/Context;)I
    move-result v1
    if-ne v1, v0, :need_set
    return-void
    :need_set
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTotal(Landroid/content/Context;I)V
    return-void
.end method

# Botao PARAR da notificacao: solta a pausa, limpa checkpoint e registra.
.method public static onStopPressed(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const/4 v0, 0x0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setPaused(Landroid/content/Context;Z)V
    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpClearContact(Landroid/content/Context;)V
    const-string v1, "Parada solicitada pelo usuario (notificacao)."
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    :try_start_0
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v0
    sget v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    goto :done
    :catch_0
    move-exception v0
    :done
    return-void
.end method
