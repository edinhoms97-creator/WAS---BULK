.class public Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;
.super Ljava/lang/Object;


# static fields
.field public static final ACTION_MOD_PAUSE:Ljava/lang/String;

.field public static final ACTION_MOD_RESUME:Ljava/lang/String;

.field public static final ACTION_MOD_STOP:Ljava/lang/String;

.field public static final NOTIFY_ID:I


# direct methods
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

    const v1, 0xc000000

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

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

    invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ensureChannel(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const v0, 0x7f0d0133

    goto :goto_0

    :cond_0
    const v0, 0x7f0d0132

    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/widget/RemoteViews;

    invoke-direct {v2, v1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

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

    if-eqz p4, :cond_1

    const-string v0, "Pausado"

    goto :goto_1

    :cond_1
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isTermuxMode(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Modo Termux"

    goto :goto_1

    :cond_2
    const-string v0, "Enviando"

    :goto_1
    const v1, 0x7f0a05e3

    invoke-virtual {v2, v1, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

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

        invoke-static {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->newBuilder(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;
    move-result-object v0

    const v1, 0x7f08041a

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    const-string v1, "WAS Bulk Mod"

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Notification$Builder;->setContent(Landroid/widget/RemoteViews;)Landroid/app/Notification$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    return-object v0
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

    if-lt v0, v1, :cond_0

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    if-nez v1, :cond_0

    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "WAS Bulk Mod"

    const/4 v3, 0x2

    invoke-direct {v1, p1, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_0
    return-void
.end method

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

    if-nez v1, :cond_0

    sget v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I

    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modInstance:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    invoke-virtual {v2, v1, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->manager(Landroid/content/Context;)Landroid/app/NotificationManager;

    move-result-object v1

    sget v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->NOTIFY_ID:I

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :goto_0
    return-void
.end method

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
