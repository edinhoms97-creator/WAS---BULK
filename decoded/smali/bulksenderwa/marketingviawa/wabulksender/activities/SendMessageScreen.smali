.class public final Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;
.super Landroidx/appcompat/app/AppCompatActivity;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Lbulksenderwa/marketingviawa/wabulksender/interfaces/DbInsertCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$Companion;,
        Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$ListPopupWindowAdapter;,
        Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$SpinnerListPopupWindowAdapter;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSendMessageScreen.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SendMessageScreen.kt\nbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen\n+ 2 Strings.kt\nkotlin/text/StringsKt__StringsKt\n*L\n1#1,1349:1\n107#2:1350\n79#2,22:1351\n107#2:1373\n79#2,22:1374\n107#2:1396\n79#2,22:1397\n107#2:1419\n79#2,22:1420\n107#2:1442\n79#2,22:1443\n107#2:1465\n79#2,22:1466\n107#2:1488\n79#2,22:1489\n107#2:1511\n79#2,22:1512\n107#2:1534\n79#2,22:1535\n107#2:1557\n79#2,22:1558\n*S KotlinDebug\n*F\n+ 1 SendMessageScreen.kt\nbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen\n*L\n383#1:1350\n383#1:1351,22\n407#1:1373\n407#1:1374,22\n417#1:1396\n417#1:1397,22\n420#1:1419\n420#1:1420,22\n422#1:1442\n422#1:1443,22\n425#1:1465\n425#1:1466,22\n432#1:1488\n432#1:1489,22\n438#1:1511\n438#1:1512,22\n1230#1:1534\n1230#1:1535,22\n1265#1:1557\n1265#1:1558,22\n*E\n"
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public final avaiPackageList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public campaignContactListViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListViewModel;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public contactList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactList;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public contactResultList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lbulksenderwa/marketingviawa/wabulksender/kotlincontacthelper/model/Contact;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public delay:J

.field public fileMessageSelectionAdapter:Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public isAccessibilityRestart:Z

.field public isFromPermission:Z

.field public final maxAttachmentCount:I

.field public final message:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public messageViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public final numberList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final packageList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final selectFileLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final selectImageLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final selectMsgList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public final selectTemplateLauncher:Landroidx/activity/result/ActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/result/ActivityResultLauncher<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public sendMessageType:I

.field public sharedPreferenceClass:Lcom/google/SharedPreferenceClass;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field public final vcfFiles:Ljava/util/ArrayList;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectMsgList:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->contactList:Ljava/util/List;

    const/16 v0, 0x1e

    iput v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->maxAttachmentCount:I

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-direct {v0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->message:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    const-wide/16 v0, 0x5

    iput-wide v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->delay:J

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->avaiPackageList:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->packageList:Ljava/util/ArrayList;

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda5;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda5;-><init>(Landroidx/appcompat/app/AppCompatActivity;I)V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda6;-><init>(Landroidx/appcompat/app/AppCompatActivity;)V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;

    invoke-direct {v0}, Landroidx/activity/result/contract/ActivityResultContract;-><init>()V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda7;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p0, v0, v1}, Landroidx/activity/ComponentActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;

    move-result-object v0

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectTemplateLauncher:Landroidx/activity/result/ActivityResultLauncher;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->numberList:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->contactResultList:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->vcfFiles:Ljava/util/ArrayList;

    return-void
.end method

