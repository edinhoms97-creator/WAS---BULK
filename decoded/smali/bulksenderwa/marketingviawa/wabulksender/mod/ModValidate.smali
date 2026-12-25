.class public final Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;
.super Ljava/lang/Object;

# WAS Bulk Mod — validacao de contatos no estilo Was a Sender (offline).
#  - normalizePhone: limpa e normaliza para DDI+DDD+numero (so digitos)
#  - isValidPhone: 10..15 digitos
#  - isSuppressed / suppress / unsuppress: lista persistente de supressao (opt-out/falhas)
#  - applyVars / spin: variaveis {nome} e spintax {a|b|c} locais, sem rede

.field public static final SUPPRESS_KEY:Ljava/lang/String; = "mod_suppressed"

.method private constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

# Remove tudo que nao for digito e o prefixo 00.
.method public static normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    .param p0    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    if-nez p0, :have
    const-string v0, ""
    return-object v0
    :have
    const-string v0, "[^0-9]"
    const-string v1, ""
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "00"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :done
    const/4 v0, 0x2
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    :done
    return-object p0
.end method

.method public static isValidPhone(Ljava/lang/String;)Z
    .locals 2
    .param p0    # Ljava/lang/String;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 0xa
    if-lt v0, v1, :invalid
    const/16 v1, 0xf
    if-gt v0, v1, :invalid
    const/4 v0, 0x1
    return v0
    :invalid
    const/4 v0, 0x0
    return v0
.end method

# Le a lista de supressao persistida (uma linha por numero).
.method public static getSuppressed(Landroid/content/Context;)Ljava/util/ArrayList;
    .locals 5
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    const-string v1, "mod_suppressed"
    const-string v2, ""
    invoke-static {p0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->getString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :ret
    const-string v2, "\n"
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :ret
    aget-object v4, v1, v3
    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :skip
    aget-object v4, v1, v3
    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :skip
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :ret
    return-object v0
.end method

.method private static saveSuppressed(Landroid/content/Context;Ljava/util/List;)V
    .locals 4
    const-string v0, "\n"
    invoke-static {v0, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "mod_suppressed"
    invoke-static {p0, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public static isSuppressed(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->getSuppressed(Landroid/content/Context;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static suppress(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :ret
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->getSuppressed(Landroid/content/Context;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :ret
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->saveSuppressed(Landroid/content/Context;Ljava/util/List;)V
    :ret
    return-void
.end method

.method public static unsuppress(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    invoke-static {p1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->normalizePhone(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->getSuppressed(Landroid/content/Context;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    invoke-static {p0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModValidate;->saveSuppressed(Landroid/content/Context;Ljava/util/List;)V
    return-void
.end method

.method public static clearSuppressed(Landroid/content/Context;)V
    .locals 2
    .param p0    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    const-string v0, "mod_suppressed"
    const-string v1, ""
    invoke-static {p0, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModPrefs;->putString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

# Substitui {nome}, {numero} e {saudacao} (ola/oi/bom dia conforme hora) — offline.
.method public static applyVars(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6
    .param p0    # texto
    .param p1    # nome do contato (pode ser nulo)
    .param p2    # numero (pode ser nulo)
    if-nez p0, :have
    const-string v0, ""
    return-object v0
    :have
    move-object v0, p0
    const-string v1, "{nome}"
    if-nez p1, :have_name
    const-string v2, ""
    goto :got_name
    :have_name
    move-object v2, p1
    :got_name
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "{numero}"
    if-nez p2, :have_num
    const-string v2, ""
    goto :got_num
    :have_num
    move-object v2, p2
    :got_num
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "{phone}"
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    # {saudacao}
    new-instance v1, Ljava/util/Calendar;
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;
    move-result-object v3
    invoke-static {v3}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;
    move-result-object v1
    const/16 v3, 0xb
    invoke-virtual {v1, v3}, Ljava/util/Calendar;->get(I)I
    move-result v1
    const-string v2, "Boa noite"
    const/16 v3, 0x5
    if-ge v1, v3, :not_madrugada
    const-string v2, "Boa noite"
    goto :got_saud
    :not_madrugada
    const/16 v3, 0xc
    if-ge v1, v3, :not_manha
    const-string v2, "Bom dia"
    goto :got_saud
    :not_manha
    const/16 v3, 0x12
    if-ge v1, v3, :got_saud
    const-string v2, "Boa tarde"
    :got_saud
    const-string v1, "{saudacao}"
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

# Spintax local: troca o primeiro grupo {a|b|c} por uma opcao aleatoria. Repete ate nao haver grupos.
.method public static spin(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    if-nez p0, :have
    const-string v0, ""
    return-object v0
    :have
    move-object v0, p0
    new-instance v1, Ljava/util/Random;
    invoke-direct {v1}, Ljava/util/Random;-><init>()V
    const/4 v2, 0x0
    :loop
    const/16 v3, 0xa
    if-ge v2, v3, :done
    const/16 v3, 0x7b
    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I
    move-result v3
    if-gez v3, :find_close
    goto :done
    :find_close
    add-int/lit8 v4, v3, 0x1
    const/16 v5, 0x7d
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->indexOf(II)I
    move-result v4
    if-gez v4, :do_spin
    goto :done
    :do_spin
    add-int/lit8 v5, v3, 0x1
    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v5
    const-string v6, "\\|"
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v5
    array-length v6, v5
    if-gtz v6, :pick
    goto :done
    :pick
    invoke-virtual {v1, v6}, Ljava/util/Random;->nextInt(I)I
    move-result v6
    aget-object v6, v5, v6
    const/4 v5, 0x0
    invoke-virtual {v0, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3
    add-int/lit8 v5, v4, 0x1
    invoke-virtual {v0, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return-object v0
.end method
