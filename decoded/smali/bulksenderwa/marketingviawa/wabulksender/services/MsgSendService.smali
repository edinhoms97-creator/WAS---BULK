.class public final Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;
.super Landroid/app/Service;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMsgSendService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MsgSendService.kt\nbulksenderwa/marketingviawa/wabulksender/services/MsgSendService\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1035:1\n766#2:1036\n857#2,2:1037\n*S KotlinDebug\n*F\n+ 1 MsgSendService.kt\nbulksenderwa/marketingviawa/wabulksender/services/MsgSendService\n*L\n1008#1:1036\n1008#1:1037,2\n*E\n"
.end annotation


# static fields
.field public static isRunning:Z

# WAS Bulk Mod — controle de notificacao/checkpoint.
.field public static modInstance:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

.field public static modReceiverRegistered:Z

.field public static modReceiver:Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;

.field public static modSkipImage:Z


# instance fields
.field public campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public commonRoomDatabase:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/CommonRoomDatabase;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public context:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public currentIndex:I

.field public documentPath:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public failedList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public isReStart:Z

.field public final mimeTypeMap:Landroid/webkit/MimeTypeMap;

.field public numDocuments:I

.field public numImages:I

.field public sentText:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public sharedPreferenceClass:Lcom/google/SharedPreferenceClass;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public uriList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    const-string v0, ""

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->mimeTypeMap:Landroid/webkit/MimeTypeMap;

    return-void
.end method

.method public static compareThisContact(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;)Z
    .locals 11

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  campaignContactList Number::"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MsgSendService"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "  campaignContactList Name::"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-string v3, "subscribeList"

    invoke-virtual {v0, v3, v2}, Lio/paperdb/Book;->read(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type java.util.ArrayList<bulksenderwa.marketingviawa.wabulksender.unsubscribeContacts.UnsubscribeList>{ kotlin.collections.TypeAliasesKt.ArrayList<bulksenderwa.marketingviawa.wabulksender.unsubscribeContacts.UnsubscribeList> }"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/util/ArrayList;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactNumber()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "  Contact Number::"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactName()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "  Contact Name::"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactNumber()Ljava/lang/String;

    move-result-object v6

    const-string v7, "getContactNumber(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "  compare with name here::"

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v4}, Lkotlin/text/StringsKt__StringsJVMKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    goto :goto_1

    :cond_1
    const-string v6, "  compare with contact here::"

    invoke-static {v1, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lcom/bea/xml/stream/EventScanner$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactNumber()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "+"

    invoke-static {v8, v9}, Lkotlin/text/StringsKt__StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v6, v8}, Landroidx/core/content/ContextCompat$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_2
    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactNumber()Ljava/lang/String;

    move-result-object v8

    const-string v9, " "

    const-string v10, ""

    invoke-static {v6, v9, v10}, Lkotlin/text/StringsKt__StringsJVMKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/unsubscribeContacts/UnsubscribeList;->getContactNumber()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v9, v10}, Lkotlin/text/StringsKt__StringsJVMKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    :goto_1
    if-eqz v4, :cond_0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "  comparedObject::"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v4

    return p0
.end method

