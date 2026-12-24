.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$2;
.super Ljava/lang/Object;

# WAS Bulk Mod — listener da tela Termux.

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;

# direct methods
.method public constructor <init>(Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;)V
    .locals 0
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$2;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1
    .param p1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity$2;->act:Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;
    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/TermuxConnectActivity;->openTermuxPublic()V
    return-void
.end method
