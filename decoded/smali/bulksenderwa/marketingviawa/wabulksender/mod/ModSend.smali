.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;
.super Ljava/lang/Object;

# WAS Bulk Mod — roteia o envio pelo worker Termux (sem janela flutuante) quando o
# modo Termux esta ligado, e aplica a rotatividade de 6 slots + variaveis/spintax no texto.
#
# Contrato:
#  - prepareText(ctx, textoOriginal, nome, numero) -> texto final a enviar
#      * se a rotatividade estiver ligada, escolhe o proximo slot M1..M6 (sequencial ou
#        aleatorio sem repetir, ignorando slots vazios)
#      * aplica {nome}/{numero}/{saudacao} e spintax {a|b|c} (offline)
#  - sendViaTermux(ctx, numero, texto) -> String vazio em caso de sucesso, ou o erro literal
#  - isTermuxActive(ctx) -> Z, true quando modo Termux ligado E worker respondendo

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isTermuxActive(Landroid/content/Context;)Z
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isTermuxMode(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :off
    # verifica se o worker responde (resultados sao guardados em cache curto)
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getTermuxPaired(Landroid/content/Context;)Z
    move-result v0
    if-nez v0, :off
    const/4 v0, 0x1
    return v0
    :off
    const/4 v0, 0x0
    return v0
.end method

# Prepara o texto final: rotatividade de slots + variaveis + spintax.
.method public static prepareText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0    # Landroid/content/Context;
    .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # texto original da campanha
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # nome do contato
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p3    # numero do contato
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    move-object v0, p1
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->isRotationEnabled(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :no_rotation
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->pickSlot(Landroid/content/Context;)I
    move-result v1
    if-gez v1, :no_rotation
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getSlot(Landroid/content/Context;I)Ljava/lang/String;
    move-result-object v2
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :no_rotation
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetLastSlot(Landroid/content/Context;I)V
    move-object v0, v2
    :no_rotation
    invoke-static {v0, p2, p3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->applyVars(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->spin(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# Envia texto pelo worker Termux. Retorna "" em sucesso, ou a mensagem de erro literal.
.method public static sendViaTermux(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # numero
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # texto
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->isValidPhone(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :bad_phone
    const-string v0, "Numero invalido apos normalizacao."
    return-object v0
    :bad_phone
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->isSuppressed(Landroid/content/Context;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :suppressed
    const-string v0, ""
    return-object v0
    :suppressed
    invoke-static {v0, p2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModTermuxClient;->sendText(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    const-string v2, "HTTP 200"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :failed
    const-string v0, ""
    return-object v0
    :failed
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "Termux: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    return-object v1
.end method

# Registra uma falha de envio no log local copiavel e (opcionalmente) suprime o contato.
.method public static logFailure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # numero
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # erro
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "FALHA envio ["
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

# Aplica rotatividade/variaveis/spintax ao campo sentText do servico para o contato atual.
# Nunca lanca: qualquer falha e registrada no log local e o texto original e mantido.
.method public static prepareForContact(Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;)V
    .locals 7
    .param p0    # servico
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    :try_start_0
    move-object v0, p0
    # contexto = o proprio servico
    check-cast v0, Landroid/content/Context;
    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;
    # nome e numero do contato atual
    const-string v2, ""
    const-string v3, ""
    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;
    if-nez v4, :have_model
    goto :got_contact
    :have_model
    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;
    move-result-object v4
    if-nez v4, :have_list
    goto :got_contact
    :have_list
    const-string v5, "currentIndex"
    invoke-static {v5}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v4}, Ljava/util/List;->size()I
    move-result v6
    if-ge v5, v6, :got_contact
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;
    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;
    move-result-object v3
    if-nez v2, :got_contact
    const-string v2, ""
    if-nez v3, :got_contact
    const-string v3, ""
    :got_contact
    invoke-static {v0, v1, v2, v3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->prepareText(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    move-exception v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "prepareForContact: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method

# Tenta enviar o texto do contato atual pelo worker Termux.
# Retorna true se o envio foi ASSUMIDO pelo Termux (sucesso ou erro ja registrado) — nesse
# caso o chamador NAO deve abrir o WhatsApp localmente.
# Retorna false se o modo Termux nao esta ativo -> fluxo local normal (fallback).
.method public static tryTermuxText(Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;)Z
    .locals 7
    .param p0    # servico
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    :try_start_0
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->isTermuxActive(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :not_active
    # numero do contato atual
    const-string v1, ""
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;
    if-nez v2, :have_model
    goto :no_number
    :have_model
    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;
    move-result-object v2
    if-nez v2, :have_list
    goto :no_number
    :have_list
    const-string v3, "currentIndex"
    invoke-static {v3}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-interface {v2}, Ljava/util/List;->size()I
    move-result v4
    if-ge v3, v4, :no_number
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;
    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;
    move-result-object v1
    if-nez v1, :got_number
    const-string v1, ""
    :got_number
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;
    invoke-static {v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->sendViaTermux(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :termux_ok
    # falhou: registra e faz fallback para o envio local
    invoke-static {v0, v1, v3}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->logFailure(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    const/4 v0, 0x0
    return v0
    :termux_ok
    const-string v1, "Envio via Termux concluido."
    invoke-static {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x1
    return v0
    :no_number
    const/4 v0, 0x0
    return v0
    :not_active
    const/4 v0, 0x0
    return v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    move-exception v0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    const-string v3, "tryTermuxText: "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, 0x0
    return v0
.end method
