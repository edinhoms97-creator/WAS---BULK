.class public Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;
.super Landroidx/appcompat/app/AppCompatActivity;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity$ListPopupWindowAdapter;
    }
.end annotation


# static fields
.field public static final synthetic $r8$clinit:I


# instance fields
.field public binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

.field public isFromPermission:Z

.field public final numberList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public sampleLanguage:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public sharedPreferenceClass:Lcom/google/SharedPreferenceClass;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->numberList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->isFromPermission:Z

    return-void
.end method


# virtual methods
.method public final isNotificationPermissionEnabled()Z
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "enabled_notification_listeners"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "com.bulksender.was.pro"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    if-eqz v0, :cond_1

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

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "view"
        }
    .end annotation

    const-string v0, "com.android.vending"

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f0a0275

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Landroidx/activity/ComponentActivity;->getOnBackPressedDispatcher()Landroidx/activity/OnBackPressedDispatcher;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/activity/OnBackPressedDispatcher;->onBackPressed()V

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f0a033c

    if-ne v1, v2, :cond_1

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SEND"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "text/plain"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.SUBJECT"

    const-string v3, "Bulk Sender for Marketing"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "\nLet me recommend you this application\n\nhttps://play.google.com/store/apps/details?id=com.bulksender.was.pro\n\n"

    const-string v3, "android.intent.extra.TEXT"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "choose one"

    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const v2, 0x7f0a032d

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    :try_start_0
    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, v0, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move v0, v4

    :goto_0
    if-eqz v0, :cond_2

    invoke-static {p0}, Lbulksenderwa/marketingviawa/wabulksender/utils/RateUsUtils;->initRating(Landroid/content/Context;)Linapp/apprating/ratingdialog/RateUsDialog;

    move-result-object v0

    invoke-virtual {v0, p0, v4}, Linapp/apprating/ratingdialog/RateUsDialog;->check(Landroid/content/Context;Z)Z

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1202da

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :catch_1
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1202db

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_3
    :goto_1
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a0329

    if-ne v0, v1, :cond_4

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lbulksenderwa/marketingviawa/wabulksender/activities/PrivacyPolicyActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_4
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a014e

    if-ne v0, v1, :cond_5

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lbulksenderwa/marketingviawa/wabulksender/activities/BackupAndRestoreActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_5
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a0163

    if-ne v0, v1, :cond_6

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lbulksenderwa/marketingviawa/wabulksender/activities/ManageTemplateActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "isFromSelect"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "isFromSaved"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    invoke-static {p0}, Lcom/google/nativetemplates/utils/AdsHelper;->showInterstitialIfLoadedWithCountWithoutCallback(Landroidx/fragment/app/FragmentActivity;)V

    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a031c

    if-ne v0, v1, :cond_7

    sget-object v0, Landroidx/appcompat/app/AppCompatDelegate;->sSerialExecutorForLocalesStorage:Landroidx/appcompat/app/AppCompatDelegate$SerialExecutor;

    sget v0, Landroidx/appcompat/widget/VectorEnabledTintResources;->$r8$clinit:I

    new-instance v0, Landroid/widget/ListPopupWindow;

    invoke-direct {v0, p0}, Landroid/widget/ListPopupWindow;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x2

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setHeight(I)V

    invoke-virtual {v0, p1}, Landroid/widget/ListPopupWindow;->setAnchorView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/ListPopupWindow;->setModal(Z)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/high16 v2, 0x430c0000    # 140.0f

    invoke-static {v3, v2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setWidth(I)V

    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setDropDownGravity(I)V

    new-instance v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity$ListPopupWindowAdapter;

    iget-object v2, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->numberList:Ljava/util/ArrayList;

    invoke-direct {v1, p0, v2}, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity$ListPopupWindowAdapter;-><init>(Landroid/app/Activity;Ljava/util/ArrayList;)V

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity$$ExternalSyntheticLambda4;-><init>(Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;Landroid/widget/ListPopupWindow;)V

    invoke-virtual {v0, v2}, Landroid/widget/ListPopupWindow;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListPopupWindow;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0}, Landroid/widget/ListPopupWindow;->show()V

    :cond_7
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a014f

    if-ne p1, v0, :cond_9

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    invoke-virtual {v1, v0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "package:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    :cond_8
    const-string p1, "CHECK_BATTERY"

    const-string v0, "GRANTED"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_2
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 26
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "savedInstanceState"
        }
    .end annotation

    move-object/from16 v1, p0

    invoke-super/range {p0 .. p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v2, 0x0

    const v3, 0x7f0d005f

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v2, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v2, 0x7f0a014b

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v7, :cond_1

    const v2, 0x7f0a014e

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v8, :cond_1

    const v2, 0x7f0a014f

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v9, :cond_1

    const v2, 0x7f0a0163

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v10, :cond_1

    const v2, 0x7f0a016e

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v11, :cond_1

    const v2, 0x7f0a0178

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v12, :cond_1

    const v2, 0x7f0a017d

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/google/android/material/card/MaterialCardView;

    if-eqz v3, :cond_1

    const v2, 0x7f0a01a0

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_1

    const v2, 0x7f0a0223

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Landroid/widget/FrameLayout;

    if-eqz v14, :cond_1

    const v2, 0x7f0a0275

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroid/widget/ImageView;

    if-eqz v15, :cond_1

    const v2, 0x7f0a02de

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_1

    const v2, 0x7f0a034e

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_1

    const v2, 0x7f0a0311

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_1

    const v2, 0x7f0a031c

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Landroid/widget/LinearLayout;

    if-eqz v17, :cond_1

    const v2, 0x7f0a0329

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v18, v3

    check-cast v18, Landroid/widget/LinearLayout;

    if-eqz v18, :cond_1

    const v2, 0x7f0a032d

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v19, v3

    check-cast v19, Landroid/widget/LinearLayout;

    if-eqz v19, :cond_1

    const v2, 0x7f0a033c

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v20, v3

    check-cast v20, Landroid/widget/LinearLayout;

    if-eqz v20, :cond_1

    const v2, 0x7f0a04b0

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v21, v3

    check-cast v21, Landroidx/appcompat/widget/SwitchCompat;

    if-eqz v21, :cond_1

    const v2, 0x7f0a04f9

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/Toolbar;

    if-eqz v3, :cond_1

    const v2, 0x7f0a0514

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    const v2, 0x7f0a054b

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v22, v3

    check-cast v22, Landroid/widget/TextView;

    if-eqz v22, :cond_1

    const v2, 0x7f0a054c

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    const v2, 0x7f0a0556

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v23, v3

    check-cast v23, Landroid/widget/TextView;

    if-eqz v23, :cond_1

    const v2, 0x7f0a0570

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v24, v3

    check-cast v24, Landroid/widget/TextView;

    if-eqz v24, :cond_1

    const v2, 0x7f0a059a

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    move-object/from16 v25, v3

    check-cast v25, Landroid/widget/TextView;

    if-eqz v25, :cond_1

    const v2, 0x7f0a05ab

    invoke-static {v2, v0}, Lcom/airbnb/lottie/L;->findChildViewById(ILandroid/view/View;)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    new-instance v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    move-object v5, v2

    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout;

    move-object v6, v0

    invoke-direct/range {v5 .. v25}, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;-><init>(Landroidx/constraintlayout/widget/ConstraintLayout;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Lcom/google/android/material/card/MaterialCardView;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/SwitchCompat;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    iput-object v2, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(Landroid/view/View;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->txtPrivacy:Landroid/widget/TextView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSelected(Z)V

    invoke-virtual/range {p0 .. p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f030005

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->sampleLanguage:Ljava/util/List;

    new-instance v0, Lcom/google/SharedPreferenceClass;

    invoke-direct {v0, v1}, Lcom/google/SharedPreferenceClass;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v3, v3, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->txtMessageDelay:Landroid/widget/TextView;

    invoke-virtual {v0}, Lcom/google/SharedPreferenceClass;->getMessageDelay()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->txtLanguage:Landroid/widget/TextView;

    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    invoke-virtual {v3}, Lcom/google/SharedPreferenceClass;->getMessageDelay()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move v0, v2

    :goto_0
    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->numberList:Ljava/util/ArrayList;

    const/16 v5, 0x1e

    if-gt v0, v5, :cond_0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x2d

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->ivBack:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->txtMessageDelay:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->llRateUs:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->llPrivacyPolicy:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->llShare:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvManageTemplate:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->llMsgDelay:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvBackups:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvBatteryOptimization:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvSubscription:Lcom/google/android/material/card/MaterialCardView;

    new-instance v3, Lcom/google/android/material/datepicker/MaterialDatePicker$$ExternalSyntheticLambda0;

    const/4 v5, 0x2

    invoke-direct {v3, v1, v5}, Lcom/google/android/material/datepicker/MaterialDatePicker$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->llLang:Landroid/widget/LinearLayout;

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/activities/FAQActivity$$ExternalSyntheticLambda1;

    const/4 v5, 0x3

    invoke-direct {v3, v1, v5}, Lbulksenderwa/marketingviawa/wabulksender/activities/FAQActivity$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvAutoStart:Lcom/google/android/material/card/MaterialCardView;

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/activities/ReportActivity$$ExternalSyntheticLambda3;

    const/4 v5, 0x1

    invoke-direct {v3, v1, v5}, Lbulksenderwa/marketingviawa/wabulksender/activities/ReportActivity$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->txtLanguage:Landroid/widget/TextView;

    iget-object v3, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->sampleLanguage:Ljava/util/List;

    iget-object v5, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->sharedPreferenceClass:Lcom/google/SharedPreferenceClass;

    iget-object v6, v5, Lcom/google/SharedPreferenceClass;->context:Landroid/content/Context;

    const-string v7, "langpref"

    invoke-virtual {v6, v7, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    iput-object v6, v5, Lcom/google/SharedPreferenceClass;->lang_pref:Landroid/content/SharedPreferences;

    invoke-interface {v6, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvNotificationOnOff:Lcom/google/android/material/card/MaterialCardView;

    new-instance v3, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda5;

    const/4 v4, 0x2

    invoke-direct {v3, v1, v4}, Lbulksenderwa/marketingviawa/wabulksender/services/DialogsViews$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v2, v1, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v2, v2, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->txtVersionCode:Landroid/widget/TextView;

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static/range {p0 .. p0}, Lbulksenderwa/marketingviawa/wabulksender/mod/ModNativeUi;->wire(Landroid/app/Activity;)V

    return-void

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/NullPointerException;

    const-string v3, "Missing required view with ID: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public final onResume()V
    .locals 3

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    invoke-virtual {v1, v0}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    if-nez v0, :cond_0

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvBatteryOptimization:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    sget-object v0, Lcom/judemanutd/autostarter/AutoStartPermissionHelper;->myInstance$delegate:Lkotlin/SynchronizedLazyImpl;

    invoke-static {}, Lcom/judemanutd/autostarter/AutoStartPermissionHelper$Companion;->getInstance()Lcom/judemanutd/autostarter/AutoStartPermissionHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/judemanutd/autostarter/AutoStartPermissionHelper;->isAutoStartPermissionAvailable(Landroid/content/Context;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvAutoStart:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->cvAutoStart:Lcom/google/android/material/card/MaterialCardView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iget-boolean v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->isFromPermission:Z

    if-eqz v0, :cond_2

    iput-boolean v2, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->isFromPermission:Z

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->isNotificationPermissionEnabled()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "isMainSwitchUnsubscribeEnabled"

    invoke-static {v0, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "isMainSwitchWpCallBlockEnabled"

    invoke-static {v0, v2}, Lcom/pixplicity/easyprefs/library/Prefs;->putBoolean(Ljava/lang/String;Z)V

    :cond_2
    iget-object v0, p0, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->binding:Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;

    iget-object v0, v0, Lbulksenderwa/marketingviawa/wabulksender/databinding/ActivitySettingBinding;->swNotification:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p0}, Lbulksenderwa/marketingviawa/wabulksender/activities/SettingActivity;->isNotificationPermissionEnabled()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    return-void
.end method
