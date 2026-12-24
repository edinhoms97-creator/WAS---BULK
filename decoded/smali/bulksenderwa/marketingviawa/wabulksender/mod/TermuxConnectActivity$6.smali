.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$6;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener da tela Termux.

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$6;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5
    .param p1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$6;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    const-string v1, "edtTestPhone"
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->getText(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "edtTestText"
    invoke-static {v0, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->getText(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static {v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->isValidPhone(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :ok_phone
    const-string v1, "Numero invalido. Use DDI+DDD+numero (ex.: 5511999999999)."
    const-string v2, "txtTermuxResult"
    invoke-static {v0, v2, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    return-void
    :ok_phone
    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;
    const/4 v4, 0x3
    invoke-direct {v3, v0, v4, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;ILjava/lang/String;Ljava/lang/String;)V
    const/4 v4, 0x0
    new-array v4, v4, [Ljava/lang/Void;
    invoke-virtual {v3, v4}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    return-void
.end method
