.class public Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;
.super Ljava/lang/Object;

# WAS Bulk Mod — constroi/atualiza a notificacao persistente do ForegroundService
# com progresso (X/Y), etapa, e acoes Pausar/Retomar/Parar.

# Acres de acao (devem coincidir com ModControlReceiver).
.field public static final ACTION_MOD_PAUSE:Ljava/lang/String;
.field public static final ACTION_MOD_RESUME:Ljava/lang/String;
.field public static final ACTION_MOD_STOP:Ljava/lang/String;

# Id fixo da notificacao do servico.
.field public static final NOTIFY_ID:I

.method static constructor <clinit>()V
    .locals 1
    const-string v0, "com.bulksender.was.pro.ACTION_MOD_PAUSE"
    sput-object v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_PAUSE:Ljava/lang/String;
    const-string v0, "com.bulksender.was.pro.ACTION_MOD_RESUME"
    sput-object v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_RESUME:Ljava/lang/String;
    const-string v0, "com.bulksender.was.pro.ACTION_MOD_STOP"
    sput-object v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_STOP:Ljava/lang/String;
    const/4 v0, 0x1
    sput v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I
    return-void
.end method

.method public static ensureChannel(Landroid/content/Context;Ljava/lang/String;)V
    .locals 6
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1a
    if-lt v0, v1, :cond_1
    const-string v0, "notification"
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
    if-eqz v0, :cond_1
    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;
    move-result-object v1
    if-nez v1, :cond_1
    new-instance v1, Landroid/app/NotificationChannel;
    const-string v2, "WAS Bulk Mod"
    const/4 v3, 0x2
    invoke-direct {v1, p1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
    :cond_1
    return-void
.end method

# Cria a notificacao. p0=ctx, p1=channelId, p2=index(1-based), p3=total, p4=paused(Z).
.method public static create(Landroid/content/Context;Ljava/lang/String;IZZ)Landroid/app/Notification;
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    # registers: locals v0-v3; params p0=v4 p1=v5 p2=v6 p3=v7 p4=v8

    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ensureChannel(Landroid/content/Context;Ljava/lang/String;)V

    # layout: dark (0x7f0d0132) se night mode, senao light (0x7f0d0133)
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I
    and-int/lit8 v0, v0, 0x30
    const/16 v1, 0x20
    if-eq v0, v1, :use_dark
    const v0, 0x7f0d0133
    goto :got_layout
    :use_dark
    const v0, 0x7f0d0132
    :got_layout

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Landroid/widget/RemoteViews;
    invoke-direct {v2, v1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V
    # v2 = RemoteViews

    # progresso "index/total"
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    add-int/lit8 v1, p2, 0x1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "/"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const v1, 0x7f0a05e2
    invoke-virtual {v2, v1, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    # etapa
    if-eqz p4, :stage_paused
    const-string v0, "Pausado"
    goto :got_stage
    :stage_paused
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isTermuxMode(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :stage_termux
    const-string v0, "Modo Termux"
    goto :got_stage
    :stage_termux
    const-string v0, "Enviando"
    :got_stage
    const v1, 0x7f0a05e3
    invoke-virtual {v2, v1, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    # acoes: Pausar / Retomar / Parar
    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_PAUSE:Ljava/lang/String;
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->actionPi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    const v1, 0x7f0a05e0
    invoke-virtual {v2, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_RESUME:Ljava/lang/String;
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->actionPi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    const v1, 0x7f0a05e1
    invoke-virtual {v2, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_STOP:Ljava/lang/String;
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->actionPi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    move-result-object v0
    const v1, 0x7f0a04a6
    invoke-virtual {v2, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    # builder
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;
    invoke-direct {v0, p0, p1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    const v1, 0x7f08041a
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
    const-string v1, "WAS Bulk Mod"
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContent(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setOnlyAlertOnce(Z)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;
    move-result-object v0
    return-object v0
.end method

.method private static actionPi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    new-instance v0, Landroid/content/Intent;
    invoke-direct {v0, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    const v1, 0x0c000000
    const/4 v2, 0x0
    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;
    move-result-object v0
    return-object v0
.end method

# Atualiza a notificacao (reutiliza a instancia do servico se estiver em foreground).
.method public static update(Landroid/content/Context;IZZ)V
    .locals 5
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "WAS Bulk Mod"
    invoke-static {p0, v0, p1, p2, p3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->create(Landroid/content/Context;Ljava/lang/String;IZZ)Landroid/app/Notification;
    move-result-object v0
    sget-object v1, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modInstance:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;
    if-nez v1, :use_fg
    sget v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I
    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modInstance:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;
    invoke-virtual {v2, v1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    goto :end
    :use_fg
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v1
    sget v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I
    invoke-virtual {v1, v2, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V
    :end
    return-void
.end method
