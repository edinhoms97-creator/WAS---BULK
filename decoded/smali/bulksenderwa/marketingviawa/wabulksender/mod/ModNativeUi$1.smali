.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;
.super Ljava/lang/Object;

# WAS Bulk Pro — listener do botao NATIVO R.id.btn_was_bulk:
# abre a tela de ajustes do mod (ModSettingsActivity).

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final val$activity:Landroid/app/Activity;

# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;->val$activity:Landroid/app/Activity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi$1;->val$activity:Landroid/app/Activity;
    new-instance v1, Landroid/content/Intent;
    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSettingsActivity;
    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
