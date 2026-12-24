.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$3;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener da tela Termux.

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$3;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4
    .param p1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$3;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    const-string v1, "Testando conexao com http://127.0.0.1:3000 ..."
    const-string v2, "txtTermuxStatus"
    invoke-static {v0, v2, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->setText(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;
    const/4 v2, 0x0
    const-string v3, ""
    invoke-direct {v1, v0, v2, v3, v3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxTask;-><init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;ILjava/lang/String;Ljava/lang/String;)V
    const/4 v2, 0x0
    new-array v2, v2, [Ljava/lang/Void;
    invoke-virtual {v1, v2}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    return-void
.end method
