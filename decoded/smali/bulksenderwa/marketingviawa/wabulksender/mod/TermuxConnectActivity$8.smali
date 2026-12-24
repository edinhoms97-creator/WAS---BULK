.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$8;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener da tela Termux.

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$8;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2
    .param p1
    .param p2
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$8;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-static {v0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setTermuxMode(Landroid/content/Context;Z)V
    if-eqz p2, :off_msg
    const-string v1, "Modo Termux LIGADO: envios de texto usarao o worker (sem janela flutuante)."
    goto :show
    :off_msg
    const-string v1, "Modo Termux DESLIGADO: envios usam o modo local (acessibilidade)."
    :show
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModUi;->toast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
