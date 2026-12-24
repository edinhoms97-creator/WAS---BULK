.class public Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;
.super Landroid/content/BroadcastReceiver;

# Recebe as acoes da notificacao: Pausar / Retomar / Parar.
# Registrado dinamicamente em MsgSendService.onCreate.

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Landroid/content/Intent;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    if-eqz p2, :end
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :end
    sget-object v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_PAUSE:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :do_pause
    sget-object v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_RESUME:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :do_resume
    sget-object v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_STOP:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :do_stop
    goto :end

    :do_pause
    const/4 v0, 0x1
    invoke-static {p1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setPaused(Landroid/content/Context;Z)V
    const-string v0, "Modo: Pausado pelo usuario (notificacao)"
    invoke-static {p1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetIndex(Landroid/content/Context;)I
    move-result v0
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetTotal(Landroid/content/Context;)I
    move-result v1
    const/4 v2, 0x1
    invoke-static {p1, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->update(Landroid/content/Context;IZZ)V
    goto :end

    :do_resume
    const/4 v0, 0x0
    invoke-static {p1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setPaused(Landroid/content/Context;Z)V
    const-string v0, "Modo: Retomado pelo usuario (notificacao)"
    invoke-static {p1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetIndex(Landroid/content/Context;)I
    move-result v0
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpGetTotal(Landroid/content/Context;)I
    move-result v1
    const/4 v2, 0x0
    invoke-static {p1, v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->update(Landroid/content/Context;IZZ)V
    goto :end

    :do_stop
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->onStopPressed(Landroid/content/Context;)V
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;
    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const-string v1, "ACTION_STOP"
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)V
    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :end
    return-void
.end method
