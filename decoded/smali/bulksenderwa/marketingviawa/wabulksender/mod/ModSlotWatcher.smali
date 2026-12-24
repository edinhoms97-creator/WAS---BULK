.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;
.super Ljava/lang/Object;

# WAS Bulk Mod — TextWatcher que salva o slot de mensagem automaticamente (sem botao Salvar).

# interfaces
.implements Landroid/text/TextWatcher;

# instance fields
.field public final context:Landroid/content/Context;

.field public final slot:I

# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;->context:Landroid/content/Context;
    iput p2, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;->slot:I
    return-void
.end method

# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2
    .param p1    # Landroid/text/Editable;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    if-eqz p1, :cond_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;->context:Landroid/content/Context;
    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSlotWatcher;->slot:I
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static {v0, v1, p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->setSlot(Landroid/content/Context;ILjava/lang/String;)V
    :cond_0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    .param p3    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    .param p4    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0
    .param p1    # Ljava/lang/CharSequence;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    .param p3    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    .param p4    # I
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
    .end param
    return-void
.end method