.method public static replaceString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "[;/:*?\"<>|&\'-]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    const-string v1, "compile(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ""

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "replaceAll(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method


# virtual methods
.method public final countNumberOfValues(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    iput v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    iput v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numDocuments:I

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "FILE_COUNT"

    const/4 v3, 0x1

    if-eqz v1, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "parse(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v4}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v5

    const-string v6, "content"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v5

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_1
    invoke-virtual {v4}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    invoke-static {v5}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v4, ""

    :goto_2
    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->mimeTypeMap:Landroid/webkit/MimeTypeMap;

    invoke-virtual {v5, v4}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    const-string v5, "image/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    add-int/2addr v1, v3

    iput v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    goto :goto_0

    :cond_3
    const-string/jumbo v5, "video/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_0

    :cond_4
    const-string v5, "audio/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_0

    :cond_5
    const-string v5, "text/x-vcard"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, " is not vcard: "

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v1, :cond_6

    iput-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    :cond_6
    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numDocuments:I

    add-int/2addr v1, v3

    iput v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numDocuments:I

    goto/16 :goto_0

    :cond_7
    iget p1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numDocuments:I

    const-string v1, "isContainOneDocument"

    if-ne p1, v3, :cond_8

    const-string p1, "is contain only 1 document: "

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "  documentPath: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_3

    :cond_8
    invoke-static {v1, v0}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    :goto_3
    return-void
.end method

.method public final createNotificationChannel(Ljava/lang/String;)V
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    invoke-static {}, Lorg/apache/commons/lang3/time/DurationUtils$$ExternalSyntheticApiModelOutline11;->m()V

    invoke-static {p1}, Lcom/bumptech/glide/load/resource/bitmap/Downsampler$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/exoplayer2/AudioFocusManager$$ExternalSyntheticApiModelOutline1;->m(Landroid/app/NotificationChannel;)V

    const-string v2, "notification"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/app/NotificationManager;

    invoke-static {v2, v1}, Lcom/google/android/exoplayer2/AudioFocusManager$$ExternalSyntheticApiModelOutline2;->m(Landroid/app/NotificationManager;Landroid/app/NotificationChannel;)V

    :cond_0
    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0d0132

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v2, v2, 0x30

    if-eqz v2, :cond_2

    const/16 v4, 0x10

    if-eq v2, v4, :cond_2

    const/16 v4, 0x20

    if-eq v2, v4, :cond_1

    goto :goto_0

    :cond_1
    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    goto :goto_0

    :cond_2
    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0d0133

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    :goto_0
    new-instance v2, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v2, p0, p1}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object p1, v2, Landroidx/core/app/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    const v3, 0x7f08041a

    iput v3, p1, Landroid/app/Notification;->icon:I

    new-instance p1, Landroid/content/Intent;

    const-class v3, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    invoke-direct {p1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ACTION_STOP"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x4000000

    const/4 v4, 0x0

    invoke-static {p0, v4, p1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    const v3, 0x7f0a04a6

    invoke-virtual {v1, v3, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const/16 p1, 0x21

    const/4 v1, 0x1

    if-lt v0, p1, :cond_3

    const-string p1, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, Landroidx/core/app/NotificationManagerCompat;

    invoke-direct {p1, p0}, Landroidx/core/app/NotificationManagerCompat;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    goto :goto_1

    :cond_3
    new-instance p1, Landroidx/core/app/NotificationManagerCompat;

    invoke-direct {p1, p0}, Landroidx/core/app/NotificationManagerCompat;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroidx/core/app/NotificationManagerCompat;->notify(ILandroid/app/Notification;)V

    :goto_1
    return-void
.end method

.method public final onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1    # Landroid/content/Intent;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final onCreate()V
    .locals 4

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const/4 v0, 0x1

    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isRunning:Z

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/CommonRoomDatabase;->getDatabase(Landroid/content/Context;)Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/CommonRoomDatabase;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->commonRoomDatabase:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/CommonRoomDatabase;

    new-instance v0, Lcom/google/SharedPreferenceClass;

    invoke-direct {v0, p0}, Lcom/google/SharedPreferenceClass;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    const/4 v0, 0x0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    :cond_0
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    sput-object v0, Lcom/pixplicity/easyprefs/library/Prefs;->mPrefs:Landroid/content/SharedPreferences;

    iput-object p0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->context:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    const-string v0, "IsFile"

    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "IsText"

    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "isOneDocument"

    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "inProcess"

    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    # WAS Bulk Mod: registrar receiver de controle (Pausar/Retomar/Parar) e guardar instancia
    sput-object p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modInstance:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->syncTotal(Landroid/content/Context;)V

    sget-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiverRegistered:Z

    if-eqz v0, :mod_rec_done

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;

    invoke-direct {v0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;-><init>()V

    sput-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiver:Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_PAUSE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_RESUME:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNotify;->ACTION_MOD_STOP:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/4 v0, 0x1

    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiverRegistered:Z

    :mod_rec_done
    # fim WAS Bulk Mod

    return-void
.end method

.method public final onDestroy()V
    .locals 3

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "MsgSendService"

    const-string v1, "  onDestroyed called"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    # WAS Bulk Mod: desregistra o receiver de controle e solta a referencia estatica
    sget-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiverRegistered:Z

    if-eqz v0, :mod_no_unregister

    :try_start_mod_unreg
    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiver:Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;

    if-eqz v0, :mod_unreg_done

    invoke-virtual {p0, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_mod_unreg
    .catch Ljava/lang/Exception; {:try_start_mod_unreg .. :try_end_mod_unreg} :catch_mod_unreg

    const/4 v0, 0x0

    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiverRegistered:Z

    sput-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiver:Lbulksenderwa/marketingviawa/wabulksender/mod/ModControlReceiver;
    goto :mod_no_unregister

    :mod_unreg_done
    const/4 v0, 0x0

    sput-boolean v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modReceiverRegistered:Z

    :catch_mod_unreg
    move-exception v0

    :mod_no_unregister
    const/4 v0, 0x0

    sput-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->modInstance:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    # encerra a notificacao de progresso e limpa pausa/checkpoint do contato
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->onServiceDestroyed(Landroid/content/Context;)V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .locals 28
    .param p1    # Landroid/content/Intent;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "intent"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, " msgSend ACTION_STOP_HERE:"

    const-string v6, "isCaptionWithImageEnabled"

    const-string v7, "isNonWhatsapp"

    const-string v8, "isFrom"

    const-string v9, "getFilePathMessages(...)"

    const-string v10, "totalSize"

    const-string v12, "campNormalBundle"

    const-string v13, "isRestart"

    const-string v14, "currentRestartIndex"

    const-string v15, "isContainOneDocument"

    const-string v5, "MsgSendService"

    const-string v11, "WhatsappAccessibilityService"

    move-object/from16 v16, v15

    const-string v15, "currentIndex"

    move-object/from16 v17, v9

    if-eqz v3, :cond_d

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d

    const-string v3, "ACTION_STOP"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v9, "isOneDocument"

    move-object/from16 v18, v4

    const-string v4, "IsCaptionWithImage"

    move-object/from16 v19, v11

    const-string/jumbo v11, "uriSize"

    move-object/from16 v20, v2

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    invoke-virtual {v1, v8, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    move-object/from16 v21, v8

    const-string v8, "MsgService isFrom::"

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x0

    invoke-static {v3, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v3, v10}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v3, v11}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v4, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v9, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v7, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v13, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v3, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v6, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v3

    invoke-virtual {v3, v12}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->stopService()V

    new-instance v5, Landroid/os/Handler;

    invoke-direct {v5}, Landroid/os/Handler;-><init>()V

    new-instance v8, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$$ExternalSyntheticLambda1;

    invoke-direct {v8, v2, v0, v1, v3}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$$ExternalSyntheticLambda1;-><init>(ILbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;Landroid/content/Intent;Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v5, v8, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_0
    move-object/from16 v21, v8

    :goto_0
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    :goto_1
    const/4 v1, 0x2

    goto/16 :goto_7

    :sswitch_0
    const-string v2, "ACTION_STOP_HERE"

    move-object/from16 v3, v20

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move-object/from16 v2, v18

    move-object/from16 v8, v19

    invoke-static {v8, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    invoke-static {v2, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v2, v10}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v2, v11}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v4, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v9, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v7, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v13, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v2, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v6, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    move-object/from16 v3, v21

    const/4 v2, 0x1

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v3, :cond_2

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setVisibilityProgressView(I)V

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setVisibilityTransparentOverlay(I)V

    :cond_2
    invoke-virtual {v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->updateStatusHere(IZ)V

    goto :goto_1

    :sswitch_1
    move-object/from16 v8, v19

    move-object/from16 v3, v20

    const-string v1, "ACTION_SEND_FILE"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, " msgSend ACTION_SEND_FILE:"

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v1

    invoke-virtual {v1, v12}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    move-object/from16 v4, v17

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->countNumberOfValues(Ljava/util/List;)V

    const/4 v9, 0x0

    :goto_2
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_6

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_5

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_3
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendFiles()V

    goto/16 :goto_1

    :sswitch_2
    move-object/from16 v4, v17

    move-object/from16 v8, v19

    move-object/from16 v3, v20

    const-string v1, "ACTION_CAPTION_TEXT"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto/16 :goto_1

    :cond_7
    const-string v1, " msgSend ACTION_CAPTION_TEXT::"

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v1

    invoke-virtual {v1, v12}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->countNumberOfValues(Ljava/util/List;)V

    const/4 v9, 0x0

    :goto_4
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_8

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    :cond_8
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendOneImageAndText()V

    goto/16 :goto_1

    :sswitch_3
    move-object/from16 v4, v17

    move-object/from16 v8, v19

    move-object/from16 v3, v20

    const-string v1, "ACTION_ONE_DOCUMENT"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto/16 :goto_1

    :cond_9
    const-string v1, " msgSend ACTION_ONE_DOCUMENT::"

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v1

    invoke-virtual {v1, v12}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->countNumberOfValues(Ljava/util/List;)V

    const/4 v9, 0x0

    :goto_5
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_c

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_a
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    :goto_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_c
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendOneDocumentFiles()V

    goto/16 :goto_1

    :goto_7
    return v1

    :cond_d
    move-object v2, v4

    move-object v3, v8

    move-object v8, v11

    move-object/from16 v4, v17

    const-string v9, " next number here::"

    invoke-static {v8, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v9, "isStared"

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v11

    move-object/from16 v17, v6

    const-string v6, " contain in list"

    move-object/from16 v21, v3

    const-string v3, "IsTaskRun"

    move-object/from16 v18, v2

    const-string v2, "/"

    move-object/from16 v19, v8

    const-string v8, "indexCount"

    move-object/from16 v20, v2

    const-string v2, "get(...)"

    move-object/from16 v22, v8

    const-string v8, "+"

    move-object/from16 v23, v6

    const-string v6, "getContactName(...)"

    move-object/from16 v24, v8

    const-string v8, "getTextMessage(...)"

    if-nez v11, :cond_28

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v11

    invoke-virtual {v11, v12}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    iput-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    const/4 v11, 0x0

    invoke-virtual {v1, v13, v11}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v12

    iput-boolean v12, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v12, :cond_e

    const/4 v11, 0x1

    invoke-static {v13, v11}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v11, "failedList"

    invoke-virtual {v1, v11}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v11

    iput-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    invoke-static {v11, v10}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    goto :goto_8

    :cond_e
    iget-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    invoke-static {v11, v10}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    :goto_8
    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    iput v10, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iput-object v10, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v10, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v10}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v10

    invoke-static {v10, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->countNumberOfValues(Ljava/util/List;)V

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    const/4 v10, 0x0

    :goto_9
    if-ge v10, v4, :cond_11

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_f

    iget-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x1

    if-eq v11, v12, :cond_f

    iget-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    iget-object v12, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_10

    iget-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    const/4 v12, 0x1

    if-eq v11, v12, :cond_10

    iget-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v12, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_f
    iget-object v11, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v12, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10
    :goto_a
    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    :cond_11
    const/4 v10, 0x1

    invoke-static {v3, v10}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v10, v9}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->startNotification()V

    iget-boolean v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v3, :cond_12

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    :cond_12
    invoke-static {v7}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_16

    iget-boolean v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v3, :cond_14

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->compareThisContact(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-static {v2, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    const-string v2, "------1"

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    const/4 v2, 0x1

    goto :goto_b

    :cond_13
    const/4 v2, 0x0

    :goto_b
    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v4, :cond_18

    :try_start_0
    const-string v4, "------2"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v6

    iget-object v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v10, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v9}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v11, v24

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v7, v6}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->updateContactDetails(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_d

    :cond_14
    move-object/from16 v11, v24

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->compareThisContact(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;)Z

    move-result v2

    if-eqz v2, :cond_15

    move-object/from16 v9, v23

    invoke-static {v5, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-static {v2, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    const/4 v2, 0x1

    goto :goto_c

    :cond_15
    const/4 v2, 0x0

    :goto_c
    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v4, :cond_18

    :try_start_1
    iget-object v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v7

    iget v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v6

    iget v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v6

    iget-object v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v9}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v9

    iget v10, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v9}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v7, v6}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->updateContactDetails(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_d

    :cond_16
    move-object/from16 v11, v24

    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v2, :cond_17

    :try_start_2
    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    iget v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    iget v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v4

    iget-object v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v6

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->updateContactDetails(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :cond_17
    const/4 v2, 0x0

    const/4 v3, 0x0

    :catch_1
    :cond_18
    :goto_d
    const-string v4, "isResume"

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_1a

    move-object/from16 v6, v22

    const/4 v4, 0x1

    invoke-static {v4, v6}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v4, :cond_19

    iget-object v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    if-eqz v7, :cond_19

    :try_start_3
    iget v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move-object/from16 v9, v20

    :try_start_4
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setCurrentCampaignText(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    goto :goto_e

    :catch_2
    :cond_19
    move-object/from16 v9, v20

    goto :goto_e

    :cond_1a
    move-object/from16 v9, v20

    move-object/from16 v6, v22

    :catch_3
    :goto_e
    iget-boolean v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v4, :cond_1b

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    if-eqz v4, :cond_1c

    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v4, :cond_1c

    :try_start_5
    iget-object v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "1/"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setCurrentCampaignText(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_f

    :cond_1b
    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getLastId()I

    move-result v4

    const/4 v7, 0x1

    add-int/2addr v4, v7

    invoke-static {v4, v6}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    if-eqz v4, :cond_1c

    sget-object v6, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v6, :cond_1c

    :try_start_6
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getLastId()I

    move-result v4

    add-int/2addr v4, v7

    iget-object v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setCurrentCampaignText(Ljava/lang/String;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    :catch_4
    :cond_1c
    :goto_f
    const-string v4, "------3"

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    const-string v6, "currentIndex::"

    invoke-static {v4, v6, v5}, Landroidx/exifinterface/media/ExifInterface$$ExternalSyntheticOutline0;->m(ILjava/lang/String;Ljava/lang/String;)V

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " list size::"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, " isCompared::"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v3, :cond_1f

    if-eqz v2, :cond_1f

    move-object/from16 v2, v18

    move-object/from16 v3, v19

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    invoke-static {v13, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v2, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    move-object/from16 v3, v21

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v3, :cond_1d

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setVisibilityProgressView(I)V

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setVisibilityTransparentOverlay(I)V

    :cond_1d
    invoke-virtual {v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->updateStatusHere(IZ)V

    :catch_5
    :cond_1e
    :goto_10
    const/4 v1, 0x2

    goto/16 :goto_15

    :cond_1f
    move-object/from16 v3, v19

    const-string v1, " else--:"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v1, :cond_20

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto :goto_10

    :cond_20
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_21

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_21

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto :goto_10

    :cond_21
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_23

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v1, :cond_22

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_23

    :cond_22
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto :goto_10

    :cond_23
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_25

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_25

    iget v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    if-eqz v1, :cond_25

    move-object/from16 v1, v17

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    # WAS Bulk Mod: com midia anexada o PADRAO e enviar IMAGEM e DEPOIS TEXTO.
    # O app original decidia por isCaptionWithImageEnabled (default false -> texto primeiro).
    # Aqui a ordem passa a ser governada por ModHooks.isImageFirst() (default = true).
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->isImageFirst(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_24

    # WAS Bulk Mod: retomada sem duplicar imagem (imageSent && !textSent -> vai direto ao texto)
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->mustSkipImage(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :mod_do_image

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto/16 :goto_10

    :mod_do_image
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendOneImageAndText()V

    goto/16 :goto_10

    :cond_24
    # WAS Bulk Mod: ordem "texto -> imagem" explicita (IsCaptionWithImage=false faz a
    # acessibilidade disparar ACTION_SEND_FILE com a imagem logo apos o texto).
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->applyOrderForText(Landroid/content/Context;)V

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto/16 :goto_10

    :cond_25
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_26

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_26

    iget v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    if-nez v1, :cond_26

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto/16 :goto_10

    :cond_26
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_27

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendOneDocumentFiles()V

    goto/16 :goto_10

    :cond_27
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendFiles()V

    goto/16 :goto_10

    :cond_28
    move-object/from16 v25, v17

    move-object/from16 v1, v19

    move-object/from16 v27, v20

    move-object/from16 v26, v21

    move-object/from16 v9, v23

    move-object/from16 v11, v24

    move-object/from16 v17, v8

    move-object/from16 v8, v18

    move-object/from16 v18, v13

    const-string v13, " in start not 0 else"

    invoke-static {v1, v13}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v13

    invoke-static {v10}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    if-le v13, v10, :cond_29

    const-string v2, " in start not 0 else totalSize"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    invoke-static {v3, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    goto/16 :goto_10

    :cond_29
    invoke-static {v3}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v3

    invoke-virtual {v3, v12}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    iput-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v3

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->countNumberOfValues(Ljava/util/List;)V

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_11
    if-ge v4, v3, :cond_2a

    iget-object v10, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    iget-object v12, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v12}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_2a
    # WAS Bulk Mod: contato concluido (imagem+texto) -> limpa checkpoint do contato e atualiza notificacao
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->onContactDone(Landroid/content/Context;)V

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-static {v3, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v3

    iput v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    iget-boolean v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v3, :cond_2b

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    invoke-static {v3, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    :cond_2b
    invoke-static {v7}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_30

    iget-boolean v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v3, :cond_2e

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->compareThisContact(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-static {v2, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-static {v2, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    sget-object v2, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v2, :cond_2c

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v5, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->updateContactDetails(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    const/4 v2, 0x1

    goto/16 :goto_13

    :cond_2d
    const/4 v2, 0x0

    goto/16 :goto_13

    :cond_2e
    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    iget-object v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v7

    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->compareThisContact(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-static {v5, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-static {v2, v15}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    const/4 v2, 0x1

    goto :goto_12

    :cond_2f
    const/4 v2, 0x0

    :goto_12
    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v4

    iput v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v4, :cond_31

    iget-object v5, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v5

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v6

    iget v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v7

    iget v9, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->currentIndex:I

    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->updateContactDetails(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_13

    :cond_30
    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_31
    :goto_13
    invoke-static {v15}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v4

    if-ne v4, v3, :cond_33

    if-eqz v2, :cond_33

    invoke-static {v1, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v1, v18

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    invoke-static {v2, v14}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    move-object/from16 v1, p1

    move-object/from16 v3, v26

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v3, :cond_32

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setVisibilityProgressView(I)V

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setVisibilityTransparentOverlay(I)V

    :cond_32
    invoke-virtual {v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->updateStatusHere(IZ)V

    goto/16 :goto_10

    :cond_33
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v3, v17

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_34

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_34

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_34

    const-string v2, " MSGSENDSERVICE if sendTextMessage"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto/16 :goto_14

    :cond_34
    const-string v2, " else "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_36

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eqz v2, :cond_35

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x2

    if-lt v2, v4, :cond_36

    :cond_35
    const-string v2, " MSGSENDSERVICE sendTextMessage "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto/16 :goto_14

    :cond_36
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_38

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_38

    iget v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    if-eqz v2, :cond_38

    const-string v2, " MSGSENDSERVICE sendOneImageAndText "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object/from16 v1, v25

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendOneImageAndText()V

    goto :goto_14

    :cond_37
    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto :goto_14

    :cond_38
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_39

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_39

    iget v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->numImages:I

    if-nez v2, :cond_39

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_39

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendTextMessage()V

    goto :goto_14

    :cond_39
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3a

    invoke-static/range {v16 .. v16}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    const-string v2, " MSGSENDSERVICE sendOneDocumentFiles "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendOneDocumentFiles()V

    goto :goto_14

    :cond_3a
    const-string v2, " MSGSENDSERVICE sendFiles "

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sendFiles()V

    :goto_14
    invoke-static/range {v22 .. v22}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    move-object/from16 v2, v22

    invoke-static {v1, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    if-eqz v2, :cond_1e

    sget-object v3, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->dialogViews:Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;

    if-eqz v3, :cond_1e

    iget-boolean v4, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z

    if-eqz v4, :cond_3b

    :try_start_7
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v5, v27

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setCurrentCampaignText(Ljava/lang/String;)V

    goto/16 :goto_10

    :cond_3b
    move-object/from16 v5, v27

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews;->setCurrentCampaignText(Ljava/lang/String;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    goto/16 :goto_10

    :goto_15
    return v1

    :sswitch_data_0
    .sparse-switch
        -0x7f9d51a3 -> :sswitch_3
        -0x309bc491 -> :sswitch_2
        -0x7390af6 -> :sswitch_1
        0x5859d344 -> :sswitch_0
    .end sparse-switch
.end method

.method public final sendFiles()V
    .locals 11
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    const-string v0, "substring(...)"

    const-string v1, "WhatsappAccessibilityService"

    const-string v2, "@s.whatsapp.net"

    const-string v3, "  mobile no::"

    const-string v4, "  country code::"

    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x1

    if-lt v5, v6, :cond_0

    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    const-string/jumbo v7, "uriSize"

    invoke-static {v5, v7}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    :cond_0
    :try_start_0
    iget-boolean v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "getMobileNo(...)"

    const-string v8, "currentIndex"

    const-string v9, "+"

    if-eqz v5, :cond_2

    :try_start_1
    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_4

    :cond_1
    :goto_0
    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    iget-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v3

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v4

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_3
    :goto_1
    iget-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    const-string v3, "IsFile"

    invoke-static {v3, v6}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const/16 v3, 0x2b

    invoke-static {v5, v3}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v4

    add-int/2addr v4, v6

    invoke-virtual {v5, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$Companion;->m7980k(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const/high16 v7, 0x10000000

    invoke-virtual {v4, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v7, "jid"

    invoke-static {v5, v3}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v3

    add-int/2addr v3, v6

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getFilePathMessages()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/4 v2, 0x0

    const-string v3, "isContainOneDocument"

    const-string v5, "android.intent.action.SEND"

    const-string v7, "skip_preview"

    const-string v8, "android.intent.extra.STREAM"

    const-string v9, "*/*"

    if-ne v0, v6, :cond_4

    :try_start_2
    invoke-static {v3}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v4, v9}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".provider"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/io/File;

    iget-object v9, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    invoke-direct {v5, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v3, v5}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v4, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v4, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_3
    .catch Landroid/content/ActivityNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto/16 :goto_3

    :cond_4
    :try_start_4
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v6, :cond_5

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v4, v9}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {v4, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v4, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v10, 0x2

    if-ne v0, v10, :cond_6

    invoke-static {v3}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v4, v9}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Parcelable;

    invoke-virtual {v4, v8, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v4, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    goto :goto_2

    :cond_6
    const-string v0, "android.intent.action.SEND_MULTIPLE"

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v4, v9}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v4, v0, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v4, v8, v0}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    :cond_7
    invoke-virtual {v4, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :goto_2
    invoke-virtual {v4, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    if-eqz v0, :cond_8

    :try_start_5
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v4}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_5
    .catch Landroid/content/ActivityNotFoundException; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :catch_1
    :cond_8
    :goto_3
    :try_start_6
    const-string v0, " startActivity sendFiles::"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    goto :goto_5

    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " send files exception::"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_5
    return-void
.end method

.method public final sendOneDocumentFiles()V
    .locals 11
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    const-string v0, "substring(...)"

    const-string v1, "@s.whatsapp.net"

    const-string v2, "  mobile no::"

    const-string v3, "  country code::"

    const-string v4, "WhatsappAccessibilityService"

    const-string v5, " sendOneDocumentFiles()"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v5, "isOneDocument"

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    :try_start_0
    iget-boolean v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "getMobileNo(...)"

    const-string v8, "currentIndex"

    const-string v9, "+"

    if-eqz v5, :cond_1

    :try_start_1
    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_3

    :cond_0
    :goto_0
    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_2
    :goto_1
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getTextMessage(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "{ContactName}"

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v7

    invoke-static {v8}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v8

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "getContactName(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3, v7}, Lkotlin/text/StringsKt__StringsJVMKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2
    iput-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    # WAS Bulk Mod: rotatividade M1..M6 + variaveis + spintax (offline)
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->prepareForContact(Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;)V

    const-string v2, "IsFile"

    invoke-static {v2, v6}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const/16 v2, 0x2b

    invoke-static {v5, v2}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v3

    add-int/2addr v3, v6

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$Companion;->m7980k(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const/high16 v7, 0x10000000

    invoke-virtual {v3, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v7, "jid"

    invoke-static {v5, v2}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v5, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, " send files"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "android.intent.action.SEND"

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "*/*"

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.STREAM"

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "skip_preview"

    const/4 v1, 0x0

    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v3, v6}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->documentPath:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_4

    const-string v0, " startActivity sendOneDocumentFiles::"

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :goto_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :catch_1
    :cond_4
    :goto_4
    return-void
.end method

.method public final sendOneImageAndText()V
    .locals 13
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->onImageStart(Landroid/content/Context;)V

    const-string v0, "substring(...)"

    const-string v1, "currentIndex"

    const-string v2, "@s.whatsapp.net"

    const-string v3, " uriList.get(0)::"

    const-string v4, " caption with image::"

    const-string v5, "  mobile no::"

    const-string v6, "  country code::"

    const-string v7, "WhatsappAccessibilityService"

    const-string v8, " sendOneImageAndText::"

    invoke-static {v7, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v8, "IsText"

    const/4 v9, 0x1

    invoke-static {v8, v9}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string/jumbo v8, "uriSize"

    invoke-static {v9, v8}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    const-string v8, "IsCaptionWithImage"

    invoke-static {v8, v9}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    :try_start_0
    iget-object v8, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v8}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v8

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v8}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_0

    iget-object v8, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v8}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v8

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_2

    :cond_0
    iget-object v8, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v8}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v8

    const-string v10, "getTextMessage(...)"

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v10, "{ContactName}"

    iget-object v11, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v11

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v12

    invoke-interface {v11, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v11}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "getContactName(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8, v10, v11}, Lkotlin/text/StringsKt__StringsJVMKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_0
    iput-object v8, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    iget-boolean v8, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, "getMobileNo(...)"

    const-string v11, "+"

    if-eqz v8, :cond_2

    :try_start_1
    iget-object v8, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v8}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v8}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1

    iget-object v10, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v10}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_1
    iget-object v10, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v5

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v5

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v1

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_3
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "IsFile"

    invoke-static {v1, v9}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v1, "isUnsubscribeEnabled"

    invoke-static {v1, v4}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "isNonWhatsapp"

    invoke-static {v1}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f1203b1

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    :cond_4
    const/16 v1, 0x2b

    invoke-static {v8, v1}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v3

    add-int/2addr v3, v9

    invoke-virtual {v8, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$Companion;->m7980k(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const/high16 v5, 0x10000000

    invoke-virtual {v3, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v5, "jid"

    invoke-static {v8, v1}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v1

    add-int/2addr v1, v9

    invoke-virtual {v8, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v5, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "image/*"

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.TEXT"

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.STREAM"

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Parcelable;

    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v3, v9}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v0, :cond_5

    :try_start_2
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v3}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v1, " exception::"

    invoke-static {v1, v0, v7}, Landroidx/fragment/app/DialogFragment$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :catch_1
    :cond_5
    :goto_3
    # WAS Bulk Mod: imagem disparada (checkpoint por etapa)
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->markImageSent(Landroid/content/Context;)V
    return-void
.end method

.method public final sendTextMessage()V
    .locals 12
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->onTextStart(Landroid/content/Context;)V

    const-string v0, " ignored::"

    const-string v1, "https://api.whatsapp.com/send?phone="

    const-string v2, "  mobile no::"

    const-string v3, "  country code::"

    const-string v4, " text mobile no::"

    const-string v5, " text country code::"

    :try_start_0
    iget-boolean v6, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isReStart:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v7, "getMobileNo(...)"

    const-string v8, "WhatsappAccessibilityService"

    const-string v9, "currentIndex"

    const-string v10, "+"

    if-eqz v6, :cond_1

    :try_start_1
    iget-object v6, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v6}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_0

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_3

    :cond_0
    :goto_0
    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->failedList:Ljava/util/ArrayList;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v7}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v8, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getMobileNo()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->replaceString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getCountryCode()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_2
    :goto_1
    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getCountryCode()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v2

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_3
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getTextMessage()Ljava/lang/String;

    move-result-object v2

    const-string v3, "getTextMessage(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string/jumbo v3, "{ContactName}"

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->campMsgModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getContactList()Ljava/util/List;

    move-result-object v4

    invoke-static {v9}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v5

    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;

    invoke-virtual {v4}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;->getContactName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getContactName(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt__StringsJVMKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2
    iput-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    # WAS Bulk Mod: rotatividade M1..M6 + variaveis + spintax (offline)
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->prepareForContact(Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;)V

    const-string v2, "isUnsubscribeEnabled"

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, "isNonWhatsapp"

    invoke-static {v2}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f1203b1

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    :cond_4
    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-lt v2, v3, :cond_5

    const-string/jumbo v2, "uriSize"

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->uriList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-static {v4, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    :cond_5
    const-string v2, "IsText"

    invoke-static {v2, v3}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const/16 v2, 0x2b

    invoke-static {v6, v2}, Lkotlin/text/StringsKt__StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;C)I

    move-result v2

    add-int/2addr v2, v3

    invoke-virtual {v6, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "substring(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$Companion;->m7980k(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    # WAS Bulk Mod: modo Termux (sem janela flutuante) — envia pelo worker local se ativo.
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModSend;->tryTermuxText(Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;)Z

    move-result v2

    if-eqz v2, :mod_local_send

    goto :goto_4

    :mod_local_send
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v3, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sentText:Ljava/lang/String;

    const-string v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&text="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "com.whatsapp"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :try_start_2
    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->context:Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v1, " startActivity::"

    invoke-static {v8, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Landroid/content/ActivityNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catch_1
    move-exception v1

    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :goto_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6
    :goto_4
    # WAS Bulk Mod: texto disparado (checkpoint por etapa)
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModHooks;->markTextSent(Landroid/content/Context;)V
    return-void
.end method

.method public final startNotification()V
    .locals 5

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const v2, 0x7f120049

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getString(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->createNotificationChannel(Ljava/lang/String;)V

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x4000000

    const/4 v3, 0x0

    invoke-static {p0, v3, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v3, "Message send implemented by foreground service."

    invoke-static {v3}, Landroidx/core/app/NotificationCompat$Builder;->limitCharSequenceLength(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    iput-object v3, v1, Landroidx/core/app/NotificationCompat$Builder;->mContentTitle:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, v1, Landroidx/core/app/NotificationCompat$Builder;->mNotification:Landroid/app/Notification;

    iput-wide v2, v4, Landroid/app/Notification;->when:J

    const/high16 v2, 0x7f0f0000

    iput v2, v4, Landroid/app/Notification;->icon:I

    const/4 v2, 0x2

    iput v2, v1, Landroidx/core/app/NotificationCompat$Builder;->mPriority:I

    iput-object v0, v1, Landroidx/core/app/NotificationCompat$Builder;->mFullScreenIntent:Landroid/app/PendingIntent;

    const/16 v0, 0x80

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setFlag(IZ)V

    new-instance v0, Landroid/content/Intent;

    const-class v3, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    invoke-direct {v0, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ACTION_STOP"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :goto_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return-void
.end method

.method public final stopService()V
    .locals 4

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "notification"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->cancel(I)V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " stop service::"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WhatsappAccessibilityService"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public final updateStatusHere(IZ)V
    .locals 9

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object v0

    const-string v1, "campNormalBundle"

    invoke-virtual {v0, v1}, Lio/paperdb/Book;->read(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    const-string v0, "currentIndex"

    invoke-static {v0}, Lcom/pixplicity/easyprefs/library/Prefs;->getInt$1(Ljava/lang/String;)I

    move-result v5

    sget-object v0, Lkotlinx/coroutines/Dispatchers;->Default:Lkotlinx/coroutines/scheduling/DefaultScheduler;

    sget-object v0, Lkotlinx/coroutines/internal/MainDispatcherLoader;->dispatcher:Lkotlinx/coroutines/MainCoroutineDispatcher;

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/internal/ContextScope;

    move-result-object v0

    new-instance v8, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$updateStatusHere$1;

    const/4 v7, 0x0

    move-object v1, v8

    move-object v2, p0

    move v3, p2

    move v6, p1

    invoke-direct/range {v1 .. v7}, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService$updateStatusHere$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;ZLbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;IILkotlin/coroutines/Continuation;)V

    invoke-static {v0, v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)V

    return-void
.end method
