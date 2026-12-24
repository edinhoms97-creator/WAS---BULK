.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$1;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener da tela Termux.

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$1;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$1;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->getSetupCommand()Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->copy(Landroid/content/Context;Ljava/lang/String;)V
    const-string v1, "Comando copiado. Cole no Termux e pressione Enter."
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
