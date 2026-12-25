.class public Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;
.super Ljava/lang/Object;


# direct methods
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

.method public static blockIfPaused(Landroid/content/Context;)V
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const/4 v1, 0x0

    :goto_0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isPaused(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V

    const-wide/16 v4, 0x12c

    :try_start_0
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    const/16 v0, 0x1c20

    if-ge v1, v0, :cond_0

    goto :goto_0

    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_1

    :cond_0
    :goto_1
    return-void
.end method

.method public static isImageFirst(Landroid/content/Context;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSendOrder(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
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

    if-eqz v0, :cond_0

    if-nez v1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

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

.method public static onImageStart(Landroid/content/Context;)V
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "currentIndex"

    invoke-static {v0}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetIndex(Landroid/content/Context;)I

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpIsImageSent(Landroid/content/Context;)Z

    move-result v1

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpIsTextSent(Landroid/content/Context;)Z

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetImageSent(Landroid/content/Context;Z)V

    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTextSent(Landroid/content/Context;Z)V

    :goto_0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetIndex(Landroid/content/Context;I)V

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    if-nez v2, :cond_1

    const/4 v3, 0x1

    :cond_1
    sput-boolean v3, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->blockIfPaused(Landroid/content/Context;)V

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V

    return-void
.end method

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
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v1

    sget v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    :goto_0
    const-string v1, "Servico de envio encerrado (notificacao removida, checkpoint limpo)."

    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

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
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v0

    sget v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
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

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetIndex(Landroid/content/Context;I)V

    :goto_0
    const/4 v2, 0x0

    sput-boolean v2, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modSkipImage:Z

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->blockIfPaused(Landroid/content/Context;)V

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->pushNotify(Landroid/content/Context;)V

    return-void
.end method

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

    if-nez v1, :cond_0

    return-void

    :cond_0
    check-cast v0, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_2

    return-void

    :cond_2
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetTotal(Landroid/content/Context;)I

    move-result v1

    if-ne v1, v0, :cond_3

    return-void

    :cond_3
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTotal(Landroid/content/Context;I)V

    return-void
.end method
