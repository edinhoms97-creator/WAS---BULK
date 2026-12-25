.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$1;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener de botao da tela de ajustes.

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$1;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1    # view clicada
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity$1;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