.method public static final synthetic access$exportContact(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->exportContact(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method private final exportContact(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 7
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    const-string v0, "\r\n"

    const-string v1, "Contact exported successfully to: "

    const-string v2, "TEL;TYPE=CELL:"

    const-string v3, "FN:"

    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    new-instance v5, Ljava/io/OutputStreamWriter;

    invoke-direct {v5, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    const-string v6, "BEGIN:VCARD\r\n"

    invoke-virtual {v5, v6}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v6, "VERSION:3.0\r\n"

    invoke-virtual {v5, v6}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string p1, "END:VCARD\r\n"

    invoke-virtual {v5, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/OutputStreamWriter;->flush()V

    invoke-virtual {v5}, Ljava/io/OutputStreamWriter;->close()V

    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V

    const-string p1, "VCFExporter"

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public final addImageAndVideo(Landroidx/activity/result/ActivityResult;)V
    .locals 9
    .param p1    # Landroidx/activity/result/ActivityResult;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    const-string v0, "result"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, -0x1

    const-string v1, "fileUri: "

    iget v2, p1, Landroidx/activity/result/ActivityResult;->resultCode:I

    if-ne v2, v0, :cond_4

    iget-object p1, p1, Landroidx/activity/result/ActivityResult;->data:Landroid/content/Intent;

    if-eqz p1, :cond_4

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    const v2, 0x7f120081

    const/16 v3, 0x1f

    const/4 v4, 0x3

    const/4 v5, 0x0

    iget-object v6, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectMsgList:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v0

    move v1, v5

    :goto_0
    if-ge v1, v0, :cond_5

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v7, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object v7

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-virtual {v8, v7, v4}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v8, v3, :cond_0

    :try_start_1
    invoke-virtual {v7}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_2

    :cond_1
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v7

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v7, v4}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v3, :cond_2

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_1
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_3
    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    :cond_4
    const-string p1, "not null"

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->handleView$2()V

    return-void
.end method

.method public final galleryButton()V
    .locals 4

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectMsgList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->maxAttachmentCount:I

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f120080

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f1201ce

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "*/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "image/*"

    const-string/jumbo v2, "video/*"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "Select Media"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "createChooser(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectImageLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v1, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    return-void
.end method

.method public final handleView$2()V
    .locals 4

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectMsgList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->rvData:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->txtEmpty:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->fileMessageSelectionAdapter:Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;->setList(Ljava/util/List;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->txtEmpty:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->rvData:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public final insertMessageFromHere(Ljava/lang/String;)V
    .locals 5

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->message:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setTextMessage(Ljava/lang/String;)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;->getId()I

    move-result p1

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setCampaignId(I)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectMsgList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setFilePathMessages(Ljava/util/List;)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->contactList:Ljava/util/List;

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setContactList(Ljava/util/List;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setCustomMessage(Z)V

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setLastId(I)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;->getCountryCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setCountryCode(Ljava/lang/String;)V

    iget-object v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;->getCampaignName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setCampaignName(Ljava/lang/String;)V

    iget-wide v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->delay:J

    invoke-virtual {v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setDelayTime(J)V

    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->sendMessageType:I

    if-nez v1, :cond_0

    const-string p1, "Live"

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setStatus(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setSendTime(J)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->messageViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/CommonRoomDatabase;->databaseWriteExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0, p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel$$ExternalSyntheticLambda0;-><init>(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;Lbulksenderwa/marketingviawa/wabulksender/interfaces/DbInsertCallback;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getSendTime()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f12033e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    const-string p1, "Pending"

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setStatus(Ljava/lang/String;)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->messageViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/CommonRoomDatabase;->databaseWriteExecutor:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel$$ExternalSyntheticLambda0;

    invoke-direct {v2, p1, v0, p0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel$$ExternalSyntheticLambda0;-><init>(Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;Lbulksenderwa/marketingviawa/wabulksender/interfaces/DbInsertCallback;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public final isNotificationPermissionEnable()Z
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_notification_listeners"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "com.bulksender.was.pro"

    invoke-static {v0, v1}, Lkotlin/text/StringsKt__StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.ActivityManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/ActivityManager;

    const v1, 0x7fffffff

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningServiceInfo;

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/services/NotificationDetectService;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 2
    .param p3    # Landroid/content/Intent;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 p3, 0x64

    if-ne p1, p3, :cond_2

    const/4 p1, -0x1

    if-eq p2, p1, :cond_1

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "User closed the picker without selecting items."

    sget-object p2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {p2, p1}, Ljava/io/PrintStream;->println(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object p1

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const-string p3, "contactSel"

    invoke-virtual {p1, p3, p2}, Lio/paperdb/Book;->read(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type java.util.ArrayList<com.bulksender.was.pro.kotlincontacthelper.model.Contact>{ kotlin.collections.TypeAliasesKt.ArrayList<com.bulksender.was.pro.kotlincontacthelper.model.Contact> }"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->contactResultList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->contactResultList:Ljava/util/ArrayList;

    new-instance p2, Lkotlin/jvm/internal/Ref$ObjectRef;

    invoke-direct {p2}, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V

    sget-object p3, Lkotlinx/coroutines/Dispatchers;->Default:Lkotlinx/coroutines/scheduling/DefaultScheduler;

    sget-object p3, Lkotlinx/coroutines/internal/MainDispatcherLoader;->dispatcher:Lkotlinx/coroutines/MainCoroutineDispatcher;

    invoke-static {p3}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/internal/ContextScope;

    move-result-object p3

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$createVCF$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1, p2}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$createVCF$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;Lkotlin/jvm/internal/Ref$ObjectRef;)V

    invoke-static {p3, v0}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/functions/Function2;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectMsgList:Ljava/util/ArrayList;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string/jumbo v3, "view"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v3

    const v4, 0x7f0a0275

    if-ne v3, v4, :cond_0

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    :cond_0
    const v4, 0x7f0a0272

    if-ne v3, v4, :cond_2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget v5, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->maxAttachmentCount:I

    if-lt v4, v5, :cond_1

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f120080

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f1201ce

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v4

    invoke-virtual {v4}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "android.intent.action.OPEN_DOCUMENT"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "android.intent.category.OPENABLE"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "*/*"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v5, "android.intent.extra.ALLOW_MULTIPLE"

    invoke-virtual {v4, v5, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/16 v5, 0x40

    invoke-virtual {v4, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v5, "Select Files"

    invoke-static {v4, v5}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v4

    const-string v5, "createChooser(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectFileLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v5, v4}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    const v4, 0x7f0a0273

    if-ne v3, v4, :cond_3

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->galleryButton()V

    :cond_3
    const v4, 0x7f0a0271

    if-ne v3, v4, :cond_4

    new-instance v4, Lbulksenderwa/marketingviawa/wabulksender/utils/ContactPicker$Builder;

    invoke-direct {v4, p0}, Lbulksenderwa/marketingviawa/wabulksender/utils/ContactPicker$Builder;-><init>(Landroid/app/Activity;)V

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v5, v4, Lbulksenderwa/marketingviawa/wabulksender/utils/ContactPicker$Builder;->isFromPhoneBook:Ljava/lang/Boolean;

    const/16 v5, 0x64

    invoke-virtual {v4, v5}, Lbulksenderwa/marketingviawa/wabulksender/utils/ContactPicker$Builder;->showPickerForResult(I)V

    :cond_4
    const v4, 0x7f0a048e

    const/4 v5, -0x2

    if-ne v3, v4, :cond_5

    sget-object v4, Landroidx/appcompat/app/AppCompatDelegate;->sSerialExecutorForLocalesStorage:Landroidx/appcompat/app/AppCompatDelegate$SerialExecutor;

    sget v4, Landroidx/appcompat/widget/VectorEnabledTintResources;->$r8$clinit:I

    new-instance v4, Landroid/widget/ListPopupWindow;

    invoke-direct {v4, p0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    invoke-virtual {v4, v5}, Landroid/widget/ListPopupWindow;->setHeight(I)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f030006

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v6

    const-string v7, "getStringArray(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v7, v6

    invoke-static {v6, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt__CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const v8, 0x7f0803e4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const v8, 0x7f0803fd

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4, p1}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    invoke-virtual {v4, v2}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    const/high16 v9, 0x43340000    # 180.0f

    invoke-static {v2, v9, v8}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v8

    float-to-int v8, v8

    invoke-virtual {v4, v8}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    new-instance v8, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$ListPopupWindowAdapter;

    invoke-direct {v8, p0, v6, v7}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$ListPopupWindowAdapter;-><init>(Landroid/app/Activity;Ljava/util/List;Ljava/util/ArrayList;)V

    new-instance v7, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda14;

    invoke-direct {v7, p0, v6, v4}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda14;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;Ljava/util/List;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v4, v7}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {v4, v8}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v4}, Landroid/widget/ListPopupWindow;->show()V

    :cond_5
    const v4, 0x7f0a048f

    if-ne v3, v4, :cond_6

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4, p1}, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;->showWhatsappTypeListPopupWindow(Landroid/view/View;)V

    :cond_6
    const v4, 0x7f0a046d

    if-ne v3, v4, :cond_43

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v4, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v2

    move v7, v1

    move v8, v7

    :goto_1
    const/16 v9, 0x20

    if-gt v7, v6, :cond_c

    if-nez v8, :cond_7

    move v10, v7

    goto :goto_2

    :cond_7
    move v10, v6

    :goto_2
    invoke-virtual {v4, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v10

    if-gtz v10, :cond_8

    move v10, v2

    goto :goto_3

    :cond_8
    move v10, v1

    :goto_3
    if-nez v8, :cond_a

    if-nez v10, :cond_9

    move v8, v2

    goto :goto_1

    :cond_9
    add-int/2addr v7, v2

    goto :goto_1

    :cond_a
    if-nez v10, :cond_b

    goto :goto_4

    :cond_b
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    :cond_c
    :goto_4
    add-int/2addr v6, v2

    invoke-virtual {v4, v7, v6}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-nez v4, :cond_d

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v6, 0x7f120083

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    goto/16 :goto_22

    :cond_d
    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/utils/CheckInternetConnectionUtils;->isNetworkConnected2(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_42

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lcom/google/SharedPreferenceClass;->getWhatsappType()Ljava/lang/String;

    move-result-object v4

    const-string v6, "getWhatsappType(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    :try_start_0
    invoke-virtual {v6, v4, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    sget-boolean v4, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;->isRunning:Z

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " isServiceRunning:: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v6, "SendMessageScreen"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v4, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->instance:Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;

    const-string v7, " service class::"

    invoke-static {v7, v4, v6}, Lorg/apache/poi/hssf/dev/BiffDrawingToXml$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;Ljava/lang/String;)V

    if-eqz v4, :cond_e

    move v4, v2

    goto :goto_5

    :cond_e
    move v4, v1

    :goto_5
    const-string v6, "SenderMessageService"

    if-eqz v4, :cond_40

    const-string v4, "  :: service is responsive"

    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->sendMessageType:I

    if-nez v4, :cond_31

    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ne v6, v2, :cond_23

    iget-object v6, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, v6, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v2

    move v8, v1

    move v10, v8

    :goto_6
    if-gt v8, v7, :cond_14

    if-nez v10, :cond_f

    move v11, v8

    goto :goto_7

    :cond_f
    move v11, v7

    :goto_7
    invoke-virtual {v6, v11}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v11

    if-gtz v11, :cond_10

    move v11, v2

    goto :goto_8

    :cond_10
    move v11, v1

    :goto_8
    if-nez v10, :cond_12

    if-nez v11, :cond_11

    move v10, v2

    goto :goto_6

    :cond_11
    add-int/2addr v8, v2

    goto :goto_6

    :cond_12
    if-nez v11, :cond_13

    goto :goto_9

    :cond_13
    add-int/lit8 v7, v7, -0x1

    goto :goto_6

    :cond_14
    :goto_9
    add-int/2addr v7, v2

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_23

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v6, "parse(...)"

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$Companion;->getMimeType(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/webkit/MimeTypeMap;->getMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1c

    const-string v4, "image/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->showCaptionWithImageIndicationDialog$1$1()V

    goto/16 :goto_22

    :cond_15
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v6, v1

    move v7, v6

    :goto_a
    if-gt v6, v4, :cond_1b

    if-nez v7, :cond_16

    move v8, v6

    goto :goto_b

    :cond_16
    move v8, v4

    :goto_b
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-gtz v8, :cond_17

    move v8, v2

    goto :goto_c

    :cond_17
    move v8, v1

    :goto_c
    if-nez v7, :cond_19

    if-nez v8, :cond_18

    move v7, v2

    goto :goto_a

    :cond_18
    add-int/2addr v6, v2

    goto :goto_a

    :cond_19
    if-nez v8, :cond_1a

    goto :goto_d

    :cond_1a
    add-int/lit8 v4, v4, -0x1

    goto :goto_a

    :cond_1b
    :goto_d
    add-int/2addr v4, v2

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->insertMessageFromHere(Ljava/lang/String;)V

    goto/16 :goto_22

    :cond_1c
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v6, v1

    move v7, v6

    :goto_e
    if-gt v6, v4, :cond_22

    if-nez v7, :cond_1d

    move v8, v6

    goto :goto_f

    :cond_1d
    move v8, v4

    :goto_f
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-gtz v8, :cond_1e

    move v8, v2

    goto :goto_10

    :cond_1e
    move v8, v1

    :goto_10
    if-nez v7, :cond_20

    if-nez v8, :cond_1f

    move v7, v2

    goto :goto_e

    :cond_1f
    add-int/2addr v6, v2

    goto :goto_e

    :cond_20
    if-nez v8, :cond_21

    goto :goto_11

    :cond_21
    add-int/lit8 v4, v4, -0x1

    goto :goto_e

    :cond_22
    :goto_11
    add-int/2addr v4, v2

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->insertMessageFromHere(Ljava/lang/String;)V

    goto/16 :goto_22

    :cond_23
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v6, v1

    move v7, v6

    :goto_12
    if-gt v6, v4, :cond_29

    if-nez v7, :cond_24

    move v8, v6

    goto :goto_13

    :cond_24
    move v8, v4

    :goto_13
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-gtz v8, :cond_25

    move v8, v2

    goto :goto_14

    :cond_25
    move v8, v1

    :goto_14
    if-nez v7, :cond_27

    if-nez v8, :cond_26

    move v7, v2

    goto :goto_12

    :cond_26
    add-int/2addr v6, v2

    goto :goto_12

    :cond_27
    if-nez v8, :cond_28

    goto :goto_15

    :cond_28
    add-int/lit8 v4, v4, -0x1

    goto :goto_12

    :cond_29
    :goto_15
    add-int/2addr v4, v2

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->showImageWithDotIndicationDialog$1$1()V

    goto/16 :goto_22

    :cond_2a
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v6, v1

    move v7, v6

    :goto_16
    if-gt v6, v4, :cond_30

    if-nez v7, :cond_2b

    move v8, v6

    goto :goto_17

    :cond_2b
    move v8, v4

    :goto_17
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-gtz v8, :cond_2c

    move v8, v2

    goto :goto_18

    :cond_2c
    move v8, v1

    :goto_18
    if-nez v7, :cond_2e

    if-nez v8, :cond_2d

    move v7, v2

    goto :goto_16

    :cond_2d
    add-int/2addr v6, v2

    goto :goto_16

    :cond_2e
    if-nez v8, :cond_2f

    goto :goto_19

    :cond_2f
    add-int/lit8 v4, v4, -0x1

    goto :goto_16

    :cond_30
    :goto_19
    add-int/2addr v4, v2

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->insertMessageFromHere(Ljava/lang/String;)V

    goto/16 :goto_22

    :cond_31
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-le v0, v4, :cond_39

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/AlarmManager;

    invoke-static {v0}, Lcom/google/android/gms/internal/ads/zznv$$ExternalSyntheticApiModelOutline50;->m(Landroid/app/AlarmManager;)Z

    move-result v0

    if-eqz v0, :cond_38

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v6, v1

    move v7, v6

    :goto_1a
    if-gt v6, v4, :cond_37

    if-nez v7, :cond_32

    move v8, v6

    goto :goto_1b

    :cond_32
    move v8, v4

    :goto_1b
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-gtz v8, :cond_33

    move v8, v2

    goto :goto_1c

    :cond_33
    move v8, v1

    :goto_1c
    if-nez v7, :cond_35

    if-nez v8, :cond_34

    move v7, v2

    goto :goto_1a

    :cond_34
    add-int/2addr v6, v2

    goto :goto_1a

    :cond_35
    if-nez v8, :cond_36

    goto :goto_1d

    :cond_36
    add-int/lit8 v4, v4, -0x1

    goto :goto_1a

    :cond_37
    :goto_1d
    add-int/2addr v4, v2

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->insertMessageFromHere(Ljava/lang/String;)V

    goto/16 :goto_22

    :cond_38
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_22

    :cond_39
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v2

    move v6, v1

    move v7, v6

    :goto_1e
    if-gt v6, v4, :cond_3f

    if-nez v7, :cond_3a

    move v8, v6

    goto :goto_1f

    :cond_3a
    move v8, v4

    :goto_1f
    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->compare(II)I

    move-result v8

    if-gtz v8, :cond_3b

    move v8, v2

    goto :goto_20

    :cond_3b
    move v8, v1

    :goto_20
    if-nez v7, :cond_3d

    if-nez v8, :cond_3c

    move v7, v2

    goto :goto_1e

    :cond_3c
    add-int/2addr v6, v2

    goto :goto_1e

    :cond_3d
    if-nez v8, :cond_3e

    goto :goto_21

    :cond_3e
    add-int/lit8 v4, v4, -0x1

    goto :goto_1e

    :cond_3f
    :goto_21
    add-int/2addr v4, v2

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->insertMessageFromHere(Ljava/lang/String;)V

    goto :goto_22

    :cond_40
    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartDialog;

    new-instance v4, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$showTutorialInfo$accessibilityRestartedDialog$1;

    invoke-direct {v4, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$showTutorialInfo$accessibilityRestartedDialog$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;)V

    invoke-direct {v0, p0, v4}, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartDialog;-><init>(Landroid/content/Context;Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartDialog$PositiveButtonListener;)V

    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartDialog;->show()V

    const-string v0, "  :: service is not responsive"

    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    :catch_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->avaiPackageList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ne v0, v2, :cond_41

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f12009c

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_22

    :cond_41
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f120274

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_22

    :cond_42
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v4, 0x7f12011d

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_43
    :goto_22
    const v0, 0x7f0a0349

    if-ne v3, v0, :cond_44

    new-instance v0, Landroid/content/Intent;

    const-class v4, Lbulksenderwa/marketingviawa/wabulksender/activities/ManageTemplateActivity;

    invoke-direct {v0, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "isFromSelect"

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v4, "isFromSaved"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->selectTemplateLauncher:Landroidx/activity/result/ActivityResultLauncher;

    invoke-virtual {v4, v0}, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V

    :cond_44
    const v0, 0x7f0a00be

    const-string v4, "messageText"

    if-ne v3, v0, :cond_46

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    iget-object v6, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, v6, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v6

    if-ltz v0, :cond_46

    if-ltz v6, :cond_46

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v7, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    const-string v9, "*"

    invoke-interface {v8, v0, v9}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v7, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    add-int/lit8 v8, v6, 0x1

    invoke-static {v7, v8, v9}, Landroidx/room/util/TableInfo$ForeignKey$$ExternalSyntheticOutline0;->m(Landroid/widget/EditText;ILjava/lang/String;)V

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v7, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-ne v0, v6, :cond_45

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_23

    :cond_45
    add-int/lit8 v6, v6, 0x2

    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setSelection(I)V

    :cond_46
    :goto_23
    const v0, 0x7f0a026b

    if-ne v3, v0, :cond_48

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    iget-object v6, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, v6, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v6}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v6

    if-ltz v0, :cond_48

    if-ltz v6, :cond_48

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v7, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v8

    const-string v9, "_"

    invoke-interface {v8, v0, v9}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v7, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    add-int/lit8 v8, v6, 0x1

    invoke-static {v7, v8, v9}, Landroidx/room/util/TableInfo$ForeignKey$$ExternalSyntheticOutline0;->m(Landroid/widget/EditText;ILjava/lang/String;)V

    iget-object v7, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v7, v7, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v7, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    if-ne v0, v6, :cond_47

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setSelection(I)V

    goto :goto_24

    :cond_47
    add-int/lit8 v6, v6, 0x2

    invoke-virtual {v7, v6}, Landroid/widget/EditText;->setSelection(I)V

    :cond_48
    :goto_24
    const v0, 0x7f0a022c

    if-ne v3, v0, :cond_49

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    if-ltz v0, :cond_49

    iget-object v6, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v6, v6, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-static {v6, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    const-string/jumbo v7, "{ContactName}"

    invoke-interface {v4, v0, v7}, Landroid/text/Editable;->insert(ILjava/lang/CharSequence;)Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0xd

    iget-object v4, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_49
    const v0, 0x7f0a0427

    if-ne v3, v0, :cond_4a

    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityHowToUseBinding;->inflate(Landroid/view/LayoutInflater;)Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityHowToUseBinding;

    move-result-object v4

    iget-object v6, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityHowToUseBinding;->divider:Landroid/view/View;

    check-cast v6, Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, v6}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    new-instance v6, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda23;

    invoke-direct {v6, v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda23;-><init>(Landroid/app/Dialog;I)V

    iget-object v7, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityHowToUseBinding;->ivBack:Landroid/view/View;

    check-cast v7, Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda24;

    invoke-direct {v6, v1, v0, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda24;-><init>(ILandroid/app/Dialog;Landroidx/appcompat/app/AppCompatActivity;)V

    iget-object v4, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivityHowToUseBinding;->rvHowToUse:Landroid/view/View;

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_4a
    const v0, 0x7f0a0268

    if-ne v3, v0, :cond_4b

    new-instance v0, Landroid/content/Intent;

    const-class v4, Lbulksenderwa/marketingviawa/wabulksender/activities/MessageSettingActivity;

    invoke-direct {v0, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_4b
    const v0, 0x7f0a048d

    if-ne v3, v0, :cond_4c

    sget-object v0, Landroidx/appcompat/app/AppCompatDelegate;->sSerialExecutorForLocalesStorage:Landroidx/appcompat/app/AppCompatDelegate$SerialExecutor;

    sget v0, Landroidx/appcompat/widget/VectorEnabledTintResources;->$r8$clinit:I

    new-instance v0, Landroid/widget/ListPopupWindow;

    invoke-direct {v0, p0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v5}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    invoke-virtual {v0, v5}, Landroid/widget/ListPopupWindow;->setHeight(I)V

    invoke-virtual {v0, p1}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v4, 0x430c0000    # 140.0f

    invoke-static {v2, v4, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    const p1, 0x800005

    invoke-virtual {v0, p1}, Landroid/widget/ListPopupWindow;->setDropDownGravity(I)V

    new-instance p1, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$SpinnerListPopupWindowAdapter;

    iget-object v4, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->numberList:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v4}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$SpinnerListPopupWindowAdapter;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;Ljava/util/ArrayList;)V

    new-instance v4, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda10;

    invoke-direct {v4, p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda10;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v0, v4}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {v0, p1}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0}, Landroid/widget/ListPopupWindow;->show()V

    :cond_4c
    const p1, 0x7f0a02eb

    if-ne v3, p1, :cond_4e

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachMedia:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_4d

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachMedia:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {p1, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cvAttachMedia:Lcom/google/android/material/card/MaterialCardView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_25

    :cond_4d
    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachMedia:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {p1, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object p1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object p1, p1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cvAttachMedia:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_4e
    :goto_25
    const p1, 0x7f0a02f1

    if-ne v3, p1, :cond_4f

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->galleryButton()V

    :cond_4f
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 36
    .param p1    # Landroid/os/Bundle;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ClickableViewAccessibility"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d005e

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a00be

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/google/android/material/imageview/ShapeableImageView;

    if-eqz v7, :cond_7

    const v2, 0x7f0a0101

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Landroidx/appcompat/widget/AppCompatCheckBox;

    if-eqz v8, :cond_7

    const v2, 0x7f0a0102

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroidx/appcompat/widget/AppCompatCheckBox;

    if-eqz v9, :cond_7

    const v2, 0x7f0a014a

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v10, :cond_7

    const v2, 0x7f0a015d

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0167

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0175

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a017a

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0181

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v11, :cond_7

    const v2, 0x7f0a01a0

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v12

    if-eqz v12, :cond_7

    const v2, 0x7f0a0224

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v13, v3

    check-cast v13, Landroid/widget/FrameLayout;

    if-eqz v13, :cond_7

    const v2, 0x7f0a022c

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Landroid/widget/ImageView;

    if-eqz v14, :cond_7

    const v2, 0x7f0a0268

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroid/widget/ImageView;

    if-eqz v15, :cond_7

    const v2, 0x7f0a026b

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Landroid/widget/ImageView;

    if-eqz v16, :cond_7

    const v2, 0x7f0a0271

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Landroidx/appcompat/widget/AppCompatImageView;

    if-eqz v17, :cond_7

    const v2, 0x7f0a0272

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Landroid/widget/ImageView;

    if-eqz v18, :cond_7

    const v2, 0x7f0a0273

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Landroid/widget/ImageView;

    if-eqz v19, :cond_7

    const v2, 0x7f0a0275

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Landroid/widget/ImageView;

    if-eqz v20, :cond_7

    const v2, 0x7f0a02eb

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v21, :cond_7

    const v2, 0x7f0a02f1

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Landroid/widget/LinearLayout;

    if-eqz v22, :cond_7

    const v2, 0x7f0a02f2

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0311

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0316

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a033a

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0347

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0349

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Landroid/widget/LinearLayout;

    if-eqz v23, :cond_7

    const v2, 0x7f0a037d

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Landroid/widget/EditText;

    if-eqz v24, :cond_7

    const v2, 0x7f0a0427

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Landroid/widget/ImageView;

    if-eqz v25, :cond_7

    const v2, 0x7f0a043e

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v26, v3

    check-cast v26, Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v26, :cond_7

    const v2, 0x7f0a046d

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v27, v3

    check-cast v27, Landroid/widget/LinearLayout;

    if-eqz v27, :cond_7

    const v2, 0x7f0a048b

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v28, v3

    check-cast v28, Landroid/widget/TextView;

    if-eqz v28, :cond_7

    const v2, 0x7f0a048c

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v29, v3

    check-cast v29, Landroid/widget/TextView;

    if-eqz v29, :cond_7

    const v2, 0x7f0a048d

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v30, v3

    check-cast v30, Landroid/widget/LinearLayout;

    if-eqz v30, :cond_7

    const v2, 0x7f0a048e

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v31, v3

    check-cast v31, Landroid/widget/LinearLayout;

    if-eqz v31, :cond_7

    const v2, 0x7f0a048f

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v32, v3

    check-cast v32, Landroid/widget/LinearLayout;

    if-eqz v32, :cond_7

    const v2, 0x7f0a0490

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v33, v3

    check-cast v33, Landroid/widget/TextView;

    if-eqz v33, :cond_7

    const v2, 0x7f0a04f9

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/Toolbar;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0514

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0524

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a053a

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v34, v3

    check-cast v34, Landroid/widget/TextView;

    if-eqz v34, :cond_7

    const v2, 0x7f0a053f

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a057a

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a0586

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_7

    const v2, 0x7f0a05b4

    invoke-static {v2, v1}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v35, v3

    check-cast v35, Landroid/widget/ImageView;

    if-eqz v35, :cond_7

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    move-object v5, v2

    check-cast v1, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v6, v1

    invoke-direct/range {v5 .. v35}, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/google/android/material/imageview/ShapeableImageView;Landroidx/appcompat/widget/AppCompatCheckBox;Landroidx/appcompat/widget/AppCompatCheckBox;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroidx/appcompat/widget/AppCompatImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Landroid/widget/ImageView;Lcom/google/android/material/card/MaterialCardView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/EditText;Landroid/widget/ImageView;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    iput-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v1

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v2

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v3

    const-string v5, "store"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v6, "factory"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "defaultCreationExtras"

    invoke-static {v3, v7, v1, v2, v3}, Lcom/google/android/exoplayer2/extractor/ts/TsExtractor$$ExternalSyntheticLambda0;->m(Landroidx/lifecycle/viewmodel/CreationExtras;Ljava/lang/String;Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/viewmodel/ViewModelProviderImpl;

    move-result-object v1

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/CampaignViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/jvm/internal/ClassReference;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/jvm/internal/ClassReference;->getQualifiedName()Ljava/lang/String;

    move-result-object v3

    const-string v8, "Local and anonymous classes can not be ViewModels"

    if-eqz v3, :cond_6

    const-string v9, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v9, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroidx/lifecycle/viewmodel/ViewModelProviderImpl;->getViewModel$lifecycle_viewmodel_release(Lkotlin/jvm/internal/ClassReference;Ljava/lang/String;)Landroidx/lifecycle/ViewModel;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/CampaignViewModel;

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v1

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v2

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v3

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v7, v1, v2, v3}, Lcom/google/android/exoplayer2/extractor/ts/TsExtractor$$ExternalSyntheticLambda0;->m(Landroidx/lifecycle/viewmodel/CreationExtras;Ljava/lang/String;Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/viewmodel/ViewModelProviderImpl;

    move-result-object v1

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/jvm/internal/ClassReference;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/jvm/internal/ClassReference;->getQualifiedName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-virtual {v9, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroidx/lifecycle/viewmodel/ViewModelProviderImpl;->getViewModel$lifecycle_viewmodel_release(Lkotlin/jvm/internal/ClassReference;Ljava/lang/String;)Landroidx/lifecycle/ViewModel;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListViewModel;

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaignContactListViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListViewModel;

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "campaignData"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v1

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelProviderFactory()Landroidx/lifecycle/ViewModelProvider$Factory;

    move-result-object v2

    invoke-interface/range {p0 .. p0}, Landroidx/lifecycle/HasDefaultViewModelProviderFactory;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v3

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v7, v1, v2, v3}, Lcom/google/android/exoplayer2/extractor/ts/TsExtractor$$ExternalSyntheticLambda0;->m(Landroidx/lifecycle/viewmodel/CreationExtras;Ljava/lang/String;Landroidx/lifecycle/ViewModelStore;Landroidx/lifecycle/ViewModelProvider$Factory;Landroidx/lifecycle/viewmodel/CreationExtras;)Landroidx/lifecycle/viewmodel/ViewModelProviderImpl;

    move-result-object v1

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/jvm/internal/ClassReference;

    move-result-object v2

    invoke-virtual {v2}, Lkotlin/jvm/internal/ClassReference;->getQualifiedName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v9, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroidx/lifecycle/viewmodel/ViewModelProviderImpl;->getViewModel$lifecycle_viewmodel_release(Lkotlin/jvm/internal/ClassReference;Ljava/lang/String;)Landroidx/lifecycle/ViewModel;

    move-result-object v1

    check-cast v1, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->messageViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/MessageViewModel;

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;->getId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " campaign id"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SendMessageScreen"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lcom/google/SharedPreferenceClass;

    invoke-direct {v1, v0}, Lcom/google/SharedPreferenceClass;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-virtual {v1}, Lcom/google/SharedPreferenceClass;->getMessageDelay()J

    move-result-wide v1

    iput-wide v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->delay:J

    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-wide v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->delay:J

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " sec"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->spDelay:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    move v2, v1

    :goto_0
    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->numberList:Ljava/util/ArrayList;

    const/16 v5, 0x1f

    if-ge v2, v5, :cond_0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v2, 0x2d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v2, 0x3c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->messageText:Landroid/widget/EditText;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const-string v3, "isUnsubscribeEnabled"

    invoke-static {v3, v4}, Lcom/pixplicity/easyprefs/library/Prefs;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachUnsubMsg:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v2, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate$$ExternalSyntheticLambda3;

    const/4 v5, 0x2

    invoke-direct {v3, v0, v5}, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachUnsubMsg:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v3, v0, v5}, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Object;I)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->unsubcribeInfo:Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    invoke-direct {v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;-><init>(Landroid/app/Activity;)V

    iput-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    new-instance v3, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/google/android/material/textfield/DropdownMenuEndIconDelegate$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;)V

    iput-object v3, v2, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;->onWhatsappTypeSelect:Lbulksenderwa/marketingviawa/wabulksender/interfaces/OnWhatsappTypeSelect;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->ivBack:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->ivAttachFile:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->ivAttachImage:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->ivAttachContcats:Landroidx/appcompat/widget/AppCompatImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->spRlView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->sendMessage:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->llUseTemaplate:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->spWTView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->bold:Lcom/google/android/material/imageview/ShapeableImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->italic:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->fullNameTv:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->reset:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->info:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->spDelayView:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->llAttachMedia:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->llChooseFiles:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(I)V

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v3, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->rvData:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;

    invoke-direct {v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->fileMessageSelectionAdapter:Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->rvData:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->fileMessageSelectionAdapter:Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->fileMessageSelectionAdapter:Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onCreate$5;

    invoke-direct {v3, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onCreate$5;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;)V

    iput-object v3, v2, Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter;->onRemoveClick:Lbulksenderwa/marketingviawa/wabulksender/adapters/FileMessageSelectionAdapter$OnRemoveClick;

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    if-eqz v2, :cond_1

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaignContactListViewModel:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListViewModel;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->campaign:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaign/Campaign;->getId()I

    move-result v3

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListViewModel;->mFilesRepository:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListRepository;

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListRepository;->failedInstallDao:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListDao;

    invoke-interface {v2, v3}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/campaigncontactlist/CampaignContactListDao;->getAllSelectCampaignList(I)Landroidx/room/RoomTrackingLiveData;

    move-result-object v2

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onCreate$6;

    invoke-direct {v3, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onCreate$6;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;)V

    new-instance v5, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$sam$androidx_lifecycle_Observer$0;

    invoke-direct {v5, v3}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$sam$androidx_lifecycle_Observer$0;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onCreate$6;)V

    invoke-virtual {v2, v0, v5}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    :cond_1
    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->packageList:Ljava/util/ArrayList;

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f1203c9

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "com.whatsapp"

    invoke-direct {v3, v5, v6}, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f1203ca

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.whatsapp.w4b"

    invoke-direct {v3, v5, v7}, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f1203cb

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.fmwhatsapp"

    invoke-direct {v3, v5, v7}, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f1203cf

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.gbwhatsapp3"

    invoke-direct {v3, v5, v7}, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f1203d2

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.yowhatsapp"

    invoke-direct {v3, v5, v7}, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v7, 0x7f1203cc

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "com.gbwhatsapp"

    invoke-direct {v3, v5, v7}, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->avaiPackageList:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v7, v4

    :goto_1
    if-ge v7, v5, :cond_3

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    iget-object v8, v8, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;->packageName:Ljava/lang/String;

    const-string v9, "getPackageName(...)"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    :try_start_0
    invoke-virtual {v9, v8, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;

    iget-object v8, v8, Lbulksenderwa/marketingviawa/wabulksender/modelClasses/WhatsappType;->packageName:Ljava/lang/String;

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    iget-object v8, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v8, v8, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cvWhatsappType:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v8, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_2

    :catch_0
    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v8

    sub-int/2addr v8, v1

    if-ne v7, v8, :cond_2

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ne v8, v1, :cond_2

    iget-object v8, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v8, v8, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cvWhatsappType:Lcom/google/android/material/card/MaterialCardView;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    iget-object v1, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v2, v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->checkWhatsappType:Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lbulksenderwa/marketingviawa/wabulksender/whatsappTypeCheck/CheckWhatsappType;->getCurrentWhatsAppType()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->spWhatsappType:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7
    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/NullPointerException;

    const-string v3, "Missing required view with ID: "

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public onInsert(J)V
    .locals 10
    .annotation build Landroidx/annotation/Keep;
    .end annotation

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->message:Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  insertedItemId::"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SendMessageScreen"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    long-to-int v1, p1

    :try_start_0
    invoke-virtual {v0, v1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setId(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v3, "  exception::"

    invoke-static {v3, v1, v2}, Landroidx/fragment/app/DialogFragment$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    iget v1, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->sendMessageType:I

    const/high16 v3, 0x4000000

    const-string v4, "isResume"

    const/4 v5, 0x0

    if-nez v1, :cond_0

    const-string p1, "dataInserted"

    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string p1, "currentIndex"

    invoke-static {v5, p1}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    const-string p1, "isStared"

    invoke-static {v5, p1}, Lcom/pixplicity/easyprefs/library/Prefs;->putInt(ILjava/lang/String;)V

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lbulksenderwa/marketingviawa/wabulksender/services/MsgSendService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {}, Lio/paperdb/Paper;->book()Lio/paperdb/Book;

    move-result-object p2

    const-string v1, "campNormalBundle"

    # WAS Bulk Mod: valida a fila ANTES de iniciar — normaliza DDI/DDD, remove duplicados,
    # invalidos e suprimidos (opt-out/falhas). Se sobrar 0 contatos, aborta com log claro.
    move-object v8, p0

    move-object v9, v0

    invoke-static/range {v8 .. v9}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModCampaign;->validate(Landroid/content/Context;Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;)I

    move-result v6

    if-lez v6, :mod_vazio

    invoke-virtual {p2, v1, v0}, Lio/paperdb/Book;->write(Ljava/lang/String;Ljava/lang/Object;)Lio/paperdb/Book;

    goto :mod_fim_validacao

    :mod_vazio
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModCampaign;->abortEmpty(Landroid/content/Context;)V

    return-void

    :mod_fim_validacao
    # WAS Bulk Mod: garante POST_NOTIFICATIONS (API 33+) para a notificacao de progresso aparecer
    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->ensureNotificationPermission(Landroid/app/Activity;)V

    const-string p2, "isCustomMessage"

    invoke-virtual {p1, p2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z

    invoke-virtual {p0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lbulksenderwa/marketingviawa/wabulksender/activities/MainActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_0
    const-string v1, "alarm"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v6, "null cannot be cast to non-null type android.app.AlarmManager"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/AlarmManager;

    long-to-int p1, p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v6, " insertedId::"

    invoke-direct {p2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, p1}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->setId(I)V

    new-instance p2, Landroid/content/Intent;

    const-class v2, Lbulksenderwa/marketingviawa/wabulksender/receiver/MyStartServiceReceiver;

    invoke-direct {p2, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "messageModelId"

    invoke-virtual {p2, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/databaseHelper/campiagn_sender/messages/Message;->getSendTime()J

    move-result-wide v6

    invoke-static {p0, p1, p2, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {v1, v5, v6, v7, p1}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setResult(I)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lbulksenderwa/marketingviawa/wabulksender/activities/CampaignStatusActivity;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "currentItem"

    invoke-virtual {p1, p2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_1
    return-void
.end method

.method public final onResume()V
    .locals 5

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    iget-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->isFromPermission:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iput-boolean v2, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->isFromPermission:Z

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->isNotificationPermissionEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachUnsubMsg:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const-string v0, "isUnsubscribeEnabled"

    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "isMainSwitchUnsubscribeEnabled"

    invoke-static {v0, v1}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySendMessageScreenBinding;->cbAttachUnsubMsg:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v0, v2}, Landroid/widget/CompoundButton;->setChecked(Z)V

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->isAccessibilityRestart:Z

    if-eqz v0, :cond_4

    iput-boolean v2, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;->isAccessibilityRestart:Z

    sget-object v0, Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;->instance:Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;

    const-string v3, " service class::"

    const-string v4, "SendMessageScreen"

    invoke-static {v3, v0, v4}, Lorg/apache/poi/hssf/dev/BiffDrawingToXml$$ExternalSyntheticOutline0;->m(Ljava/lang/String;Lbulksenderwa/marketingviawa/wabulksender/services/WhatsappAccessibilityService;Ljava/lang/String;)V

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    const-string v0, "SenderMessageService"

    if-eqz v1, :cond_3

    const-string v1, "  :: service is responsive"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog;

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onResume$accessibilityRestartedDialog$1;

    invoke-direct {v1, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$onResume$accessibilityRestartedDialog$1;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;)V

    const v2, 0x7f1202b2

    invoke-direct {v0, p0, v2, v1}, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog;-><init>(Landroid/content/Context;ILbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog$PositiveButtonListener;)V

    invoke-virtual {v0}, Lbulksenderwa/marketingviawa/wabulksender/dialogs/AccessibilityRestartedDialog;->show()V

    goto :goto_2

    :cond_3
    const-string v1, "  :: service is not responsive"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    :goto_2
    return-void
.end method

.method public final showCaptionWithImageIndicationDialog$1$1()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    new-array v2, v1, [Z

    aput-boolean v0, v2, v0

    new-instance v3, Landroid/app/Dialog;

    invoke-direct {v3, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v5, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v4, v5}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v4

    invoke-static {v4}, Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;->inflate(Landroid/view/LayoutInflater;)Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;

    move-result-object v4

    iget-object v5, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v3, v5}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v6, -0x1

    invoke-virtual {v5, v6, v6}, Landroid/view/Window;->setLayout(II)V

    new-instance v5, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda15;

    invoke-direct {v5, v4, v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda15;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v6, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;->llImageWithCaption:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda16;

    invoke-direct {v5, v4, v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda16;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v0, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;->llIndividual:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda17;

    invoke-direct {v0, v3, v2, p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda17;-><init>(Landroid/app/Dialog;[ZLbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen;)V

    iget-object v2, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;->btnSend:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lbulksenderwa/marketingviawa/wabulksender/frgaments/RestoreFragment$$ExternalSyntheticLambda6;

    invoke-direct {v0, v3, v1}, Lbulksenderwa/marketingviawa/wabulksender/frgaments/RestoreFragment$$ExternalSyntheticLambda6;-><init>(Landroid/app/Dialog;I)V

    iget-object v1, v4, Lbulksenderwa/marketingviawa/wabulksender/databinding/CaptionWithImageSelectionBinding;->ivClose:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public final showImageWithDotIndicationDialog$1$1()V
    .locals 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    new-array v1, v1, [Z

    aput-boolean v0, v1, v0

    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v4, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v4, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v0}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v3

    invoke-static {v3}, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->inflate(Landroid/view/LayoutInflater;)Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;

    move-result-object v3

    iget-object v4, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->rootView:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v2, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v5, -0x1

    invoke-virtual {v4, v5, v5}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f1202f8

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "("

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->txtRecommand:Landroid/widget/TextView;

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v4, Lbulksenderwa/marketingviawa/wabulksender/frgaments/RestoreFragment$$ExternalSyntheticLambda7;

    const/4 v5, 0x2

    invoke-direct {v4, v3, v1, v5}, Lbulksenderwa/marketingviawa/wabulksender/frgaments/RestoreFragment$$ExternalSyntheticLambda7;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v5, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->llImageWithCaption:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda20;

    invoke-direct {v4, v3, v1, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda20;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v5, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->llIndividual:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda21;

    invoke-direct {v4, v2, v1, p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda21;-><init>(Landroid/app/Dialog;Ljava/lang/Object;Landroidx/appcompat/app/AppCompatActivity;I)V

    iget-object v1, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->btnSend:Landroid/widget/TextView;

    invoke-virtual {v1, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda22;

    invoke-direct {v1, v2, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SendMessageScreen$$ExternalSyntheticLambda22;-><init>(Ljava/lang/Object;I)V

    iget-object v0, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ImageWithDotSelectionBinding;->ivClose:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    return-void
.end method
