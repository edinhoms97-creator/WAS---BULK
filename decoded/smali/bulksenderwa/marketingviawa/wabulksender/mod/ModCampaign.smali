.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModCampaign;
.super Ljava/lang/Object;

# WAS Bulk Mod — validacao da lista de contatos ANTES de iniciar a fila (estilo Was a Sender, offline):
#   * normaliza numeros (DDI/DDD), remove 00 e caracteres nao numericos
#   * remove duplicados
#   * remove invalidos (fora de 10..15 digitos)
#   * remove suprimidos (opt-out / falhas persistentes)
# Devolve o relatorio via log local copiavel. Nunca usa rede.

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Valida e limpa a lista de contatos do Message. Retorna quantos contatos sobraram (>=0).
# Em caso de erro devolve -1 e deixa a lista original intacta.
.method public static validate(Landroid/content/Context;Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;)I
    .locals 13
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p1    # Message
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    # v0=lista original  v1=lista nova  v2=HashSet numeros  v3=suprimidos
    # v4=total  v5=i  v6=invalidos  v7=duplicados  v8=suprimidos  v9=mantidos
    # v10=contato atual  v11=numero normalizado  v12=temp
    :try_start_0
    invoke-virtual {p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;
    move-result-object v0
    if-nez v0, :have_list
    const/4 v0, -0x1
    return v0
    :have_list

    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/HashSet;
    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->getSuppressed(Landroid/content/Context;)Ljava/util/ArrayList;
    move-result-object v3

    invoke-interface {v0}, Ljava/util/List;->size()I
    move-result v4
    const/4 v5, 0x0
    const/4 v6, 0x0
    const/4 v7, 0x0
    const/4 v8, 0x0
    const/4 v9, 0x0

    :loop
    if-ge v5, v4, :done_loop
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v10
    instance-of v12, v10, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;
    if-nez v12, :is_contact
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :is_contact
    check-cast v10, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v10}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;
    move-result-object v11
    if-nez v11, :have_num
    const-string v11, ""
    :have_num
    invoke-static {v11}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-static {v10, v11}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModCampaign;->applyCountryCode(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11

    invoke-static {v11}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->isValidPhone(Ljava/lang/String;)Z
    move-result v12
    if-nez v12, :not_invalid
    add-int/lit8 v6, v6, 0x1
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :not_invalid

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :not_suppressed
    add-int/lit8 v8, v8, 0x1
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :not_suppressed

    invoke-virtual {v2, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v12
    if-eqz v12, :not_dup
    add-int/lit8 v7, v7, 0x1
    add-int/lit8 v5, v5, 0x1
    goto :loop
    :not_dup

    invoke-virtual {v2, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    invoke-virtual {v10, v11}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->setMobileNo(Ljava/lang/String;)V
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v9, v9, 0x1
    add-int/lit8 v5, v5, 0x1
    goto :loop

    :done_loop
    invoke-virtual {p1, v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setContactList(Ljava/util/List;)V

    new-instance v12, Ljava/lang/StringBuilder;
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    const-string v0, "Validacao da fila: total="
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v0, " mantidos="
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v0, " invalidos="
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v0, " duplicados="
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v12
    const-string v0, " suprimidos="
    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v12
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-static {p0, v12}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {p0, v9}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->cpSetTotal(Landroid/content/Context;I)V

    move v12, v9
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    return v12
    :catch_0
    move-exception v12
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "ModCampaign.validate falhou: "
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v12}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    move-result-object v12
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V
    const/4 v0, -0x1
    return v0
.end method

# Se o numero normalizado for curto (sem DDI) e houver countryCode no contato, prefixa.
.method private static applyCountryCode(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    if-nez p1, :have_num
    const-string v0, ""
    return-object v0
    :have_num
    if-nez p0, :have_contact
    return-object p1
    :have_contact
    const/16 v0, 0xb
    invoke-virtual {p1}, Ljava/lang/String;->length()I
    move-result v1
    if-lt v1, v0, :try_cc
    return-object p1
    :try_cc
    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :no_cc
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :no_cc
    return-object p1
.end method

# Ficou 0 contatos apos a validacao: registra no log local e avisa o usuario com contexto
# (nunca um toast generico sem explicacao).
.method public static abortEmpty(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "Campanha NAO iniciada: fila vazia apos validacao (invalidos / duplicados / suprimidos). Veja o log do mod."

    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModLog;->log(Landroid/content/Context;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
