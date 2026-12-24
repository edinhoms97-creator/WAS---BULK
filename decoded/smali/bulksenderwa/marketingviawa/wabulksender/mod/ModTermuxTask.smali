.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;
.super Landroid/os/AsyncTask;

# WAS Bulk Mod — executa a chamada HTTP ao worker Termux fora da thread de UI.
# op: 0 = ping (/health), 1 = status (/status), 2 = pair (/pair), 3 = send (/send)

# instance fields
.field public final activity:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;

.field public final op:I

.field public final phone:Ljava/lang/String;

.field public final text:Ljava/lang/String;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p1
    .param p2
    .param p3
    .param p4
    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->activity:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    iput p2, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->op:I
    iput-object p3, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->phone:Ljava/lang/String;
    iput-object p4, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->text:Ljava/lang/String;
    return-void
.end method

# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1
    invoke-virtual {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method protected doInBackground([Ljava/lang/Object;)Ljava/lang/String;
    .locals 3
    .param p1
    :try_start_0
    iget v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->op:I
    packed-switch v0, :pswitch_data_0
    invoke-static {}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxClient;->ping()Ljava/lang/String;
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-object v0

    :pswitch_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->phone:Ljava/lang/String;
    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->text:Ljava/lang/String;
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxClient;->sendText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0

    :pswitch_1
    invoke-static {}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxClient;->pair()Ljava/lang/String;
    move-result-object v0
    return-object v0

    :pswitch_2
    invoke-static {}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxClient;->status()Ljava/lang/String;
    move-result-object v0
    return-object v0

    :catch_0
    move-exception v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "ERRO: "
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 1
    .param p1
    check-cast p1, Ljava/lang/String;
    invoke-virtual {p0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->onPostExecute(Ljava/lang/String;)V
    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 3
    .param p1    # resultado literal
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->activity:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    if-nez v0, :have_act
    return-void
    :have_act
    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;->op:I
    const/4 v2, 0x2
    if-ne v1, v2, :chk_pair
    # se foi um /pair e respondeu 200, marca como pareado
    if-eqz p1, :chk_pair
    const-string v2, "HTTP 200"
    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :chk_pair
    invoke-virtual {v0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->markPaired(Landroid/content/Context;)V
    :chk_pair
    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->showTermuxResult(Ljava/lang/String;)V
    return-void
.end method
