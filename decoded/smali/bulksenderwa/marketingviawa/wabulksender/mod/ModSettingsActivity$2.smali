.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$2;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener de botao da tela de ajustes.

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$2;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1    # view clicada
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$2;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;
    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->readLog(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->copy(Landroid/content/Context;Ljava/lang/String;)V
    const-string v1, "Log copiado para a area de transferencia."
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
